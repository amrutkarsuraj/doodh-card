import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models.dart';
import '../features/onboarding/onboarding.dart';
import '../features/shell/shells.dart';
import '../l10n/app_localizations.dart';
import '../state/providers.dart';
import '../sync/sync_providers.dart';
import 'theme.dart';

class MilkDiaryApp extends ConsumerWidget {
  const MilkDiaryApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).valueOrNull;
    final lang = settings?.language;
    ref.watch(syncRunnerProvider); // link sync while signed in
    return MaterialApp(
      title: 'DudhCard',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: switch (settings?.themeMode) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      },
      locale: lang == null ? null : Locale(lang),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        if (settings?.largeText != true) return child!;
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.linear((mq.textScaler.scale(1) * 1.2).clamp(1.0, 2.0))),
          child: child!,
        );
      },
      home: const _Root(),
    );
  }
}

/// Decides between onboarding and the role-specific shell.
class _Root extends ConsumerWidget {
  const _Root();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final wd = ref.watch(workspaceDataProvider);
    return settings.when(
      loading: () => const _Splash(),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (s) {
        if (s.language == null) return const LanguageScreen();
        if (!s.onboardingComplete || s.activeWorkspaceId == null) return const RoleScreen();
        final data = wd.valueOrNull;
        if (data == null) return const _Splash();
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: data.role == Role.supplier
              ? const SupplierShell(key: ValueKey('supplier'))
              : const CustomerShell(key: ValueKey('customer')),
        );
      },
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Image.asset('assets/brand/icon_app.png', width: 120)));
}
