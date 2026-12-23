import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../core/database/database.dart';
import '../core/dates.dart';
import '../data/models.dart';
import '../data/repository.dart' show newId;

/// One-time invite code a seller gives one customer: 8 characters
/// (Crockford base 32, 40 random bits), shown as XXXX-XXXX. It works once and
/// expires after [inviteValidity].
class InviteCode {
  static const alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  static const length = 8;
  static const inviteValidity = Duration(days: 7);

  static String generate([Random? random]) {
    final r = random ?? Random.secure();
    return List.generate(length, (_) => alphabet[r.nextInt(32)]).join();
  }

  /// Normalized code, or null. Accepts lower case, spaces, dashes and the
  /// look-alikes O→0, I/L→1.
  static String? normalize(String input) {
    final buf = StringBuffer();
    for (final ch in input.toUpperCase().split('')) {
      if (ch == ' ' || ch == '-' || ch == '\u2010' || ch == '\u2013' || ch == '\u2014') continue;
      final c = switch (ch) {
        'O' => '0',
        'I' || 'L' => '1',
        _ => ch,
      };
      if (!alphabet.contains(c)) return null;
      buf.write(c);
    }
    final s = buf.toString();
    return s.length == length ? s : null;
  }

  static String display(String code) => '${code.substring(0, 4)}-${code.substring(4)}';
}

/// Table keys used in uploaded row documents.
const _cp = 'cp', _mi = 'mi', _ra = 'ra', _sv = 'sv', _pa = 'pa', _de = 'de', _py = 'py', _pr = 'pr', _ad = 'ad';

/// A row as uploaded to links/{linkId}/rows/{docId}.
class LinkRow {
  final String table;
  final Map<String, dynamic> data;
  const LinkRow(this.table, this.data);

  String get docId => '${table}_${data['id']}';
  Map<String, dynamic> toDoc() => {'t': table, 'd': data};

  /// Stable fingerprint, so unchanged rows are not uploaded again.
  String get hash => sha256.convert(utf8.encode(jsonEncode(toDoc()))).toString();

  static LinkRow? fromDoc(Map<String, dynamic> doc) {
    final t = doc['t'], d = doc['d'];
    if (t is! String || d is! Map) return null;
    return LinkRow(t, Map<String, dynamic>.from(d));
  }
}

/// Everything about one customer that the linked buyer may see. The seller's
/// private details about the customer (name in their book, phone, address,
/// notes, route) are left out.
Future<List<LinkRow>> collectLinkRows(AppDatabase db, String cpId) async {
  final cp = await (db.select(db.counterparties)..where((t) => t.id.equals(cpId))).getSingleOrNull();
  if (cp == null) return const [];
  final items = await (db.select(db.milkItems)..where((t) => t.counterpartyId.equals(cpId))).get();
  final itemIds = items.map((i) => i.id).toList();
  final rates = await (db.select(db.rates)..where((t) => t.milkItemId.isIn(itemIds))).get();
  final scheds = await (db.select(db.scheduleVersions)..where((t) => t.milkItemId.isIn(itemIds))).get();
  final pauses = await (db.select(db.pauses)..where((t) => t.milkItemId.isIn(itemIds))).get();
  final dels = await (db.select(db.deliveryEntries)..where((t) => t.milkItemId.isIn(itemIds))).get();
  final pays = await (db.select(db.payments)..where((t) => t.counterpartyId.equals(cpId))).get();
  final revs = await (db.select(db.paymentReversals)..where((t) => t.paymentId.isIn(pays.map((p) => p.id)))).get();
  final adjs = await (db.select(db.adjustments)..where((t) => t.counterpartyId.equals(cpId))).get();
  return [
    LinkRow(_cp, {
      'id': cp.id,
      'startDate': cp.startDate,
      'archivedFrom': cp.archivedFrom,
      'createdAt': cp.createdAt.millisecondsSinceEpoch,
    }),
    for (final r in items) LinkRow(_mi, r.toJson()),
    for (final r in rates) LinkRow(_ra, r.toJson()),
    for (final r in scheds) LinkRow(_sv, r.toJson()),
    for (final r in pauses) LinkRow(_pa, r.toJson()),
    for (final r in dels) LinkRow(_de, r.toJson()),
    for (final r in pays) LinkRow(_py, r.toJson()),
    for (final r in revs) LinkRow(_pr, r.toJson()),
    for (final r in adjs) LinkRow(_ad, r.toJson()),
  ];
}

/// Id of the buyer's local milkman for a link, and of each copied row.
String mirrorCpId(String linkId) => '$mirrorPrefix$linkId';
String mirrorRowId(String linkId, String id) => '$mirrorPrefix$linkId.$id';

/// Finds or creates the household (buyer) workspace without switching modes.
Future<String> ensureCustomerWorkspace(AppDatabase db) async {
  final ws = await (db.select(db.workspaces)..where((t) => t.role.equals(Role.customer.name))).getSingleOrNull();
  if (ws != null) return ws.id;
  final id = newId();
  await db
      .into(db.workspaces)
      .insert(WorkspacesCompanion.insert(id: id, role: Role.customer.name, createdAt: DateTime.now().toUtc()));
  return id;
}

