import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../core/billing.dart';
import '../core/database/database.dart';
import '../core/dates.dart';
import '../core/money.dart';
import '../core/schedule.dart';
import 'models.dart';

const _uuid = Uuid();
String newId() => _uuid.v4();

class CounterpartyDraft {
  final String name;
  final String? phone;
  final String? address;
  final String? note;
  final String? routeId;
  final String milkType;
  final int morningMl;
  final int eveningMl;
  final int weekdayMask;
  final int ratePaise;
  final BizDate startDate;
  final int openingBalancePaise; // signed: + means customer owes supplier
  const CounterpartyDraft({
    required this.name,
    this.phone,
    this.address,
    this.note,
    this.routeId,
    required this.milkType,
    required this.morningMl,
    required this.eveningMl,
    this.weekdayMask = everyDayMask,
    required this.ratePaise,
    required this.startDate,
    this.openingBalancePaise = 0,
  });
}

class ValidationError implements Exception {
  final String code;
  ValidationError(this.code);
  @override
  String toString() => 'ValidationError($code)';
}

class LedgerRepository {
  final AppDatabase db;
  LedgerRepository(this.db);

  DateTime get _now => DateTime.now().toUtc();

  /// Emits whenever any table changes; drives provider refreshes.
  Stream<void> changes() => db.tableUpdates(const TableUpdateQuery.any());

  // ---------------------------------------------------------------- settings
  Stream<AppSetting> watchSettings() => (db.select(db.appSettings)..where((t) => t.id.equals(1))).watchSingle();

