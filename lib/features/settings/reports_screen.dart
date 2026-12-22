import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../counterparty/counterparty_detail.dart';

/// Supplier monthly report: sales vs. actual collections vs. receivables.
/// Not a profit calculation (PRD §17.4).
class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});
  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  DateTime month = monthStart(today());
  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final totals = ref.watch(monthTotalsProvider(month)).valueOrNull ?? const {};
    final pending = ref.watch(monthPendingProvider(month)).valueOrNull ?? const {};
    final sum = totals.values.fold(StatementTotals.zero, (a, b) => a + b);
    final p = PortfolioTotals.of(totals.values);
    final pendingTotal = pending.values.fold(0, (a, b) => a + b);
    final top = totals.entries.where((e) => e.value.amountDuePaise > 0 && wd.byId.containsKey(e.key)).toList()
      ..sort((a, b) => b.value.closingPaise.compareTo(a.value.closingPaise));

    Widget tile(String label, String value, {Color? color, IconData? icon}) => Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: StatTile(label: label, value: value, color: color, icon: icon),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.reports)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          MonthSwitcher(month: month, onChanged: (m) => setState(() => month = m)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.9,
            children: [
              tile(l.milkSold, formatLitres(sum.volumeMl), icon: Icons.local_drink_outlined),
              tile(l.monthSales, formatRupees(sum.chargesPaise), icon: Icons.trending_up),
              tile(
                l.received,
                formatRupees(sum.netPaymentsPaise),
                color: AppColors.delivered,
                icon: Icons.payments_outlined,
              ),
              tile(l.toCollect, formatRupees(p.totalDuePaise), color: AppColors.due, icon: Icons.arrow_upward),
              tile(l.advance, formatRupees(p.totalCreditPaise), color: AppColors.credit, icon: Icons.savings_outlined),
              tile(
                l.pending,
                '$pendingTotal',
                color: pendingTotal > 0 ? AppColors.pending : null,
                icon: Icons.schedule,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(l.reportNote, style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
          SectionTitle(l.highestDues),
          if (top.isEmpty) Text(l.nothingHere),
          for (final e in top.take(15))
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Avatar(wd.byId[e.key]!.name),
                title: Text(wd.labelOf(wd.byId[e.key]!)),
                trailing: BalanceText(e.value.closingPaise),
                onTap: () =>
                    Navigator.push(context, MaterialPageRoute(builder: (_) => CounterpartyDetailScreen(cpId: e.key))),
              ),
            ),
        ],
      ),
    );
  }
}
