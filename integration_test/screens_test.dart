// Drives the app with seeded demo data and pauses on each key screen so
// screenshots can be captured from the simulator (`SHOT <name>` markers).
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:milk_diary/app/app.dart';
import 'package:milk_diary/core/database/database.dart';
import 'package:milk_diary/core/dates.dart';
import 'package:milk_diary/core/schedule.dart';
import 'package:milk_diary/data/models.dart';
import 'package:milk_diary/data/repository.dart';
import 'package:milk_diary/data/backup.dart';
import 'package:milk_diary/features/settings/backup_screen.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:milk_diary/state/providers.dart';

Future<void> shot(WidgetTester tester, String name) async {
  await tester.pumpAndSettle();
  // ignore: avoid_print
  print('SHOT $name');
  await Future<void>.delayed(const Duration(seconds: 4));
}

Future<void> seedCustomer(LedgerRepository repo) async {
  final ws = (await repo.activateRole(Role.customer)).id;
  final start = toBiz(monthStart(today()));
  await repo.addCounterparty(ws, CounterpartyDraft(
      name: 'गणेश दूधवाला', milkType: 'cow', morningMl: 1000, eveningMl: 500, ratePaise: 6000, startDate: start,
      openingBalancePaise: 12000));
  await repo.addCounterparty(ws, CounterpartyDraft(
      name: 'शिवम डेअरी', milkType: 'buffalo', morningMl: 500, eveningMl: 0, ratePaise: 7200, startDate: start));
  final wd = await repo.loadWorkspace(ws);
  final t = today();
  for (var d = monthStart(t); d.isBefore(addDays(t, -1)); d = addDays(d, 1)) {
    for (final cp in wd.counterparties) {
      for (final s in (await repo.slotsForDay(wd, d))) {
        if (s.cp.id != cp.id || s.shift == null) continue;
        final skip = d.day % 9 == 0 && s.shift == Shift.evening;
        final ml = d.day % 7 == 0 ? s.expectedMl! + 500 : s.expectedMl!;
        await repo.recordSlot(wsId: ws, itemId: s.item.id, date: toBiz(d), shift: s.shift!, ml: skip ? 0 : ml, ratePaise: s.ratePaise);
      }
    }
  }
  final g = wd.counterparties.firstWhere((c) => c.name.startsWith('गणेश'));
  await repo.addPayment(wsId: ws, cpId: g.id, date: toBiz(addDays(monthStart(t), 9)), paise: 100000, mode: 'upi');
}

