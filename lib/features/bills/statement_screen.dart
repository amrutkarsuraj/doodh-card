import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/billing.dart';
import '../../core/dates.dart';
import '../../core/money.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../payments/payment_sheet.dart';

/// Itemised monthly statement (PRD S14 / V13).
class StatementScreen extends ConsumerStatefulWidget {
  final String cpId;
  final DateTime month;
  const StatementScreen({super.key, required this.cpId, required this.month});
  @override
  ConsumerState<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends ConsumerState<StatementScreen> {
  late DateTime month = widget.month;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    final cp = wd?.byId[widget.cpId];
    if (wd == null || cp == null) return const Scaffold();
    final supplier = wd.role == Role.supplier;
    final pending = ref.watch(monthPendingProvider(month)).valueOrNull?[cp.id] ?? 0;
    final data = ref.watch(statementProvider((cp.id, month)));

    return Scaffold(
      appBar: AppBar(
        title: Text(wd.labelOf(cp)),
        actions: [
          if (data.valueOrNull != null)
            IconButton(
              tooltip: l.share,
              icon: const Icon(Icons.share_outlined),
              onPressed: () => _share(context, wd, cp, data.value!.$1, data.value!.$2, pending),
            ),
        ],
      ),
      body: AsyncView(
        value: data,
        builder: (d) {
          final (totals, lines) = d;
          final isCurrent = month == monthStart(today());
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            children: [
              MonthSwitcher(month: month, onChanged: (m) => setState(() => month = m)),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      _Row(l.openingBalance, formatRupees(totals.openingPaise), sub: l.fromPreviousMonths),
                      _Row(
                        l.milkCharges,
                        '+ ${formatRupees(totals.chargesPaise)}',
                        sub: '${formatLitres(totals.volumeMl)} · ${l.deliveriesCount(totals.deliveredCount)}',
                      ),
                      _Row(
                        supplier ? l.paymentsReceived : l.paymentsMade,
                        '− ${formatRupees(totals.netPaymentsPaise)}',
                        color: AppColors.delivered,
                      ),
                      if (totals.adjustmentsPaise != 0)
                        _Row(
                          l.adjustments,
                          '${totals.adjustmentsPaise > 0 ? '+' : '−'} ${formatRupees(totals.adjustmentsPaise.abs())}',
                        ),
                      const Divider(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              totals.status == BalanceStatus.credit ? l.advance : (supplier ? l.toCollect : l.toPay),
                              style: t.textTheme.titleLarge,
                            ),
                          ),
                          BalanceText(totals.closingPaise, style: t.textTheme.headlineSmall),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Align(alignment: Alignment.centerRight, child: StatusPill.balance(context, totals)),
                    ],
                  ),
                ),
              ),
              if (pending > 0) ...[const SizedBox(height: 12), WarningBanner(text: l.incompleteWarning(pending))],
              if (!cp.isMirror && (isCurrent || totals.amountDuePaise > 0)) ...[
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => showPaymentSheet(context, counterparty: cp, suggestedPaise: totals.amountDuePaise),
                  icon: const Icon(Icons.currency_rupee),
                  label: Text(supplier ? l.recordPaymentReceived : l.recordPaymentMade),
                ),
              ],
              SectionTitle(l.details),
              if (lines.isEmpty)
                Card(
                  child: Padding(padding: const EdgeInsets.all(16), child: Text(l.noEntriesThisMonth)),
                ),
              if (lines.isNotEmpty)
                Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < lines.length; i++) ...[
                        if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),
                        _LineTile(line: lines[i], wsId: wd.workspace.id),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                l.statementDisclaimer,
                textAlign: TextAlign.center,
                style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _share(
    BuildContext context,
    WorkspaceData wd,
    CounterpartyView cp,
    StatementTotals totals,
    List<StatementLine> lines,
    int pending,
  ) async {
    final l = context.l;
    final b = StringBuffer()
      ..writeln('🥛 ${l.appTitle} — ${wd.labelOf(cp)}')
      ..writeln(context.fmtMonth(month))
      ..writeln()
      ..writeln('${l.openingBalance}: ${formatRupees(totals.openingPaise)}')
      ..writeln('${l.milkCharges}: ${formatRupees(totals.chargesPaise)} (${formatLitres(totals.volumeMl)})')
      ..writeln(
        '${wd.role == Role.supplier ? l.paymentsReceived : l.paymentsMade}: ${formatRupees(totals.netPaymentsPaise)}',
      );
    if (totals.adjustmentsPaise != 0) b.writeln('${l.adjustments}: ${formatRupees(totals.adjustmentsPaise)}');
    b.writeln('${context.balanceLabel(totals.status)}: ${formatRupees(totals.closingPaise.abs())}');
    if (pending > 0) {
      b
        ..writeln()
        ..writeln('⚠ ${l.incompleteWarning(pending)}');
    }
    b
      ..writeln()
      ..writeln('${l.details}:');
    for (final x in lines) {
      final date = context.fmtShortDate(x.date);
      b.writeln(switch (x.kind) {
        'payment' => '$date  ${l.payment} (${context.payMode(x.title)})  −${formatRupees(-x.amountPaise)}',
        'skipped' => '$date  ${context.shiftName(x.shift)}  ${l.notTaken}',
        'adjustment' => '$date  ${l.adjustments}: ${x.title}  ${formatRupees(x.amountPaise)}',
        'reversal' => '$date  ${l.refund}  +${formatRupees(x.amountPaise)}',
        _ =>
          '$date  ${context.shiftName(x.shift)}  ${formatLitres(x.volumeMl ?? 0)} × ${formatRupees(x.ratePaise ?? 0)} = ${formatRupees(x.amountPaise)}',
      });
    }
    b
      ..writeln()
      ..writeln(l.generatedOn(DateFormat('d MMM yyyy, h:mm a').format(DateTime.now())));
    await SharePlus.instance.share(ShareParams(text: b.toString(), subject: '${l.appTitle} — ${cp.name}'));
  }
}

