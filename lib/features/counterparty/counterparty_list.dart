import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../core/schedule.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import 'counterparty_detail.dart';
import 'counterparty_form.dart';

enum _Filter { all, due, credit, archived }

/// Customers (supplier role) or Suppliers (customer role).
class CounterpartyListScreen extends ConsumerStatefulWidget {
  final bool showBack;
  const CounterpartyListScreen({super.key, this.showBack = false});
  @override
  ConsumerState<CounterpartyListScreen> createState() => _CounterpartyListScreenState();
}

class _CounterpartyListScreenState extends ConsumerState<CounterpartyListScreen> {
  String query = '';
  _Filter filter = _Filter.all;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final totals = ref.watch(monthTotalsProvider(monthStart(today()))).valueOrNull ?? const {};
    StatementTotals tot(String id) => totals[id] ?? StatementTotals.zero;

    final q = query.trim().toLowerCase();
    final list = wd.counterparties.where((c) {
      if (filter == _Filter.archived) {
        if (!c.isArchived) return false;
      } else if (c.isArchived && filter == _Filter.all) {
        return false;
      }
      if (filter == _Filter.due && tot(c.id).status != BalanceStatus.due) return false;
      if (filter == _Filter.credit && tot(c.id).status != BalanceStatus.credit) return false;
      if (q.isNotEmpty &&
          !c.name.toLowerCase().contains(q) &&
          !(c.cp.phone ?? '').contains(q) &&
          !(c.cp.address ?? '').toLowerCase().contains(q) &&
          '${c.cp.localCode}' != q) {
        return false;
      }
      return true;
    }).toList();
    if (filter == _Filter.due) list.sort((a, b) => tot(b.id).closingPaise.compareTo(tot(a.id).closingPaise));

    final supplier = wd.role == Role.supplier;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBack,
        title: Text('${context.counterpartyNounPlural(wd.role)} (${wd.active.length})'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => openCounterpartyForm(context),
        icon: const Icon(Icons.person_add_alt_1),
        label: Text(supplier ? l.addCustomer : l.addSupplier),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              decoration: InputDecoration(hintText: l.searchHint, prefixIcon: const Icon(Icons.search), isDense: true),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final f in _Filter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(switch (f) {
                        _Filter.all => l.all,
                        _Filter.due => supplier ? l.toCollect : l.toPay,
                        _Filter.credit => l.advance,
                        _Filter.archived => l.archived,
                      }),
                      selected: filter == f,
                      onSelected: (_) => setState(() => filter = f),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: wd.counterparties.isEmpty
                ? EmptyState(
                    icon: supplier ? Icons.groups_outlined : Icons.storefront_outlined,
                    title: supplier ? l.emptySupplierTitle : l.emptyCustomerTitle,
                    message: supplier ? l.emptySupplierMessage : l.emptyCustomerMessage,
                  )
                : list.isEmpty
                ? Center(child: Text(l.noMatches, style: t.textTheme.bodyLarge))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: list.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) =>
                        CounterpartyTile(cp: list[i], totals: tot(list[i].id), label: wd.labelOf(list[i])),
                  ),
          ),
        ],
      ),
    );
  }
}

class CounterpartyTile extends StatelessWidget {
  final CounterpartyView cp;
  final StatementTotals totals;
  final String label;
  final Widget? trailingAction;
  const CounterpartyTile({super.key, required this.cp, required this.totals, required this.label, this.trailingAction});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final item = cp.primaryItem;
    final d = todayBiz();
    final rate = item?.plan.rateOn(d);
    final m = item?.plan.scheduleOn(Shift.morning, d);
    final e = item?.plan.scheduleOn(Shift.evening, d);
    final qty = [
      if (m != null && m.active) '☀ ${formatLitres(m.expectedMl)}',
      if (e != null && e.active) '☾ ${formatLitres(e.expectedMl)}',
    ].join('  ');
    final sub = [
      if (cp.route != null) cp.route!.name,
      if (qty.isNotEmpty) qty,
      if (rate != null) '${formatRupees(rate)}/L',
    ].join(' · ');

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CounterpartyDetailScreen(cpId: cp.id))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Avatar(cp.name),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: t.textTheme.titleMedium, overflow: TextOverflow.ellipsis),
                    if (sub.isNotEmpty)
                      Text(
                        sub,
                        style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  BalanceText(totals.closingPaise),
                  Text(context.balanceLabel(totals.status), style: t.textTheme.bodySmall),
                ],
              ),
              if (trailingAction != null) ...[const SizedBox(width: 8), trailingAction!],
            ],
          ),
        ),
      ),
    );
  }
}
