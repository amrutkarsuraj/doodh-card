import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import 'delivery_sheet.dart';

/// One-tap confirm of the expected quantity at the dated rate.
Future<void> quickConfirm(BuildContext context, WidgetRef ref, SlotView s) async {
  final wd = ref.read(workspaceDataProvider).valueOrNull;
  if (wd == null || s.shift == null || s.expectedMl == null) return;
  if (s.ratePaise == null) {
    return showDeliverySheet(context, slot: s, date: s.date);
  }
  await runAction(
    context,
    () => ref
        .read(repoProvider)
        .recordSlot(
          wsId: wd.workspace.id,
          itemId: s.item.id,
          date: toBiz(s.date),
          shift: s.shift!,
          ml: s.expectedMl!,
          ratePaise: s.ratePaise,
        ),
    success: context.l.savedDelivered(formatLitres(s.expectedMl!)),
  );
}

Future<void> quickSkip(BuildContext context, WidgetRef ref, SlotView s) async {
  final wd = ref.read(workspaceDataProvider).valueOrNull;
  if (wd == null || s.shift == null) return;
  await runAction(
    context,
    () => ref
        .read(repoProvider)
        .recordSlot(
          wsId: wd.workspace.id,
          itemId: s.item.id,
          date: toBiz(s.date),
          shift: s.shift!,
          ml: 0,
          ratePaise: s.ratePaise,
        ),
    success: context.l.savedSkipped,
  );
}

/// A slot line with large actions when pending, or a status summary once
/// recorded (tap to edit).
class SlotRow extends ConsumerWidget {
  final SlotView slot;
  final bool showCounterparty;
  const SlotRow({super.key, required this.slot, this.showCounterparty = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final s = slot;
    final e = s.entry;
    final future = isFuture(s.date);
    final qty = e != null ? e.quantityMl : (s.expectedMl ?? 0);
    final rate = e?.snapshotRatePaisePerLitre ?? s.ratePaise;
    final title = showCounterparty ? s.cp.name : context.shiftName(s.shift);
    final detail = s.state == SlotState.skipped
        ? (e?.note ?? l.notTaken)
        : [
            formatLitres(qty),
            if (rate != null) '× ${formatRupees(rate)}',
            if (e != null && s.state == SlotState.delivered) '= ${formatRupees(e.amountPaise)}',
          ].join(' ');

    final changed = e != null && s.expectedMl != null && e.quantityMl != s.expectedMl && s.state == SlotState.delivered;

    final readOnly = s.cp.isMirror;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: future || readOnly ? null : () => showDeliverySheet(context, slot: s, date: s.date),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                showCounterparty ? Avatar(s.cp.name) : ShiftIcon(s.shift),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(title, style: t.textTheme.titleMedium, overflow: TextOverflow.ellipsis),
                          ),
                          if (changed) ...[
                            const SizedBox(width: 6),
                            Icon(Icons.edit_note, size: 18, color: t.colorScheme.primary, semanticLabel: l.changed),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(detail, style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
                if (e != null) StatusPill.slot(context, s.state),
              ],
            ),
            if (e == null && !future && readOnly)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 56),
                child: Text(
                  l.mirrorPending,
                  style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                ),
              ),
            if (e == null && !future && !readOnly && s.expectedMl != null) ...[
              const SizedBox(height: 12),
              // Household view: one big primary action, two clearly labelled
              // secondary actions (no icon-only buttons for older users).
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.delivered,
                  minimumSize: const Size.fromHeight(54),
                ),
                onPressed: () => quickConfirm(context, ref, s),
                icon: const Icon(Icons.check),
                label: Text(l.gotQuantity(formatLitres(s.expectedMl!))),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => showDeliverySheet(context, slot: s, date: s.date),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: FittedBox(child: Text(l.change)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => quickSkip(context, ref, s),
                      icon: const Icon(Icons.do_not_disturb_on_outlined, size: 18),
                      label: FittedBox(child: Text(l.markNotDelivered)),
                    ),
                  ),
                ],
              ),
            ],
            if (e == null && future)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 56),
                child: Text(l.upcoming, style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
              ),
          ],
        ),
      ),
    );
  }
}

/// ‹ Today · Tue, 22 Dec › with date picker.
class DateStrip extends ConsumerWidget {
  const DateStrip({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final d = ref.watch(selectedDateProvider);
    final isToday = d == today();
    final yesterday = d == addDays(today(), -1);
    final label = isToday ? l.today : (yesterday ? l.yesterday : context.fmtDay(d));
    return Row(
      children: [
        IconButton.filledTonal(
          tooltip: l.previousDay,
          onPressed: () => ref.read(selectedDateProvider.notifier).shift(-1),
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () async {
              final p = await pickPastDate(context, d);
              if (p != null) ref.read(selectedDateProvider.notifier).set(p);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                children: [
                  Text(label, style: t.textTheme.titleLarge),
                  if (isToday || yesterday)
                    Text(
                      context.fmtDay(d),
                      style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                    ),
                ],
              ),
            ),
          ),
        ),
        IconButton.filledTonal(
          tooltip: l.nextDay,
          onPressed: isToday ? null : () => ref.read(selectedDateProvider.notifier).shift(1),
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