  Future<void> setLanguage(String code) =>
      (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(AppSettingsCompanion(language: Value(code)));

  Future<void> setThemeMode(String mode) =>
      (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(AppSettingsCompanion(themeMode: Value(mode)));

  Future<void> setLargeText(bool v) =>
      (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(AppSettingsCompanion(largeText: Value(v)));

  Future<Workspace?> workspaceForRole(Role role) =>
      (db.select(db.workspaces)..where((t) => t.role.equals(role.name))).getSingleOrNull();

  Future<Workspace?> workspaceById(String id) =>
      (db.select(db.workspaces)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Creates the workspace for [role] if needed and makes it active.
  Future<Workspace> activateRole(Role role, {String displayName = ''}) => db.transaction(() async {
    var ws = await workspaceForRole(role);
    if (ws == null) {
      final id = newId();
      await db
          .into(db.workspaces)
          .insert(
            WorkspacesCompanion.insert(id: id, role: role.name, displayName: Value(displayName), createdAt: _now),
          );
      ws = (await workspaceById(id))!;
    } else if (displayName.isNotEmpty) {
      await (db.update(
        db.workspaces,
      )..where((t) => t.id.equals(ws!.id))).write(WorkspacesCompanion(displayName: Value(displayName)));
    }
    await (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(
      AppSettingsCompanion(activeWorkspaceId: Value(ws.id), onboardingComplete: const Value(true)),
    );
    return ws;
  });

  Future<void> renameWorkspace(String wsId, String name) =>
      (db.update(db.workspaces)..where((t) => t.id.equals(wsId))).write(WorkspacesCompanion(displayName: Value(name)));

  Future<void> _log(String wsId, String type, String id, String action, [String? details]) => db
      .into(db.changeEvents)
      .insert(
        ChangeEventsCompanion.insert(
          workspaceId: wsId,
          entityType: type,
          entityId: id,
          action: action,
          details: Value(details),
          changedAt: _now,
        ),
      );

  // ---------------------------------------------------------- workspace load
  Future<WorkspaceData> loadWorkspace(String wsId) async {
    final ws = (await workspaceById(wsId))!;
    final routes =
        await (db.select(db.routes)
              ..where((t) => t.workspaceId.equals(wsId) & t.archivedAt.isNull())
              ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
            .get();
    final cps = await (db.select(db.counterparties)..where((t) => t.workspaceId.equals(wsId))).get();
    final cpIds = cps.map((c) => c.id).toList();
    final items = await (db.select(db.milkItems)..where((t) => t.counterpartyId.isIn(cpIds))).get();
    final itemIds = items.map((i) => i.id).toList();
    final rates = await (db.select(db.rates)..where((t) => t.milkItemId.isIn(itemIds))).get();
    final scheds = await (db.select(db.scheduleVersions)..where((t) => t.milkItemId.isIn(itemIds))).get();
    final pauses = await (db.select(db.pauses)..where((t) => t.milkItemId.isIn(itemIds))).get();

    final routeById = {for (final r in routes) r.id: r};
    final routeOrder = {for (var i = 0; i < routes.length; i++) routes[i].id: i};

    BizDate later(BizDate a, BizDate b) => a.compareTo(b) >= 0 ? a : b;
    BizDate? earlier(BizDate? a, BizDate? b) => a == null ? b : (b == null ? a : (a.compareTo(b) <= 0 ? a : b));

    final views = <CounterpartyView>[];
    for (final c in cps) {
      final its = items.where((i) => i.counterpartyId == c.id).map((i) {
        final plan = ItemPlan(
          itemId: i.id,
          startDate: later(i.startDate, c.startDate),
          archivedFrom: earlier(i.archivedFrom, c.archivedFrom),
          rates: rates
              .where((r) => r.milkItemId == i.id)
              .map((r) => RateVersion(r.effectiveFrom, r.ratePaisePerLitre))
              .toList(),
          schedules: scheds
              .where((s) => s.milkItemId == i.id)
              .map(
                (s) => ScheduleVersion(
                  shift: shiftFromName(s.shift),
                  effectiveFrom: s.effectiveFrom,
                  expectedMl: s.expectedMl,
                  weekdayMask: s.weekdayMask,
                  active: s.active,
                ),
              )
              .toList(),
          pauses: pauses.where((p) => p.milkItemId == i.id).map((p) => PauseRange(p.startDate, p.endDate)).toList(),
        );
        return ItemView(i, plan);
      }).toList();
      views.add(CounterpartyView(c, its, c.routeId == null ? null : routeById[c.routeId]));
    }
    views.sort((a, b) {
      final ra = a.cp.routeId == null ? 1 << 20 : (routeOrder[a.cp.routeId] ?? 1 << 19);
      final rb = b.cp.routeId == null ? 1 << 20 : (routeOrder[b.cp.routeId] ?? 1 << 19);
      if (ra != rb) return ra.compareTo(rb);
      if (a.cp.stopOrder != b.cp.stopOrder) return a.cp.stopOrder.compareTo(b.cp.stopOrder);
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return WorkspaceData(ws, views, routes);
  }

  // ------------------------------------------------------------ counterparty
  Future<String> addCounterparty(String wsId, CounterpartyDraft d) => db.transaction(() async {
    final name = d.name.trim();
    if (name.isEmpty) throw ValidationError('name');
    if (d.ratePaise < 0 || d.ratePaise > maxRatePaisePerLitre) throw ValidationError('rate');
    final maxCode = await db
        .customSelect(
          'SELECT COALESCE(MAX(local_code), 0) AS m FROM counterparties WHERE workspace_id = ?',
          variables: [Variable(wsId)],
        )
        .getSingle();
    final maxStop = await db
        .customSelect(
          'SELECT COALESCE(MAX(stop_order), 0) AS m FROM counterparties WHERE workspace_id = ?',
          variables: [Variable(wsId)],
        )
        .getSingle();
    final cpId = newId();
    await db
        .into(db.counterparties)
        .insert(
          CounterpartiesCompanion.insert(
            id: cpId,
            workspaceId: wsId,
            name: name,
            phone: Value(_blank(d.phone)),
            address: Value(_blank(d.address)),
            note: Value(_blank(d.note)),
            routeId: Value(d.routeId),
            stopOrder: Value(maxStop.read<int>('m') + 1),
            localCode: maxCode.read<int>('m') + 1,
            startDate: d.startDate,
            createdAt: _now,
          ),
        );
    final itemId = newId();
    await db
        .into(db.milkItems)
        .insert(MilkItemsCompanion.insert(id: itemId, counterpartyId: cpId, type: d.milkType, startDate: d.startDate));
    await db
        .into(db.rates)
        .insert(
          RatesCompanion.insert(
            id: newId(),
            milkItemId: itemId,
            effectiveFrom: d.startDate,
            ratePaisePerLitre: d.ratePaise,
            createdAt: _now,
          ),
        );
    for (final (shift, ml) in [(Shift.morning, d.morningMl), (Shift.evening, d.eveningMl)]) {
      await db
          .into(db.scheduleVersions)
          .insert(
            ScheduleVersionsCompanion.insert(
              id: newId(),
              milkItemId: itemId,
              shift: shift.name,
              effectiveFrom: d.startDate,
              expectedMl: ml,
              weekdayMask: Value(d.weekdayMask),
              active: Value(ml > 0),
            ),
          );
    }
    if (d.openingBalancePaise != 0) {
      // Opening balance dated the day before tracking starts (PRD F07).
      await db
          .into(db.adjustments)
          .insert(
            AdjustmentsCompanion.insert(
              id: newId(),
              counterpartyId: cpId,
              businessDate: toBiz(addDays(fromBiz(d.startDate), -1)),
              signedAmountPaise: d.openingBalancePaise,
              type: 'opening',
              reason: const Value('Opening balance'),
              createdAt: _now,
            ),
          );
    }
    await _log(wsId, 'counterparty', cpId, 'create');
    return cpId;
  });

  Future<void> updateCounterparty(
    String cpId, {
    required String name,
    String? phone,
    String? address,
    String? note,
    String? routeId,
  }) async {
    _guard(cpId);
    if (name.trim().isEmpty) throw ValidationError('name');
    await (db.update(db.counterparties)..where((t) => t.id.equals(cpId))).write(
      CounterpartiesCompanion(
        name: Value(name.trim()),
        phone: Value(_blank(phone)),
        address: Value(_blank(address)),
        note: Value(_blank(note)),
        routeId: Value(routeId),
      ),
    );
  }

  Future<void> setItemType(String itemId, String type) async {
    _guard(itemId);
    await (db.update(db.milkItems)..where((t) => t.id.equals(itemId))).write(MilkItemsCompanion(type: Value(type)));
  }

  /// Adds or replaces the rate version for [effectiveFrom]. Recorded entries
  /// keep their snapshot (PRD F06, T10).
  Future<void> setRate(String wsId, String itemId, BizDate effectiveFrom, int paise) => db.transaction(() async {
    _guard(itemId);
    if (paise < 0 || paise > maxRatePaisePerLitre) throw ValidationError('rate');
    final existing = await (db.select(
      db.rates,
    )..where((t) => t.milkItemId.equals(itemId) & t.effectiveFrom.equals(effectiveFrom))).getSingleOrNull();
    if (existing != null) {
      await (db.update(
        db.rates,
      )..where((t) => t.id.equals(existing.id))).write(RatesCompanion(ratePaisePerLitre: Value(paise)));
    } else {
      await db
          .into(db.rates)
          .insert(
            RatesCompanion.insert(
              id: newId(),
              milkItemId: itemId,
              effectiveFrom: effectiveFrom,
              ratePaisePerLitre: paise,
              createdAt: _now,
            ),
          );
    }
    await _log(wsId, 'rate', itemId, 'set', '$effectiveFrom:$paise');
  });

  Future<void> setSchedule(String wsId, String itemId, Shift shift, BizDate effectiveFrom, int ml, int mask) =>
      db.transaction(() async {
        if (ml < 0 || ml > maxDeliveryMl) throw ValidationError('quantity');
        _guard(itemId);
        await (db.delete(db.scheduleVersions)..where(
              (t) => t.milkItemId.equals(itemId) & t.shift.equals(shift.name) & t.effectiveFrom.equals(effectiveFrom),
            ))
            .go();
        await db
            .into(db.scheduleVersions)
            .insert(
              ScheduleVersionsCompanion.insert(
                id: newId(),
                milkItemId: itemId,
                shift: shift.name,
                effectiveFrom: effectiveFrom,
                expectedMl: ml,
                weekdayMask: Value(mask),
                active: Value(ml > 0),
              ),
            );
        await _log(wsId, 'schedule', itemId, 'set', '${shift.name}:$effectiveFrom:$ml:$mask');
      });

  Future<void> addPause(String wsId, CounterpartyView cp, BizDate start, BizDate end, {String? note}) => db.transaction(
    () async {
      _guard(cp.id);
      if (end.compareTo(start) < 0) throw ValidationError('range');
      for (final i in cp.items) {
        await db
            .into(db.pauses)
            .insert(
              PausesCompanion.insert(id: newId(), milkItemId: i.id, startDate: start, endDate: end, note: Value(note)),
            );
      }
      await _log(wsId, 'counterparty', cp.id, 'pause', '$start..$end');
    },
  );

  Future<List<PauseRow>> pausesFor(CounterpartyView cp) =>
      (db.select(db.pauses)
            ..where((t) => t.milkItemId.isIn(cp.items.map((i) => i.id)))
            ..orderBy([(t) => OrderingTerm.desc(t.startDate)]))
          .get();

  Future<void> removePause(String pauseId) async {
    _guard(pauseId);
    await (db.delete(db.pauses)..where((t) => t.id.equals(pauseId))).go();
  }

  Future<void> archiveCounterparty(String wsId, String cpId, BizDate from) async {
    _guard(cpId);
    await (db.update(
      db.counterparties,
    )..where((t) => t.id.equals(cpId))).write(CounterpartiesCompanion(archivedFrom: Value(from)));
    await _log(wsId, 'counterparty', cpId, 'archive', from);
  }

  /// Reactivation starts a fresh schedule today; the archived gap is paused so
  /// it never shows as pending.
  Future<void> reactivateCounterparty(String wsId, CounterpartyView cp) => db.transaction(() async {
    _guard(cp.id);
    final from = cp.cp.archivedFrom;
    final t = todayBiz();
    if (from != null && from.compareTo(t) < 0) {
      for (final i in cp.items) {
        await db
            .into(db.pauses)
            .insert(
              PausesCompanion.insert(
                id: newId(),
                milkItemId: i.id,
                startDate: from,
                endDate: toBiz(addDays(today(), -1)),
                note: const Value('archived'),
              ),
            );
      }
    }
    await (db.update(
      db.counterparties,
    )..where((x) => x.id.equals(cp.id))).write(const CounterpartiesCompanion(archivedFrom: Value(null)));
    await _log(wsId, 'counterparty', cp.id, 'reactivate');
  });

  // ------------------------------------------------------------------ routes
  Future<void> addRoute(String wsId, String name) async {
    final n = await db
        .customSelect(
          'SELECT COALESCE(MAX(sort_order),0) AS m FROM routes WHERE workspace_id = ?',
          variables: [Variable(wsId)],
        )
        .getSingle();
    await db
        .into(db.routes)
        .insert(
          RoutesCompanion.insert(
            id: newId(),
            workspaceId: wsId,
            name: name.trim(),
            sortOrder: Value(n.read<int>('m') + 1),
          ),
        );
  }

  Future<void> renameRoute(String id, String name) =>
      (db.update(db.routes)..where((t) => t.id.equals(id))).write(RoutesCompanion(name: Value(name.trim())));

  Future<void> archiveRoute(String id) => db.transaction(() async {
    await (db.update(
      db.counterparties,
    )..where((t) => t.routeId.equals(id))).write(const CounterpartiesCompanion(routeId: Value(null)));
    await (db.update(db.routes)..where((t) => t.id.equals(id))).write(RoutesCompanion(archivedAt: Value(_now)));
  });

  Future<void> reorderStops(List<String> orderedCpIds) => db.transaction(() async {
    for (var i = 0; i < orderedCpIds.length; i++) {
      await (db.update(
        db.counterparties,
      )..where((t) => t.id.equals(orderedCpIds[i]))).write(CounterpartiesCompanion(stopOrder: Value(i + 1)));
    }
  });

  Future<void> assignRoute(List<String> cpIds, String? routeId) => db.transaction(() async {
    for (final id in cpIds) {
      await (db.update(
        db.counterparties,
      )..where((t) => t.id.equals(id))).write(CounterpartiesCompanion(routeId: Value(routeId)));
    }
  });

  // -------------------------------------------------------------- deliveries
  JoinedSelectStatement<HasResultSet, dynamic> _entriesQuery(String wsId) => db.select(db.deliveryEntries).join([
    innerJoin(db.milkItems, db.milkItems.id.equalsExp(db.deliveryEntries.milkItemId)),
    innerJoin(db.counterparties, db.counterparties.id.equalsExp(db.milkItems.counterpartyId)),
  ])..where(db.counterparties.workspaceId.equals(wsId) & db.deliveryEntries.voidedAt.isNull());

  Future<List<DeliveryEntry>> entriesBetween(String wsId, BizDate start, BizDate endExclusive) async {
    final q = _entriesQuery(wsId)
      ..where(
        db.deliveryEntries.businessDate.isBiggerOrEqualValue(start) &
            db.deliveryEntries.businessDate.isSmallerThanValue(endExclusive),
      );
    final rows = await q.get();
    return rows.map((r) => r.readTable(db.deliveryEntries)).toList();
  }

  /// Builds expected + recorded slots for [day] across all counterparties.
  Future<List<SlotView>> slotsForDay(WorkspaceData wd, DateTime day) async {
    final d = toBiz(day);
    final entries = await entriesBetween(wd.workspace.id, d, toBiz(addDays(day, 1)));
    return buildSlots(wd, day, entries);
  }

  static List<SlotView> buildSlots(WorkspaceData wd, DateTime day, List<DeliveryEntry> entriesOfDay) {
    final d = toBiz(day);
    final out = <SlotView>[];
    for (final cp in wd.counterparties) {
      for (final item in cp.items) {
        final rate = item.plan.rateOn(d);
        final mine = entriesOfDay.where((e) => e.milkItemId == item.id && e.businessDate == d).toList();
        for (final shift in Shift.values) {
          final expected = item.plan.expectedMl(shift, day);
          final entry = mine.where((e) => e.kind == 'scheduled' && e.shift == shift.name).firstOrNull;
          if (expected == null && entry == null) continue;
          out.add(
            SlotView(cp: cp, item: item, date: day, shift: shift, expectedMl: expected, ratePaise: rate, entry: entry),
          );
        }
        for (final e in mine.where((e) => e.kind == 'extra')) {
          out.add(SlotView(cp: cp, item: item, date: day, shift: null, expectedMl: null, ratePaise: rate, entry: e));
        }
      }
    }
    return out;
  }

  /// Day summaries for a month (calendar). Future days report expected only.
  Future<Map<int, DayStatusSummary>> monthDayStatus(WorkspaceData wd, DateTime month, {String? counterpartyId}) async {
    final start = monthStart(month);
    final entries = await entriesBetween(wd.workspace.id, toBiz(start), toBiz(nextMonth(start)));
    final byDate = <String, List<DeliveryEntry>>{};
    for (final e in entries) {
      if (counterpartyId != null && wd.itemToCounterparty[e.milkItemId] != counterpartyId) continue;
      byDate.putIfAbsent(e.businessDate, () => []).add(e);
    }
    final out = <int, DayStatusSummary>{};
    for (var i = 1; i <= daysInMonth(start); i++) {
      final day = DateTime(start.year, start.month, i);
      var expected = 0, delivered = 0, skipped = 0, extras = 0;
      for (final s in buildSlots(wd, day, byDate[toBiz(day)] ?? const [])) {
        if (counterpartyId != null && s.cp.id != counterpartyId) continue;
        if (s.isExtra) {
          extras++;
          continue;
        }
        if (s.expectedMl != null) expected++;
        if (s.state == SlotState.delivered) delivered++;
        if (s.state == SlotState.skipped) skipped++;
      }
      out[i] = DayStatusSummary(expected, delivered, skipped, extras);
    }
    return out;
  }

  /// Count of unrecorded expected slots in [start, endExclusive) up to today.
  Future<Map<String, int>> pendingCounts(WorkspaceData wd, BizDate start, BizDate endExclusive) async {
    final entries = await entriesBetween(wd.workspace.id, start, endExclusive);
    final recorded = <String>{
      for (final e in entries.where((e) => e.kind == 'scheduled')) '${e.milkItemId}|${e.businessDate}|${e.shift}',
    };
    final out = <String, int>{};
    var day = fromBiz(start);
    final end = fromBiz(endExclusive);
    final t = today();
    while (day.isBefore(end) && !day.isAfter(t)) {
      final d = toBiz(day);
      for (final cp in wd.counterparties) {
        for (final item in cp.items) {
          for (final shift in Shift.values) {
            if (item.plan.expectedMl(shift, day) == null) continue;
            if (!recorded.contains('${item.id}|$d|${shift.name}')) out[cp.id] = (out[cp.id] ?? 0) + 1;
          }
        }
      }
      day = addDays(day, 1);
    }
    return out;
  }

  void _checkDate(BizDate d) {
    if (d.compareTo(todayBiz()) > 0) throw ValidationError('future');
  }

  /// Confirms (or edits) a scheduled slot idempotently (T04).
  Future<void> recordSlot({
    required String wsId,
    required String itemId,
    required BizDate date,
    required Shift shift,
    required int ml,
    required int? ratePaise,
    String? note,
  }) => db.transaction(() async {
    _checkDate(date);
    if (ml < 0 || ml > maxDeliveryMl) throw ValidationError('quantity');
    _guard(itemId);
    final skipped = ml == 0;
    if (!skipped && ratePaise == null) throw ValidationError('rate');
    final amount = skipped ? 0 : lineAmountPaise(ml, ratePaise!);
    final existing =
        await (db.select(db.deliveryEntries)..where(
              (t) =>
                  t.milkItemId.equals(itemId) &
                  t.businessDate.equals(date) &
                  t.shift.equals(shift.name) &
                  t.kind.equals('scheduled') &
                  t.voidedAt.isNull(),
            ))
            .getSingleOrNull();
    if (existing != null) {
      await (db.update(db.deliveryEntries)..where((t) => t.id.equals(existing.id))).write(
        DeliveryEntriesCompanion(
          status: Value(skipped ? 'skipped' : 'delivered'),
          quantityMl: Value(ml),
          snapshotRatePaisePerLitre: Value(skipped ? null : ratePaise),
          amountPaise: Value(amount),
          note: Value(_blank(note)),
          revision: Value(existing.revision + 1),
          updatedAt: Value(_now),
        ),
      );
      await _log(wsId, 'delivery', existing.id, 'edit', '${existing.quantityMl}->$ml');
    } else {
      final id = newId();
      await db
          .into(db.deliveryEntries)
          .insert(
            DeliveryEntriesCompanion.insert(
              id: id,
              milkItemId: itemId,
              businessDate: date,
              shift: shift.name,
              kind: 'scheduled',
              status: skipped ? 'skipped' : 'delivered',
              quantityMl: ml,
              snapshotRatePaisePerLitre: Value(skipped ? null : ratePaise),
              amountPaise: amount,
              note: Value(_blank(note)),
              createdAt: _now,
              updatedAt: _now,
            ),
          );
      await _log(wsId, 'delivery', id, skipped ? 'skip' : 'confirm');
    }
  });

  Future<void> addExtra({
    required String wsId,
    required String itemId,
    required BizDate date,
    required int ml,
    required int ratePaise,
    String? note,
    String? editEntryId,
  }) => db.transaction(() async {
    _guard(itemId);
    _checkDate(date);
    if (ml <= 0 || ml > maxDeliveryMl) throw ValidationError('quantity');
    final amount = lineAmountPaise(ml, ratePaise);
    if (editEntryId != null) {
      await (db.update(db.deliveryEntries)..where((t) => t.id.equals(editEntryId))).write(
        DeliveryEntriesCompanion(
          quantityMl: Value(ml),
          snapshotRatePaisePerLitre: Value(ratePaise),
          amountPaise: Value(amount),
          note: Value(_blank(note)),
          updatedAt: Value(_now),
        ),
      );
      await _log(wsId, 'delivery', editEntryId, 'edit-extra');
      return;
    }
    final id = newId();
    await db
        .into(db.deliveryEntries)
        .insert(
          DeliveryEntriesCompanion.insert(
            id: id,
            milkItemId: itemId,
            businessDate: date,
            shift: 'custom',
            kind: 'extra',
            status: 'delivered',
            quantityMl: ml,
            snapshotRatePaisePerLitre: Value(ratePaise),
            amountPaise: amount,
            note: Value(_blank(note)),
            createdAt: _now,
            updatedAt: _now,
          ),
        );
    await _log(wsId, 'delivery', id, 'extra');
  });

  /// Resets a scheduled slot to pending, or removes an extra line (soft void).
  Future<void> voidEntry(String wsId, String entryId) async {
    _guard(entryId);
    await (db.update(db.deliveryEntries)..where((t) => t.id.equals(entryId))).write(
      DeliveryEntriesCompanion(voidedAt: Value(_now), updatedAt: Value(_now)),
    );
    await _log(wsId, 'delivery', entryId, 'void');
  }

  /// Saves only still-missing expected slots, atomically (PRD F05, T15/T16).
  Future<int> bulkConfirm(String wsId, List<SlotView> slots) => db.transaction(() async {
    var n = 0;
    for (final s in slots) {
      if (s.shift == null || s.expectedMl == null || s.ratePaise == null) continue;
      if (isMirrorId(s.item.id)) continue;
      final d = toBiz(s.date);
      _checkDate(d);
      final exists =
          await (db.select(db.deliveryEntries)..where(
                (t) =>
                    t.milkItemId.equals(s.item.id) &
                    t.businessDate.equals(d) &
                    t.shift.equals(s.shift!.name) &
                    t.kind.equals('scheduled') &
                    t.voidedAt.isNull(),
              ))
              .getSingleOrNull();
      if (exists != null) continue;
      await db
          .into(db.deliveryEntries)
          .insert(
            DeliveryEntriesCompanion.insert(
              id: newId(),
              milkItemId: s.item.id,
              businessDate: d,
              shift: s.shift!.name,
              kind: 'scheduled',
              status: 'delivered',
              quantityMl: s.expectedMl!,
              snapshotRatePaisePerLitre: Value(s.ratePaise),
              amountPaise: lineAmountPaise(s.expectedMl!, s.ratePaise!),
              createdAt: _now,
              updatedAt: _now,
            ),
          );
      n++;
    }
    await _log(wsId, 'delivery', '-', 'bulk', '$n');
    return n;
  });

  // ---------------------------------------------------------------- payments
  Future<void> addPayment({
    required String wsId,
    required String cpId,
    required BizDate date,
    required int paise,
    required String mode,
    String? note,
  }) async {
    _checkDate(date);
    if (paise <= 0 || paise > maxPaymentPaise) throw ValidationError('amount');
    _guard(cpId);
    final id = newId();
    await db
        .into(db.payments)
        .insert(
          PaymentsCompanion.insert(
            id: id,
            counterpartyId: cpId,
            businessDate: date,
            amountPaise: paise,
            mode: mode,
            note: Value(_blank(note)),
            createdAt: _now,
          ),
        );
    await _log(wsId, 'payment', id, 'create', '$paise');
  }

  Future<void> voidPayment(String wsId, String paymentId) async {
    _guard(paymentId);
    await (db.update(
      db.payments,
    )..where((t) => t.id.equals(paymentId))).write(PaymentsCompanion(voidedAt: Value(_now)));
    await _log(wsId, 'payment', paymentId, 'void');
  }

  Future<void> addAdjustment(String wsId, String cpId, BizDate date, int signedPaise, String reason) async {
    _guard(cpId);
    if (signedPaise == 0) throw ValidationError('amount');
    final id = newId();
    await db
        .into(db.adjustments)
        .insert(
          AdjustmentsCompanion.insert(
            id: id,
            counterpartyId: cpId,
            businessDate: date,
            signedAmountPaise: signedPaise,
            type: 'correction',
            reason: Value(reason),
            createdAt: _now,
          ),
        );
    await _log(wsId, 'adjustment', id, 'create', '$signedPaise');
  }

  Future<void> voidAdjustment(String wsId, String id) async {
    _guard(id);
    await (db.update(db.adjustments)..where((t) => t.id.equals(id))).write(AdjustmentsCompanion(voidedAt: Value(_now)));
    await _log(wsId, 'adjustment', id, 'void');
  }

  // ----------------------------------------------------------------- billing
  /// Period totals for every counterparty, aggregated in SQL (mirrors
  /// [computeStatement]).
  Future<Map<String, StatementTotals>> totalsByCounterparty(String wsId, BizDate start, BizDate endExclusive) async {
    final s = Variable<String>(start), e = Variable<String>(endExclusive), w = Variable<String>(wsId);
    final del = await db
        .customSelect(
          '''
      SELECT mi.counterparty_id AS cp,
        SUM(CASE WHEN d.business_date < ? THEN d.amount_paise ELSE 0 END) AS before_amt,
        SUM(CASE WHEN d.business_date >= ? AND d.business_date < ? THEN d.amount_paise ELSE 0 END) AS in_amt,
        SUM(CASE WHEN d.business_date >= ? AND d.business_date < ? THEN d.quantity_ml ELSE 0 END) AS in_ml,
        SUM(CASE WHEN d.business_date >= ? AND d.business_date < ? AND d.status = 'delivered' THEN 1 ELSE 0 END) AS n_del,
        SUM(CASE WHEN d.business_date >= ? AND d.business_date < ? AND d.status = 'skipped' THEN 1 ELSE 0 END) AS n_skip
      FROM delivery_entries d
      JOIN milk_items mi ON mi.id = d.milk_item_id
      JOIN counterparties c ON c.id = mi.counterparty_id
      WHERE c.workspace_id = ? AND d.voided_at IS NULL
      GROUP BY mi.counterparty_id''',
          variables: [s, s, e, s, e, s, e, s, e, w],
        )
        .get();
    final pay = await db
        .customSelect(
          '''
      SELECT p.counterparty_id AS cp,
        SUM(CASE WHEN p.business_date < ? THEN p.amount_paise ELSE 0 END) AS before_amt,
        SUM(CASE WHEN p.business_date >= ? AND p.business_date < ? THEN p.amount_paise ELSE 0 END) AS in_amt
      FROM payments p JOIN counterparties c ON c.id = p.counterparty_id
      WHERE c.workspace_id = ? AND p.voided_at IS NULL
      GROUP BY p.counterparty_id''',
          variables: [s, s, e, w],
        )
        .get();
    final rev = await db
        .customSelect(
          '''
      SELECT p.counterparty_id AS cp,
        SUM(CASE WHEN r.business_date < ? THEN r.amount_paise ELSE 0 END) AS before_amt,
        SUM(CASE WHEN r.business_date >= ? AND r.business_date < ? THEN r.amount_paise ELSE 0 END) AS in_amt
      FROM payment_reversals r JOIN payments p ON p.id = r.payment_id
      JOIN counterparties c ON c.id = p.counterparty_id
      WHERE c.workspace_id = ? AND r.voided_at IS NULL AND p.voided_at IS NULL
      GROUP BY p.counterparty_id''',
          variables: [s, s, e, w],
        )
        .get();
    final adj = await db
        .customSelect(
          '''
      SELECT a.counterparty_id AS cp,
        SUM(CASE WHEN a.business_date < ? THEN a.signed_amount_paise ELSE 0 END) AS before_amt,
        SUM(CASE WHEN a.business_date >= ? AND a.business_date < ? THEN a.signed_amount_paise ELSE 0 END) AS in_amt
      FROM adjustments a JOIN counterparties c ON c.id = a.counterparty_id
      WHERE c.workspace_id = ? AND a.voided_at IS NULL
      GROUP BY a.counterparty_id''',
          variables: [s, s, e, w],
        )
        .get();

    final out = <String, StatementTotals>{};
    void add(String cp, StatementTotals t) => out[cp] = (out[cp] ?? StatementTotals.zero) + t;
    int r(QueryRow row, String k) => row.read<int?>(k) ?? 0;
    for (final row in del) {
      add(
        row.read<String>('cp'),
        StatementTotals(
          openingPaise: r(row, 'before_amt'),
          chargesPaise: r(row, 'in_amt'),
          volumeMl: r(row, 'in_ml'),
          deliveredCount: r(row, 'n_del'),
          skippedCount: r(row, 'n_skip'),
          netPaymentsPaise: 0,
          adjustmentsPaise: 0,
        ),
      );
    }
    for (final row in pay) {
      add(
        row.read<String>('cp'),
        StatementTotals(
          openingPaise: -r(row, 'before_amt'),
          chargesPaise: 0,
          volumeMl: 0,
          deliveredCount: 0,
          skippedCount: 0,
          netPaymentsPaise: r(row, 'in_amt'),
          adjustmentsPaise: 0,
        ),
      );
    }
    for (final row in rev) {
      add(
        row.read<String>('cp'),
        StatementTotals(
          openingPaise: r(row, 'before_amt'),
          chargesPaise: 0,
          volumeMl: 0,
          deliveredCount: 0,
          skippedCount: 0,
          netPaymentsPaise: -r(row, 'in_amt'),
          adjustmentsPaise: 0,
        ),
      );
    }
    for (final row in adj) {
      add(
        row.read<String>('cp'),
        StatementTotals(
          openingPaise: r(row, 'before_amt'),
          chargesPaise: 0,
          volumeMl: 0,
          deliveredCount: 0,
          skippedCount: 0,
          netPaymentsPaise: 0,
          adjustmentsPaise: r(row, 'in_amt'),
        ),
      );
    }
    return out;
  }

  /// Itemised statement for one counterparty, using the pure billing engine.
  Future<(StatementTotals, List<StatementLine>)> statement(
    WorkspaceData wd,
    String cpId,
    BizDate start,
    BizDate endExclusive,
  ) async {
    final cp = wd.byId[cpId]!;
    final itemIds = cp.items.map((i) => i.id).toList();
    final dels =
        await (db.select(db.deliveryEntries)
              ..where(
                (t) =>
                    t.milkItemId.isIn(itemIds) & t.voidedAt.isNull() & t.businessDate.isSmallerThanValue(endExclusive),
              )
              ..orderBy([
                (t) => OrderingTerm(expression: t.businessDate),
                (t) => OrderingTerm(expression: t.shift, mode: OrderingMode.desc),
              ]))
            .get();
    final pays =
        await (db.select(db.payments)..where(
              (t) =>
                  t.counterpartyId.equals(cpId) & t.voidedAt.isNull() & t.businessDate.isSmallerThanValue(endExclusive),
            ))
            .get();
    final payIds = pays.map((p) => p.id).toList();
    final revs =
        await (db.select(db.paymentReversals)..where(
              (t) => t.paymentId.isIn(payIds) & t.voidedAt.isNull() & t.businessDate.isSmallerThanValue(endExclusive),
            ))
            .get();
    final adjs =
        await (db.select(db.adjustments)..where(
              (t) =>
                  t.counterpartyId.equals(cpId) & t.voidedAt.isNull() & t.businessDate.isSmallerThanValue(endExclusive),
            ))
            .get();

    final totals = computeStatement(
      start: start,
      endExclusive: endExclusive,
      deliveries: dels.map(
        (d) => DeliveryFact(d.businessDate, d.amountPaise, d.quantityMl, skipped: d.status == 'skipped'),
      ),
      payments: pays.map((p) => DatedAmount(p.businessDate, p.amountPaise)),
      reversals: revs.map((r) => DatedAmount(r.businessDate, r.amountPaise)),
      adjustments: adjs.map((a) => DatedAmount(a.businessDate, a.signedAmountPaise)),
    );

    bool inP(String d) => d.compareTo(start) >= 0;
    final lines = <StatementLine>[
      for (final d in dels.where((d) => inP(d.businessDate)))
        StatementLine(
          date: d.businessDate,
          kind: d.status == 'skipped' ? 'skipped' : (d.kind == 'extra' ? 'extra' : 'delivery'),
          title: wd.itemById[d.milkItemId]?.item.type ?? '',
          shift: d.shift == 'custom' ? null : shiftFromName(d.shift),
          volumeMl: d.quantityMl,
          ratePaise: d.snapshotRatePaisePerLitre,
          amountPaise: d.amountPaise,
          id: d.id,
        ),
      for (final p in pays.where((p) => inP(p.businessDate)))
        StatementLine(date: p.businessDate, kind: 'payment', title: p.mode, amountPaise: -p.amountPaise, id: p.id),
      for (final r in revs.where((r) => inP(r.businessDate)))
        StatementLine(
          date: r.businessDate,
          kind: 'reversal',
          title: r.reason ?? '',
          amountPaise: r.amountPaise,
          id: r.id,
        ),
      for (final a in adjs.where((a) => inP(a.businessDate)))
        StatementLine(
          date: a.businessDate,
          kind: 'adjustment',
          title: a.reason ?? a.type,
          amountPaise: a.signedAmountPaise,
          id: a.id,
        ),
    ]..sort((a, b) => a.date.compareTo(b.date));
    return (totals, lines);
  }

  Future<List<Payment>> recentPayments(String wsId, {String? cpId, int limit = 100}) async {
    final q =
        db.select(db.payments).join([
            innerJoin(db.counterparties, db.counterparties.id.equalsExp(db.payments.counterpartyId)),
          ])
          ..where(db.counterparties.workspaceId.equals(wsId) & db.payments.voidedAt.isNull())
          ..orderBy([OrderingTerm.desc(db.payments.businessDate), OrderingTerm.desc(db.payments.createdAt)])
          ..limit(limit);
    if (cpId != null) q.where(db.payments.counterpartyId.equals(cpId));
    return (await q.get()).map((r) => r.readTable(db.payments)).toList();
  }

  // -------------------------------------------------------------- data erase
  /// Deletes one workspace's records; the other workspace is untouched (V-T17).
  Future<void> deleteWorkspace(String wsId) => db.transaction(() async {
    const cpSub = 'SELECT id FROM counterparties WHERE workspace_id = ?';
    const itemSub = 'SELECT id FROM milk_items WHERE counterparty_id IN ($cpSub)';
    await db.customStatement(
      'DELETE FROM payment_reversals WHERE payment_id IN (SELECT id FROM payments WHERE counterparty_id IN ($cpSub))',
      [wsId],
    );
    for (final t in ['delivery_entries', 'rates', 'schedule_versions', 'pauses']) {
      await db.customStatement('DELETE FROM $t WHERE milk_item_id IN ($itemSub)', [wsId]);
    }
    await db.customStatement('DELETE FROM milk_items WHERE counterparty_id IN ($cpSub)', [wsId]);
    for (final t in ['payments', 'adjustments']) {
      await db.customStatement('DELETE FROM $t WHERE counterparty_id IN ($cpSub)', [wsId]);
    }
    await db.customStatement('DELETE FROM counterparties WHERE workspace_id = ?', [wsId]);
    await db.customStatement('DELETE FROM routes WHERE workspace_id = ?', [wsId]);
    await db.customStatement('DELETE FROM change_events WHERE workspace_id = ?', [wsId]);
    await db.customStatement('DELETE FROM workspaces WHERE id = ?', [wsId]);
    final other = await db.customSelect('SELECT id FROM workspaces LIMIT 1').getSingleOrNull();
    await (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(
      AppSettingsCompanion(
        activeWorkspaceId: Value(other?.read<String>('id')),
        onboardingComplete: Value(other != null),
      ),
    );
  });

  void _guard(String id) {
    if (isMirrorId(id)) throw ValidationError('linked');
  }

  String? _blank(String? s) => (s == null || s.trim().isEmpty) ? null : s.trim();
}