class _Row extends StatelessWidget {
  final String label, value;
  final String? sub;
  final Color? color;
  const _Row(this.label, this.value, {this.sub, this.color});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: t.textTheme.bodyLarge),
                if (sub != null)
                  Text(sub!, style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          Text(value, style: t.textTheme.titleMedium?.copyWith(color: color)),
        ],
      ),
    );
  }
}

class _LineTile extends ConsumerWidget {
  final StatementLine line;
  final String wsId;
  const _LineTile({required this.line, required this.wsId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final x = line;
    final (icon, color) = switch (x.kind) {
      'payment' => (Icons.currency_rupee, AppColors.delivered),
      'skipped' => (Icons.do_not_disturb_on, AppColors.skipped),
      'adjustment' => (Icons.tune, t.colorScheme.primary),
      'reversal' => (Icons.undo, AppColors.due),
      'extra' => (Icons.add_circle, t.colorScheme.primary),
      _ => (
        x.shift?.name == 'evening' ? Icons.nightlight_round : Icons.wb_sunny_rounded,
        x.shift?.name == 'evening' ? AppColors.evening : AppColors.morning,
      ),
    };
    final title = switch (x.kind) {
      'payment' => '${l.payment} · ${context.payMode(x.title)}',
      'skipped' => '${context.shiftName(x.shift)} · ${l.notTaken}',
      'adjustment' => '${l.adjustments} · ${x.title}',
      'reversal' => l.refund,
      'extra' => '${l.extra} · ${formatLitres(x.volumeMl ?? 0)} × ${formatRupees(x.ratePaise ?? 0)}',
      _ => '${context.shiftName(x.shift)} · ${formatLitres(x.volumeMl ?? 0)} × ${formatRupees(x.ratePaise ?? 0)}',
    };
    final amount = x.kind == 'skipped'
        ? '—'
        : x.amountPaise < 0
        ? '− ${formatRupees(-x.amountPaise)}'
        : formatRupees(x.amountPaise);
    final removable = x.kind == 'payment' || x.kind == 'adjustment';

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      subtitle: Text(context.fmtDate(x.date)),
      trailing: Text(
        amount,
        style: t.textTheme.titleMedium?.copyWith(color: x.amountPaise < 0 ? AppColors.delivered : null),
      ),
      onLongPress: !removable ? null : () => _remove(context, ref),
      onTap: !removable ? null : () => _remove(context, ref),
    );
  }

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final l = context.l;
    final ok = await confirmDialog(
      context,
      title: line.kind == 'payment' ? l.deletePaymentTitle : l.deleteAdjustmentTitle,
      message: l.deleteLedgerMessage,
      confirm: l.delete,
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    final repo = ref.read(repoProvider);
    await runAction(
      context,
      () => line.kind == 'payment' ? repo.voidPayment(wsId, line.id!) : repo.voidAdjustment(wsId, line.id!),
      success: l.saved,
    );
  }
}
