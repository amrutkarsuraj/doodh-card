import 'package:flutter/material.dart';
import 'package:sqlite3/sqlite3.dart' show SqliteException;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/l10n_ext.dart';
import '../app/theme.dart';
import '../core/billing.dart';
import '../core/money.dart';
import '../core/schedule.dart';
import '../data/models.dart';
import '../data/repository.dart';

/// Renders an AsyncValue without flashing a spinner on background refreshes.
class AsyncView<T> extends StatelessWidget {
  final AsyncValue<T> value;
  final Widget Function(T data) builder;
  final Widget? loading;
  const AsyncView({super.key, required this.value, required this.builder, this.loading});

  @override
  Widget build(BuildContext context) => value.when(
    skipLoadingOnReload: true,
    skipLoadingOnRefresh: true,
    data: builder,
    loading: () =>
        loading ??
        const Center(
          child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()),
        ),
    error: (e, _) => EmptyState(icon: Icons.error_outline, title: context.l.somethingWrong, message: '$e'),
  );
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final IconData? secondaryIcon;
  final VoidCallback? onSecondary;
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.secondaryLabel,
    this.secondaryIcon,
    this.onSecondary,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(color: t.colorScheme.primaryContainer, shape: BoxShape.circle),
              child: Icon(icon, size: 44, color: t.colorScheme.onPrimaryContainer),
            ),
            const SizedBox(height: 20),
            Text(title, style: t.textTheme.titleLarge, textAlign: TextAlign.center),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(onPressed: onAction, icon: const Icon(Icons.add), label: Text(actionLabel!)),
            ],
            if (secondaryLabel != null) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onSecondary,
                icon: Icon(secondaryIcon ?? Icons.link),
                label: Text(secondaryLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  final Widget? trailing;
  const SectionTitle(this.text, {super.key, this.trailing});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 20, 4, 10),
    child: Row(
      children: [
        Expanded(child: Text(text, style: Theme.of(context).textTheme.titleMedium)),
        ?trailing,
      ],
    ),
  );
}

/// Icon + word status pill (accessible: never colour only).
class StatusPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool dense;
  const StatusPill({super.key, required this.icon, required this.label, required this.color, this.dense = false});

  factory StatusPill.slot(BuildContext context, SlotState s, {bool dense = false}) {
    final l = context.l;
    return switch (s) {
      SlotState.delivered => StatusPill(
        icon: Icons.check_circle,
        label: l.delivered,
        color: AppColors.delivered,
        dense: dense,
      ),
      SlotState.skipped => StatusPill(
        icon: Icons.do_not_disturb_on,
        label: l.skipped,
        color: AppColors.skipped,
        dense: dense,
      ),
      SlotState.pending => StatusPill(icon: Icons.schedule, label: l.pending, color: AppColors.pending, dense: dense),
    };
  }

  factory StatusPill.balance(BuildContext context, StatementTotals t) => switch (t.status) {
    BalanceStatus.due => StatusPill(
      icon: Icons.arrow_upward,
      label: context.balanceLabel(t.status),
      color: AppColors.due,
    ),
    BalanceStatus.credit => StatusPill(
      icon: Icons.savings_outlined,
      label: context.balanceLabel(t.status),
      color: AppColors.credit,
    ),
    BalanceStatus.settled => StatusPill(
      icon: Icons.verified,
      label: context.balanceLabel(t.status),
      color: AppColors.delivered,
    ),
  };

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: dense ? 8 : 10, vertical: dense ? 3 : 5),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: dense ? 14 : 16, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: dense ? 12 : 13),
        ),
      ],
    ),
  );
}

class ShiftIcon extends StatelessWidget {
  final Shift? shift;
  final double size;
  const ShiftIcon(this.shift, {super.key, this.size = 22});
  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (shift) {
      Shift.morning => (Icons.wb_sunny_rounded, AppColors.morning),
      Shift.evening => (Icons.nightlight_round, AppColors.evening),
      null => (Icons.add_circle, Theme.of(context).colorScheme.primary),
    };
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)),
      child: Icon(icon, color: color, size: size),
    );
  }
}

/// Signed balance text: due in red, credit in teal, settled neutral.
class BalanceText extends StatelessWidget {
  final int closingPaise;
  final TextStyle? style;
  const BalanceText(this.closingPaise, {super.key, this.style});
  @override
  Widget build(BuildContext context) {
    final color = closingPaise > 0
        ? AppColors.due
        : closingPaise < 0
        ? AppColors.credit
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Text(
      formatRupees(closingPaise.abs()),
      style: (style ?? Theme.of(context).textTheme.titleMedium)?.copyWith(color: color, fontWeight: FontWeight.w800),
    );
  }
}

class Avatar extends StatelessWidget {
  final String name;
  final double radius;
  const Avatar(this.name, {super.key, this.radius = 22});
  static const _palette = [
    Color(0xFF0A7F4F),
    Color(0xFF2453A6),
    Color(0xFF8E24AA),
    Color(0xFFD84315),
    Color(0xFF3949AB),
    Color(0xFF2E7D32),
  ];
  @override
  Widget build(BuildContext context) {
    final c = _palette[name.hashCode.abs() % _palette.length];
    final initial = name.trim().isEmpty ? '?' : name.trim().characters.first.toUpperCase();
    return CircleAvatar(
      radius: radius,
      backgroundColor: c.withValues(alpha: 0.15),
      child: Text(
        initial,
        style: TextStyle(color: c, fontWeight: FontWeight.w800, fontSize: radius * 0.85),
      ),
    );
  }
}

