import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';

Future<void> openCounterpartyForm(BuildContext context, {CounterpartyView? edit}) =>
    Navigator.push(context, MaterialPageRoute(fullscreenDialog: true, builder: (_) => CounterpartyForm(edit: edit)));

const milkTypes = ['cow', 'buffalo', 'mixed', 'packet', 'custom'];

class CounterpartyForm extends ConsumerStatefulWidget {
  final CounterpartyView? edit;
  const CounterpartyForm({super.key, this.edit});
  @override
  ConsumerState<CounterpartyForm> createState() => _CounterpartyFormState();
}

enum _Opening { none, owes, advance }

class _CounterpartyFormState extends ConsumerState<CounterpartyForm> {
  late final TextEditingController name, phone, address, note;
  final rate = TextEditingController(text: '60');
  final openingAmount = TextEditingController();
  String type = 'cow';
  int morningMl = 1000;
  int eveningMl = 0;
  int mask = everyDayMask;
  DateTime start = today();
  String? routeId;
  _Opening opening = _Opening.none;
  bool saving = false;

  bool get isEdit => widget.edit != null;

  @override
  void initState() {
    super.initState();
    final c = widget.edit?.cp;
    name = TextEditingController(text: c?.name ?? '');
    phone = TextEditingController(text: c?.phone ?? '');
    address = TextEditingController(text: c?.address ?? '');
    note = TextEditingController(text: c?.note ?? '');
    routeId = c?.routeId;
    type = widget.edit?.primaryItem?.item.type ?? 'cow';
  }

  @override
  void dispose() {
    for (final c in [name, phone, address, note, rate, openingAmount]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save(WorkspaceData wd) async {
    final l = context.l;
    if (name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errName)));
      return;
    }
    final repo = ref.read(repoProvider);
    final nav = Navigator.of(context);
    setState(() => saving = true);
    bool ok;
    if (isEdit) {
      ok = await runAction(context, () async {
        await repo.updateCounterparty(
          widget.edit!.id,
          name: name.text,
          phone: phone.text,
          address: address.text,
          note: note.text,
          routeId: routeId,
        );
        final item = widget.edit!.primaryItem;
        if (item != null && item.item.type != type) await repo.setItemType(item.id, type);
      }, success: l.saved);
    } else {
      final r = parseRupeesToPaise(rate.text, max: maxRatePaisePerLitre);
      if (r == null) {
        setState(() => saving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errRate)));
        return;
      }
      if (morningMl == 0 && eveningMl == 0 || mask == 0) {
        setState(() => saving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errSchedule)));
        return;
      }
      var openingPaise = 0;
      if (opening != _Opening.none) {
        final v = parseRupeesToPaise(openingAmount.text);
        if (v == null || v == 0) {
          setState(() => saving = false);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.errAmount)));
          return;
        }
        openingPaise = opening == _Opening.owes ? v : -v;
      }
      ok = await runAction(
        context,
        () => repo.addCounterparty(
          wd.workspace.id,
          CounterpartyDraft(
            name: name.text,
            phone: phone.text,
            address: address.text,
            note: note.text,
            routeId: routeId,
            milkType: type,
            morningMl: morningMl,
            eveningMl: eveningMl,
            weekdayMask: mask,
            ratePaise: r,
            startDate: toBiz(start),
            openingBalancePaise: openingPaise,
          ),
        ),
        success: l.addedName(name.text.trim()),
      );
    }
    if (!mounted) return;
    setState(() => saving = false);
    if (ok) nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final supplier = wd.role == Role.supplier;
    final noun = context.counterpartyNoun(wd.role);
    final dupPhone =
        phone.text.trim().isNotEmpty &&
        wd.counterparties.any((c) => c.id != widget.edit?.id && c.cp.phone == phone.text.trim());

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? l.editName(noun) : (supplier ? l.addCustomer : l.addSupplier))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        children: [
          _Section(
            title: supplier ? l.customerDetails : l.supplierDetails,
            icon: Icons.person_outline,
            children: [
              TextField(
                controller: name,
                autofocus: !isEdit,
                textCapitalization: TextCapitalization.words,
                style: t.textTheme.titleMedium,
                decoration: InputDecoration(
                  labelText: '${l.name} *',
                  hintText: supplier ? l.customerNameHint : l.supplierNameHint,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: l.phoneOptional,
                  prefixIcon: const Icon(Icons.phone_outlined),
                  helperText: dupPhone ? l.duplicatePhoneWarning : null,
                ),
              ),
              if (supplier) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: address,
                  decoration: InputDecoration(
                    labelText: l.addressOptional,
                    prefixIcon: const Icon(Icons.home_outlined),
                  ),
                ),
                if (wd.routes.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    initialValue: routeId,
                    decoration: InputDecoration(labelText: l.route, prefixIcon: const Icon(Icons.alt_route)),
                    items: [
                      DropdownMenuItem(value: null, child: Text(l.unassigned)),
                      for (final r in wd.routes) DropdownMenuItem(value: r.id, child: Text(r.name)),
                    ],
                    onChanged: (v) => setState(() => routeId = v),
                  ),
                ],
              ],
              const SizedBox(height: 12),
              TextField(
                controller: note,
                decoration: InputDecoration(labelText: l.noteOptional),
              ),
            ],
          ),
          _Section(
            title: l.milkType,
            icon: Icons.local_drink_outlined,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final m in milkTypes)
                    ChoiceChip(
                      label: Text(context.milkType(m)),
                      selected: type == m,
                      onSelected: (_) => setState(() => type = m),
                    ),
                ],
              ),
            ],
          ),
          if (!isEdit) ...[
            _Section(
              title: l.dailyMilk,
              icon: Icons.schedule,
              children: [
                _ShiftQty(
                  label: l.morning,
                  icon: Icons.wb_sunny_rounded,
                  ml: morningMl,
                  onChanged: (v) => setState(() => morningMl = v),
                ),
                const Divider(height: 24),
                _ShiftQty(
                  label: l.evening,
                  icon: Icons.nightlight_round,
                  ml: eveningMl,
                  onChanged: (v) => setState(() => eveningMl = v),
                ),
                const SizedBox(height: 16),
                Text(l.whichDays, style: t.textTheme.titleSmall),
                const SizedBox(height: 8),
                WeekdayPicker(mask: mask, onChanged: (v) => setState(() => mask = v)),
              ],
            ),
            _Section(
              title: l.price,
              icon: Icons.currency_rupee,
              children: [
                RupeeField(controller: rate, label: l.ratePerLitre),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.event),
                  title: Text(l.startDate),
                  subtitle: Text(context.fmtDay(start)),
                  trailing: const Icon(Icons.edit_calendar_outlined),
                  onTap: () async {
                    final d = await pickPastDate(context, start, last: DateTime.now().add(const Duration(days: 60)));
                    if (d != null) setState(() => start = d);
                  },
                ),
              ],
            ),
            _Section(
              title: l.oldBalance,
              icon: Icons.account_balance_wallet_outlined,
              children: [
                Text(
                  supplier ? l.oldBalanceHelpSupplier : l.oldBalanceHelpCustomer,
                  style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SegmentedButton<_Opening>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: _Opening.none, label: Text(l.none)),
                    ButtonSegment(value: _Opening.owes, label: Text(supplier ? l.customerOwes : l.iOwe)),
                    ButtonSegment(value: _Opening.advance, label: Text(l.advance)),
                  ],
                  selected: {opening},
                  onSelectionChanged: (v) => setState(() => opening = v.first),
                ),
                if (opening != _Opening.none) ...[
                  const SizedBox(height: 12),
                  RupeeField(controller: openingAmount, label: l.amount),
                ],
              ],
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(58)),
            onPressed: saving ? null : () => _save(wd),
            icon: const Icon(Icons.check),
            label: Text(l.save),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const _Section({required this.title, required this.icon, required this.children});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium)),
              ],
            ),
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    ),
  );
}

