import 'dart:convert';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../core/database/database.dart';
import '../core/money.dart';

/// User-owned backup file (PRD §7.6, §12): one JSON document holding every
/// workspace, with format/schema versions, record counts and a SHA-256
/// checksum of the payload. The checksum detects corruption, not authenticity.
const backupFormatId = 'dudhcard-backup';
const backupFormatVersion = 1;
const maxBackupBytes = 100 * 1024 * 1024;

class BackupError implements Exception {
  /// invalid | corrupt | newer | tooLarge | data
  final String code;
  final String? detail;
  BackupError(this.code, [this.detail]);
  @override
  String toString() => 'BackupError($code${detail == null ? '' : ': $detail'})';
}

/// Table order matters: parents before children for insert, reverse for delete.
class _Spec<T extends Table, D extends DataClass> {
  final String key;
  final TableInfo<T, D> Function(AppDatabase db) table;
  final D Function(Map<String, dynamic> json) fromJson;
  const _Spec(this.key, this.table, this.fromJson);

  Future<List<Map<String, dynamic>>> dump(AppDatabase db) async =>
      (await db.select(table(db)).get()).map((r) => r.toJson()).toList();

  void insertAll(Batch b, AppDatabase db, List<Map<String, dynamic>> rows) =>
      b.insertAll(table(db), rows.map((r) => fromJson(r) as Insertable<D>));
}

final _specs = <_Spec>[
  _Spec<$WorkspacesTable, Workspace>('workspaces', (db) => db.workspaces, Workspace.fromJson),
  _Spec<$RoutesTable, DeliveryRoute>('routes', (db) => db.routes, DeliveryRoute.fromJson),
  _Spec<$CounterpartiesTable, Counterparty>('counterparties', (db) => db.counterparties, Counterparty.fromJson),
  _Spec<$MilkItemsTable, MilkItem>('milkItems', (db) => db.milkItems, MilkItem.fromJson),
  _Spec<$RatesTable, RateRow>('rates', (db) => db.rates, RateRow.fromJson),
  _Spec<$ScheduleVersionsTable, ScheduleRow>('scheduleVersions', (db) => db.scheduleVersions, ScheduleRow.fromJson),
  _Spec<$PausesTable, PauseRow>('pauses', (db) => db.pauses, PauseRow.fromJson),
  _Spec<$DeliveryEntriesTable, DeliveryEntry>('deliveryEntries', (db) => db.deliveryEntries, DeliveryEntry.fromJson),
  _Spec<$PaymentsTable, Payment>('payments', (db) => db.payments, Payment.fromJson),
  _Spec<$PaymentReversalsTable, PaymentReversal>(
    'paymentReversals',
    (db) => db.paymentReversals,
    PaymentReversal.fromJson,
  ),
  _Spec<$AdjustmentsTable, Adjustment>('adjustments', (db) => db.adjustments, Adjustment.fromJson),
  _Spec<$ChangeEventsTable, ChangeEvent>('changeEvents', (db) => db.changeEvents, ChangeEvent.fromJson),
  _Spec<$AppSettingsTable, AppSetting>('appSettings', (db) => db.appSettings, AppSetting.fromJson),
];

class BackupExport {
  final String json;
  final String fileName;
  final Map<String, int> counts;
  const BackupExport(this.json, this.fileName, this.counts);
}

class WorkspaceSummary {
  final String role;
  final String displayName;
  final int people;
  final int deliveries;
  final int payments;
  const WorkspaceSummary(this.role, this.displayName, this.people, this.deliveries, this.payments);
}

/// A fully validated backup, ready to restore. Holds plain maps only so it
/// can cross isolate boundaries.
class BackupPreview {
  final DateTime createdAt;
  final int schemaVersion;
  final Map<String, int> counts;
  final List<WorkspaceSummary> workspaces;
  final String? firstDate;
  final String? lastDate;
  final Map<String, List<Map<String, dynamic>>> payload;
  const BackupPreview({
    required this.createdAt,
    required this.schemaVersion,
    required this.counts,
    required this.workspaces,
    required this.firstDate,
    required this.lastDate,
    required this.payload,
  });

  bool get isEmpty => workspaces.isEmpty;
}

class BackupService {
  final AppDatabase db;
  BackupService(this.db);

