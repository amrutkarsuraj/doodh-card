import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../../sync/sync_providers.dart';
import '../counterparty/counterparty_form.dart';
import '../link/link_screens.dart';
import 'delivery_sheet.dart';
import 'slot_widgets.dart';

class CustomerTodayScreen extends ConsumerWidget {
  final void Function(int tab) onNavigate;
  const CustomerTodayScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final date = ref.watch(selectedDateProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle),
        actions: [
          if (cloudAvailable)
            IconButton(
              tooltip: l.joinWithCode,
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const JoinWithCodeScreen())),
              icon: const Icon(Icons.add_link),
            ),
        ],
      ),
      body: AsyncView(
        value: ref.watch(workspaceDataProvider),
        builder: (wd) {
          if (wd == null) return const SizedBox();
          if (wd.counterparties.isEmpty) {
            return EmptyState(
              icon: Icons.local_drink_outlined,
              title: l.emptyCustomerTitle,
              message: l.emptyCustomerMessage,
              actionLabel: l.addSupplier,
              onAction: () => openCounterpartyForm(context),
              secondaryLabel: cloudAvailable ? l.joinWithCode : null,
              secondaryIcon: Icons.add_link,
              onSecondary: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const JoinWithCodeScreen())),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            children: [
              const DateStrip(),
              const SizedBox(height: 12),
              _MonthCard(onTap: () => onNavigate(2)),
              _EarlierPendingBanner(onTap: () => onNavigate(1)),
              SectionTitle(date == today() ? l.todaysMilk : l.milkOn(context.fmtDay(date))),
              _DaySlots(date: date),
              if (wd.editable.isNotEmpty) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => showDeliverySheet(
                    context,
                    date: date,
                    extra: true,
                    counterparty: wd.editable.length == 1 ? wd.editable.first : null,
                  ),
                  icon: const Icon(Icons.add),
                  label: Text(l.addExtraMilk),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _DaySlots extends ConsumerWidget {
  final DateTime date;
  const _DaySlots({required this.date});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    return AsyncView(
      value: ref.watch(daySlotsProvider(date)),
      builder: (slots) {
        if (slots.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.event_available_outlined),
                  const SizedBox(width: 12),
                  Expanded(child: Text(l.noMilkScheduled)),
                ],
              ),
            ),
          );
        }
        final groups = <String, List<SlotView>>{};
        for (final s in slots) {
          groups.putIfAbsent(s.cp.id, () => []).add(s);
        }
        return Column(
          children: [
            for (final g in groups.values) ...[_CounterpartySlotsCard(slots: g), const SizedBox(height: 12)],
          ],
        );
      },
    );
  }
}

class _CounterpartySlotsCard extends StatelessWidget {
  final List<SlotView> slots;
  const _CounterpartySlotsCard({required this.slots});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cp = slots.first.cp;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Avatar(cp.name, radius: 18),
                const SizedBox(width: 10),
                Expanded(child: Text(cp.name, style: t.textTheme.titleMedium)),
                Chip(visualDensity: VisualDensity.compact, label: Text(context.milkType(slots.first.item.item.type))),
              ],
            ),
            const Divider(height: 20),
            for (var i = 0; i < slots.length; i++) ...[if (i > 0) const Divider(height: 1), SlotRow(slot: slots[i])],
          ],
        ),
      ),
    );
  }
}

/// Blue hero card: month total, paid and what is owed.
class _MonthCard extends ConsumerWidget {
  final VoidCallback onTap;
  const _MonthCard({required this.onTap});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final month = monthStart(today());
    final totals = ref.watch(monthTotalsProvider(month)).valueOrNull ?? const {};
    final sum = totals.values.fold(StatementTotals.zero, (a, b) => a + b);
    final portfolio = PortfolioTotals.of(totals.values);
    final scheme = Theme.of(context).colorScheme;
    final on = scheme.onPrimary;
    TextStyle s(double size, [FontWeight w = FontWeight.w600]) => TextStyle(color: on, fontSize: size, fontWeight: w);

    return Material(
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [scheme.primary, Color.lerp(scheme.primary, Colors.black, 0.25)!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(l.monthBill(context.fmtMonthName(month)), style: s(15))),
                  Icon(Icons.chevron_right, color: on),
                ],
              ),
              const SizedBox(height: 4),
              Text(formatRupees(sum.chargesPaise), style: s(34, FontWeight.w800)),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _HeroStat(label: l.milk, value: formatLitres(sum.volumeMl), color: on),
                  ),
                  Expanded(
                    child: _HeroStat(label: l.paid, value: formatRupees(sum.netPaymentsPaise), color: on),
                  ),
                  Expanded(
                    child: portfolio.totalDuePaise > 0 || portfolio.totalCreditPaise == 0
                        ? _HeroStat(label: l.toPay, value: formatRupees(portfolio.totalDuePaise), color: on)
                        : _HeroStat(label: l.advance, value: formatRupees(portfolio.totalCreditPaise), color: on),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label, value;
  final Color color;
  const _HeroStat({required this.label, required this.value, required this.color});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: TextStyle(color: color.withValues(alpha: 0.8), fontSize: 13)),
      FittedBox(
        child: Text(
          value,
          style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w800),
        ),
      ),
    ],
  );
}

class _EarlierPendingBanner extends ConsumerWidget {
  final VoidCallback onTap;
  const _EarlierPendingBanner({required this.onTap});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const SizedBox();
    final month = monthStart(today());
    final pending = ref.watch(monthPendingProvider(month)).valueOrNull ?? const {};
    final todaySlots = ref.watch(daySlotsProvider(today())).valueOrNull ?? const [];
    final todayPending = todaySlots.where((s) => s.state == SlotState.pending && s.expectedMl != null).length;
    final earlier = pending.values.fold(0, (a, b) => a + b) - todayPending;
    if (earlier <= 0) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: WarningBanner(text: context.l.earlierPending(earlier), action: context.l.review, onAction: onTap),
    );
  }
}
