import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';

/// Record a payment made (customer) or received (supplier). Prefills the
/// outstanding amount but always needs an explicit Save (PRD F08).
Future<void> showPaymentSheet(BuildContext context, {CounterpartyView? counterparty, int? suggestedPaise}) =>
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => PaymentSheet(counterparty: counterparty, suggestedPaise: suggestedPaise),
    );

class PaymentSheet extends ConsumerStatefulWidget {
  final CounterpartyView? counterparty;
  final int? suggestedPaise;
  const PaymentSheet({super.key, this.counterparty, this.suggestedPaise});
  @override
  ConsumerState<PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends ConsumerState<PaymentSheet> {
  late final TextEditingController amount;
  final note = TextEditingController();
  String mode = 'cash';
  DateTime date = today();
  String? cpId;

  @override
  void initState() {
    super.initState();
    cpId = widget.counterparty?.id;
    final s = widget.suggestedPaise;
    amount = TextEditingController(text: s != null && s > 0 ? rupeesInput(s) : '');
  }

  @override
  void dispose() {
    amount.dispose();
    note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l;
    final wd = ref.read(workspaceDataProvider).valueOrNull;
    final paise = parseRupeesToPaise(amount.text);
    if (wd == null || cpId == null) return;
    if (paise == null || paise <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errAmount)));
      return;
    }
    final nav = Navigator.of(context);
    final ok = await runAction(
      context,
      () => ref
          .read(repoProvider)
          .addPayment(wsId: wd.workspace.id, cpId: cpId!, date: toBiz(date), paise: paise, mode: mode, note: note.text),
      success: l.paymentSaved(formatRupees(paise)),
    );
    if (ok) nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const SizedBox(height: 200);
    final isSupplier = wd.role == Role.supplier;
    final s = widget.suggestedPaise;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(isSupplier ? l.paymentReceivedTitle : l.paymentMadeTitle, style: t.textTheme.titleLarge),
            const SizedBox(height: 16),
            if (widget.counterparty == null)
              DropdownButtonFormField<String>(
                initialValue: cpId,
                isExpanded: true,
                decoration: InputDecoration(labelText: context.counterpartyNoun(wd.role)),
                items: [
                  for (final c in wd.counterparties.where((c) => !c.isMirror))
                    DropdownMenuItem(
                      value: c.id,
                      child: Text(wd.labelOf(c), overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (v) => setState(() => cpId = v),
              )
            else
              Row(
                children: [
                  Avatar(widget.counterparty!.name, radius: 16),
                  const SizedBox(width: 10),
                  Expanded(child: Text(wd.labelOf(widget.counterparty!), style: t.textTheme.titleMedium)),
                ],
              ),
            const SizedBox(height: 16),
            RupeeField(controller: amount, label: l.amount, autofocus: s == null || s <= 0),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (s != null && s > 0)
                  ActionChip(
                    avatar: const Icon(Icons.done_all, size: 18),
                    label: Text(l.fullDue(formatRupees(s))),
                    onPressed: () => setState(() => amount.text = rupeesInput(s)),
                  ),
                for (final v in [10000, 50000, 100000])
                  ActionChip(
                    label: Text(formatRupees(v)),
                    onPressed: () => setState(() => amount.text = rupeesInput(v)),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(l.paymentMode, style: t.textTheme.titleMedium),
            const SizedBox(height: 8),
            Row(
              children: [
                for (final (value, label, icon) in [
                  ('cash', l.modeCash, Icons.payments_outlined),
                  ('upi', l.modeUpi, Icons.qr_code_2),
                  ('bank', l.modeBank, Icons.account_balance_outlined),
                  ('other', l.modeOther, Icons.more_horiz),
                ]) ...[
                  if (value != 'cash') const SizedBox(width: 8),
                  Expanded(
                    child: _ModeTile(
                      label: label,
                      icon: icon,
                      selected: mode == value,
                      onTap: () => setState(() => mode = value),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: Text(l.date),
              subtitle: Text(context.fmtDay(date)),
              trailing: const Icon(Icons.edit_calendar_outlined),
              onTap: () async {
                final d = await pickPastDate(context, date);
                if (d != null) setState(() => date = d);
              },
            ),
            TextField(
              controller: note,
              decoration: InputDecoration(labelText: l.noteOptional),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(58)),
              onPressed: cpId == null ? null : _save,
              icon: const Icon(Icons.check),
              label: Text(l.savePayment),
            ),
            const SizedBox(height: 8),
            Text(
              l.paymentDisclaimer,
              textAlign: TextAlign.center,
              style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

/// One payment mode: icon above its name, large enough to tap easily and
/// never squeezed, whatever the language.
class _ModeTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _ModeTile({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final fg = selected ? t.colorScheme.onPrimaryContainer : t.colorScheme.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: selected ? t.colorScheme.primaryContainer : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? t.colorScheme.primary : t.colorScheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: fg),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: t.textTheme.labelLarge?.copyWith(
                      color: fg,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
