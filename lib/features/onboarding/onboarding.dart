import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../data/models.dart';
import '../../state/providers.dart';

/// Step 1: language. Big, script-native tiles so non-English readers can
/// recognise their language without reading English.
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final repo = ref.read(repoProvider);
    Widget tile(String code, String name, String sample) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => repo.setLanguage(code),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: t.textTheme.headlineSmall),
                      Text(sample, style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_rounded, color: t.colorScheme.primary, size: 28),
              ],
            ),
          ),
        ),
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 8),
            Center(
              child: Image.asset('assets/brand/logo_full.png', width: 240, semanticLabel: 'DudhCard दूधकार्ड'),
            ),
            const SizedBox(height: 20),
            Text(
              'भाषा निवडा · भाषा चुनें · Choose language',
              textAlign: TextAlign.center,
              style: t.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            tile('mr', 'मराठी', 'आपल्या घरचा दुधाचा हिशोब'),
            tile('hi', 'हिंदी', 'आपके घर का दूध का हिसाब'),
            tile('en', 'English', 'Your family\'s milk notebook'),
          ],
        ),
      ),
    );
  }
}

/// Step 2: role. Two large illustrated choices; supplier asks for an
/// optional business name. No login, no OTP.
class RoleScreen extends ConsumerWidget {
  const RoleScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final repo = ref.read(repoProvider);

    Widget choice({
      required IconData icon,
      required Color color,
      required String title,
      required String body,
      required VoidCallback onTap,
    }) => Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: t.textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(body, style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l.language,
          icon: const Icon(Icons.translate),
          onPressed: () =>
              ref.read(databaseProvider).customStatement('UPDATE app_settings SET language = NULL WHERE id = 1'),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            Text(l.roleQuestion, style: t.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(l.roleHelp, style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant)),
            const SizedBox(height: 24),
            choice(
              icon: Icons.home_rounded,
              color: const Color(0xFF0A7F4F),
              title: l.roleCustomerTitle,
              body: l.roleCustomerBody,
              onTap: () => repo.activateRole(Role.customer),
            ),
            const SizedBox(height: 14),
            choice(
              icon: Icons.local_shipping_rounded,
              color: const Color(0xFF2453A6),
              title: l.roleSupplierTitle,
              body: l.roleSupplierBody,
              onTap: () async {
                final name = await askBusinessName(context);
                if (name != null) await repo.activateRole(Role.supplier, displayName: name);
              },
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Icon(Icons.lock_outline, color: t.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(child: Text(l.noLoginNote, style: t.textTheme.bodyMedium)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Future<String?> askBusinessName(BuildContext context) {
  final c = TextEditingController();
  final l = context.l;
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.businessName),
      content: TextField(
        controller: c,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(hintText: l.businessNameHint, helperText: l.optional),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(l.continueLabel)),
      ],
    ),
  );
}
