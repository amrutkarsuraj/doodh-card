import 'package:flutter/material.dart';

/// Visual language: DudhCard green on a soft off-white, big touch targets,
/// statuses always shown as icon + word (never colour alone).
class AppColors {
  static const brand = Color(0xFF0A7F4F); // DudhCard green (logo)
  static const brandDark = Color(0xFF0B5A33);
  static const brandLight = Color(0xFFA8E0A0);
  static const cream = Color(0xFFF7FAF6);
  static const delivered = Color(0xFF1E8E3E);
  static const skipped = Color(0xFF6B7280);
  static const pending = Color(0xFFB26A00);
  static const due = Color(0xFFC62828);
  static const credit = Color(0xFF00796B);
  static const morning = Color(0xFFF59E0B);
  static const evening = Color(0xFF5B5FC7);
}

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.brand,
    brightness: brightness,
    primary: dark ? const Color(0xFF7FD8A6) : AppColors.brand,
    surface: dark ? const Color(0xFF14161B) : AppColors.cream,
  );
  final base = ThemeData(useMaterial3: true, colorScheme: scheme, brightness: brightness);
  // base.textTheme has no sizes until MaterialApp localizes it; merge the M3
  // type scale now so derived styles (e.g. AppBar title) keep their size.
  final scale = Typography.material2021().englishLike.merge(base.textTheme);
  final text = scale.copyWith(
    headlineMedium: scale.headlineMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5),
    headlineSmall: scale.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
    titleLarge: scale.titleLarge?.copyWith(fontWeight: FontWeight.w700),
    titleMedium: scale.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 17),
    bodyLarge: scale.bodyLarge?.copyWith(fontSize: 17),
    bodyMedium: scale.bodyMedium?.copyWith(fontSize: 15),
    labelLarge: scale.labelLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
  const minSize = Size(48, 52);
  return base.copyWith(
    textTheme: text,
    scaffoldBackgroundColor: scheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: text.titleLarge?.copyWith(color: scheme.onSurface),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: dark ? const Color(0xFF1E2128) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: minSize, shape: shape, textStyle: text.labelLarge),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(minimumSize: minSize, shape: shape, textStyle: text.labelLarge),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(minimumSize: const Size(48, 48), shape: shape, textStyle: text.labelLarge),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: dark ? const Color(0xFF1E2128) : Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    chipTheme: base.chipTheme.copyWith(
      labelStyle: text.bodyLarge,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: WidgetStatePropertyAll(text.labelMedium?.copyWith(fontSize: 13, fontWeight: FontWeight.w600)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      showDragHandle: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    ),
    snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating, shape: shape),
  );
}
