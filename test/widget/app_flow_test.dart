import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:milk_diary/app/app.dart';
import 'package:milk_diary/core/database/database.dart';
import 'package:milk_diary/state/providers.dart';

Future<AppDatabase> pumpApp(WidgetTester tester) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  await initializeDateFormatting();
  tester.view.physicalSize = const Size(1080, 2340); // 360 x 780 dp phone
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final db = AppDatabase(NativeDatabase.memory());
  await tester.pumpWidget(
    ProviderScope(overrides: [databaseProvider.overrideWithValue(db)], child: const MilkDiaryApp()),
  );
  await settle(tester);
  return db;
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> closeApp(WidgetTester tester, AppDatabase _) async {
  // The in-memory DB is discarded with the test isolate; closing it inside
  // the fake-async zone would never complete.
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  for (final (lang, langLabel, buyLabel, addLabel) in [
    ('en', 'English', 'I buy milk', 'Add milkman'),
    ('mr', 'मराठी', 'मी दूध घेतो', 'दूधवाला जोडा'),
    ('hi', 'हिंदी', 'मैं दूध लेता हूँ', 'दूधवाला जोड़ें'),
  ]) {
    testWidgets('customer: onboarding → add milkman → confirm → bills ($lang)', (tester) async {
      final db = await pumpApp(tester);
      await tester.tap(find.text(langLabel));
      await settle(tester);
      await tester.tap(find.text(buyLabel));
      await settle(tester);

      // Empty state CTA
      await tester.tap(find.widgetWithText(FilledButton, addLabel));
      await settle(tester);
      await tester.enterText(find.byType(TextField).first, 'Ramesh');
      await tester.tap(find.byIcon(Icons.check).last);
      await settle(tester);

      // Today shows the expected morning slot; confirm in one tap.
      final confirm = find.byIcon(Icons.check);
      expect(confirm, findsWidgets);
      await tester.tap(confirm.first);
      await settle(tester);
      expect(find.byIcon(Icons.check_circle), findsWidgets);

      // Visit every tab to make sure nothing overflows.
      await tester.tap(find.byIcon(Icons.calendar_month_outlined));
      await settle(tester);
      await tester.tap(find.byIcon(Icons.receipt_long_outlined));
      await settle(tester);
      expect(find.textContaining('₹60'), findsWidgets);
      await tester.tap(find.byIcon(Icons.settings_outlined));
      await settle(tester);
      await closeApp(tester, db);
    });
  }

  testWidgets('supplier: add customer → checklist → collect', (tester) async {
    final db = await pumpApp(tester);
    await tester.tap(find.text('English'));
    await settle(tester);
    await tester.tap(find.text('I sell milk'));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'Shree Dairy');
    await tester.tap(find.text('Continue'));
    await settle(tester);
    expect(find.text('Shree Dairy'), findsOneWidget);

    for (final name in ['Ramesh Patil', 'Suresh Shinde']) {
      await tester.tap(find.text('Customers'));
      await settle(tester);
      await tester.tap(find.byIcon(Icons.person_add_alt_1));
      await settle(tester);
      await tester.enterText(find.byType(TextField).first, name);
      await tester.tap(find.text('Save'));
      await settle(tester);
      await tester.pump(const Duration(seconds: 3)); // let the "added" snackbar go
    }

    await tester.tap(find.byIcon(Icons.checklist_outlined));
    await settle(tester);
    // After 2 pm Today opens on the evening shift; these customers get morning milk.
    await tester.tap(find.text('Morning'));
    await settle(tester);
    expect(find.text('0'), findsWidgets); // 0 / 2 stops
    await tester.tap(find.text('Mark remaining 2 delivered'));
    await settle(tester);
    await tester.tap(find.text('Yes, confirm'));
    await settle(tester);
    expect(find.text('All done'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.account_balance_wallet_outlined));
    await settle(tester);
    expect(find.text('₹120'), findsWidgets); // 2 × 1 L × ₹60
    await tester.tap(find.byIcon(Icons.more_horiz));
    await settle(tester);
    await tester.tap(find.text('Reports'));
    await settle(tester);
    expect(find.text('2 L'), findsOneWidget);
    await closeApp(tester, db);
  });
}
