import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../core/schedule.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../counterparty/counterparty_detail.dart';
import '../counterparty/counterparty_form.dart';
import 'delivery_sheet.dart';
import 'slot_widgets.dart';

/// Shift-wise delivery checklist in route order (PRD §17 V02/V03).
class SupplierTodayScreen extends ConsumerStatefulWidget {
  const SupplierTodayScreen({super.key});
  @override
  ConsumerState<SupplierTodayScreen> createState() => _SupplierTodayScreenState();
}

class _SupplierTodayScreenState extends ConsumerState<SupplierTodayScreen> {
  Shift shift = DateTime.now().hour < 14 ? Shift.morning : Shift.evening;
  String? routeFilter; // null = all, '' = unassigned
  String query = '';
  bool hideDone = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final date = ref.watch(selectedDateProvider);
    final wdAsync = ref.watch(workspaceDataProvider);
    final wd = wdAsync.valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(wd?.workspace.displayName.isNotEmpty == true ? wd!.workspace.displayName : l.deliveries),
        actions: [
          IconButton(
            tooltip: l.addExtraMilk,
            onPressed: wd == null || wd.counterparties.isEmpty
                ? null
                : () => showDeliverySheet(context, date: date, extra: true),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: AsyncView(
        value: wdAsync,
        builder: (wd) {
          if (wd == null) return const SizedBox();
          if (wd.counterparties.isEmpty) {
            return EmptyState(
              icon: Icons.groups_outlined,
              title: l.emptySupplierTitle,
              message: l.emptySupplierMessage,
              actionLabel: l.addCustomer,
              onAction: () => openCounterpartyForm(context),
            );
          }
          final slotsAsync = ref.watch(daySlotsProvider(date));
          return AsyncView(value: slotsAsync, builder: (all) => _buildList(context, wd, date, all));
        },
      ),
    );
  }

