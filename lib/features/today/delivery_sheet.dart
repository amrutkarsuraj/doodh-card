import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';

/// Edit a scheduled slot (actual quantity / one-off rate / skip / reset) or
/// add/edit an extra line.
Future<void> showDeliverySheet(
  BuildContext context, {
  SlotView? slot,
  CounterpartyView? counterparty,
  required DateTime date,
  bool extra = false,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => DeliverySheet(slot: slot, counterparty: counterparty, date: date, extra: extra),
  );
}

class DeliverySheet extends ConsumerStatefulWidget {
  final SlotView? slot;
  final CounterpartyView? counterparty;
  final DateTime date;
  final bool extra;
  const DeliverySheet({super.key, this.slot, this.counterparty, required this.date, this.extra = false});
  @override
  ConsumerState<DeliverySheet> createState() => _DeliverySheetState();
}

class _DeliverySheetState extends ConsumerState<DeliverySheet> {
  late int ml;
  late TextEditingController rate;
  late TextEditingController note;
  CounterpartyView? cp;
  ItemView? item;
  bool showRate = false;

  bool get isExtra => widget.extra || (widget.slot?.isExtra ?? false);

  @override
  void initState() {
    super.initState();
    final s = widget.slot;
    cp = s?.cp ?? widget.counterparty;
    item = s?.item ?? cp?.primaryItem;
    final e = s?.entry;
    ml = e != null && e.quantityMl > 0 ? e.quantityMl : (s?.expectedMl ?? (isExtra ? 500 : 1000));
    final r = e?.snapshotRatePaisePerLitre ?? s?.ratePaise ?? item?.plan.rateOn(toBiz(widget.date)) ?? 0;
    rate = TextEditingController(text: rupeesInput(r));
    note = TextEditingController(text: e?.note ?? '');
  }

  @override
  void dispose() {
    rate.dispose();
    note.dispose();
    super.dispose();
  }

  int? get ratePaise => parseRupeesToPaise(rate.text, max: maxRatePaisePerLitre);

  Future<void> _save({bool skip = false}) async {
    final l = context.l;
    final repo = ref.read(repoProvider);
    final wd = ref.read(workspaceDataProvider).valueOrNull;
    if (wd == null || item == null) return;
    final r = ratePaise;
    if (!skip && r == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errRate)));
      return;
    }
    final nav = Navigator.of(context);
    final d = toBiz(widget.date);
    final ok = await runAction(context, () async {
      if (isExtra) {
        await repo.addExtra(
          wsId: wd.workspace.id,
          itemId: item!.id,
          date: d,
          ml: ml,
          ratePaise: r!,
          note: note.text,
          editEntryId: widget.slot?.entry?.id,
        );
      } else {
        await repo.recordSlot(
          wsId: wd.workspace.id,
          itemId: item!.id,
          date: d,
          shift: widget.slot!.shift!,
          ml: skip ? 0 : ml,
          ratePaise: r,
          note: note.text,
        );
      }
    }, success: skip ? l.savedSkipped : l.saved);
    if (ok) nav.pop();
  }

  Future<void> _void() async {
    final l = context.l;
    final wd = ref.read(workspaceDataProvider).valueOrNull;
    final entry = widget.slot?.entry;
    if (wd == null || entry == null) return;
    final confirmed = await confirmDialog(
      context,
      title: isExtra ? l.deleteExtraTitle : l.resetTitle,
      message: isExtra ? l.deleteExtraMessage : l.resetMessage,
      confirm: isExtra ? l.delete : l.reset,
      destructive: isExtra,
    );
    if (!confirmed || !mounted) return;
    final nav = Navigator.of(context);
    final ok = await runAction(
      context,
      () => ref.read(repoProvider).voidEntry(wd.workspace.id, entry.id),
      success: l.saved,
    );
    if (ok) nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    final r = ratePaise;
    final amount = r == null ? null : lineAmountPaise(ml, r);
    final planRate = widget.slot?.ratePaise ?? item?.plan.rateOn(toBiz(widget.date));
    final hasEntry = widget.slot?.entry != null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ShiftIcon(widget.slot?.shift),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isExtra ? l.extraMilk : context.shiftName(widget.slot?.shift),
                        style: t.textTheme.titleLarge,
                      ),
                      Text(
                        context.fmtDay(widget.date),
                        style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (widget.slot == null && wd != null) ...[
              DropdownButtonFormField<String>(
                initialValue: cp?.id,
                isExpanded: true,
                decoration: InputDecoration(labelText: context.counterpartyNoun(wd.role)),
                items: [
                  for (final c in wd.editable)
                    DropdownMenuItem(
                      value: c.id,
                      child: Text(wd.labelOf(c), overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (id) => setState(() {
                  cp = wd.byId[id];
                  item = cp?.primaryItem;
                  final pr = item?.plan.rateOn(toBiz(widget.date));
                  if (pr != null) rate.text = rupeesInput(pr);
                }),
              ),
              const SizedBox(height: 16),
            ] else if (cp != null) ...[
              Row(
                children: [
                  Avatar(cp!.name, radius: 16),
                  const SizedBox(width: 10),
                  Expanded(child: Text(cp!.name, style: t.textTheme.titleMedium)),
                  if (item != null) Text(context.milkType(item!.item.type), style: t.textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 16),
            ],
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(l.howMuchMilk, style: t.textTheme.titleMedium),
                    if (widget.slot?.expectedMl != null)
                      Text(
                        l.usualQuantity(formatLitres(widget.slot!.expectedMl!)),
                        style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                      ),
                    const SizedBox(height: 12),
                    QuantityStepper(ml: ml, allowZero: false, onChanged: (v) => setState(() => ml = v)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (showRate || planRate == null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  RupeeField(controller: rate, label: l.ratePerLitre, helper: l.rateOneOffHelper),
                  const SizedBox(height: 12),
                ],
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => setState(() => showRate = true),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l.rateLine(formatRupees(planRate))),
                ),
              ),
            TextField(
              controller: note,
              decoration: InputDecoration(
                labelText: l.noteOptional,
                prefixIcon: const Icon(Icons.sticky_note_2_outlined),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: t.colorScheme.primaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Text(l.amount, style: t.textTheme.bodyLarge),
                  const Spacer(),
                  Text(amount == null ? '—' : formatRupees(amount), style: t.textTheme.headlineSmall),
                ],
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.delivered,
                minimumSize: const Size.fromHeight(58),
              ),
              onPressed: item == null ? null : () => _save(),
              icon: const Icon(Icons.check),
              label: Text(l.saveQuantity(formatLitres(ml))),
            ),
            if (!isExtra) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => _save(skip: true),
                icon: const Icon(Icons.do_not_disturb_on_outlined),
                label: Text(l.markNotDelivered),
              ),
            ],
            if (hasEntry) ...[
              const SizedBox(height: 4),
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: isExtra ? AppColors.due : null),
                onPressed: _void,
                icon: Icon(isExtra ? Icons.delete_outline : Icons.undo),
                label: Text(isExtra ? l.deleteExtraTitle : l.resetToPending),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
