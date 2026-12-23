import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../data/models.dart';
import '../../sync/sync_providers.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../counterparty/counterparty_list.dart';
import '../onboarding/onboarding.dart';
import 'backup_screen.dart';
import 'cloud_sync_screen.dart';
import 'reports_screen.dart';
import 'routes_screen.dart';

/// Customer "Settings" tab and supplier "More" tab.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final t = Theme.of(context);
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    final settings = ref.watch(settingsProvider).valueOrNull;
    if (wd == null || settings == null) return const Scaffold();
    final repo = ref.read(repoProvider);
    final supplier = wd.role == Role.supplier;
    final cloudOn = cloudAvailable;
    final account = ref.watch(cloudAccountProvider).valueOrNull;

    Widget group(String title, List<Widget> children) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(title),
        Card(child: Column(children: children)),
      ],
    );

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: Text(supplier ? l.more : l.settings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
        children: [
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 26,
                child: Icon(supplier ? Icons.local_shipping_outlined : Icons.home_outlined, size: 28),
              ),
              title: Text(
                supplier ? (wd.workspace.displayName.isEmpty ? l.myBusiness : wd.workspace.displayName) : l.myHousehold,
                style: t.textTheme.titleMedium,
              ),
              subtitle: Text(supplier ? l.supplierMode : l.customerMode),
              trailing: supplier ? const Icon(Icons.edit_outlined) : null,
              onTap: !supplier
                  ? null
                  : () async {
                      final c = TextEditingController(text: wd.workspace.displayName);
                      final name = await showDialog<String>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text(l.businessName),
                          content: TextField(controller: c, autofocus: true),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
                            FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(l.save)),
                          ],
                        ),
                      );
                      if (name != null) await repo.renameWorkspace(wd.workspace.id, name);
                    },
            ),
          ),
          if (supplier)
            group(l.business, [
              ListTile(
                leading: const Icon(Icons.bar_chart),
                title: Text(l.reports),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen())),
              ),
              ListTile(
                leading: const Icon(Icons.alt_route),
                title: Text(l.routes),
                subtitle: Text(l.routesHelp),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutesScreen())),
              ),
            ])
          else
            group(l.milk, [
              ListTile(
                leading: const Icon(Icons.storefront_outlined),
                title: Text(l.mySuppliers),
                subtitle: Text(l.countActive(wd.active.length)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CounterpartyListScreen(showBack: true)),
                ),
              ),
            ]),
          group(l.appearance, [
            ListTile(
              leading: const Icon(Icons.translate),
              title: Text(l.language),
              subtitle: Text(languageName(settings.language ?? 'en')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showDialog(
                context: context,
                builder: (ctx) => SimpleDialog(
                  title: Text(l.language),
                  children: [
                    for (final code in ['mr', 'hi', 'en'])
                      SimpleDialogOption(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        onPressed: () {
                          repo.setLanguage(code);
                          Navigator.pop(ctx);
                        },
                        child: Row(
                          children: [
                            Expanded(child: Text(languageName(code), style: Theme.of(ctx).textTheme.titleMedium)),
                            if (settings.language == code) const Icon(Icons.check),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.text_increase),
              title: Text(l.largeText),
              subtitle: Text(l.largeTextHelp),
              value: settings.largeText,
              onChanged: repo.setLargeText,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'system', label: Text(l.themeAuto), icon: const Icon(Icons.brightness_auto)),
                  ButtonSegment(value: 'light', label: Text(l.themeLight), icon: const Icon(Icons.light_mode)),
                  ButtonSegment(value: 'dark', label: Text(l.themeDark), icon: const Icon(Icons.dark_mode)),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (v) => repo.setThemeMode(v.first),
              ),
            ),
          ]),
          group(l.mode, [
            ListTile(
              leading: Icon(supplier ? Icons.home_outlined : Icons.local_shipping_outlined),
              title: Text(supplier ? l.switchToCustomer : l.switchToSupplier),
              subtitle: Text(l.switchHelp),
              trailing: const Icon(Icons.swap_horiz),
              onTap: () async {
                final target = supplier ? Role.customer : Role.supplier;
                final existing = await repo.workspaceForRole(target);
                var name = '';
                if (existing == null && target == Role.supplier && context.mounted) {
                  final n = await askBusinessName(context);
                  if (n == null) return;
                  name = n;
                }
                ref.read(selectedDateProvider.notifier).set(DateTime.now());
                await repo.activateRole(target, displayName: name);
              },
            ),
          ]),
          group(l.privacyAndData, [
            if (cloudOn)
              ListTile(
                leading: Icon(
                  account == null ? Icons.cloud_off_outlined : Icons.cloud_done_outlined,
                  color: account == null ? null : AppColors.delivered,
                ),
                title: Text(l.cloudSync),
                subtitle: Text(account == null ? l.cloudSyncOffSubtitle : l.cloudSyncOnSubtitle(account.accountId)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CloudSyncScreen())),
              ),
            ListTile(
              leading: Icon(
                Icons.settings_backup_restore,
                color: backupDue(settings.lastBackupAt) ? AppColors.pending : AppColors.delivered,
              ),
              title: Text(l.backupRestore),
              subtitle: Text(
                backupDue(settings.lastBackupAt)
                    ? l.backupNeededSubtitle
                    : '${l.lastBackupLabel}: ${lastBackupText(context, settings.lastBackupAt)}',
                style: backupDue(settings.lastBackupAt) ? const TextStyle(color: AppColors.pending) : null,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BackupScreen())),
            ),
            if (account == null)
              ListTile(
                leading: const Icon(Icons.lock_outline, color: AppColors.delivered),
                title: Text(l.dataOnPhone),
                subtitle: Text(l.dataOnPhoneHelp),
              ),
            ListTile(
              leading: const Icon(Icons.delete_forever_outlined, color: AppColors.due),
              title: Text(l.deleteModeData, style: const TextStyle(color: AppColors.due)),
              subtitle: Text(l.deleteModeDataHelp),
              onTap: () async {
                final ok = await confirmDialog(
                  context,
                  title: l.deleteModeDataTitle,
                  message: l.deleteModeDataMessage,
                  confirm: l.delete,
                  destructive: true,
                );
                if (!ok || !context.mounted) return;
                final again = await confirmDialog(
                  context,
                  title: l.areYouSure,
                  message: l.cannotUndo,
                  confirm: l.deleteForever,
                  destructive: true,
                );
                if (again) await repo.deleteWorkspace(wd.workspace.id);
              },
            ),
          ]),
          const SizedBox(height: 20),
          Center(child: Text('${l.appTitle} · v1.0.0', style: t.textTheme.bodySmall)),
        ],
      ),
    );
  }
}

String languageName(String code) => switch (code) {
  'mr' => 'मराठी',
  'hi' => 'हिंदी',
  _ => 'English',
};