/// Creates (or renames) the buyer's read-only milkman for a link.
Future<void> ensureMirrorCounterparty(
  AppDatabase db, {
  required String wsId,
  required String linkId,
  required String sellerName,
  required BizDate startDate,
}) => db.transaction(() async {
  final id = mirrorCpId(linkId);
  final existing = await (db.select(db.counterparties)..where((t) => t.id.equals(id))).getSingleOrNull();
  final name = sellerName.trim().isEmpty ? 'DudhCard' : sellerName.trim();
  if (existing != null) {
    if (existing.name != name) {
      await (db.update(
        db.counterparties,
      )..where((t) => t.id.equals(id))).write(CounterpartiesCompanion(name: Value(name)));
    }
    return;
  }
  final maxCode = await db
      .customSelect(
        'SELECT COALESCE(MAX(local_code), 0) AS m FROM counterparties WHERE workspace_id = ?',
        variables: [Variable(wsId)],
      )
      .getSingle();
  await db
      .into(db.counterparties)
      .insert(
        CounterpartiesCompanion.insert(
          id: id,
          workspaceId: wsId,
          name: name,
          localCode: maxCode.read<int>('m') + 1,
          startDate: startDate,
          createdAt: DateTime.now().toUtc(),
          linkId: Value(linkId),
        ),
      );
});

/// Replaces the buyer's copy of a link's records with [rows] (the full set
/// the seller has uploaded), in one transaction. Rows that fail to parse are
/// skipped rather than breaking the whole copy.
Future<void> applyMirror(AppDatabase db, {required String linkId, required Iterable<LinkRow> rows}) =>
    db.transaction(() async {
      final cpId = mirrorCpId(linkId);
      final cp = await (db.select(db.counterparties)..where((t) => t.id.equals(cpId))).getSingleOrNull();
      if (cp == null) return; // not joined on this phone
      String m(Object? id) => mirrorRowId(linkId, id as String);

      // Clear the previous copy (children first, for foreign keys).
      const itemSub = 'SELECT id FROM milk_items WHERE counterparty_id = ?';
      await db.customStatement(
        'DELETE FROM payment_reversals WHERE payment_id IN (SELECT id FROM payments WHERE counterparty_id = ?)',
        [cpId],
      );
      for (final t in ['delivery_entries', 'rates', 'schedule_versions', 'pauses']) {
        await db.customStatement('DELETE FROM $t WHERE milk_item_id IN ($itemSub)', [cpId]);
      }
      await db.customStatement('DELETE FROM milk_items WHERE counterparty_id = ?', [cpId]);
      for (final t in ['payments', 'adjustments']) {
        await db.customStatement('DELETE FROM $t WHERE counterparty_id = ?', [cpId]);
      }

      final byTable = <String, List<Map<String, dynamic>>>{};
      for (final r in rows) {
        byTable.putIfAbsent(r.table, () => []).add(r.data);
      }
      List<Map<String, dynamic>> of(String t) => byTable[t] ?? const [];

      final cpRow = of(_cp).firstOrNull;
      if (cpRow != null) {
        await (db.update(db.counterparties)..where((t) => t.id.equals(cpId))).write(
          CounterpartiesCompanion(
            startDate: Value(cpRow['startDate'] as String? ?? cp.startDate),
            archivedFrom: Value(cpRow['archivedFrom'] as String?),
          ),
        );
      }

      final itemIds = <String>{};
      final payIds = <String>{};
      Future<void> each(String t, Future<void> Function(Map<String, dynamic>) f) async {
        for (final d in of(t)) {
          try {
            await f(d);
          } catch (_) {
            // A malformed or orphaned row: skip it, keep the rest.
          }
        }
      }

      await each(_mi, (d) async {
        final r = MilkItem.fromJson(d).copyWith(id: m(d['id']), counterpartyId: cpId);
        await db.into(db.milkItems).insert(r);
        itemIds.add(r.id);
      });
      bool hasItem(Map<String, dynamic> d) => itemIds.contains(m(d['milkItemId']));
      await each(_ra, (d) async {
        if (!hasItem(d)) return;
        await db.into(db.rates).insert(RateRow.fromJson(d).copyWith(id: m(d['id']), milkItemId: m(d['milkItemId'])));
      });
      await each(_sv, (d) async {
        if (!hasItem(d)) return;
        await db
            .into(db.scheduleVersions)
            .insert(ScheduleRow.fromJson(d).copyWith(id: m(d['id']), milkItemId: m(d['milkItemId'])));
      });
      await each(_pa, (d) async {
        if (!hasItem(d)) return;
        await db.into(db.pauses).insert(PauseRow.fromJson(d).copyWith(id: m(d['id']), milkItemId: m(d['milkItemId'])));
      });
      await each(_de, (d) async {
        if (!hasItem(d)) return;
        await db
            .into(db.deliveryEntries)
            .insert(DeliveryEntry.fromJson(d).copyWith(id: m(d['id']), milkItemId: m(d['milkItemId'])));
      });
      await each(_py, (d) async {
        final r = Payment.fromJson(d).copyWith(id: m(d['id']), counterpartyId: cpId);
        await db.into(db.payments).insert(r);
        payIds.add(r.id);
      });
      await each(_pr, (d) async {
        if (!payIds.contains(m(d['paymentId']))) return;
        await db
            .into(db.paymentReversals)
            .insert(PaymentReversal.fromJson(d).copyWith(id: m(d['id']), paymentId: m(d['paymentId'])));
      });
      await each(_ad, (d) async {
        await db.into(db.adjustments).insert(Adjustment.fromJson(d).copyWith(id: m(d['id']), counterpartyId: cpId));
      });
    });

/// Seller-side diff: which documents to write and which to delete, given
/// what was uploaded before ([previous]: docId → hash).
({List<LinkRow> write, List<String> delete}) diffLinkRows(List<LinkRow> rows, Map<String, String> previous) {
  final write = <LinkRow>[];
  final seen = <String>{};
  for (final r in rows) {
    seen.add(r.docId);
    if (previous[r.docId] != r.hash) write.add(r);
  }
  final delete = previous.keys.where((k) => !seen.contains(k)).toList();
  return (write: write, delete: delete);
}
