import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../today/delivery_sheet.dart';
import '../today/slot_widgets.dart';

enum DayKind { none, upcoming, pending, partial, delivered, skipped }

DayKind dayKind(DayStatusSummary s, DateTime day) {
  if (isFuture(day)) return s.expected > 0 ? DayKind.upcoming : DayKind.none;
  if (s.expected == 0) return s.extras > 0 || s.delivered > 0 ? DayKind.delivered : DayKind.none;
  if (s.resolved == 0) return DayKind.pending;
  if (s.pending > 0) return DayKind.partial;
  return s.delivered > 0 ? DayKind.delivered : DayKind.skipped;
}

class CalendarScreen extends ConsumerStatefulWidget {
  final String? counterpartyId; // fixed filter when opened from a detail page
  const CalendarScreen({super.key, this.counterpartyId});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime month = monthStart(today());
  String? filter;

  @override
  void initState() {
    super.initState();
    filter = widget.counterpartyId;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final fixed = widget.counterpartyId != null;
    final statusAsync = ref.watch(calendarProvider((month, filter)));
    final totals = ref.watch(monthTotalsProvider(month)).valueOrNull ?? const {};
    final pendingMap = ref.watch(monthPendingProvider(month)).valueOrNull ?? const {};
    final litres = filter == null ? totals.values.fold(0, (a, b) => a + b.volumeMl) : (totals[filter]?.volumeMl ?? 0);
    final charges = filter == null
        ? totals.values.fold(0, (a, b) => a + b.chargesPaise)
        : (totals[filter]?.chargesPaise ?? 0);
    final pending = filter == null ? pendingMap.values.fold(0, (a, b) => a + b) : (pendingMap[filter] ?? 0);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: fixed,
        title: Text(fixed ? wd.byId[filter]?.name ?? l.calendar : l.calendar),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          MonthSwitcher(month: month, onChanged: (m) => setState(() => month = m)),
          if (!fixed && wd.counterparties.length > 1) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(l.all),
                      selected: filter == null,
                      onSelected: (_) => setState(() => filter = null),
                    ),
                  ),
                  for (final c in wd.counterparties)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(wd.labelOf(c)),
                        selected: filter == c.id,
                        onSelected: (_) => setState(() => filter = c.id),
                      ),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: AsyncView(
                value: statusAsync,
                builder: (days) => _MonthGrid(month: month, days: days, onTap: (d) => _openDay(context, d)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const _Legend(),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: StatTile(label: l.milk, value: formatLitres(litres), icon: Icons.local_drink_outlined),
                  ),
                  Expanded(
                    child: StatTile(label: l.amount, value: formatRupees(charges), icon: Icons.currency_rupee),
                  ),
                  Expanded(
                    child: StatTile(
                      label: l.pending,
                      value: '$pending',
                      icon: Icons.schedule,
                      color: pending > 0 ? AppColors.pending : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (pending > 0 && (filter != null ? !isMirrorId(filter!) : wd.editable.isNotEmpty)) ...[
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () => _bulkFill(context, wd),
              icon: const Icon(Icons.playlist_add_check),
              label: Text(l.fillMissingDays(pending)),
            ),
          ],
        ],
      ),
    );
  }

  void _openDay(BuildContext context, DateTime day) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.95,
        builder: (_, controller) => _DayDetail(day: day, counterpartyId: filter, controller: controller),
      ),
    );
  }

  /// Preview then confirm all still-missing expected slots in the month up
  /// to today (PRD F05 bulk confirmation).
  Future<void> _bulkFill(BuildContext context, WorkspaceData wd) async {
    final l = context.l;
    final repo = ref.read(repoProvider);
    final start = monthStart(month);
    final endEx = nextMonth(start);
    final entries = await repo.entriesBetween(wd.workspace.id, toBiz(start), toBiz(endEx));
    final slots = <SlotView>[];
    for (var d = start; d.isBefore(endEx) && !d.isAfter(today()); d = addDays(d, 1)) {
      final dayEntries = entries.where((e) => e.businessDate == toBiz(d)).toList();
      slots.addAll(
        LedgerRepository.buildSlots(wd, d, dayEntries).where(
          (s) =>
              s.state == SlotState.pending &&
              s.expectedMl != null &&
              s.ratePaise != null &&
              (filter == null || s.cp.id == filter),
        ),
      );
    }
    if (!context.mounted || slots.isEmpty) return;
    final litres = slots.fold(0, (a, s) => a + s.expectedMl!);
    final amount = slots.fold(0, (a, s) => a + lineAmountPaise(s.expectedMl!, s.ratePaise!));
    final ok = await confirmDialog(
      context,
      title: l.bulkConfirmTitle,
      message:
          '${l.bulkConfirmMessage(slots.length, formatLitres(litres), formatRupees(amount))}\n\n${l.bulkConfirmNote}',
      confirm: l.confirmAll,
    );
    if (!ok || !context.mounted) return;
    var n = 0;
    await runAction(context, () async => n = await repo.bulkConfirm(wd.workspace.id, slots));
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.bulkSaved(n))));
  }
}