  Widget _buildList(BuildContext context, WorkspaceData wd, DateTime date, List<SlotView> all) {
    final l = context.l;
    final t = Theme.of(context);
    final shiftSlots = all.where((s) => s.shift == shift && !s.isExtra).toList();

    // Group by customer → a "stop".
    final stops = <String, List<SlotView>>{};
    for (final s in shiftSlots) {
      stops.putIfAbsent(s.cp.id, () => []).add(s);
    }
    bool resolved(List<SlotView> ss) =>
        ss.where((s) => s.expectedMl != null).every((s) => s.state != SlotState.pending);
    final expectedStops = stops.values.where((ss) => ss.any((s) => s.expectedMl != null)).toList();
    final done = expectedStops.where(resolved).length;
    final shiftLitres = shiftSlots.fold(0, (a, s) => a + (s.entry?.quantityMl ?? 0));
    final daySales = all.fold(0, (a, s) => a + (s.entry?.amountPaise ?? 0));

    final q = query.trim().toLowerCase();
    final visible = stops.entries.where((e) {
      final cp = wd.byId[e.key]!;
      if (routeFilter != null && (cp.cp.routeId ?? '') != routeFilter) return false;
      if (q.isNotEmpty &&
          !cp.name.toLowerCase().contains(q) &&
          !(cp.cp.address ?? '').toLowerCase().contains(q) &&
          '${cp.cp.localCode}' != q) {
        return false;
      }
      if (hideDone && resolved(e.value)) return false;
      return true;
    }).toList();
    final remaining = visible
        .expand((e) => e.value)
        .where((s) => s.state == SlotState.pending && s.expectedMl != null)
        .toList();
    final future = isFuture(date);

    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
          children: [
            const DateStrip(),
            const SizedBox(height: 12),
            SegmentedButton<Shift>(
              segments: [
                ButtonSegment(value: Shift.morning, icon: const Icon(Icons.wb_sunny_rounded), label: Text(l.morning)),
                ButtonSegment(value: Shift.evening, icon: const Icon(Icons.nightlight_round), label: Text(l.evening)),
              ],
              selected: {shift},
              onSelectionChanged: (v) => setState(() => shift = v.first),
            ),
            const SizedBox(height: 12),
            _ProgressCard(done: done, total: expectedStops.length, litres: shiftLitres, sales: daySales),
            if (wd.routes.isNotEmpty) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(l.allRoutes),
                        selected: routeFilter == null,
                        onSelected: (_) => setState(() => routeFilter = null),
                      ),
                    ),
                    for (final r in wd.routes)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(r.name),
                          selected: routeFilter == r.id,
                          onSelected: (_) => setState(() => routeFilter = r.id),
                        ),
                      ),
                    ChoiceChip(
                      label: Text(l.unassigned),
                      selected: routeFilter == '',
                      onSelected: (_) => setState(() => routeFilter = ''),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: l.searchCustomer,
                      prefixIcon: const Icon(Icons.search),
                      isDense: true,
                    ),
                    onChanged: (v) => setState(() => query = v),
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l.hideDone),
                  selected: hideDone,
                  onSelected: (v) => setState(() => hideDone = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  stops.isEmpty ? l.noStopsThisShift : l.noMatches,
                  textAlign: TextAlign.center,
                  style: t.textTheme.bodyLarge,
                ),
              ),
            for (final e in visible) ...[
              _StopCard(cp: wd.byId[e.key]!, slots: e.value, label: wd.labelOf(wd.byId[e.key]!)),
              const SizedBox(height: 10),
            ],
            // Extras of the day
            ...all
                .where((s) => s.isExtra)
                .map(
                  (s) => Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SlotRow(slot: s, showCounterparty: true),
                    ),
                  ),
                ),
          ],
        ),
        if (remaining.isNotEmpty && !future)
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(58),
                backgroundColor: AppColors.delivered,
                elevation: 4,
                shadowColor: Colors.black45,
              ),
              onPressed: () => _bulkConfirm(context, wd, remaining),
              icon: const Icon(Icons.done_all),
              label: Text(l.markRemainingDelivered(remaining.length)),
            ),
          ),
      ],
    );
  }

  Future<void> _bulkConfirm(BuildContext context, WorkspaceData wd, List<SlotView> slots) async {
    final l = context.l;
    final eligible = slots.where((s) => s.ratePaise != null).toList();
    final litres = eligible.fold(0, (a, s) => a + s.expectedMl!);
    final amount = eligible.fold(0, (a, s) => a + lineAmountPaise(s.expectedMl!, s.ratePaise!));
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.bulkConfirmTitle),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.bulkConfirmMessage(eligible.length, formatLitres(litres), formatRupees(amount)),
                style: Theme.of(ctx).textTheme.bodyLarge,
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 240),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final s in eligible)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.cp.name),
                        trailing: Text(
                          '${formatLitres(s.expectedMl!)} · ${formatRupees(lineAmountPaise(s.expectedMl!, s.ratePaise!))}',
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(l.bulkConfirmNote, style: Theme.of(ctx).textTheme.bodySmall),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.confirmAll)),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    var n = 0;
    await runAction(context, () async {
      n = await ref.read(repoProvider).bulkConfirm(wd.workspace.id, eligible);
    });
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.bulkSaved(n))));
    }
  }
}

