import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/billing.dart';
import '../core/database/database.dart';
import '../core/dates.dart';
import '../data/models.dart';
import '../data/repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('override in main'));
final repoProvider = Provider<LedgerRepository>((ref) => LedgerRepository(ref.watch(databaseProvider)));

final settingsProvider = StreamProvider<AppSetting>((ref) => ref.watch(repoProvider).watchSettings());

/// Ticks after every committed DB change so derived views recompute.
final ledgerTickProvider = StreamProvider<int>((ref) async* {
  var i = 0;
  yield i;
  await for (final _ in ref.watch(repoProvider).changes()) {
    yield ++i;
  }
});

final workspaceDataProvider = FutureProvider<WorkspaceData?>((ref) async {
  ref.watch(ledgerTickProvider);
  final s = await ref.watch(settingsProvider.future);
  final id = s.activeWorkspaceId;
  if (id == null) return null;
  return ref.watch(repoProvider).loadWorkspace(id);
});

Future<WorkspaceData> _wd(Ref ref) async {
  final WorkspaceData? wd = await ref.watch(workspaceDataProvider.future);
  return wd!;
}

final daySlotsProvider = FutureProvider.family<List<SlotView>, DateTime>((ref, day) async {
  final wd = await _wd(ref);
  return ref.watch(repoProvider).slotsForDay(wd, day);
});

/// Totals for every counterparty for the month containing [month].
final monthTotalsProvider = FutureProvider.family<Map<String, StatementTotals>, DateTime>((ref, month) async {
  final wd = await _wd(ref);
  final s = monthStart(month);
  return ref.watch(repoProvider).totalsByCounterparty(wd.workspace.id, toBiz(s), toBiz(nextMonth(s)));
});

final monthPendingProvider = FutureProvider.family<Map<String, int>, DateTime>((ref, month) async {
  final wd = await _wd(ref);
  final s = monthStart(month);
  return ref.watch(repoProvider).pendingCounts(wd, toBiz(s), toBiz(nextMonth(s)));
});

final calendarProvider = FutureProvider.family<Map<int, DayStatusSummary>, (DateTime, String?)>((ref, args) async {
  final wd = await _wd(ref);
  return ref.watch(repoProvider).monthDayStatus(wd, args.$1, counterpartyId: args.$2);
});

final statementProvider = FutureProvider.family<(StatementTotals, List<StatementLine>), (String, DateTime)>((
  ref,
  args,
) async {
  final wd = await _wd(ref);
  final s = monthStart(args.$2);
  return ref.watch(repoProvider).statement(wd, args.$1, toBiz(s), toBiz(nextMonth(s)));
});

final paymentsProvider = FutureProvider.family<List<Payment>, String?>((ref, cpId) async {
  final wd = await _wd(ref);
  return ref.watch(repoProvider).recentPayments(wd.workspace.id, cpId: cpId);
});

final pausesProvider = FutureProvider.family<List<PauseRow>, String>((ref, cpId) async {
  final wd = await _wd(ref);
  final cp = wd.byId[cpId];
  if (cp == null) return const [];
  return ref.watch(repoProvider).pausesFor(cp);
});

class SelectedDate extends Notifier<DateTime> {
  @override
  DateTime build() => today();
  void set(DateTime d) => state = dateOnly(d).isAfter(today()) ? today() : dateOnly(d);
  void shift(int days) => set(addDays(state, days));
}

final selectedDateProvider = NotifierProvider<SelectedDate, DateTime>(SelectedDate.new);
