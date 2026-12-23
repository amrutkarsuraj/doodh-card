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
import '../bills/statement_screen.dart';
import '../calendar/calendar_screen.dart';
import '../payments/payment_sheet.dart';
import '../link/link_screens.dart';
import 'counterparty_form.dart';

class CounterpartyDetailScreen extends ConsumerWidget {
  final String cpId;
  const CounterpartyDetailScreen({super.key, required this.cpId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    final cp = wd?.byId[cpId];
    if (wd == null || cp == null) return const Scaffold();
    final totals = ref.watch(monthTotalsProvider(monthStart(today()))).valueOrNull?[cpId] ?? StatementTotals.zero;
    final pending = ref.watch(monthPendingProvider(monthStart(today()))).valueOrNull?[cpId] ?? 0;
    final supplier = wd.role == Role.supplier;

    return Scaffold(
      appBar: AppBar(
        title: Text(wd.labelOf(cp)),
        actions: [
          if (!cp.isMirror) ...[
            IconButton(
              tooltip: l.edit,
              onPressed: () => openCounterpartyForm(context, edit: cp),
              icon: const Icon(Icons.edit_outlined),
            ),
            PopupMenuButton<String>(
              onSelected: (v) => _menu(context, ref, wd, cp, v),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'adjust', child: Text(l.balanceCorrection)),
                PopupMenuItem(
                  value: cp.isArchived ? 'reactivate' : 'archive',
                  child: Text(cp.isArchived ? l.reactivate : l.archive),
                ),
              ],
            ),
          ],
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Avatar(cp.name, radius: 28),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cp.name, style: t.textTheme.titleLarge),
                            if (cp.cp.phone != null) Text(cp.cp.phone!, style: t.textTheme.bodyLarge),
                            if (cp.cp.address != null)
                              Text(
                                cp.cp.address!,
                                style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                              ),
                            if (cp.isArchived)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: StatusPill(
                                  icon: Icons.archive_outlined,
                                  label: l.archived,
                                  color: AppColors.skipped,
                                  dense: true,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  Text(
                    totals.status == BalanceStatus.credit ? l.advance : (supplier ? l.toCollect : l.toPay),
                    style: t.textTheme.bodyLarge,
                  ),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      BalanceText(totals.closingPaise, style: t.textTheme.headlineMedium),
                      StatusPill.balance(context, totals),
                    ],
                  ),
                  if (pending > 0) ...[const SizedBox(height: 10), WarningBanner(text: l.pendingThisMonth(pending))],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (!cp.isMirror) ...[
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () =>
                                showPaymentSheet(context, counterparty: cp, suggestedPaise: totals.amountDuePaise),
                            icon: const Icon(Icons.currency_rupee),
                            label: FittedBox(child: Text(supplier ? l.collect : l.pay)),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StatementScreen(cpId: cp.id, month: monthStart(today())),
                            ),
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: FittedBox(child: Text(l.bill)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CalendarScreen(counterpartyId: cp.id)),
                    ),
                    icon: const Icon(Icons.calendar_month_outlined),
                    label: Text(l.calendar),
                  ),
                ],
              ),
            ),
          ),
          if (cp.isMirror) ...[const SizedBox(height: 12), MirrorBanner(sellerName: cp.name)],
          if (supplier && !cp.isArchived) ...[
            const SizedBox(height: 12),
            LinkCard(cp: cp, sellerName: wd.workspace.displayName),
          ],
          SectionTitle(l.milkPlan),
          for (final item in cp.items) _PlanCard(cp: cp, item: item, wsId: wd.workspace.id),
          _PausesSection(cp: cp),
          SectionTitle(supplier ? l.paymentsReceived : l.paymentsMade),
          _PaymentsList(cpId: cp.id),
          if (cp.cp.note != null) ...[
            SectionTitle(l.note),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(cp.cp.note!, style: t.textTheme.bodyLarge),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _menu(BuildContext context, WidgetRef ref, WorkspaceData wd, CounterpartyView cp, String v) async {
    final l = context.l;
    final repo = ref.read(repoProvider);
    switch (v) {
      case 'archive':
        final ok = await confirmDialog(
          context,
          title: l.archiveTitle(cp.name),
          message: l.archiveMessage,
          confirm: l.archive,
        );
        if (ok && context.mounted) {
          await runAction(
            context,
            () => repo.archiveCounterparty(wd.workspace.id, cp.id, todayBiz()),
            success: l.saved,
          );
        }
      case 'reactivate':
        await runAction(context, () => repo.reactivateCounterparty(wd.workspace.id, cp), success: l.saved);
      case 'adjust':
        await showDialog(
          context: context,
          builder: (_) => _AdjustmentDialog(cp: cp, wsId: wd.workspace.id),
        );
    }
  }
}

