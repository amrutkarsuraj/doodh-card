import 'dates.dart';

/// A dated signed ledger amount (charge, payment, reversal or adjustment).
class DatedAmount {
  final BizDate date;
  final int paise;
  const DatedAmount(this.date, this.paise);
}

class DeliveryFact extends DatedAmount {
  final int volumeMl;
  final bool skipped;
  const DeliveryFact(super.date, super.paise, this.volumeMl, {this.skipped = false});
}

enum BalanceStatus { due, settled, credit }

class StatementTotals {
  final int openingPaise;
  final int chargesPaise;
  final int volumeMl;
  final int deliveredCount;
  final int skippedCount;
  final int netPaymentsPaise;
  final int adjustmentsPaise;

  const StatementTotals({
    required this.openingPaise,
    required this.chargesPaise,
    required this.volumeMl,
    required this.deliveredCount,
    required this.skippedCount,
    required this.netPaymentsPaise,
    required this.adjustmentsPaise,
  });

  static const zero = StatementTotals(
    openingPaise: 0,
    chargesPaise: 0,
    volumeMl: 0,
    deliveredCount: 0,
    skippedCount: 0,
    netPaymentsPaise: 0,
    adjustmentsPaise: 0,
  );

  /// closing = opening + charges − net payments + signed adjustments (PRD §6).
  int get closingPaise => openingPaise + chargesPaise - netPaymentsPaise + adjustmentsPaise;
  int get amountDuePaise => closingPaise > 0 ? closingPaise : 0;
  int get creditPaise => closingPaise < 0 ? -closingPaise : 0;

  BalanceStatus get status => closingPaise > 0
      ? BalanceStatus.due
      : closingPaise < 0
      ? BalanceStatus.credit
      : BalanceStatus.settled;

  StatementTotals operator +(StatementTotals o) => StatementTotals(
    openingPaise: openingPaise + o.openingPaise,
    chargesPaise: chargesPaise + o.chargesPaise,
    volumeMl: volumeMl + o.volumeMl,
    deliveredCount: deliveredCount + o.deliveredCount,
    skippedCount: skippedCount + o.skippedCount,
    netPaymentsPaise: netPaymentsPaise + o.netPaymentsPaise,
    adjustmentsPaise: adjustmentsPaise + o.adjustmentsPaise,
  );
}

/// Computes a period statement for [start, endExclusive). Opening balance is
/// derived from the full ledger, never copied from a prior closing total.
StatementTotals computeStatement({
  required BizDate start,
  required BizDate endExclusive,
  required Iterable<DeliveryFact> deliveries,
  required Iterable<DatedAmount> payments,
  Iterable<DatedAmount> reversals = const [],
  Iterable<DatedAmount> adjustments = const [],
}) {
  var opening = 0, charges = 0, volume = 0, delivered = 0, skipped = 0;
  var netPay = 0, adj = 0;
  bool before(BizDate d) => d.compareTo(start) < 0;
  bool inPeriod(BizDate d) => d.compareTo(start) >= 0 && d.compareTo(endExclusive) < 0;

  for (final d in deliveries) {
    if (before(d.date)) {
      opening += d.paise;
    } else if (inPeriod(d.date)) {
      charges += d.paise;
      volume += d.volumeMl;
      d.skipped ? skipped++ : delivered++;
    }
  }
  for (final p in payments) {
    if (before(p.date)) {
      opening -= p.paise;
    } else if (inPeriod(p.date)) {
      netPay += p.paise;
    }
  }
  for (final r in reversals) {
    if (before(r.date)) {
      opening += r.paise;
    } else if (inPeriod(r.date)) {
      netPay -= r.paise;
    }
  }
  for (final a in adjustments) {
    if (before(a.date)) {
      opening += a.paise;
    } else if (inPeriod(a.date)) {
      adj += a.paise;
    }
  }
  return StatementTotals(
    openingPaise: opening,
    chargesPaise: charges,
    volumeMl: volume,
    deliveredCount: delivered,
    skippedCount: skipped,
    netPaymentsPaise: netPay,
    adjustmentsPaise: adj,
  );
}

/// Aggregate across counterparties without letting credits hide debts.
class PortfolioTotals {
  final int totalDuePaise;
  final int totalCreditPaise;
  const PortfolioTotals(this.totalDuePaise, this.totalCreditPaise);
  int get netPaise => totalDuePaise - totalCreditPaise;

  factory PortfolioTotals.of(Iterable<StatementTotals> all) {
    var due = 0, credit = 0;
    for (final s in all) {
      due += s.amountDuePaise;
      credit += s.creditPaise;
    }
    return PortfolioTotals(due, credit);
  }
}