class _MonthGrid extends StatelessWidget {
  final DateTime month;
  final Map<int, DayStatusSummary> days;
  final ValueChanged<DateTime> onTap;
  const _MonthGrid({required this.month, required this.days, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final names = context.weekdayInitials();
    final lead = DateTime(month.year, month.month, 1).weekday - 1;
    final n = daysInMonth(month);
    final cells = lead + n;
    final rows = (cells / 7).ceil();
    final now = today();
    return Column(
      children: [
        Row(
          children: [
            for (final w in names)
              Expanded(
                child: Center(
                  child: Text(w, style: t.textTheme.labelLarge?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        for (var r = 0; r < rows; r++)
          Row(
            children: [
              for (var c = 0; c < 7; c++)
                Expanded(
                  child: Builder(
                    builder: (_) {
                      final idx = r * 7 + c - lead + 1;
                      if (idx < 1 || idx > n) return const SizedBox(height: 58);
                      final day = DateTime(month.year, month.month, idx);
                      final s = days[idx] ?? const DayStatusSummary(0, 0, 0, 0);
                      return _DayCell(
                        day: day,
                        kind: dayKind(s, day),
                        extras: s.extras,
                        isToday: day == now,
                        onTap: () => onTap(day),
                      );
                    },
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  final DateTime day;
  final DayKind kind;
  final int extras;
  final bool isToday;
  final VoidCallback onTap;
  const _DayCell({
    required this.day,
    required this.kind,
    required this.extras,
    required this.isToday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final (icon, color, label) = kindStyle(context, kind);
    final bg = switch (kind) {
      DayKind.delivered => AppColors.delivered.withValues(alpha: 0.12),
      DayKind.pending || DayKind.partial => AppColors.pending.withValues(alpha: 0.12),
      DayKind.skipped => AppColors.skipped.withValues(alpha: 0.12),
      _ => Colors.transparent,
    };
    return Semantics(
      button: true,
      label: '${context.fmtDay(day)}: $label',
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Material(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Container(
              height: 54,
              decoration: isToday
                  ? BoxDecoration(
                      border: Border.all(color: t.colorScheme.primary, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    )
                  : null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${day.day}',
                    style: t.textTheme.titleSmall?.copyWith(
                      fontWeight: isToday ? FontWeight.w900 : FontWeight.w600,
                      color: kind == DayKind.upcoming || kind == DayKind.none && isFuture(day)
                          ? t.colorScheme.onSurfaceVariant
                          : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) Icon(icon, size: 16, color: color),
                      if (extras > 0)
                        Text(
                          '+',
                          style: TextStyle(color: t.colorScheme.primary, fontWeight: FontWeight.w900),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

(IconData?, Color?, String) kindStyle(BuildContext context, DayKind k) {
  final l = context.l;
  return switch (k) {
    DayKind.delivered => (Icons.check_circle, AppColors.delivered, l.delivered),
    DayKind.skipped => (Icons.do_not_disturb_on, AppColors.skipped, l.skipped),
    DayKind.pending => (Icons.schedule, AppColors.pending, l.pending),
    DayKind.partial => (Icons.timelapse, AppColors.pending, l.partlyRecorded),
    DayKind.upcoming => (Icons.circle, Theme.of(context).colorScheme.outlineVariant, l.upcoming),
    DayKind.none => (null, null, l.noDelivery),
  };
}

class _Legend extends StatelessWidget {
  const _Legend();
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 8,
      children: [
        for (final k in [DayKind.delivered, DayKind.partial, DayKind.pending, DayKind.skipped])
          Builder(
            builder: (_) {
              final (icon, color, label) = kindStyle(context, k);
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: color),
                  const SizedBox(width: 4),
                  Text(label),
                ],
              );
            },
          ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '+',
              style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w900, fontSize: 18),
            ),
            const SizedBox(width: 4),
            Text(context.l.extra),
          ],
        ),
      ],
    );
  }
}

class _DayDetail extends ConsumerWidget {
  final DateTime day;
  final String? counterpartyId;
  final ScrollController controller;
  const _DayDetail({required this.day, required this.counterpartyId, required this.controller});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    return AsyncView(
      value: ref.watch(daySlotsProvider(day)),
      builder: (all) {
        final slots = all.where((s) => counterpartyId == null || s.cp.id == counterpartyId).toList();
        final multi = slots.map((s) => s.cp.id).toSet().length > 1;
        return ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            Text(context.fmtDay(day), style: t.textTheme.titleLarge),
            const SizedBox(height: 8),
            if (slots.isEmpty)
              Padding(padding: const EdgeInsets.symmetric(vertical: 24), child: Text(l.noMilkScheduled)),
            for (final s in slots) ...[
              if (multi && !s.isExtra)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(s.cp.name, style: t.textTheme.labelLarge?.copyWith(color: t.colorScheme.primary)),
                ),
              SlotRow(slot: s),
              const Divider(height: 1),
            ],
            if (!isFuture(day) &&
                (counterpartyId != null ? !isMirrorId(counterpartyId!) : (wd?.editable.isNotEmpty ?? false))) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => showDeliverySheet(
                  context,
                  date: day,
                  extra: true,
                  counterparty: counterpartyId != null
                      ? wd?.byId[counterpartyId]
                      : (wd?.editable.length == 1 ? wd!.editable.first : null),
                ),
                icon: const Icon(Icons.add),
                label: Text(l.addExtraMilk),
              ),
            ],
          ],
        );
      },
    );
  }
}