  /// Reads a consistent snapshot inside one transaction, then encodes it off
  /// the UI isolate.
  Future<BackupExport> export({DateTime? now}) async {
    final payload = await db.transaction(() async {
      return {for (final s in _specs) s.key: await s.dump(db)};
    });
    final created = (now ?? DateTime.now()).toUtc();
    final local = created.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    final name =
        'DudhCard-backup-${local.year}-${two(local.month)}-${two(local.day)}-${two(local.hour)}${two(local.minute)}.json';
    final schema = db.schemaVersion;
    final json = await _encodeInIsolate(payload, created, schema);
    return BackupExport(json, name, {for (final e in payload.entries) e.key: e.value.length});
  }

  // Static so the isolate closure captures only plain data, never the DB.
  static Future<String> _encodeInIsolate(
    Map<String, List<Map<String, dynamic>>> payload,
    DateTime created,
    int schema,
  ) => Isolate.run(() => encodeBackup(payload, created, schema));

  /// Validates in a background isolate. Throws [BackupError].
  static Future<BackupPreview> inspect(List<int> bytes, {required int currentSchema}) {
    if (bytes.length > maxBackupBytes) throw BackupError('tooLarge');
    return Isolate.run(() => validateBackup(bytes, currentSchema: currentSchema));
  }

  /// Replaces ALL local data with [p] in a single transaction. If anything
  /// fails, the transaction rolls back and existing data is untouched.
  Future<void> restore(BackupPreview p) => db.transaction(() async {
    // Upload cache describes the old data; clear it so links re-upload.
    await db.delete(db.syncHashes).go();
    for (final s in _specs.reversed) {
      await db.delete(s.table(db)).go();
    }
    await db.batch((b) {
      for (final s in _specs) {
        s.insertAll(b, db, p.payload[s.key] ?? const []);
      }
    });
    final settings = await db.select(db.appSettings).get();
    if (settings.isEmpty) await db.into(db.appSettings).insert(AppSettingsCompanion.insert());
  });

  Future<void> markBackedUp([DateTime? at]) => (db.update(
    db.appSettings,
  )..where((t) => t.id.equals(1))).write(AppSettingsCompanion(lastBackupAt: Value((at ?? DateTime.now()).toUtc())));
}

// ---------------------------------------------------------------------------
// Pure functions (run inside isolates; also unit-tested directly).

String encodeBackupChecksum(Map<String, dynamic> payload) =>
    sha256.convert(utf8.encode(jsonEncode(payload))).toString();

String encodeBackup(Map<String, List<Map<String, dynamic>>> payload, DateTime createdUtc, int schemaVersion) {
  final doc = <String, dynamic>{
    'format': backupFormatId,
    'formatVersion': backupFormatVersion,
    'schemaVersion': schemaVersion,
    'createdAt': createdUtc.toIso8601String(),
    'timezone': 'Asia/Kolkata',
    'counts': {for (final e in payload.entries) e.key: e.value.length},
    'checksum': encodeBackupChecksum(payload),
    'payload': payload,
  };
  return jsonEncode(doc);
}

final _bizDate = RegExp(r'^\d{4}-\d{2}-\d{2}$');

