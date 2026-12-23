import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:milk_diary/app/app.dart';
import 'package:milk_diary/core/database/database.dart';
import 'package:milk_diary/core/dates.dart';
import 'package:milk_diary/data/models.dart';
import 'package:milk_diary/data/repository.dart';
import 'package:milk_diary/features/payments/payment_sheet.dart';
import 'package:milk_diary/state/providers.dart';

import 'app_flow_test.dart' show settle, closeApp;

/// The payment sheet on a small phone, in every language, with large text:
/// the four payment modes must fit (any overflow fails the test) and the
/// chosen mode must be saved.
void main() {
  for (final (lang, upi, save) in [('en', 'UPI', 'Save payment'), ('mr', null, null), ('hi', null, null)]) {
    for (final large in [false, true]) {
      testWidgets('payment modes fit and save ($lang, large text: $large)', (tester) async {
        driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
        await initializeDateFormatting();
        tester.view.physicalSize = const Size(1080, 2340); // 360 x 780 dp
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);

        final db = AppDatabase(NativeDatabase.memory());
        final repo = LedgerRepository(db);
        late String ws, cpId;
        await tester.runAsync(() async {
          await repo.setLanguage(lang);
          await repo.setLargeText(large);
          ws = (await repo.activateRole(Role.supplier, displayName: 'Shree Dairy')).id;
          cpId = await repo.addCounterparty(
            ws,
            CounterpartyDraft(
              name: 'Suraj Test',
              milkType: 'cow',
              morningMl: 1000,
              eveningMl: 0,
              ratePaise: 6000,
              startDate: toBiz(addDays(today(), -3)),
            ),
          );
        });
        await tester.pumpWidget(
          ProviderScope(overrides: [databaseProvider.overrideWithValue(db)], child: const MilkDiaryApp()),
        );
        await settle(tester);

        late CounterpartyView cp;
        await tester.runAsync(() async => cp = (await repo.loadWorkspace(ws)).byId[cpId]!);
        final ctx = tester.element(find.byType(Scaffold).first);
        showPaymentSheet(ctx, counterparty: cp, suggestedPaise: 18000);
        await settle(tester);

        Finder inSheet(Finder f) => find.descendant(of: find.byType(BottomSheet), matching: f);
        // All four modes are on screen.
        for (final icon in [
          Icons.payments_outlined,
          Icons.qr_code_2,
          Icons.account_balance_outlined,
          Icons.more_horiz,
        ]) {
          expect(inSheet(find.byIcon(icon)), findsOneWidget, reason: '$icon');
        }
        if (upi != null) expect(inSheet(find.text(upi)), findsOneWidget);

        await tester.tap(inSheet(find.byIcon(Icons.qr_code_2)));
        await settle(tester);
        await tester.enterText(inSheet(find.byType(TextField)).first, '150');
        await settle(tester);
        final saveBtn = save != null
            ? inSheet(find.widgetWithText(FilledButton, save))
            : inSheet(find.ancestor(of: find.byIcon(Icons.check), matching: find.byType(FilledButton)));
        await tester.ensureVisible(saveBtn.last);
        await settle(tester);
        await tester.tap(saveBtn.last);
        await settle(tester);

        late List<Payment> pays;
        await tester.runAsync(() async => pays = await repo.recentPayments(ws));
        expect(pays.single.mode, 'upi');
        expect(pays.single.amountPaise, 15000);
        await closeApp(tester, db);
      });
    }
  }
}
