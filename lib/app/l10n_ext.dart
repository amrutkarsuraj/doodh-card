import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/billing.dart';
import '../core/dates.dart';
import '../core/schedule.dart';
import '../data/models.dart';
import '../l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l => AppLocalizations.of(this);
  String get localeName => Localizations.localeOf(this).languageCode;

  String fmtDay(DateTime d) => DateFormat('EEE, d MMM', localeName).format(d);
  String fmtDate(BizDate d) => DateFormat('d MMM yyyy', localeName).format(fromBiz(d));
  String fmtShortDate(BizDate d) => DateFormat('d MMM', localeName).format(fromBiz(d));
  String fmtMonth(DateTime d) => DateFormat('MMMM yyyy', localeName).format(d);
  String fmtMonthName(DateTime d) => DateFormat('MMMM', localeName).format(d);

  String milkType(String type) => switch (type) {
    'cow' => l.milkCow,
    'buffalo' => l.milkBuffalo,
    'mixed' => l.milkMixed,
    'packet' => l.milkPacket,
    _ => l.milkOther,
  };

  String shiftName(Shift? s) => switch (s) {
    Shift.morning => l.morning,
    Shift.evening => l.evening,
    null => l.extra,
  };

  String payMode(String m) => switch (m) {
    'cash' => l.modeCash,
    'upi' => l.modeUpi,
    'bank' => l.modeBank,
    _ => l.modeOther,
  };

  /// Role-aware noun for the other party.
  String counterpartyNoun(Role role) => role == Role.customer ? l.supplier : l.customer;
  String counterpartyNounPlural(Role role) => role == Role.customer ? l.suppliers : l.customers;

  String balanceLabel(BalanceStatus s) => switch (s) {
    BalanceStatus.due => l.statusDue,
    BalanceStatus.settled => l.statusSettled,
    BalanceStatus.credit => l.statusCredit,
  };

  /// Short weekday initials Monday..Sunday in the current locale.
  List<String> weekdayInitials() {
    final f = DateFormat('EEEEE', localeName);
    return [for (var i = 0; i < 7; i++) f.format(DateTime(2024, 1, 1 + i))];
  }
}