BackupPreview validateBackup(List<int> bytes, {required int currentSchema}) {
  if (bytes.length > maxBackupBytes) throw BackupError('tooLarge');
  final Object? doc;
  try {
    doc = jsonDecode(utf8.decode(bytes));
  } catch (_) {
    throw BackupError('invalid');
  }
  if (doc is! Map<String, dynamic> || doc['format'] != backupFormatId) throw BackupError('invalid');
  final fv = doc['formatVersion'], sv = doc['schemaVersion'];
  if (fv is! int || sv is! int) throw BackupError('invalid');
  if (fv > backupFormatVersion || sv > currentSchema) throw BackupError('newer');
  final rawPayload = doc['payload'];
  if (rawPayload is! Map<String, dynamic>) throw BackupError('invalid');
  if (encodeBackupChecksum(rawPayload) != doc['checksum']) {
    throw BackupError('corrupt');
  }
  final DateTime createdAt;
  try {
    createdAt = DateTime.parse(doc['createdAt'] as String);
  } catch (_) {
    throw BackupError('invalid');
  }

  // Parse every row with the generated decoders (type checks).
  final payload = <String, List<Map<String, dynamic>>>{};
  final parsed = <String, List<dynamic>>{};
  for (final s in _specs) {
    final list = rawPayload[s.key];
    if (list is! List) throw BackupError('data', '${s.key} missing');
    final rows = <Map<String, dynamic>>[];
    final objs = <dynamic>[];
    for (var i = 0; i < list.length; i++) {
      final r = list[i];
      if (r is! Map<String, dynamic>) throw BackupError('data', '${s.key}#$i');
      try {
        objs.add(s.fromJson(r));
      } catch (_) {
        throw BackupError('data', '${s.key}#$i');
      }
      rows.add(r);
    }
    payload[s.key] = rows;
    parsed[s.key] = objs;
  }
  final declared = doc['counts'];
  if (declared is Map) {
    for (final e in payload.entries) {
      if (declared[e.key] != e.value.length) throw BackupError('corrupt', 'count ${e.key}');
    }
  }

  void fail(String what) => throw BackupError('data', what);
  void date(String? d, String what) {
    if (d != null && !_bizDate.hasMatch(d)) fail(what);
  }

  Set<String> ids<T>(String key, String Function(T) id) {
    final set = <String>{};
    for (final o in parsed[key]!.cast<T>()) {
      if (!set.add(id(o))) fail('$key duplicate');
    }
    return set;
  }

  final ws = parsed['workspaces']!.cast<Workspace>();
  final wsIds = ids<Workspace>('workspaces', (w) => w.id);
  final roles = <String>{};
  for (final w in ws) {
    if (w.role != 'customer' && w.role != 'supplier') fail('workspace role');
    if (!roles.add(w.role)) fail('workspace role duplicate');
  }
  final routeIds = ids<DeliveryRoute>('routes', (r) => r.id);
  for (final r in parsed['routes']!.cast<DeliveryRoute>()) {
    if (!wsIds.contains(r.workspaceId)) fail('route reference');
  }
  final cpIds = ids<Counterparty>('counterparties', (c) => c.id);
  final cpWs = <String, String>{};
  for (final c in parsed['counterparties']!.cast<Counterparty>()) {
    if (!wsIds.contains(c.workspaceId)) fail('counterparty reference');
    if (c.routeId != null && !routeIds.contains(c.routeId)) fail('counterparty route');
    date(c.startDate, 'counterparty date');
    date(c.archivedFrom, 'counterparty date');
    cpWs[c.id] = c.workspaceId;
  }
  final itemIds = ids<MilkItem>('milkItems', (i) => i.id);
  final itemCp = <String, String>{};
  for (final i in parsed['milkItems']!.cast<MilkItem>()) {
    if (!cpIds.contains(i.counterpartyId)) fail('item reference');
    date(i.startDate, 'item date');
    date(i.archivedFrom, 'item date');
    itemCp[i.id] = i.counterpartyId;
  }
  ids<RateRow>('rates', (r) => r.id);
  for (final r in parsed['rates']!.cast<RateRow>()) {
    if (!itemIds.contains(r.milkItemId)) fail('rate reference');
    date(r.effectiveFrom, 'rate date');
    if (r.ratePaisePerLitre < 0 || r.ratePaisePerLitre > maxRatePaisePerLitre) fail('rate value');
  }
  ids<ScheduleRow>('scheduleVersions', (s) => s.id);
  for (final s in parsed['scheduleVersions']!.cast<ScheduleRow>()) {
    if (!itemIds.contains(s.milkItemId)) fail('schedule reference');
    date(s.effectiveFrom, 'schedule date');
    if (s.shift != 'morning' && s.shift != 'evening') fail('schedule shift');
    if (s.expectedMl < 0 || s.expectedMl > maxDeliveryMl || s.weekdayMask < 0 || s.weekdayMask > 127) {
      fail('schedule value');
    }
  }
  ids<PauseRow>('pauses', (p) => p.id);
  for (final p in parsed['pauses']!.cast<PauseRow>()) {
    if (!itemIds.contains(p.milkItemId)) fail('pause reference');
    date(p.startDate, 'pause date');
    date(p.endDate, 'pause date');
    if (p.endDate.compareTo(p.startDate) < 0) fail('pause range');
  }
  ids<DeliveryEntry>('deliveryEntries', (d) => d.id);
  final activeSlots = <String>{};
  final dates = <String>[];
  final wsDeliveries = <String, int>{};
  for (final d in parsed['deliveryEntries']!.cast<DeliveryEntry>()) {
    if (!itemIds.contains(d.milkItemId)) fail('delivery reference');
    date(d.businessDate, 'delivery date');
    if (d.kind != 'scheduled' && d.kind != 'extra') fail('delivery kind');
    if (!const {'morning', 'evening', 'custom'}.contains(d.shift)) fail('delivery shift');
    if (d.quantityMl < 0 || d.quantityMl > maxDeliveryMl || d.amountPaise < 0) fail('delivery value');
    if (d.status == 'delivered') {
      if (d.quantityMl <= 0 || d.snapshotRatePaisePerLitre == null) fail('delivery value');
    } else if (d.status == 'skipped') {
      if (d.quantityMl != 0 || d.amountPaise != 0) fail('delivery value');
    } else {
      fail('delivery status');
    }
    if (d.kind == 'scheduled' && d.voidedAt == null) {
      if (!activeSlots.add('${d.milkItemId}|${d.businessDate}|${d.shift}')) fail('delivery duplicate slot');
    }
    if (d.voidedAt == null) {
      dates.add(d.businessDate);
      final w = cpWs[itemCp[d.milkItemId]]!;
      wsDeliveries[w] = (wsDeliveries[w] ?? 0) + 1;
    }
  }
  final payIds = ids<Payment>('payments', (p) => p.id);
  final payAmount = <String, int>{};
  final wsPayments = <String, int>{};
  for (final p in parsed['payments']!.cast<Payment>()) {
    if (!cpIds.contains(p.counterpartyId)) fail('payment reference');
    date(p.businessDate, 'payment date');
    if (p.amountPaise <= 0 || p.amountPaise > maxPaymentPaise) fail('payment value');
    payAmount[p.id] = p.amountPaise;
    if (p.voidedAt == null) {
      dates.add(p.businessDate);
      final w = cpWs[p.counterpartyId]!;
      wsPayments[w] = (wsPayments[w] ?? 0) + 1;
    }
  }
  ids<PaymentReversal>('paymentReversals', (r) => r.id);
  final reversed = <String, int>{};
  for (final r in parsed['paymentReversals']!.cast<PaymentReversal>()) {
    if (!payIds.contains(r.paymentId)) fail('reversal reference');
    date(r.businessDate, 'reversal date');
    if (r.amountPaise <= 0) fail('reversal value');
    if (r.voidedAt == null) {
      reversed[r.paymentId] = (reversed[r.paymentId] ?? 0) + r.amountPaise;
      if (reversed[r.paymentId]! > payAmount[r.paymentId]!) fail('reversal exceeds payment');
    }
  }
  ids<Adjustment>('adjustments', (a) => a.id);
  for (final a in parsed['adjustments']!.cast<Adjustment>()) {
    if (!cpIds.contains(a.counterpartyId)) fail('adjustment reference');
    date(a.businessDate, 'adjustment date');
  }
  final settings = parsed['appSettings']!.cast<AppSetting>();
  if (settings.length > 1 || settings.any((s) => s.id != 1)) fail('settings');
  for (final s in settings) {
    if (s.activeWorkspaceId != null && !wsIds.contains(s.activeWorkspaceId)) fail('settings workspace');
    if (s.language != null && !const {'en', 'mr', 'hi'}.contains(s.language)) fail('settings language');
  }

  dates.sort();
  return BackupPreview(
    createdAt: createdAt,
    schemaVersion: sv,
    counts: {for (final e in payload.entries) e.key: e.value.length},
    workspaces: [
      for (final w in ws)
        WorkspaceSummary(
          w.role,
          w.displayName,
          cpWs.values.where((x) => x == w.id).length,
          wsDeliveries[w.id] ?? 0,
          wsPayments[w.id] ?? 0,
        ),
    ],
    firstDate: dates.isEmpty ? null : dates.first,
    lastDate: dates.isEmpty ? null : dates.last,
    payload: payload,
  );
}