class _PlanCard extends ConsumerWidget {
  final CounterpartyView cp;
  final ItemView item;
  final String wsId;
  const _PlanCard({required this.cp, required this.item, required this.wsId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final d = todayBiz();
    final rate = item.plan.rateOn(d);
    final next = item.plan.nextRateChangeAfter(d);
    final m = item.plan.scheduleOn(Shift.morning, d);
    final e = item.plan.scheduleOn(Shift.evening, d);
    final dayNames = context.weekdayInitials();
    String days(int mask) => mask == everyDayMask
        ? l.everyDay
        : [
            for (var i = 0; i < 7; i++)
              if ((mask >> i) & 1 == 1) dayNames[i],
          ].join(' ');

    Widget row(IconData icon, Color color, String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: t.textTheme.bodyLarge)),
          Text(value, style: t.textTheme.titleMedium),
        ],
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(context.milkType(item.item.type), style: t.textTheme.titleMedium),
                const Spacer(),
                Text(
                  rate == null ? '—' : '${formatRupees(rate)} / L',
                  style: t.textTheme.titleLarge?.copyWith(color: t.colorScheme.primary),
                ),
              ],
            ),
            if (next != null)
              Text(
                l.rateChangesOn(formatRupees(next.paisePerLitre), context.fmtDate(next.effectiveFrom)),
                style: t.textTheme.bodyMedium?.copyWith(color: AppColors.pending),
              ),
            const Divider(height: 20),
            row(
              Icons.wb_sunny_rounded,
              AppColors.morning,
              l.morning,
              m != null && m.active ? formatLitres(m.expectedMl) : l.noneShort,
            ),
            row(
              Icons.nightlight_round,
              AppColors.evening,
              l.evening,
              e != null && e.active ? formatLitres(e.expectedMl) : l.noneShort,
            ),
            row(
              Icons.date_range,
              t.colorScheme.onSurfaceVariant,
              l.days,
              days((m?.active ?? false) ? m!.weekdayMask : (e?.weekdayMask ?? everyDayMask)),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => _RateDialog(item: item, wsId: wsId),
                  ),
                  icon: const Icon(Icons.currency_rupee, size: 18),
                  label: Text(l.changeRate),
                ),
                OutlinedButton.icon(
                  onPressed: () => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    builder: (_) => _ScheduleSheet(item: item, wsId: wsId),
                  ),
                  icon: const Icon(Icons.tune, size: 18),
                  label: Text(l.changeQuantity),
                ),
                OutlinedButton.icon(
                  onPressed: () => _pause(context, ref),
                  icon: const Icon(Icons.pause_circle_outline, size: 18),
                  label: Text(l.pauseDelivery),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pause(BuildContext context, WidgetRef ref) async {
    final l = context.l;
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: l.pauseHelp,
    );
    if (range == null || !context.mounted) return;
    await runAction(
      context,
      () => ref.read(repoProvider).addPause(wsId, cp, toBiz(range.start), toBiz(range.end)),
      success: l.pausedFromTo(context.fmtShortDate(toBiz(range.start)), context.fmtShortDate(toBiz(range.end))),
    );
  }
}

class _RateDialog extends ConsumerStatefulWidget {
  final ItemView item;
  final String wsId;
  const _RateDialog({required this.item, required this.wsId});
  @override
  ConsumerState<_RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends ConsumerState<_RateDialog> {
  late final TextEditingController rate;
  DateTime from = today();
  @override
  void initState() {
    super.initState();
    final r = widget.item.plan.rateOn(todayBiz());
    rate = TextEditingController(text: r == null ? '' : rupeesInput(r));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final old = widget.item.plan.rateOn(toBiz(from));
    return AlertDialog(
      title: Text(l.changeRate),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RupeeField(controller: rate, label: l.newRatePerLitre, autofocus: true),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: Text(l.fromDate),
            subtitle: Text(context.fmtDay(from)),
            onTap: () async {
              final d = await pickPastDate(context, from, last: DateTime.now().add(const Duration(days: 365)));
              if (d != null) setState(() => from = d);
            },
          ),
          if (old != null) Text(l.oldRateIs(formatRupees(old))),
          const SizedBox(height: 8),
          Text(l.rateChangeNote, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
          onPressed: () async {
            final p = parseRupeesToPaise(rate.text, max: maxRatePaisePerLitre);
            if (p == null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errRate)));
              return;
            }
            final nav = Navigator.of(context);
            final ok = await runAction(
              context,
              () => ref.read(repoProvider).setRate(widget.wsId, widget.item.id, toBiz(from), p),
              success: l.saved,
            );
            if (ok) nav.pop();
          },
          child: Text(l.save),
        ),
      ],
    );
  }
}

class _ScheduleSheet extends ConsumerStatefulWidget {
  final ItemView item;
  final String wsId;
  const _ScheduleSheet({required this.item, required this.wsId});
  @override
  ConsumerState<_ScheduleSheet> createState() => _ScheduleSheetState();
}