Future<void> seedSupplier(LedgerRepository repo) async {
  final ws = (await repo.activateRole(Role.supplier, displayName: 'श्री गणेश डेअरी')).id;
  await repo.addRoute(ws, 'स्टेशन रोड');
  await repo.addRoute(ws, 'शिवाजी नगर');
  var wd = await repo.loadWorkspace(ws);
  final r1 = wd.routes[0].id, r2 = wd.routes[1].id;
  final start = toBiz(monthStart(today()));
  final people = [
    ('रमेश पाटील', 'घर 12, स्टेशन रोड', r1, 1000, 500, 6000, 0),
    ('सुरेश शिंदे', 'साई निवास', r1, 1500, 0, 6400, 30000),
    ('अनिल जाधव', 'गल्ली 3', r1, 1000, 1000, 6000, 0),
    ('मीना कुलकर्णी', 'फ्लॅट 4B', r2, 500, 500, 6000, -20000),
    ('प्रकाश देशमुख', 'मंदिराजवळ', r2, 2000, 0, 6200, 0),
    ('सविता पवार', '', r2, 1000, 0, 6000, 0),
  ];
  for (final (n, a, r, m, e, rate, open) in people) {
    await repo.addCounterparty(ws, CounterpartyDraft(
        name: n, address: a, routeId: r, milkType: 'cow', morningMl: m, eveningMl: e, ratePaise: rate,
        startDate: start, openingBalancePaise: open));
  }
  wd = await repo.loadWorkspace(ws);
  final t = today();
  for (var d = monthStart(t); !d.isAfter(t); d = addDays(d, 1)) {
    final slots = await repo.slotsForDay(wd, d);
    final isToday = d == t;
    final todo = slots.where((s) => s.shift != null && s.expectedMl != null).toList();
    for (var i = 0; i < todo.length; i++) {
      if (isToday && (todo[i].shift == Shift.evening || i > 3)) continue;
      final s = todo[i];
      await repo.recordSlot(wsId: ws, itemId: s.item.id, date: toBiz(d), shift: s.shift!,
          ml: (d.day + i) % 11 == 0 ? 0 : s.expectedMl!, ratePaise: s.ratePaise);
    }
  }
  for (final (i, c) in wd.counterparties.indexed) {
    if (i.isEven) {
      await repo.addPayment(wsId: ws, cpId: c.id, date: toBiz(addDays(monthStart(t), 5 + i)), paise: 50000 + i * 10000, mode: i == 2 ? 'upi' : 'cash');
    }
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('screens', (tester) async {
    await initializeDateFormatting();
    for (final l in ['mr', 'hi']) {
      DateFormat.useNativeDigitsByDefaultFor(l, false);
    }
    final db = AppDatabase(NativeDatabase.memory());
    final repo = LedgerRepository(db);
    await seedSupplier(repo);
    await seedCustomer(repo); // customer workspace ends up active
    await repo.setLanguage('mr');

    await tester.pumpWidget(ProviderScope(overrides: [databaseProvider.overrideWithValue(db)], child: const MilkDiaryApp()));
    await shot(tester, '01_customer_today');

    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await shot(tester, '02_customer_calendar');

    await tester.tap(find.byIcon(Icons.receipt_long_outlined));
    await shot(tester, '03_customer_bills');

    await tester.tap(find.text('गणेश दूधवाला').first);
    await shot(tester, '04_statement');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.today_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('बदला').first);
    await shot(tester, '05_delivery_sheet');
    await tester.tapAt(const Offset(200, 80));
    await tester.pumpAndSettle();

    // Switch to supplier mode.
    await repo.activateRole(Role.supplier);
    await tester.pumpAndSettle();
    await shot(tester, '06_supplier_today');

    await tester.tap(find.byIcon(Icons.account_balance_wallet_outlined));
    await shot(tester, '07_collections');

    await tester.tap(find.byIcon(Icons.groups_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('सुरेश शिंदे').first);
    await shot(tester, '08_customer_detail');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.person_add_alt_1));
    await shot(tester, '09_add_customer');
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();

    await repo.setLanguage('en');
    await tester.tap(find.byIcon(Icons.checklist_outlined));
    await shot(tester, '10_supplier_today_en');

    // Backup & restore on the real device file system.
    await tester.tap(find.byIcon(Icons.more_horiz));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Backup & restore'), 200);
    await tester.tap(find.text('Backup & restore'));
    await shot(tester, '11_backup_screen');

    final service = BackupService(db);
    final export = await service.export();
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/${export.fileName}');
    await file.writeAsString(export.json, flush: true);
    final preview = await BackupService.inspect(await file.readAsBytes(), currentSchema: db.schemaVersion);
    expect(preview.workspaces.length, 2);
    final before = await repo.totalsByCounterparty(
        (await repo.workspaceForRole(Role.supplier))!.id, toBiz(monthStart(today())), toBiz(addDays(today(), 1)));

    final ctx = tester.element(find.byType(BackupScreen));
    showModalBottomSheet(context: ctx, isScrollControlled: true, builder: (_) => RestorePreviewSheet(preview: preview));
    await shot(tester, '12_restore_preview');
    await tester.tap(find.text('Replace and restore'));
    await tester.pumpAndSettle();

    await service.restore(preview);
    final after = await repo.totalsByCounterparty(
        (await repo.workspaceForRole(Role.supplier))!.id, toBiz(monthStart(today())), toBiz(addDays(today(), 1)));
    expect({for (final e in after.entries) e.key: e.value.closingPaise},
        {for (final e in before.entries) e.key: e.value.closingPaise});
    await service.markBackedUp();
    await tester.pumpAndSettle();
    await shot(tester, '13_backup_done');
    await file.delete();
  });
}
