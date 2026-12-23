import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('mr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'DudhCard'**
  String get appTitle;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get bills;

  /// No description provided for @bill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get bill;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @customers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customers;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @suppliers.
  ///
  /// In en, this message translates to:
  /// **'Milkmen'**
  String get suppliers;

  /// No description provided for @supplier.
  ///
  /// In en, this message translates to:
  /// **'Milkman'**
  String get supplier;

  /// No description provided for @collections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get collections;

  /// No description provided for @deliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get deliveries;

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// No description provided for @extra.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get extra;

  /// No description provided for @extraMilk.
  ///
  /// In en, this message translates to:
  /// **'Extra milk'**
  String get extraMilk;

  /// No description provided for @addExtraMilk.
  ///
  /// In en, this message translates to:
  /// **'Add extra milk'**
  String get addExtraMilk;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @deliveredAction.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get deliveredAction;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @partlyRecorded.
  ///
  /// In en, this message translates to:
  /// **'Partly done'**
  String get partlyRecorded;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @noDelivery.
  ///
  /// In en, this message translates to:
  /// **'No delivery'**
  String get noDelivery;

  /// No description provided for @notTaken.
  ///
  /// In en, this message translates to:
  /// **'Not taken'**
  String get notTaken;

  /// No description provided for @changed.
  ///
  /// In en, this message translates to:
  /// **'Changed'**
  String get changed;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @milk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get milk;

  /// No description provided for @litres.
  ///
  /// In en, this message translates to:
  /// **'litres'**
  String get litres;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @toPay.
  ///
  /// In en, this message translates to:
  /// **'To pay'**
  String get toPay;

  /// No description provided for @toCollect.
  ///
  /// In en, this message translates to:
  /// **'To collect'**
  String get toCollect;

  /// No description provided for @advance.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get advance;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @statusDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get statusDue;

  /// No description provided for @statusSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get statusSettled;

  /// No description provided for @statusCredit.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get statusCredit;

  /// No description provided for @todaysMilk.
  ///
  /// In en, this message translates to:
  /// **'Today\'s milk'**
  String get todaysMilk;

  /// No description provided for @milkOn.
  ///
  /// In en, this message translates to:
  /// **'Milk on {date}'**
  String milkOn(String date);

  /// No description provided for @monthBill.
  ///
  /// In en, this message translates to:
  /// **'{month} bill'**
  String monthBill(String month);

  /// No description provided for @noMilkScheduled.
  ///
  /// In en, this message translates to:
  /// **'No milk scheduled for this day.'**
  String get noMilkScheduled;

  /// No description provided for @gotQuantity.
  ///
  /// In en, this message translates to:
  /// **'Got {qty}'**
  String gotQuantity(String qty);

  /// No description provided for @markNotDelivered.
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get markNotDelivered;

  /// No description provided for @earlierPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 earlier delivery is not recorded} other{{count} earlier deliveries are not recorded}}'**
  String earlierPending(int count);

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @emptyCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your milkman'**
  String get emptyCustomerTitle;

  /// No description provided for @emptyCustomerMessage.
  ///
  /// In en, this message translates to:
  /// **'Add who brings your milk, how much and the rate. Then record milk with one tap every day.'**
  String get emptyCustomerMessage;

  /// No description provided for @emptySupplierTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first customer'**
  String get emptySupplierTitle;

  /// No description provided for @emptySupplierMessage.
  ///
  /// In en, this message translates to:
  /// **'Customers don\'t need the app. Add their name, daily milk and rate.'**
  String get emptySupplierMessage;

  /// No description provided for @addSupplier.
  ///
  /// In en, this message translates to:
  /// **'Add milkman'**
  String get addSupplier;

  /// No description provided for @addCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add customer'**
  String get addCustomer;

  /// No description provided for @howMuchMilk.
  ///
  /// In en, this message translates to:
  /// **'How much milk came?'**
  String get howMuchMilk;

  /// No description provided for @usualQuantity.
  ///
  /// In en, this message translates to:
  /// **'Usual: {qty}'**
  String usualQuantity(String qty);

  /// No description provided for @ratePerLitre.
  ///
  /// In en, this message translates to:
  /// **'Rate per litre'**
  String get ratePerLitre;

  /// No description provided for @newRatePerLitre.
  ///
  /// In en, this message translates to:
  /// **'New rate per litre'**
  String get newRatePerLitre;

  /// No description provided for @rateOneOffHelper.
  ///
  /// In en, this message translates to:
  /// **'Changes only this entry'**
  String get rateOneOffHelper;

  /// No description provided for @rateLine.
  ///
  /// In en, this message translates to:
  /// **'Rate {rate}/L · change'**
  String rateLine(String rate);

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @saveQuantity.
  ///
  /// In en, this message translates to:
  /// **'Save {qty}'**
  String saveQuantity(String qty);

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedSkipped.
  ///
  /// In en, this message translates to:
  /// **'Marked as not delivered'**
  String get savedSkipped;

  /// No description provided for @savedDelivered.
  ///
  /// In en, this message translates to:
  /// **'{qty} recorded'**
  String savedDelivered(String qty);

  /// No description provided for @resetToPending.
  ///
  /// In en, this message translates to:
  /// **'Clear this entry'**
  String get resetToPending;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear entry?'**
  String get resetTitle;

  /// No description provided for @resetMessage.
  ///
  /// In en, this message translates to:
  /// **'The slot will show as pending again and totals will update.'**
  String get resetMessage;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get reset;

  /// No description provided for @deleteExtraTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete extra milk'**
  String get deleteExtraTitle;

  /// No description provided for @deleteExtraMessage.
  ///
  /// In en, this message translates to:
  /// **'This extra line will be removed from the bill.'**
  String get deleteExtraMessage;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get increase;

  /// No description provided for @quantityInLitres.
  ///
  /// In en, this message translates to:
  /// **'Quantity in litres'**
  String get quantityInLitres;

  /// No description provided for @previousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDay;

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @somethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWrong;

  /// No description provided for @errFuture.
  ///
  /// In en, this message translates to:
  /// **'Future dates can\'t be recorded yet.'**
  String get errFuture;

  /// No description provided for @errQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid quantity (up to 100 L).'**
  String get errQuantity;

  /// No description provided for @errRate.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid rate, e.g. 60 or 62.50.'**
  String get errRate;

  /// No description provided for @errAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get errAmount;

  /// No description provided for @errName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get errName;

  /// No description provided for @errSchedule.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one shift quantity and one day.'**
  String get errSchedule;

  /// No description provided for @errAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Enter amount and reason.'**
  String get errAdjustment;

  /// No description provided for @paymentReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment received'**
  String get paymentReceivedTitle;

  /// No description provided for @paymentMadeTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment made'**
  String get paymentMadeTitle;

  /// No description provided for @fullDue.
  ///
  /// In en, this message translates to:
  /// **'Full due {amount}'**
  String fullDue(String amount);

  /// No description provided for @paymentMode.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get paymentMode;

  /// No description provided for @modeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get modeCash;

  /// No description provided for @modeUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get modeUpi;

  /// No description provided for @modeBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get modeBank;

  /// No description provided for @modeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get modeOther;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @savePayment.
  ///
  /// In en, this message translates to:
  /// **'Save payment'**
  String get savePayment;

  /// No description provided for @paymentSaved.
  ///
  /// In en, this message translates to:
  /// **'Payment of {amount} saved'**
  String paymentSaved(String amount);

  /// No description provided for @paymentDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is your own record. The app does not move or verify money.'**
  String get paymentDisclaimer;

  /// No description provided for @monthSales.
  ///
  /// In en, this message translates to:
  /// **'Month sales'**
  String get monthSales;

  /// No description provided for @salesToday.
  ///
  /// In en, this message translates to:
  /// **'Sales today'**
  String get salesToday;

  /// No description provided for @milkThisShift.
  ///
  /// In en, this message translates to:
  /// **'Milk this shift'**
  String get milkThisShift;

  /// No description provided for @stopsDone.
  ///
  /// In en, this message translates to:
  /// **'stops done'**
  String get stopsDone;

  /// No description provided for @allDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get allDone;

  /// No description provided for @allRoutes.
  ///
  /// In en, this message translates to:
  /// **'All routes'**
  String get allRoutes;

  /// No description provided for @unassigned.
  ///
  /// In en, this message translates to:
  /// **'No route'**
  String get unassigned;

  /// No description provided for @searchCustomer.
  ///
  /// In en, this message translates to:
  /// **'Search customer'**
  String get searchCustomer;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search name, phone, area or #'**
  String get searchHint;

  /// No description provided for @hideDone.
  ///
  /// In en, this message translates to:
  /// **'Hide done'**
  String get hideDone;

  /// No description provided for @noStopsThisShift.
  ///
  /// In en, this message translates to:
  /// **'No deliveries planned for this shift.'**
  String get noStopsThisShift;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get noMatches;

  /// No description provided for @markRemainingDelivered.
  ///
  /// In en, this message translates to:
  /// **'Mark remaining {count} delivered'**
  String markRemainingDelivered(int count);

  /// No description provided for @bulkConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm deliveries'**
  String get bulkConfirmTitle;

  /// No description provided for @bulkConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'{count} entries · {litres} · {amount}'**
  String bulkConfirmMessage(int count, String litres, String amount);

  /// No description provided for @bulkConfirmNote.
  ///
  /// In en, this message translates to:
  /// **'Only entries not yet recorded will be saved. Skipped or edited entries stay as they are.'**
  String get bulkConfirmNote;

  /// No description provided for @confirmAll.
  ///
  /// In en, this message translates to:
  /// **'Yes, confirm'**
  String get confirmAll;

  /// No description provided for @bulkSaved.
  ///
  /// In en, this message translates to:
  /// **'{count} entries saved'**
  String bulkSaved(int count);

  /// No description provided for @fillMissingDays.
  ///
  /// In en, this message translates to:
  /// **'Fill {count} missing entries'**
  String fillMissingDays(int count);

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit {noun}'**
  String editName(String noun);

  /// No description provided for @customerDetails.
  ///
  /// In en, this message translates to:
  /// **'Customer details'**
  String get customerDetails;

  /// No description provided for @supplierDetails.
  ///
  /// In en, this message translates to:
  /// **'Milkman details'**
  String get supplierDetails;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @customerNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ramesh Patil'**
  String get customerNameHint;

  /// No description provided for @supplierNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ganesh Dudhwala'**
  String get supplierNameHint;

  /// No description provided for @phoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Mobile (optional)'**
  String get phoneOptional;

  /// No description provided for @duplicatePhoneWarning.
  ///
  /// In en, this message translates to:
  /// **'Another entry has this number. That\'s OK if it\'s a different home.'**
  String get duplicatePhoneWarning;

  /// No description provided for @addressOptional.
  ///
  /// In en, this message translates to:
  /// **'Address / area (optional)'**
  String get addressOptional;

  /// No description provided for @route.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get route;

  /// No description provided for @milkType.
  ///
  /// In en, this message translates to:
  /// **'Milk type'**
  String get milkType;

  /// No description provided for @milkCow.
  ///
  /// In en, this message translates to:
  /// **'Cow'**
  String get milkCow;

  /// No description provided for @milkBuffalo.
  ///
  /// In en, this message translates to:
  /// **'Buffalo'**
  String get milkBuffalo;

  /// No description provided for @milkMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get milkMixed;

  /// No description provided for @milkPacket.
  ///
  /// In en, this message translates to:
  /// **'Packet'**
  String get milkPacket;

  /// No description provided for @milkOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get milkOther;

  /// No description provided for @dailyMilk.
  ///
  /// In en, this message translates to:
  /// **'Daily milk'**
  String get dailyMilk;

  /// No description provided for @whichDays.
  ///
  /// In en, this message translates to:
  /// **'Which days?'**
  String get whichDays;

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @noneShort.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneShort;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @oldBalance.
  ///
  /// In en, this message translates to:
  /// **'Old balance (optional)'**
  String get oldBalance;

  /// No description provided for @oldBalanceHelpCustomer.
  ///
  /// In en, this message translates to:
  /// **'Money pending from before you started using the app.'**
  String get oldBalanceHelpCustomer;

  /// No description provided for @oldBalanceHelpSupplier.
  ///
  /// In en, this message translates to:
  /// **'What the customer owed (or paid in advance) before today.'**
  String get oldBalanceHelpSupplier;

  /// No description provided for @customerOwes.
  ///
  /// In en, this message translates to:
  /// **'Customer owes'**
  String get customerOwes;

  /// No description provided for @iOwe.
  ///
  /// In en, this message translates to:
  /// **'I owe'**
  String get iOwe;

  /// No description provided for @addedName.
  ///
  /// In en, this message translates to:
  /// **'{name} added'**
  String addedName(String name);

  /// No description provided for @milkPlan.
  ///
  /// In en, this message translates to:
  /// **'Milk plan'**
  String get milkPlan;

  /// No description provided for @changeRate.
  ///
  /// In en, this message translates to:
  /// **'Change rate'**
  String get changeRate;

  /// No description provided for @changeQuantity.
  ///
  /// In en, this message translates to:
  /// **'Change quantity'**
  String get changeQuantity;

  /// No description provided for @pauseDelivery.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseDelivery;

  /// No description provided for @pauseHelp.
  ///
  /// In en, this message translates to:
  /// **'Pause milk (holiday / away)'**
  String get pauseHelp;

  /// No description provided for @pausedFromTo.
  ///
  /// In en, this message translates to:
  /// **'Paused {from} – {to}'**
  String pausedFromTo(String from, String to);

  /// No description provided for @removePause.
  ///
  /// In en, this message translates to:
  /// **'Remove pause'**
  String get removePause;

  /// No description provided for @rateChangesOn.
  ///
  /// In en, this message translates to:
  /// **'Changes to {rate} from {date}'**
  String rateChangesOn(String rate, String date);

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From date'**
  String get fromDate;

  /// No description provided for @oldRateIs.
  ///
  /// In en, this message translates to:
  /// **'Current rate on that day: {rate}'**
  String oldRateIs(String rate);

  /// No description provided for @rateChangeNote.
  ///
  /// In en, this message translates to:
  /// **'Already recorded entries keep their old rate.'**
  String get rateChangeNote;

  /// No description provided for @scheduleChangeNote.
  ///
  /// In en, this message translates to:
  /// **'Recorded entries won\'t change.'**
  String get scheduleChangeNote;

  /// No description provided for @collect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get collect;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @pendingThisMonth.
  ///
  /// In en, this message translates to:
  /// **'{count} entries pending this month'**
  String pendingThisMonth(int count);

  /// No description provided for @paymentsReceived.
  ///
  /// In en, this message translates to:
  /// **'Payments received'**
  String get paymentsReceived;

  /// No description provided for @paymentsMade.
  ///
  /// In en, this message translates to:
  /// **'Payments made'**
  String get paymentsMade;

  /// No description provided for @noPaymentsYet.
  ///
  /// In en, this message translates to:
  /// **'No payments yet'**
  String get noPaymentsYet;

  /// No description provided for @balanceCorrection.
  ///
  /// In en, this message translates to:
  /// **'Balance correction'**
  String get balanceCorrection;

  /// No description provided for @increaseDue.
  ///
  /// In en, this message translates to:
  /// **'Increase due'**
  String get increaseDue;

  /// No description provided for @decreaseDue.
  ///
  /// In en, this message translates to:
  /// **'Decrease due'**
  String get decreaseDue;

  /// No description provided for @reasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Reason *'**
  String get reasonRequired;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @reactivate.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get reactivate;

  /// No description provided for @archived.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get archived;

  /// No description provided for @archiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop {name}?'**
  String archiveTitle(String name);

  /// No description provided for @archiveMessage.
  ///
  /// In en, this message translates to:
  /// **'No new deliveries will be expected. History and balance are kept and payments can still be recorded.'**
  String get archiveMessage;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @countActive.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String countActive(int count);

  /// No description provided for @monthTotal.
  ///
  /// In en, this message translates to:
  /// **'This month\'s milk bill'**
  String get monthTotal;

  /// No description provided for @advanceWith.
  ///
  /// In en, this message translates to:
  /// **'Advance with milkmen: {amount}'**
  String advanceWith(String amount);

  /// No description provided for @incompleteWarning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 delivery is not recorded. This bill may be incomplete.} other{{count} deliveries are not recorded. This bill may be incomplete.}}'**
  String incompleteWarning(int count);

  /// No description provided for @bySupplier.
  ///
  /// In en, this message translates to:
  /// **'By milkman'**
  String get bySupplier;

  /// No description provided for @noBillsYet.
  ///
  /// In en, this message translates to:
  /// **'No bills yet'**
  String get noBillsYet;

  /// No description provided for @pendingEntries.
  ///
  /// In en, this message translates to:
  /// **'{count} pending'**
  String pendingEntries(int count);

  /// No description provided for @openingBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get openingBalance;

  /// No description provided for @fromPreviousMonths.
  ///
  /// In en, this message translates to:
  /// **'From earlier months'**
  String get fromPreviousMonths;

  /// No description provided for @milkCharges.
  ///
  /// In en, this message translates to:
  /// **'Milk charges'**
  String get milkCharges;

  /// No description provided for @deliveriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 delivery} other{{count} deliveries}}'**
  String deliveriesCount(int count);

  /// No description provided for @adjustments.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get adjustments;

  /// No description provided for @recordPaymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Record payment received'**
  String get recordPaymentReceived;

  /// No description provided for @recordPaymentMade.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get recordPaymentMade;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @noEntriesThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No entries this month'**
  String get noEntriesThisMonth;

  /// No description provided for @statementDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Based on entries recorded on this phone. Not a tax invoice.'**
  String get statementDisclaimer;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @refund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get refund;

  /// No description provided for @generatedOn.
  ///
  /// In en, this message translates to:
  /// **'Generated {time}'**
  String generatedOn(String time);

  /// No description provided for @deletePaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete payment?'**
  String get deletePaymentTitle;

  /// No description provided for @deleteAdjustmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete adjustment?'**
  String get deleteAdjustmentTitle;

  /// No description provided for @deleteLedgerMessage.
  ///
  /// In en, this message translates to:
  /// **'Balances will be recalculated. A record of this change is kept.'**
  String get deleteLedgerMessage;

  /// No description provided for @balances.
  ///
  /// In en, this message translates to:
  /// **'Balances'**
  String get balances;

  /// No description provided for @receivedIn.
  ///
  /// In en, this message translates to:
  /// **'Received in {month}'**
  String receivedIn(String month);

  /// No description provided for @nothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get nothingHere;

  /// No description provided for @routes.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get routes;

  /// No description provided for @routesHelp.
  ///
  /// In en, this message translates to:
  /// **'Group customers and set delivery order'**
  String get routesHelp;

  /// No description provided for @addRoute.
  ///
  /// In en, this message translates to:
  /// **'Add route'**
  String get addRoute;

  /// No description provided for @renameRoute.
  ///
  /// In en, this message translates to:
  /// **'Rename route'**
  String get renameRoute;

  /// No description provided for @routeName.
  ///
  /// In en, this message translates to:
  /// **'Route name'**
  String get routeName;

  /// No description provided for @routeNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Station Road'**
  String get routeNameHint;

  /// No description provided for @noRoutesTitle.
  ///
  /// In en, this message translates to:
  /// **'No routes yet'**
  String get noRoutesTitle;

  /// No description provided for @noRoutesMessage.
  ///
  /// In en, this message translates to:
  /// **'Make routes like a village, society or street, then arrange customers in delivery order.'**
  String get noRoutesMessage;

  /// No description provided for @stopsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 customer} other{{count} customers}}'**
  String stopsCount(int count);

  /// No description provided for @unassignedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} customers have no route'**
  String unassignedCount(int count);

  /// No description provided for @deleteRouteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deleteRouteTitle(String name);

  /// No description provided for @deleteRouteMessage.
  ///
  /// In en, this message translates to:
  /// **'Customers stay; they just won\'t have a route.'**
  String get deleteRouteMessage;

  /// No description provided for @addCustomersToRoute.
  ///
  /// In en, this message translates to:
  /// **'Add customers'**
  String get addCustomersToRoute;

  /// No description provided for @noStopsInRoute.
  ///
  /// In en, this message translates to:
  /// **'No customers in this route'**
  String get noStopsInRoute;

  /// No description provided for @dragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to set delivery order'**
  String get dragToReorder;

  /// No description provided for @removeFromRoute.
  ///
  /// In en, this message translates to:
  /// **'Remove from route'**
  String get removeFromRoute;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @milkSold.
  ///
  /// In en, this message translates to:
  /// **'Milk sold'**
  String get milkSold;

  /// No description provided for @reportNote.
  ///
  /// In en, this message translates to:
  /// **'Sales = milk recorded × rate. Received = money actually collected. This is not profit.'**
  String get reportNote;

  /// No description provided for @highestDues.
  ///
  /// In en, this message translates to:
  /// **'Highest dues'**
  String get highestDues;

  /// No description provided for @myBusiness.
  ///
  /// In en, this message translates to:
  /// **'My milk business'**
  String get myBusiness;

  /// No description provided for @myHousehold.
  ///
  /// In en, this message translates to:
  /// **'My household'**
  String get myHousehold;

  /// No description provided for @supplierMode.
  ///
  /// In en, this message translates to:
  /// **'Supplier mode'**
  String get supplierMode;

  /// No description provided for @customerMode.
  ///
  /// In en, this message translates to:
  /// **'Household mode'**
  String get customerMode;

  /// No description provided for @businessName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get businessName;

  /// No description provided for @businessNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Shree Dairy'**
  String get businessNameHint;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @mySuppliers.
  ///
  /// In en, this message translates to:
  /// **'My milkmen'**
  String get mySuppliers;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @largeText.
  ///
  /// In en, this message translates to:
  /// **'Large text'**
  String get largeText;

  /// No description provided for @largeTextHelp.
  ///
  /// In en, this message translates to:
  /// **'Easier to read'**
  String get largeTextHelp;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAuto;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @switchToCustomer.
  ///
  /// In en, this message translates to:
  /// **'Switch to household mode'**
  String get switchToCustomer;

  /// No description provided for @switchToSupplier.
  ///
  /// In en, this message translates to:
  /// **'Switch to supplier mode'**
  String get switchToSupplier;

  /// No description provided for @switchHelp.
  ///
  /// In en, this message translates to:
  /// **'Each mode keeps its own separate records'**
  String get switchHelp;

  /// No description provided for @privacyAndData.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get privacyAndData;

  /// No description provided for @dataOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this phone'**
  String get dataOnPhone;

  /// No description provided for @dataOnPhoneHelp.
  ///
  /// In en, this message translates to:
  /// **'No login, no internet needed. Nothing is uploaded.'**
  String get dataOnPhoneHelp;

  /// No description provided for @deleteModeData.
  ///
  /// In en, this message translates to:
  /// **'Delete this mode\'s data'**
  String get deleteModeData;

  /// No description provided for @deleteModeDataHelp.
  ///
  /// In en, this message translates to:
  /// **'The other mode is not affected'**
  String get deleteModeDataHelp;

  /// No description provided for @deleteModeDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all records?'**
  String get deleteModeDataTitle;

  /// No description provided for @deleteModeDataMessage.
  ///
  /// In en, this message translates to:
  /// **'All entries, payments and contacts in this mode will be removed from this phone.'**
  String get deleteModeDataMessage;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @cannotUndo.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get cannotUndo;

  /// No description provided for @deleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteForever;

  /// No description provided for @roleQuestion.
  ///
  /// In en, this message translates to:
  /// **'How will you use the app?'**
  String get roleQuestion;

  /// No description provided for @roleHelp.
  ///
  /// In en, this message translates to:
  /// **'You can switch or use both later.'**
  String get roleHelp;

  /// No description provided for @roleCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'I buy milk'**
  String get roleCustomerTitle;

  /// No description provided for @roleCustomerBody.
  ///
  /// In en, this message translates to:
  /// **'Daily milk diary for your home — know exactly what you owe.'**
  String get roleCustomerBody;

  /// No description provided for @roleSupplierTitle.
  ///
  /// In en, this message translates to:
  /// **'I sell milk'**
  String get roleSupplierTitle;

  /// No description provided for @roleSupplierBody.
  ///
  /// In en, this message translates to:
  /// **'Customers, delivery checklist, collections and bills.'**
  String get roleSupplierBody;

  /// No description provided for @noLoginNote.
  ///
  /// In en, this message translates to:
  /// **'No login or OTP. Works without internet. Your records stay on this phone.'**
  String get noLoginNote;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & restore'**
  String get backupRestore;

  /// No description provided for @lastBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get lastBackupLabel;

  /// No description provided for @neverBackedUp.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get neverBackedUp;

  /// No description provided for @backupToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get backupToday;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @backupAdvice.
  ///
  /// In en, this message translates to:
  /// **'Your records are only on this phone. Make a backup regularly and keep it in Google Drive or send it to yourself.'**
  String get backupAdvice;

  /// No description provided for @backupNeededSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No recent backup — tap to back up'**
  String get backupNeededSubtitle;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get createBackup;

  /// No description provided for @createBackupHelp.
  ///
  /// In en, this message translates to:
  /// **'Saves household and supplier records into one file. Choose Google Drive, Files or WhatsApp to keep it safe.'**
  String get createBackupHelp;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup created'**
  String get backupSaved;

  /// No description provided for @backupNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup was not saved'**
  String get backupNotSaved;

  /// No description provided for @backupPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'The backup file has no password. Anyone who has the file can read your records, so keep it private.'**
  String get backupPrivacyNote;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get restoreBackup;

  /// No description provided for @restoreBackupHelp.
  ///
  /// In en, this message translates to:
  /// **'Use this on a new phone, or after reinstalling the app.'**
  String get restoreBackupHelp;

  /// No description provided for @chooseBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Choose backup file'**
  String get chooseBackupFile;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait…'**
  String get pleaseWait;

  /// No description provided for @restorePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get restorePreviewTitle;

  /// No description provided for @backupMadeOn.
  ///
  /// In en, this message translates to:
  /// **'Backup made on {date}'**
  String backupMadeOn(String date);

  /// No description provided for @previewCounts.
  ///
  /// In en, this message translates to:
  /// **'{people} people · {deliveries} milk entries · {payments} payments'**
  String previewCounts(int people, int deliveries, int payments);

  /// No description provided for @previewDates.
  ///
  /// In en, this message translates to:
  /// **'Records from {from} to {to}'**
  String previewDates(String from, String to);

  /// No description provided for @backupEmpty.
  ///
  /// In en, this message translates to:
  /// **'This backup has no records.'**
  String get backupEmpty;

  /// No description provided for @restoreWarning.
  ///
  /// In en, this message translates to:
  /// **'Everything now on this phone will be replaced with this backup. A safety copy of your current data is kept so you can undo.'**
  String get restoreWarning;

  /// No description provided for @replaceAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Replace and restore'**
  String get replaceAndRestore;

  /// No description provided for @restoreDone.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get restoreDone;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed. Your existing data was not changed.'**
  String get restoreFailed;

  /// No description provided for @undoRestore.
  ///
  /// In en, this message translates to:
  /// **'Undo last restore'**
  String get undoRestore;

  /// No description provided for @undoRestoreHelp.
  ///
  /// In en, this message translates to:
  /// **'Bring back the data that was on this phone before the restore on {date}.'**
  String undoRestoreHelp(String date);

  /// No description provided for @backupErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'This is not a DudhCard backup file.'**
  String get backupErrInvalid;

  /// No description provided for @backupErrCorrupt.
  ///
  /// In en, this message translates to:
  /// **'This backup file is damaged or was changed. It cannot be used.'**
  String get backupErrCorrupt;

  /// No description provided for @backupErrNewer.
  ///
  /// In en, this message translates to:
  /// **'This backup is from a newer version of DudhCard. Please update the app first.'**
  String get backupErrNewer;

  /// No description provided for @backupErrTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is too large to be a backup.'**
  String get backupErrTooLarge;

  /// No description provided for @backupErrData.
  ///
  /// In en, this message translates to:
  /// **'The backup has invalid records ({detail}). It cannot be used.'**
  String backupErrData(String detail);

  /// No description provided for @errDatabase.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please close DudhCard completely and open it again.'**
  String get errDatabase;

  /// No description provided for @errTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errTryAgain;

  /// No description provided for @cloudSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync'**
  String get cloudSync;

  /// No description provided for @cloudSyncOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off — your diary is only on this phone'**
  String get cloudSyncOffSubtitle;

  /// No description provided for @cloudSyncOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On · Account {id}'**
  String cloudSyncOnSubtitle(String id);

  /// No description provided for @cloudIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your diary safe online'**
  String get cloudIntroTitle;

  /// No description provided for @cloudIntroBody.
  ///
  /// In en, this message translates to:
  /// **'With cloud sync you get your diary back on a new phone, and you can link with your milkman or customers. No phone number or OTP — you get a recovery code instead.'**
  String get cloudIntroBody;

  /// No description provided for @turnOnSync.
  ///
  /// In en, this message translates to:
  /// **'Turn on cloud sync'**
  String get turnOnSync;

  /// No description provided for @haveRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'I already have a recovery code'**
  String get haveRecoveryCode;

  /// No description provided for @recoveryCode.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get recoveryCode;

  /// No description provided for @recoveryCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your recovery code'**
  String get recoveryCodeTitle;

  /// No description provided for @recoveryCodeBody.
  ///
  /// In en, this message translates to:
  /// **'This code is the only way to get your account back if you lose this phone or reinstall the app. Don\'t share it with anyone.'**
  String get recoveryCodeBody;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get codeCopied;

  /// No description provided for @shareCode.
  ///
  /// In en, this message translates to:
  /// **'Save / send to myself'**
  String get shareCode;

  /// No description provided for @savedCodeCheck.
  ///
  /// In en, this message translates to:
  /// **'I have saved this code somewhere safe'**
  String get savedCodeCheck;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @recoveryShareText.
  ///
  /// In en, this message translates to:
  /// **'My DudhCard recovery code: {code}\nKeep it private. To restore: DudhCard → Settings → Cloud sync → I already have a recovery code.'**
  String recoveryShareText(String code);

  /// No description provided for @enterCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter recovery code'**
  String get enterCodeTitle;

  /// No description provided for @enterCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Type or paste the 20-character code you saved. Dashes and spaces don\'t matter.'**
  String get enterCodeHelp;

  /// No description provided for @useSavedCode.
  ///
  /// In en, this message translates to:
  /// **'Use the code saved on this phone'**
  String get useSavedCode;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @restoreAccount.
  ///
  /// In en, this message translates to:
  /// **'Restore account'**
  String get restoreAccount;

  /// No description provided for @codeProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} / 20'**
  String codeProgress(int count);

  /// No description provided for @errCodeFormat.
  ///
  /// In en, this message translates to:
  /// **'This code has a mistake. Please check each character.'**
  String get errCodeFormat;

  /// No description provided for @errCodeWrong.
  ///
  /// In en, this message translates to:
  /// **'No account found for this code. Please check it.'**
  String get errCodeWrong;

  /// No description provided for @errOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet. Please connect and try again.'**
  String get errOffline;

  /// No description provided for @errTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a few minutes and try again.'**
  String get errTooMany;

  /// No description provided for @errCloudNotReady.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync is not ready yet. Please try again later.'**
  String get errCloudNotReady;

  /// No description provided for @syncOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync is on'**
  String get syncOnTitle;

  /// No description provided for @accountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountLabel;

  /// No description provided for @showRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'Show recovery code'**
  String get showRecoveryCode;

  /// No description provided for @showCodeWarning.
  ///
  /// In en, this message translates to:
  /// **'Make sure nobody else can see your screen.'**
  String get showCodeWarning;

  /// No description provided for @codeNotOnPhone.
  ///
  /// In en, this message translates to:
  /// **'The code is not stored on this phone. Use the copy you saved.'**
  String get codeNotOnPhone;

  /// No description provided for @signOutPhone.
  ///
  /// In en, this message translates to:
  /// **'Sign out from this phone'**
  String get signOutPhone;

  /// No description provided for @signOutWarning.
  ///
  /// In en, this message translates to:
  /// **'Your cloud account stays safe, but you will need your recovery code to use it again. Have you saved the code?'**
  String get signOutWarning;

  /// No description provided for @signedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out from this phone'**
  String get signedOut;

  /// No description provided for @accountRestored.
  ///
  /// In en, this message translates to:
  /// **'Account restored'**
  String get accountRestored;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync is on'**
  String get accountCreated;

  /// No description provided for @comingNextNote.
  ///
  /// In en, this message translates to:
  /// **'Coming next: your diary will be saved to the cloud automatically, and you can link with your milkman or customers using an invite code.'**
  String get comingNextNote;

  /// No description provided for @cloudUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync is not available right now. Your diary works normally on this phone.'**
  String get cloudUnavailable;

  /// No description provided for @errLinkedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Your milkman records this. Ask them to change it.'**
  String get errLinkedReadOnly;

  /// No description provided for @inviteCustomer.
  ///
  /// In en, this message translates to:
  /// **'Invite to DudhCard'**
  String get inviteCustomer;

  /// No description provided for @inviteCustomerHelp.
  ///
  /// In en, this message translates to:
  /// **'Send this customer a code. Once they join, they see every delivery and payment you record, live.'**
  String get inviteCustomerHelp;

  /// No description provided for @linkWaiting.
  ///
  /// In en, this message translates to:
  /// **'Invite sent — waiting to join'**
  String get linkWaiting;

  /// No description provided for @linkJoined.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get linkJoined;

  /// No description provided for @linkJoinedHelp.
  ///
  /// In en, this message translates to:
  /// **'This customer sees your entries live in their DudhCard.'**
  String get linkJoinedHelp;

  /// No description provided for @newInviteCode.
  ///
  /// In en, this message translates to:
  /// **'New invite code'**
  String get newInviteCode;

  /// No description provided for @needCloudSyncHelp.
  ///
  /// In en, this message translates to:
  /// **'To link, first turn on cloud sync on this phone.'**
  String get needCloudSyncHelp;

  /// No description provided for @inviteCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite code for {name}'**
  String inviteCodeTitle(String name);

  /// No description provided for @inviteCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Works once and is valid for 7 days. The customer opens DudhCard → I buy milk → Join with code.'**
  String get inviteCodeHelp;

  /// No description provided for @inviteShareText.
  ///
  /// In en, this message translates to:
  /// **'Join my milk diary on DudhCard ({seller}).\nCode: {code}\nOpen DudhCard → I buy milk → Join with code. Valid for 7 days.'**
  String inviteShareText(String seller, String code);

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// No description provided for @joinWithCode.
  ///
  /// In en, this message translates to:
  /// **'Join with code'**
  String get joinWithCode;

  /// No description provided for @joinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join your milkman'**
  String get joinTitle;

  /// No description provided for @joinHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 8-character code your milkman sent you.'**
  String get joinHelp;

  /// No description provided for @checkCode.
  ///
  /// In en, this message translates to:
  /// **'Check code'**
  String get checkCode;

  /// No description provided for @joinPreview.
  ///
  /// In en, this message translates to:
  /// **'wants to share your milk diary with you.'**
  String get joinPreview;

  /// No description provided for @joinPreviewHelp.
  ///
  /// In en, this message translates to:
  /// **'You will see every delivery and payment they record, live. Only they can change entries.'**
  String get joinPreviewHelp;

  /// No description provided for @acceptJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get acceptJoin;

  /// No description provided for @joinedDone.
  ///
  /// In en, this message translates to:
  /// **'Linked with {name}'**
  String joinedDone(String name);

  /// No description provided for @errInviteNotFound.
  ///
  /// In en, this message translates to:
  /// **'No invite found for this code. Please check it.'**
  String get errInviteNotFound;

  /// No description provided for @errInviteUsed.
  ///
  /// In en, this message translates to:
  /// **'This code was already used. Ask your milkman for a new one.'**
  String get errInviteUsed;

  /// No description provided for @errInviteExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Ask your milkman for a new one.'**
  String get errInviteExpired;

  /// No description provided for @errInviteOwn.
  ///
  /// In en, this message translates to:
  /// **'This is your own invite. Enter it on your customer\'s phone.'**
  String get errInviteOwn;

  /// No description provided for @linkedBadge.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get linkedBadge;

  /// No description provided for @mirrorBanner.
  ///
  /// In en, this message translates to:
  /// **'Entries come from {name}\'s DudhCard and update live. Only they can change them.'**
  String mirrorBanner(String name);

  /// No description provided for @mirrorPending.
  ///
  /// In en, this message translates to:
  /// **'Not recorded by your milkman yet'**
  String get mirrorPending;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