class _ScheduleSheetState extends ConsumerState<_ScheduleSheet> {
  late int morning, evening, mask;
  DateTime from = today();
  @override
  void initState() {
    super.initState();
    final d = todayBiz();
    final m = widget.item.plan.scheduleOn(Shift.morning, d);
    final e = widget.item.plan.scheduleOn(Shift.evening, d);
    morning = m != null && m.active ? m.expectedMl : 0;
    evening = e != null && e.active ? e.expectedMl : 0;
    mask = m?.weekdayMask ?? e?.weekdayMask ?? everyDayMask;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.changeQuantity, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          ShiftQtyRow(
            label: l.morning,
            icon: Icons.wb_sunny_rounded,
            ml: morning,
            onChanged: (v) => setState(() => morning = v),
          ),
          const Divider(height: 24),
          ShiftQtyRow(
            label: l.evening,
            icon: Icons.nightlight_round,
            ml: evening,
            onChanged: (v) => setState(() => evening = v),
          ),
          const SizedBox(height: 16),
          Text(l.whichDays, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          WeekdayPicker(mask: mask, onChanged: (v) => setState(() => mask = v)),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: Text(l.fromDate),
            subtitle: Text(context.fmtDay(from)),
            onTap: () async {
              final d = await pickPastDate(context, from, last: DateTime.now().add(const Duration(days: 365)));
              if (d != null) setState(() => from = d);
            },
          ),
          Text(l.scheduleChangeNote, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            onPressed: (morning == 0 && evening == 0) || mask == 0
                ? null
                : () async {
                    final nav = Navigator.of(context);
                    final repo = ref.read(repoProvider);
                    final ok = await runAction(context, () async {
                      await repo.setSchedule(widget.wsId, widget.item.id, Shift.morning, toBiz(from), morning, mask);
                      await repo.setSchedule(widget.wsId, widget.item.id, Shift.evening, toBiz(from), evening, mask);
                    }, success: l.saved);
                    if (ok) nav.pop();
                  },
            icon: const Icon(Icons.check),
            label: Text(l.save),
          ),
        ],
      ),
    );
  }
}

class _PausesSection extends ConsumerWidget {
  final CounterpartyView cp;
  const _PausesSection({required this.cp});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final pauses = (ref.watch(pausesProvider(cp.id)).valueOrNull ?? const [])
        .where((p) => p.note != 'archived' && p.endDate.compareTo(todayBiz()) >= 0)
        .toList();
    if (pauses.isEmpty) return const SizedBox();
    // Pauses are stored per item; show unique ranges.
    final seen = <String>{};
    final unique = pauses.where((p) => seen.add('${p.startDate}|${p.endDate}')).toList();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          for (final p in unique)
            Card(
              child: ListTile(
                leading: const Icon(Icons.pause_circle, color: AppColors.pending),
                title: Text(l.pausedFromTo(context.fmtShortDate(p.startDate), context.fmtShortDate(p.endDate))),
                trailing: IconButton(
                  tooltip: l.removePause,
                  icon: const Icon(Icons.close),
                  onPressed: () async {
                    final repo = ref.read(repoProvider);
                    for (final x in pauses.where((x) => x.startDate == p.startDate && x.endDate == p.endDate)) {
                      await repo.removePause(x.id);
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PaymentsList extends ConsumerWidget {
  final String cpId;
  const _PaymentsList({required this.cpId});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final payments = ref.watch(paymentsProvider(cpId)).valueOrNull ?? const [];
    if (payments.isEmpty) {
      return Card(
        child: Padding(padding: const EdgeInsets.all(16), child: Text(l.noPaymentsYet)),
      );
    }
    return Card(
      child: Column(
        children: [
          for (final p in payments.take(10))
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.currency_rupee)),
              title: Text(formatRupees(p.amountPaise), style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(
                '${context.fmtDate(p.businessDate)} · ${context.payMode(p.mode)}${p.note == null ? '' : ' · ${p.note}'}',
              ),
            ),
        ],
      ),
    );
  }
}

class _AdjustmentDialog extends ConsumerStatefulWidget {
  final CounterpartyView cp;
  final String wsId;
  const _AdjustmentDialog({required this.cp, required this.wsId});
  @override
  ConsumerState<_AdjustmentDialog> createState() => _AdjustmentDialogState();
}

class _AdjustmentDialogState extends ConsumerState<_AdjustmentDialog> {
  final amount = TextEditingController();
  final reason = TextEditingController();
  bool increase = true;
  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return AlertDialog(
      title: Text(l.balanceCorrection),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: true, label: Text(l.increaseDue)),
                ButtonSegment(value: false, label: Text(l.decreaseDue)),
              ],
              selected: {increase},
              onSelectionChanged: (v) => setState(() => increase = v.first),
            ),
            const SizedBox(height: 12),
            RupeeField(controller: amount, label: l.amount),
            const SizedBox(height: 12),
            TextField(
              controller: reason,
              decoration: InputDecoration(labelText: l.reasonRequired),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
          onPressed: () async {
            final p = parseRupeesToPaise(amount.text);
            if (p == null || p == 0 || reason.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errAdjustment)));
              return;
            }
            final nav = Navigator.of(context);
            final ok = await runAction(
              context,
              () => ref
                  .read(repoProvider)
                  .addAdjustment(widget.wsId, widget.cp.id, todayBiz(), increase ? p : -p, reason.text.trim()),
              success: l.saved,
            );
            if (ok) nav.pop();
          },
          child: Text(l.save),
        ),
      ],
    );
  }
}