/// Compact row: label + −/qty/+ (0 = none).
class _ShiftQty extends StatelessWidget {
  final String label;
  final IconData icon;
  final int ml;
  final ValueChanged<int> onChanged;
  const _ShiftQty({required this.label, required this.icon, required this.ml, required this.onChanged});
  @override
  Widget build(BuildContext context) => ShiftQtyRow(label: label, icon: icon, ml: ml, onChanged: onChanged);
}

class ShiftQtyRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final int ml;
  final ValueChanged<int> onChanged;
  const ShiftQtyRow({super.key, required this.label, required this.icon, required this.ml, required this.onChanged});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Row(
      children: [
        Icon(icon, color: icon == Icons.wb_sunny_rounded ? const Color(0xFFF59E0B) : const Color(0xFF5B5FC7)),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: t.textTheme.titleMedium)),
        IconButton.filledTonal(
          tooltip: context.l.decrease,
          onPressed: ml > 0 ? () => onChanged(ml - 250) : null,
          icon: const Icon(Icons.remove),
        ),
        SizedBox(
          width: 76,
          child: Text(
            ml == 0 ? context.l.noneShort : formatLitres(ml),
            textAlign: TextAlign.center,
            style: t.textTheme.titleMedium,
          ),
        ),
        IconButton.filledTonal(
          tooltip: context.l.increase,
          onPressed: ml < maxDeliveryMl ? () => onChanged(ml + 250) : null,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class WeekdayPicker extends StatelessWidget {
  final int mask;
  final ValueChanged<int> onChanged;
  const WeekdayPicker({super.key, required this.mask, required this.onChanged});
  @override
  Widget build(BuildContext context) {
    final names = context.weekdayInitials();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < 7; i++)
              SizedBox(
                width: 42,
                height: 42,
                child: FilterChip(
                  padding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.zero,
                  showCheckmark: false,
                  label: SizedBox(width: 40, child: Text(names[i], textAlign: TextAlign.center)),
                  selected: (mask >> i) & 1 == 1,
                  onSelected: (_) => onChanged(mask ^ (1 << i)),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        TextButton(
          onPressed: () => onChanged(everyDayMask),
          child: Text(mask == everyDayMask ? '✓ ${context.l.everyDay}' : context.l.everyDay),
        ),
      ],
    );
  }
}