/// Big summary tile used on dashboards.
class StatTile extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final IconData? icon;
  const StatTile({super.key, required this.label, required this.value, this.color, this.icon});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: color ?? t.colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                label,
                style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: t.textTheme.titleLarge?.copyWith(color: color, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

/// Banner for incomplete statements (PRD F07).
class WarningBanner extends StatelessWidget {
  final String text;
  final String? action;
  final VoidCallback? onAction;
  const WarningBanner({super.key, required this.text, this.action, this.onAction});
  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.pending.withValues(alpha: 0.12),
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onAction,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: AppColors.pending),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            if (action != null)
              Text(
                action!,
                style: const TextStyle(color: AppColors.pending, fontWeight: FontWeight.w800),
              ),
          ],
        ),
      ),
    ),
  );
}

class MonthSwitcher extends StatelessWidget {
  final DateTime month;
  final ValueChanged<DateTime> onChanged;
  final bool allowFuture;
  const MonthSwitcher({super.key, required this.month, required this.onChanged, this.allowFuture = false});
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCurrent = month.year == now.year && month.month == now.month;
    return Row(
      children: [
        IconButton.filledTonal(
          tooltip: context.l.previousMonth,
          onPressed: () => onChanged(DateTime(month.year, month.month - 1)),
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: Text(
            context.fmtMonth(month),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        IconButton.filledTonal(
          tooltip: context.l.nextMonth,
          onPressed: isCurrent && !allowFuture ? null : () => onChanged(DateTime(month.year, month.month + 1)),
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

/// Runs a mutation, shows a friendly message, never claims success before the
/// DB transaction completes (PRD F03).
Future<bool> runAction(BuildContext context, Future<void> Function() action, {String? success}) async {
  final messenger = ScaffoldMessenger.of(context);
  final l = context.l;
  try {
    await action();
    if (success != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(child: Text(success)),
              ],
            ),
            duration: const Duration(seconds: 2),
          ),
        );
    }
    return true;
  } on ValidationError catch (e) {
    final msg = switch (e.code) {
      'future' => l.errFuture,
      'quantity' => l.errQuantity,
      'rate' => l.errRate,
      'amount' => l.errAmount,
      'name' => l.errName,
      'linked' => l.errLinkedReadOnly,
      _ => l.somethingWrong,
    };
    messenger.showSnackBar(SnackBar(content: Text(msg), backgroundColor: AppColors.due));
    return false;
  } catch (e, st) {
    // Never show raw SQL or stack traces to users; keep details in the log.
    debugPrint('runAction failed: $e\n$st');
    final msg = e is SqliteException ? l.errDatabase : l.errTryAgain;
    messenger.showSnackBar(SnackBar(content: Text(msg), backgroundColor: AppColors.due));
    return false;
  }
}

Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirm,
  bool destructive = false,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message, style: Theme.of(ctx).textTheme.bodyLarge),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(ctx.l.cancel)),
        FilledButton(
          style: destructive ? FilledButton.styleFrom(backgroundColor: AppColors.due) : null,
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirm),
        ),
      ],
    ),
  );
  return ok ?? false;
}

/// Quantity stepper with big −/+ buttons and quick picks (0.25 L steps).
class QuantityStepper extends StatelessWidget {
  final int ml;
  final ValueChanged<int> onChanged;
  final bool allowZero;
  final List<int> quick;
  const QuantityStepper({
    super.key,
    required this.ml,
    required this.onChanged,
    this.allowZero = true,
    this.quick = const [500, 1000, 1500, 2000],
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final minMl = allowZero ? 0 : 250;
    return Column(
      children: [
        Row(
          children: [
            _RoundBtn(
              icon: Icons.remove,
              onTap: ml > minMl ? () => onChanged((ml - 250).clamp(minMl, maxDeliveryMl)) : null,
              label: context.l.decrease,
            ),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final v = await _typeQuantity(context, ml);
                  if (v != null) onChanged(v);
                },
                child: Column(
                  children: [
                    Text(litresInput(ml), style: t.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800)),
                    Text(
                      context.l.litres,
                      style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
            _RoundBtn(
              icon: Icons.add,
              onTap: ml < maxDeliveryMl ? () => onChanged(ml + 250) : null,
              label: context.l.increase,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (final q in quick)
              ChoiceChip(label: Text(formatLitres(q)), selected: ml == q, onSelected: (_) => onChanged(q)),
          ],
        ),
      ],
    );
  }

  static Future<int?> _typeQuantity(BuildContext context, int ml) async {
    final c = TextEditingController(text: litresInput(ml));
    return showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l.quantityInLitres),
        content: TextField(
          controller: c,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(suffixText: 'L'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ctx.l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, parseLitresToMl(c.text)), child: Text(ctx.l.ok)),
        ],
      ),
    );
  }
}

class _RoundBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final String label;
  const _RoundBtn({required this.icon, required this.onTap, required this.label});
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: IconButton.filledTonal(
      onPressed: onTap,
      iconSize: 30,
      style: IconButton.styleFrom(minimumSize: const Size(64, 64)),
      icon: Icon(icon),
    ),
  );
}

/// Rupee input with ₹ prefix.
class RupeeField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? helper;
  final bool autofocus;
  const RupeeField({super.key, required this.controller, required this.label, this.helper, this.autofocus = false});
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    autofocus: autofocus,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    style: Theme.of(context).textTheme.titleLarge,
    decoration: InputDecoration(labelText: label, prefixText: '₹ ', helperText: helper),
  );
}

/// Pick a date not later than today.
Future<DateTime?> pickPastDate(BuildContext context, DateTime initial, {DateTime? first, DateTime? last}) =>
    showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first ?? DateTime(2020),
      lastDate: last ?? DateTime.now(),
    );