class _ProgressCard extends ConsumerWidget {
  final int done, total, litres, sales;
  const _ProgressCard({required this.done, required this.total, required this.litres, required this.sales});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final month = monthStart(today());
    final totals = ref.watch(monthTotalsProvider(month)).valueOrNull ?? const {};
    final sum = totals.values.fold(StatementTotals.zero, (a, b) => a + b);
    final p = PortfolioTotals.of(totals.values);
    final progress = total == 0 ? 0.0 : done / total;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('$done', style: t.textTheme.headlineMedium?.copyWith(color: AppColors.delivered)),
                Text(' / $total', style: t.textTheme.titleLarge?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                const SizedBox(width: 8),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(l.stopsDone, style: t.textTheme.bodyLarge),
                  ),
                ),
                if (total > 0 && done == total)
                  StatusPill(icon: Icons.celebration, label: l.allDone, color: AppColors.delivered),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                color: AppColors.delivered,
                backgroundColor: AppColors.delivered.withValues(alpha: 0.15),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: l.milkThisShift,
                    value: formatLitres(litres),
                    icon: Icons.local_drink_outlined,
                  ),
                ),
                Expanded(
                  child: StatTile(label: l.salesToday, value: formatRupees(sales), icon: Icons.currency_rupee),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: StatTile(label: l.monthSales, value: formatRupees(sum.chargesPaise)),
                ),
                Expanded(
                  child: StatTile(
                    label: l.received,
                    value: formatRupees(sum.netPaymentsPaise),
                    color: AppColors.delivered,
                  ),
                ),
                Expanded(
                  child: StatTile(label: l.toCollect, value: formatRupees(p.totalDuePaise), color: AppColors.due),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StopCard extends ConsumerWidget {
  final CounterpartyView cp;
  final List<SlotView> slots;
  final String label;
  const _StopCard({required this.cp, required this.slots, required this.label});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final pending = slots.where((s) => s.state == SlotState.pending && s.expectedMl != null).toList();
    final isDone = pending.isEmpty;
    final future = isFuture(slots.first.date);
    final subtitle = [cp.route?.name, cp.cp.address].whereType<String>().where((s) => s.isNotEmpty).join(' · ');

    return Card(
      color: isDone ? t.cardTheme.color?.withValues(alpha: 0.6) : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () =>
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CounterpartyDetailScreen(cpId: cp.id))),
              child: Row(
                children: [
                  Avatar(cp.name),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: t.textTheme.titleMedium?.copyWith(decoration: isDone ? TextDecoration.none : null),
                        ),
                        if (subtitle.isNotEmpty)
                          Text(
                            subtitle,
                            style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  if (isDone) StatusPill.slot(context, slots.first.state),
                ],
              ),
            ),
            for (final s in slots) ...[
              const SizedBox(height: 8),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: future ? null : () => showDeliverySheet(context, slot: s, date: s.date),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const SizedBox(width: 4),
                      Expanded(child: Text(context.milkType(s.item.item.type), style: t.textTheme.bodyLarge)),
                      Text(_qtyText(context, s), style: t.textTheme.titleMedium),
                      if (s.entry != null) ...[
                        const SizedBox(width: 6),
                        Icon(Icons.edit_outlined, size: 18, color: t.colorScheme.onSurfaceVariant),
                      ],
                    ],
                  ),
                ),
              ),
            ],
            if (!isDone && !future) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: AppColors.delivered),
                      onPressed: () async {
                        for (final s in pending) {
                          await quickConfirm(context, ref, s);
                        }
                      },
                      icon: const Icon(Icons.check),
                      label: FittedBox(child: Text(l.deliveredAction)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: OutlinedButton(
                      onPressed: () => showDeliverySheet(context, slot: pending.first, date: pending.first.date),
                      child: FittedBox(child: Text(l.change)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: l.markNotDelivered,
                    style: IconButton.styleFrom(minimumSize: const Size(52, 52)),
                    onPressed: () async {
                      for (final s in pending) {
                        await quickSkip(context, ref, s);
                      }
                    },
                    icon: const Icon(Icons.do_not_disturb_on_outlined),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _qtyText(BuildContext context, SlotView s) {
    final e = s.entry;
    if (e == null) {
      final r = s.ratePaise;
      return '${formatLitres(s.expectedMl ?? 0)}${r == null ? '' : ' × ${formatRupees(r)}'}';
    }
    if (e.status == 'skipped') return context.l.notTaken;
    return '${formatLitres(e.quantityMl)} · ${formatRupees(e.amountPaise)}';
  }
}
