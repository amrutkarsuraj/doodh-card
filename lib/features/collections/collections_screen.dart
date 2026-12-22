import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../counterparty/counterparty_list.dart';
import '../payments/payment_sheet.dart';

enum _F { due, credit, settled, all }

/// Supplier "Collections" tab (PRD V10/V14).
class CollectionsScreen extends ConsumerStatefulWidget {
  const CollectionsScreen({super.key});
  @override
  ConsumerState<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends ConsumerState<CollectionsScreen> {
  _F filter = _F.due;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final month = monthStart(today());
    final totals = ref.watch(monthTotalsProvider(month)).valueOrNull ?? const {};
    final sum = totals.values.fold(StatementTotals.zero, (a, b) => a + b);
    final p = PortfolioTotals.of(totals.values);
    StatementTotals tot(String id) => totals[id] ?? StatementTotals.zero;

    final list = wd.counterparties.where((c) {
      final s = tot(c.id).status;
      if (c.isArchived && s == BalanceStatus.settled) return false;
      return switch (filter) {
        _F.due => s == BalanceStatus.due,
        _F.credit => s == BalanceStatus.credit,
        _F.settled => s == BalanceStatus.settled,
        _F.all => true,
      };
    }).toList()..sort((a, b) => tot(b.id).closingPaise.compareTo(tot(a.id).closingPaise));

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(l.collections),
          bottom: TabBar(
            tabs: [
              Tab(text: l.balances),
              Tab(text: l.paymentsReceived),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: wd.counterparties.isEmpty ? null : () => showPaymentSheet(context),
          icon: const Icon(Icons.currency_rupee),
          label: Text(l.collect),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: StatTile(
                                label: l.toCollect,
                                value: formatRupees(p.totalDuePaise),
                                color: AppColors.due,
                                icon: Icons.arrow_upward,
                              ),
                            ),
                            Expanded(
                              child: StatTile(
                                label: l.advance,
                                value: formatRupees(p.totalCreditPaise),
                                color: AppColors.credit,
                                icon: Icons.savings_outlined,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: StatTile(
                                label: l.receivedIn(context.fmtMonthName(month)),
                                value: formatRupees(sum.netPaymentsPaise),
                                color: AppColors.delivered,
                              ),
                            ),
                            Expanded(
                              child: StatTile(label: l.monthSales, value: formatRupees(sum.chargesPaise)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final f in _F.values)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(switch (f) {
                              _F.due => l.toCollect,
                              _F.credit => l.advance,
                              _F.settled => l.statusSettled,
                              _F.all => l.all,
                            }),
                            selected: filter == f,
                            onSelected: (_) => setState(() => filter = f),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                if (list.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(child: Text(l.nothingHere)),
                  ),
                for (final c in list) ...[
                  CounterpartyTile(
                    cp: c,
                    totals: tot(c.id),
                    label: wd.labelOf(c),
                    trailingAction: tot(c.id).amountDuePaise > 0
                        ? IconButton.filledTonal(
                            tooltip: l.collect,
                            onPressed: () =>
                                showPaymentSheet(context, counterparty: c, suggestedPaise: tot(c.id).amountDuePaise),
                            icon: const Icon(Icons.currency_rupee),
                          )
                        : null,
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
            const _AllPayments(),
          ],
        ),
      ),
    );
  }
}

class _AllPayments extends ConsumerWidget {
  const _AllPayments();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    return AsyncView(
      value: ref.watch(paymentsProvider(null)),
      builder: (payments) {
        if (payments.isEmpty) {
          return EmptyState(icon: Icons.receipt_long_outlined, title: l.noPaymentsYet);
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
          itemCount: payments.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final p = payments[i];
            final cp = wd?.byId[p.counterpartyId];
            return Card(
              child: ListTile(
                leading: Avatar(cp?.name ?? '?'),
                title: Text(cp == null ? '' : wd!.labelOf(cp)),
                subtitle: Text('${context.fmtDate(p.businessDate)} · ${context.payMode(p.mode)}'),
                trailing: Text(
                  formatRupees(p.amountPaise),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.delivered),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
