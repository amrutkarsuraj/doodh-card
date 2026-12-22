import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app/app.dart';
import 'core/database/database.dart';
import 'state/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  // Keep plain digits everywhere so dates match amounts (₹ uses 0-9).
  for (final l in ['mr', 'hi']) {
    DateFormat.useNativeDigitsByDefaultFor(l, false);
  }
  final db = AppDatabase();
  runApp(ProviderScope(overrides: [databaseProvider.overrideWithValue(db)], child: const MilkDiaryApp()));
}
