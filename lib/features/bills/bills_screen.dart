import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import 'statement_screen.dart';

/// Customer "Bills" tab: household month summary + per-supplier bill cards.
class BillsScreen extends ConsumerStatefulWidget {
  const BillsScreen({super.key});
  @override
  ConsumerState<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends ConsumerState<BillsScreen> {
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
    final cps = wd.counterparties.where((c) => !c.isArchived || totals.containsKey(c.id)).toList();

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: Text(l.bills)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          MonthSwitcher(month: month, onChanged: (m) => setState(() => month = m)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.monthTotal, style: t.textTheme.bodyLarge),
                  Text(formatRupees(sum.chargesPaise), style: t.textTheme.headlineMedium),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: StatTile(label: l.milk, value: formatLitres(sum.volumeMl)),
                      ),
                      Expanded(
                        child: StatTile(
                          label: l.paid,
                          value: formatRupees(sum.netPaymentsPaise),
                          color: AppColors.delivered,
                        ),
                      ),
                      Expanded(
                        child: StatTile(label: l.toPay, value: formatRupees(p.totalDuePaise), color: AppColors.due),
                      ),
                    ],
                  ),
                  if (p.totalCreditPaise > 0) ...[
                    const SizedBox(height: 10),
                    Text(
                      l.advanceWith(formatRupees(p.totalCreditPaise)),
                      style: const TextStyle(color: AppColors.credit, fontWeight: FontWeight.w700),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (pendingTotal > 0) ...[const SizedBox(height: 12), WarningBanner(text: l.incompleteWarning(pendingTotal))],
          SectionTitle(l.bySupplier),
          if (cps.isEmpty) Text(l.noBillsYet),
          for (final c in cps) ...[
            _BillCard(
              name: wd.labelOf(c),
              totals: totals[c.id] ?? StatementTotals.zero,
              pending: pending[c.id] ?? 0,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StatementScreen(cpId: c.id, month: month),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _BillCard extends StatelessWidget {
  final String name;
  final StatementTotals totals;
  final int pending;
  final VoidCallback onTap;
  const _BillCard({required this.name, required this.totals, required this.pending, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Avatar(name, radius: 18),
                  const SizedBox(width: 10),
                  Expanded(child: Text(name, style: t.textTheme.titleMedium)),
                  StatusPill.balance(context, totals),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatTile(label: l.milk, value: formatLitres(totals.volumeMl)),
                  ),
                  Expanded(
                    child: StatTile(label: l.bill, value: formatRupees(totals.chargesPaise)),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          totals.status == BalanceStatus.credit ? l.advance : l.balance,
                          style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                        ),
                        BalanceText(totals.closingPaise, style: t.textTheme.titleLarge),
                      ],
                    ),
                  ),
                ],
              ),
              if (pending > 0) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 18, color: AppColors.pending),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        l.pendingEntries(pending),
                        style: const TextStyle(color: AppColors.pending, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
