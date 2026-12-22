import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:milk_diary/core/database/database.dart';
import 'package:milk_diary/core/dates.dart';
import 'package:milk_diary/core/schedule.dart';
import 'package:milk_diary/data/models.dart';
import 'package:milk_diary/data/repository.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late LedgerRepository repo;
  late String ws;
  final start = toBiz(addDays(today(), -10));
  final yesterday = toBiz(addDays(today(), -1));

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = LedgerRepository(db);
    ws = (await repo.activateRole(Role.customer)).id;
  });
  tearDown(() => db.close());

  Future<WorkspaceData> addOne({int ml = 1000, int rate = 6000}) async {
    await repo.addCounterparty(
      ws,
      CounterpartyDraft(
        name: 'Ramesh',
        milkType: 'cow',
        morningMl: ml,
        eveningMl: 0,
        ratePaise: rate,
        startDate: start,
      ),
    );
    return repo.loadWorkspace(ws);
  }

  test('T04: confirming the same slot twice stores one record', () async {
    final wd = await addOne();
    final item = wd.counterparties.first.items.first;
    for (var i = 0; i < 2; i++) {
      await repo.recordSlot(
        wsId: ws,
        itemId: item.id,
        date: yesterday,
        shift: Shift.morning,
        ml: 1000,
        ratePaise: 6000,
      );
    }
    final rows = await repo.entriesBetween(ws, yesterday, todayBiz());
    expect(rows.length, 1);
    expect(rows.first.amountPaise, 6000);
  });

  test('T07/T08: skip is zero charge, pending is unbilled', () async {
    final wd = await addOne();
    final item = wd.counterparties.first.items.first;
    await repo.recordSlot(wsId: ws, itemId: item.id, date: yesterday, shift: Shift.morning, ml: 0, ratePaise: 6000);
    final totals = await repo.totalsByCounterparty(ws, start, toBiz(addDays(today(), 1)));
    expect(totals.values.first.chargesPaise, 0);
    expect(totals.values.first.skippedCount, 1);
    final pending = await repo.pendingCounts(wd, start, toBiz(addDays(today(), 1)));
    expect(pending.values.first, 10); // 11 days incl. today, minus 1 skipped
  });

  test('T15: bulk confirm never overwrites existing records', () async {
    final wd = await addOne();
    final item = wd.counterparties.first.items.first;
    await repo.recordSlot(wsId: ws, itemId: item.id, date: yesterday, shift: Shift.morning, ml: 500, ratePaise: 6000);
    final slots = <SlotView>[];
    for (var d = fromBiz(start); !d.isAfter(today()); d = addDays(d, 1)) {
      slots.addAll((await repo.slotsForDay(wd, d)).where((s) => s.state == SlotState.pending));
    }
    final n = await repo.bulkConfirm(ws, slots);
    expect(n, 10);
    final row = (await repo.entriesBetween(ws, yesterday, todayBiz())).single;
    expect(row.quantityMl, 500);
  });

  test('T10: backdated rate keeps recorded snapshot', () async {
    final wd = await addOne();
    final item = wd.counterparties.first.items.first;
    await repo.recordSlot(wsId: ws, itemId: item.id, date: yesterday, shift: Shift.morning, ml: 1000, ratePaise: 6000);
    await repo.setRate(ws, item.id, start, 7000);
    final row = (await repo.entriesBetween(ws, yesterday, todayBiz())).single;
    expect(row.amountPaise, 6000);
  });

  test('T14: future delivery is rejected', () async {
    final wd = await addOne();
    final item = wd.counterparties.first.items.first;
    expect(
      () => repo.recordSlot(
        wsId: ws,
        itemId: item.id,
        date: toBiz(addDays(today(), 1)),
        shift: Shift.morning,
        ml: 1000,
        ratePaise: 6000,
      ),
      throwsA(isA<ValidationError>()),
    );
  });

  test('statement: opening balance + payment', () async {
    await repo.addCounterparty(
      ws,
      CounterpartyDraft(
        name: 'A',
        milkType: 'cow',
        morningMl: 1000,
        eveningMl: 0,
        ratePaise: 6000,
        startDate: start,
        openingBalancePaise: 10000,
      ),
    );
    final wd = await repo.loadWorkspace(ws);
    final cp = wd.counterparties.first;
    await repo.recordSlot(
      wsId: ws,
      itemId: cp.items.first.id,
      date: yesterday,
      shift: Shift.morning,
      ml: 1000,
      ratePaise: 6000,
    );
    await repo.addPayment(wsId: ws, cpId: cp.id, date: yesterday, paise: 5000, mode: 'cash');
    final (t, lines) = await repo.statement(wd, cp.id, start, toBiz(addDays(today(), 1)));
    expect(t.openingPaise, 10000);
    expect(t.closingPaise, 11000);
    expect(lines.length, 2);
    final sql = await repo.totalsByCounterparty(ws, start, toBiz(addDays(today(), 1)));
    expect(sql[cp.id]!.closingPaise, 11000);
  });

  test('V-T17: deleting customer workspace leaves supplier workspace', () async {
    await addOne();
    final sup = await repo.activateRole(Role.supplier, displayName: 'Dairy');
    await repo.addCounterparty(
      sup.id,
      CounterpartyDraft(
        name: 'Suresh',
        milkType: 'buffalo',
        morningMl: 1500,
        eveningMl: 0,
        ratePaise: 6400,
        startDate: start,
      ),
    );
    await repo.deleteWorkspace(ws);
    expect(await repo.workspaceForRole(Role.customer), isNull);
    final supData = await repo.loadWorkspace(sup.id);
    expect(supData.counterparties.single.name, 'Suresh');
  });
}
