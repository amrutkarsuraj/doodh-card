import 'dates.dart';

enum Shift { morning, evening }

Shift shiftFromName(String s) => Shift.values.byName(s);

class RateVersion {
  final BizDate effectiveFrom;
  final int paisePerLitre;
  const RateVersion(this.effectiveFrom, this.paisePerLitre);
}

class ScheduleVersion {
  final Shift shift;
  final BizDate effectiveFrom;
  final int expectedMl;
  final int weekdayMask;
  final bool active;
  const ScheduleVersion({
    required this.shift,
    required this.effectiveFrom,
    required this.expectedMl,
    this.weekdayMask = everyDayMask,
    this.active = true,
  });
}

class PauseRange {
  final BizDate start; // inclusive
  final BizDate end; // inclusive
  const PauseRange(this.start, this.end);
  bool covers(BizDate d) => d.compareTo(start) >= 0 && d.compareTo(end) <= 0;
}

/// Everything needed to derive expected slots for one milk item.
/// Pending slots are never stored; they are derived (PRD §8).
class ItemPlan {
  final String itemId;
  final BizDate startDate;
  final BizDate? archivedFrom;
  final List<RateVersion> rates;
  final List<ScheduleVersion> schedules;
  final List<PauseRange> pauses;

  ItemPlan({
    required this.itemId,
    required this.startDate,
    this.archivedFrom,
    required List<RateVersion> rates,
    required List<ScheduleVersion> schedules,
    this.pauses = const [],
  }) : rates = [...rates]..sort((a, b) => a.effectiveFrom.compareTo(b.effectiveFrom)),
       schedules = [...schedules]..sort((a, b) => a.effectiveFrom.compareTo(b.effectiveFrom));

  bool isActiveOn(BizDate d) => d.compareTo(startDate) >= 0 && (archivedFrom == null || d.compareTo(archivedFrom!) < 0);

  bool isPausedOn(BizDate d) => pauses.any((p) => p.covers(d));

  /// Rate applicable on [d]: latest version with effectiveFrom <= d.
  int? rateOn(BizDate d) {
    int? r;
    for (final v in rates) {
      if (v.effectiveFrom.compareTo(d) <= 0) r = v.paisePerLitre;
    }
    return r;
  }

  RateVersion? nextRateChangeAfter(BizDate d) {
    for (final v in rates) {
      if (v.effectiveFrom.compareTo(d) > 0) return v;
    }
    return null;
  }

  ScheduleVersion? scheduleOn(Shift shift, BizDate d) {
    ScheduleVersion? s;
    for (final v in schedules) {
      if (v.shift == shift && v.effectiveFrom.compareTo(d) <= 0) s = v;
    }
    return s;
  }

  /// Expected quantity in ml for [shift] on [day], or null if nothing expected.
  int? expectedMl(Shift shift, DateTime day) {
    final d = toBiz(day);
    if (!isActiveOn(d) || isPausedOn(d)) return null;
    final s = scheduleOn(shift, d);
    if (s == null || !s.active || s.expectedMl <= 0) return null;
    if (!maskHas(s.weekdayMask, day)) return null;
    return s.expectedMl;
  }
}
