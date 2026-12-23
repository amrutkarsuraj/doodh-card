import 'dart:math';

import 'package:drift/drift.dart' show driftRuntimeOptions, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:milk_diary/core/database/database.dart';
import 'package:milk_diary/core/dates.dart';
import 'package:milk_diary/core/schedule.dart';
import 'package:milk_diary/data/models.dart';
import 'package:milk_diary/data/repository.dart';
import 'package:milk_diary/sync/mirror.dart';

/// Seller and buyer are two separate phones: two databases. Rows travel as
/// the documents Firestore would store (JSON maps).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase sellerDb, buyerDb;
  late LedgerRepository seller, buyer;
  late String sellerWs, buyerWs, cpId, itemId;
  const linkId = 'LINK123';
  final start = toBiz(addDays(today(), -10));
  final yesterday = toBiz(addDays(today(), -1));
  final end = toBiz(addDays(today(), 1));

  setUp(() async {
    sellerDb = AppDatabase(NativeDatabase.memory());
    buyerDb = AppDatabase(NativeDatabase.memory());
    seller = LedgerRepository(sellerDb);
    buyer = LedgerRepository(buyerDb);
    sellerWs = (await seller.activateRole(Role.supplier, displayName: 'Shree Dairy')).id;
    buyerWs = (await buyer.activateRole(Role.customer)).id;
    cpId = await seller.addCounterparty(
      sellerWs,
      CounterpartyDraft(
        name: 'Suraj (private name)',
        phone: '9999999999',
        address: 'Flat 4',
        milkType: 'cow',
        morningMl: 1000,
        eveningMl: 500,
        ratePaise: 6000,
        startDate: start,
        openingBalancePaise: 12000,
      ),
    );
    itemId = (await seller.loadWorkspace(sellerWs)).byId[cpId]!.items.first.id;
    await (sellerDb.update(
      sellerDb.counterparties,
    )..where((t) => t.id.equals(cpId))).write(const CounterpartiesCompanion(linkId: Value(linkId)));
    await ensureMirrorCounterparty(buyerDb, wsId: buyerWs, linkId: linkId, sellerName: 'Shree Dairy', startDate: start);
  });
  tearDown(() async {
    await sellerDb.close();
    await buyerDb.close();
  });

  /// Upload → download, as JSON round trip.
  Future<void> sync() async {
    final rows = await collectLinkRows(sellerDb, cpId);
    final docs = rows.map((r) => LinkRow.fromDoc(Map<String, dynamic>.from(r.toDoc()))!).toList();
    await applyMirror(buyerDb, linkId: linkId, rows: docs);
  }

  Future<int> closing(LedgerRepository repo, String ws, String id) async {
    final wd = await repo.loadWorkspace(ws);
    final (totals, _) = await repo.statement(wd, id, start, end);
    return totals.closingPaise;
  }

  test('buyer sees the same bill as the seller', () async {
    await seller.recordSlot(
      wsId: sellerWs,
      itemId: itemId,
      date: yesterday,
      shift: Shift.morning,
      ml: 1000,
      ratePaise: 6000,
    );
    await seller.recordSlot(
      wsId: sellerWs,
      itemId: itemId,
      date: yesterday,
      shift: Shift.evening,
      ml: 0,
      ratePaise: 6000,
    );
    await seller.addExtra(wsId: sellerWs, itemId: itemId, date: yesterday, ml: 250, ratePaise: 6000);
    await seller.addPayment(wsId: sellerWs, cpId: cpId, date: yesterday, paise: 5000, mode: 'upi');
    await seller.setRate(sellerWs, itemId, yesterday, 6400);
    await sync();

    final sellerClosing = await closing(seller, sellerWs, cpId);
    final buyerClosing = await closing(buyer, buyerWs, mirrorCpId(linkId));
    expect(buyerClosing, sellerClosing);
    expect(sellerClosing, 12000 + 6000 + 1500 - 5000);

    final mirror = (await buyer.loadWorkspace(buyerWs)).byId[mirrorCpId(linkId)]!;
    expect(mirror.isMirror, isTrue);
    expect(mirror.items.single.plan.rateOn(todayBiz()), 6400);
  });

  test("seller's private details about the customer are not uploaded", () async {
    final rows = await collectLinkRows(sellerDb, cpId);
    final text = rows.map((r) => r.toDoc().toString()).join();
    expect(text.contains('private name'), isFalse);
    expect(text.contains('9999999999'), isFalse);
    expect(text.contains('Flat 4'), isFalse);
    final mirror = await (buyerDb.select(buyerDb.counterparties)).getSingle();
    expect(mirror.name, 'Shree Dairy');
  });

  test('corrections and removals reach the buyer', () async {
    await seller.recordSlot(
      wsId: sellerWs,
      itemId: itemId,
      date: yesterday,
      shift: Shift.morning,
      ml: 1000,
      ratePaise: 6000,
    );
    await seller.addPayment(wsId: sellerWs, cpId: cpId, date: yesterday, paise: 5000, mode: 'cash');
    await sync();
    // Seller corrects the delivery and voids the payment.
    await seller.recordSlot(
      wsId: sellerWs,
      itemId: itemId,
      date: yesterday,
      shift: Shift.morning,
      ml: 500,
      ratePaise: 6000,
    );
    final pay = (await seller.recentPayments(sellerWs)).single;
    await seller.voidPayment(sellerWs, pay.id);
    await sync();
    expect(await closing(buyer, buyerWs, mirrorCpId(linkId)), await closing(seller, sellerWs, cpId));
    expect(await closing(buyer, buyerWs, mirrorCpId(linkId)), 12000 + 3000);
  });

  test("buyer cannot change the seller's records", () async {
    await sync();
    final wd = await buyer.loadWorkspace(buyerWs);
    final mirror = wd.byId[mirrorCpId(linkId)]!;
    final mItem = mirror.items.first.id;
    Matcher linked() => throwsA(isA<ValidationError>().having((e) => e.code, 'code', 'linked'));
    expect(
      () => buyer.recordSlot(
        wsId: buyerWs,
        itemId: mItem,
        date: yesterday,
        shift: Shift.morning,
        ml: 1000,
        ratePaise: 6000,
      ),
      linked(),
    );
    expect(() => buyer.addPayment(wsId: buyerWs, cpId: mirror.id, date: yesterday, paise: 100, mode: 'cash'), linked());
    expect(() => buyer.setRate(buyerWs, mItem, yesterday, 1), linked());
    expect(() => buyer.addAdjustment(buyerWs, mirror.id, yesterday, 100, 'x'), linked());
    final slots = await buyer.slotsForDay(wd, fromBiz(yesterday));
    expect(await buyer.bulkConfirm(buyerWs, slots), 0);
  });

  test('upload diff sends only changed rows and deletions', () async {
    final first = await collectLinkRows(sellerDb, cpId);
    final d1 = diffLinkRows(first, const {});
    expect(d1.write.length, first.length);
    final hashes = {for (final r in first) r.docId: r.hash};
    expect(diffLinkRows(first, hashes).write, isEmpty);

    await seller.recordSlot(
      wsId: sellerWs,
      itemId: itemId,
      date: yesterday,
      shift: Shift.morning,
      ml: 1000,
      ratePaise: 6000,
    );
    final second = await collectLinkRows(sellerDb, cpId);
    final d2 = diffLinkRows(second, hashes);
    expect(d2.write.length, 1);
    expect(d2.write.single.table, 'de');

    final pauseHashes = {...hashes, 'pa_gone': 'x'};
    expect(diffLinkRows(first, pauseHashes).delete, ['pa_gone']);
  });

  test('a broken row is skipped, the rest still copies', () async {
    await seller.recordSlot(
      wsId: sellerWs,
      itemId: itemId,
      date: yesterday,
      shift: Shift.morning,
      ml: 1000,
      ratePaise: 6000,
    );
    final rows = await collectLinkRows(sellerDb, cpId);
    final bad = [
      ...rows,
      const LinkRow('de', {'id': 'junk', 'milkItemId': 'nope'}),
      const LinkRow('py', {'id': 'x'}),
    ];
    await applyMirror(buyerDb, linkId: linkId, rows: bad);
    expect(await closing(buyer, buyerWs, mirrorCpId(linkId)), await closing(seller, sellerWs, cpId));
  });

  test('invite codes: 8 characters, typo-tolerant input', () {
    final r = Random(1);
    for (var i = 0; i < 200; i++) {
      final c = InviteCode.generate(r);
      expect(c.length, 8);
      expect(InviteCode.normalize(InviteCode.display(c).toLowerCase()), c);
    }
    expect(InviteCode.normalize('abcd-efgO'), 'ABCDEFG0');
    expect(InviteCode.normalize('ABCD-EFG'), isNull);
    expect(InviteCode.normalize('ABCD-EFGU'), isNull);
  });
}
