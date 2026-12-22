import 'package:flutter_test/flutter_test.dart';
import 'package:milk_diary/core/billing.dart';
import 'package:milk_diary/core/money.dart';
import 'package:milk_diary/core/schedule.dart';

void main() {
  group('line amounts (PRD §6)', () {
    test('T19: 333 ml at ₹60.50/L = ₹20.15', () {
      expect(lineAmountPaise(333, 6050), 2015);
    });
    test('worked example rows', () {
      expect(lineAmountPaise(1000, 6000), 6000);
      expect(lineAmountPaise(500, 6000), 3000);
      expect(lineAmountPaise(1250, 6400), 8000);
      expect(lineAmountPaise(250, 6400), 1600);
      expect(lineAmountPaise(0, 6400), 0);
    });
  });

  group('statements', () {
    test('T17: ₹100 opening + ₹186 charges − ₹150 paid = ₹136 due', () {
      final s = computeStatement(
        start: '2026-12-01',
        endExclusive: '2027-01-01',
        deliveries: const [
          DeliveryFact('2026-12-01', 6000, 1000),
          DeliveryFact('2026-12-01', 3000, 500),
          DeliveryFact('2026-12-02', 0, 0, skipped: true),
          DeliveryFact('2026-12-03', 8000, 1250),
          DeliveryFact('2026-12-03', 1600, 250),
        ],
        payments: const [DatedAmount('2026-12-10', 15000)],
        adjustments: const [DatedAmount('2026-11-30', 10000)],
      );
      expect(s.openingPaise, 10000);
      expect(s.chargesPaise, 18600);
      expect(s.volumeMl, 3000);
      expect(s.skippedCount, 1);
      expect(s.closingPaise, 13600);
      expect(s.status, BalanceStatus.due);
    });

    test('T18: ₹300 charges, ₹400 paid = ₹100 credit', () {
      final s = computeStatement(
        start: '2026-12-01',
        endExclusive: '2027-01-01',
        deliveries: const [DeliveryFact('2026-12-05', 30000, 5000)],
        payments: const [DatedAmount('2026-12-06', 40000)],
      );
      expect(s.creditPaise, 10000);
      expect(s.status, BalanceStatus.credit);
    });

    test('January opening derived from ledger, not double counted', () {
      final deliveries = const [DeliveryFact('2026-12-03', 18600, 3000), DeliveryFact('2027-01-04', 100000, 16000)];
      final payments = const [DatedAmount('2026-12-10', 15000), DatedAmount('2027-01-20', 90000)];
      final adj = const [DatedAmount('2026-11-30', 10000)];
      final jan = computeStatement(
        start: '2027-01-01',
        endExclusive: '2027-02-01',
        deliveries: deliveries,
        payments: payments,
        adjustments: adj,
      );
      expect(jan.openingPaise, 13600);
      expect(jan.closingPaise, 23600);
    });

    test('V-T10: opening ₹500 inside period is an adjustment', () {
      final s = computeStatement(
        start: '2026-12-01',
        endExclusive: '2027-01-01',
        deliveries: const [DeliveryFact('2026-12-02', 18000, 3000)],
        payments: const [DatedAmount('2026-12-03', 20000)],
        adjustments: const [DatedAmount('2026-12-01', 50000)],
      );
      expect(s.openingPaise, 0);
      expect(s.closingPaise, 48000);
    });

    test('V-T11: refund reduces net collections and raises balance', () {
      final s = computeStatement(
        start: '2026-12-01',
        endExclusive: '2027-01-01',
        deliveries: const [],
        payments: const [DatedAmount('2026-11-20', 50000)],
        reversals: const [DatedAmount('2026-12-05', 10000)],
      );
      expect(s.netPaymentsPaise, -10000);
      expect(s.closingPaise, -40000);
    });

    test('V-T09: portfolio dues and credits are not netted away', () {
      StatementTotals c(int closing) => StatementTotals(
        openingPaise: closing,
        chargesPaise: 0,
        volumeMl: 0,
        deliveredCount: 0,
        skippedCount: 0,
        netPaymentsPaise: 0,
        adjustmentsPaise: 0,
      );
      final p = PortfolioTotals.of([c(90000), c(0), c(100000), c(-30000)]);
      expect(p.totalDuePaise, 190000);
      expect(p.totalCreditPaise, 30000);
      expect(p.netPaise, 160000);
    });
  });

  group('input parsing', () {
    test('litres and rupees', () {
      expect(parseLitresToMl('1.25'), 1250);
      expect(parseLitresToMl('०.५'), 500);
      expect(parseLitresToMl('1.2345'), isNull);
      expect(parseLitresToMl('-1'), isNull);
      expect(parseLitresToMl('101'), isNull);
      expect(parseRupeesToPaise('62.50'), 6250);
      expect(parseRupeesToPaise('1,000'), 100000);
      expect(parseRupeesToPaise('abc'), isNull);
    });
    test('formatting', () {
      expect(formatRupees(13600), '₹136');
      expect(formatRupees(2015), '₹20.15');
      expect(formatRupees(190000 * 100), '₹1,90,000');
      expect(formatLitres(1250), '1.25 L');
      expect(formatLitres(500), '0.5 L');
    });
  });

  group('schedule (T09, T12)', () {
    final plan = ItemPlan(
      itemId: 'i',
      startDate: '2026-12-01',
      rates: const [RateVersion('2026-12-01', 6000), RateVersion('2026-12-03', 6400)],
      schedules: const [
        ScheduleVersion(shift: Shift.morning, effectiveFrom: '2026-12-01', expectedMl: 1000),
        ScheduleVersion(shift: Shift.evening, effectiveFrom: '2026-12-01', expectedMl: 500, weekdayMask: 1), // Mondays
      ],
      pauses: const [PauseRange('2026-12-10', '2026-12-12')],
    );
    test('rate history', () {
      expect(plan.rateOn('2026-11-30'), isNull);
      expect(plan.rateOn('2026-12-02'), 6000);
      expect(plan.rateOn('2026-12-03'), 6400);
    });
    test('expected slots honour start, weekdays and pauses', () {
      expect(plan.expectedMl(Shift.morning, DateTime(2026, 11, 30)), isNull);
      expect(plan.expectedMl(Shift.morning, DateTime(2026, 12, 2)), 1000);
      expect(plan.expectedMl(Shift.evening, DateTime(2026, 12, 7)), 500); // Monday
      expect(plan.expectedMl(Shift.evening, DateTime(2026, 12, 8)), isNull);
      expect(plan.expectedMl(Shift.morning, DateTime(2026, 12, 11)), isNull);
    });
  });
}
