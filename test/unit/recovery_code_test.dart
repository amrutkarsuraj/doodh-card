import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:milk_diary/features/settings/cloud_sync_screen.dart';
import 'package:milk_diary/l10n/app_localizations.dart';
import 'package:milk_diary/sync/recovery_code.dart';

void main() {
  group('RecoveryCode', () {
    test('generates 20 alphabet characters that parse back', () {
      final r = Random(1);
      for (var i = 0; i < 500; i++) {
        final c = RecoveryCode.generate(r);
        expect(c.value.length, 20);
        expect(c.value.split('').every(RecoveryCode.alphabet.contains), isTrue);
        expect(RecoveryCode.tryParse(c.value), c);
        expect(RecoveryCode.tryParse(c.display), c);
      }
    });

    test('display groups in fives', () {
      final c = RecoveryCode.generate(Random(2));
      expect(c.display, matches(RegExp(r'^[0-9A-Z]{5}-[0-9A-Z]{5}-[0-9A-Z]{5}-[0-9A-Z]{5}$')));
    });

    test('accepts lower case, spaces, dashes and look-alike letters', () {
      final c = RecoveryCode.generate(Random(3));
      final messy = c.display.toLowerCase().replaceAll('-', ' - ');
      expect(RecoveryCode.tryParse(messy), c);
      // O is read as 0 and I/L as 1.
      final withLookAlikes = c.value.replaceAll('0', 'O').replaceAll('1', 'l');
      expect(RecoveryCode.tryParse(withLookAlikes), c);
    });

    test('rejects wrong length and foreign characters', () {
      final c = RecoveryCode.generate(Random(4));
      expect(RecoveryCode.tryParse(''), isNull);
      expect(RecoveryCode.tryParse(c.value.substring(0, 19)), isNull);
      expect(RecoveryCode.tryParse('${c.value}A'), isNull);
      expect(RecoveryCode.tryParse('${c.value.substring(0, 19)}U'), isNull); // U is not in the alphabet
      expect(RecoveryCode.tryParse('${c.value.substring(0, 19)}*'), isNull);
    });

    test('check character catches single typos', () {
      final r = Random(5);
      var caught = 0, total = 0;
      for (var n = 0; n < 200; n++) {
        final c = RecoveryCode.generate(r).value;
        for (var i = 0; i < 20; i++) {
          for (final ch in RecoveryCode.alphabet.split('')) {
            if (ch == c[i]) continue;
            total++;
            if (RecoveryCode.tryParse(c.replaceRange(i, i + 1, ch)) == null) caught++;
          }
        }
      }
      // Only a 0<->Z swap in the body can slip through (mod 31).
      expect(caught / total, greaterThan(0.99));
    });

    test('check character catches swapped neighbours', () {
      final r = Random(6);
      for (var n = 0; n < 300; n++) {
        final c = RecoveryCode.generate(r).value;
        for (var i = 0; i < 18; i++) {
          final a = c[i], b = c[i + 1];
          if (a == b || {a, b}.containsAll(['0', 'Z'])) continue;
          final swapped = c.replaceRange(i, i + 2, '$b$a');
          expect(RecoveryCode.tryParse(swapped), isNull, reason: '$c pos $i');
        }
      }
    });

    test('login identity uses only the public part', () {
      final c = RecoveryCode.generate(Random(7));
      expect(c.accountId, c.value.substring(0, 8));
      expect(c.loginEmail, '${c.accountId.toLowerCase()}@users.dudhcard.app');
      expect(c.loginEmail.contains(c.value.substring(8)), isFalse);
      expect(c.password, c.value);
      expect(c.toString().contains(c.value.substring(8)), isFalse, reason: 'never log the secret');
    });

    test('typedLength ignores dashes and spaces', () {
      expect(RecoveryCode.typedLength('ABCDE-FGH J'), 9);
    });
  });

  testWidgets('recovery code sheet: Done stays off until the code is saved', (tester) async {
    final code = RecoveryCode.generate(Random(8));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: RecoveryCodeSheet(code: code, mustConfirm: true)),
      ),
    );
    await tester.pump();
    expect(find.text(code.display), findsOneWidget);
    FilledButton done() => tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Done'));
    expect(done().onPressed, isNull);
    await tester.tap(find.byKey(const Key('savedCodeCheck')));
    await tester.pump();
    expect(done().onPressed, isNotNull);
  });
}
