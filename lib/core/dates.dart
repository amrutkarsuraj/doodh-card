/// Business dates are local calendar dates stored as `YYYY-MM-DD` (PRD §6).
/// ISO strings compare correctly with `compareTo`.
typedef BizDate = String;

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

BizDate toBiz(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime fromBiz(BizDate s) {
  final p = s.split('-');
  return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
}

DateTime today() => dateOnly(DateTime.now());
BizDate todayBiz() => toBiz(today());

DateTime monthStart(DateTime d) => DateTime(d.year, d.month);
DateTime nextMonth(DateTime d) => DateTime(d.year, d.month + 1);
DateTime prevMonth(DateTime d) => DateTime(d.year, d.month - 1);
int daysInMonth(DateTime d) => DateTime(d.year, d.month + 1, 0).day;

DateTime addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

bool isFuture(DateTime d) => dateOnly(d).isAfter(today());

/// Weekday mask: bit 0 = Monday … bit 6 = Sunday. 127 = every day.
const int everyDayMask = 127;
bool maskHas(int mask, DateTime d) => (mask >> (d.weekday - 1)) & 1 == 1;
