// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DudhCard';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get calendar => 'Calendar';

  @override
  String get bills => 'Bills';

  @override
  String get bill => 'Bill';

  @override
  String get settings => 'Settings';

  @override
  String get more => 'More';

  @override
  String get customers => 'Customers';

  @override
  String get customer => 'Customer';

  @override
  String get suppliers => 'Milkmen';

  @override
  String get supplier => 'Milkman';

  @override
  String get collections => 'Collections';

  @override
  String get deliveries => 'Deliveries';

  @override
  String get morning => 'Morning';

  @override
  String get evening => 'Evening';

  @override
  String get extra => 'Extra';

  @override
  String get extraMilk => 'Extra milk';

  @override
  String get addExtraMilk => 'Add extra milk';

  @override
  String get delivered => 'Delivered';

  @override
  String get deliveredAction => 'Delivered';

  @override
  String get skipped => 'Skipped';

  @override
  String get pending => 'Pending';

  @override
  String get partlyRecorded => 'Partly done';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get noDelivery => 'No delivery';

  @override
  String get notTaken => 'Not taken';

  @override
  String get changed => 'Changed';

  @override
  String get change => 'Change';

  @override
  String get milk => 'Milk';

  @override
  String get litres => 'litres';

  @override
  String get amount => 'Amount';

  @override
  String get paid => 'Paid';

  @override
  String get toPay => 'To pay';

  @override
  String get toCollect => 'To collect';

  @override
  String get advance => 'Advance';

  @override
  String get balance => 'Balance';

  @override
  String get received => 'Received';

  @override
  String get statusDue => 'Due';

  @override
  String get statusSettled => 'Settled';

  @override
  String get statusCredit => 'Advance';

  @override
  String get todaysMilk => 'Today\'s milk';

  @override
  String milkOn(String date) {
    return 'Milk on $date';
  }

  @override
  String monthBill(String month) {
    return '$month bill';
  }

  @override
  String get noMilkScheduled => 'No milk scheduled for this day.';

  @override
  String gotQuantity(String qty) {
    return 'Got $qty';
  }

  @override
  String get markNotDelivered => 'Not delivered';

  @override
  String earlierPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count earlier deliveries are not recorded',
      one: '1 earlier delivery is not recorded',
    );
    return '$_temp0';
  }

  @override
  String get review => 'Review';

  @override
  String get emptyCustomerTitle => 'Add your milkman';

  @override
  String get emptyCustomerMessage =>
      'Add who brings your milk, how much and the rate. Then record milk with one tap every day.';

  @override
  String get emptySupplierTitle => 'Add your first customer';

  @override
  String get emptySupplierMessage =>
      'Customers don\'t need the app. Add their name, daily milk and rate.';

  @override
  String get addSupplier => 'Add milkman';

  @override
  String get addCustomer => 'Add customer';

  @override
  String get howMuchMilk => 'How much milk came?';

  @override
  String usualQuantity(String qty) {
    return 'Usual: $qty';
  }

  @override
  String get ratePerLitre => 'Rate per litre';

  @override
  String get newRatePerLitre => 'New rate per litre';

  @override
  String get rateOneOffHelper => 'Changes only this entry';

  @override
  String rateLine(String rate) {
    return 'Rate $rate/L · change';
  }

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get note => 'Note';

  @override
  String saveQuantity(String qty) {
    return 'Save $qty';
  }

  @override
  String get saved => 'Saved';

  @override
  String get savedSkipped => 'Marked as not delivered';

  @override
  String savedDelivered(String qty) {
    return '$qty recorded';
  }

  @override
  String get resetToPending => 'Clear this entry';

  @override
  String get resetTitle => 'Clear entry?';

  @override
  String get resetMessage =>
      'The slot will show as pending again and totals will update.';

  @override
  String get reset => 'Clear';

  @override
  String get deleteExtraTitle => 'Delete extra milk';

  @override
  String get deleteExtraMessage =>
      'This extra line will be removed from the bill.';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get share => 'Share';

  @override
  String get decrease => 'Less';

  @override
  String get increase => 'More';

  @override
  String get quantityInLitres => 'Quantity in litres';

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get somethingWrong => 'Something went wrong';

  @override
  String get errFuture => 'Future dates can\'t be recorded yet.';

  @override
  String get errQuantity => 'Enter a valid quantity (up to 100 L).';

  @override
  String get errRate => 'Enter a valid rate, e.g. 60 or 62.50.';

  @override
  String get errAmount => 'Enter a valid amount.';

  @override
  String get errName => 'Please enter a name.';

  @override
  String get errSchedule => 'Choose at least one shift quantity and one day.';

  @override
  String get errAdjustment => 'Enter amount and reason.';

  @override
  String get paymentReceivedTitle => 'Payment received';

  @override
  String get paymentMadeTitle => 'Payment made';

  @override
  String fullDue(String amount) {
    return 'Full due $amount';
  }

  @override
  String get paymentMode => 'Paid by';

  @override
  String get modeCash => 'Cash';

  @override
  String get modeUpi => 'UPI';

  @override
  String get modeBank => 'Bank';

  @override
  String get modeOther => 'Other';

  @override
  String get date => 'Date';

  @override
  String get savePayment => 'Save payment';

  @override
  String paymentSaved(String amount) {
    return 'Payment of $amount saved';
  }

  @override
  String get paymentDisclaimer =>
      'This is your own record. The app does not move or verify money.';

  @override
  String get monthSales => 'Month sales';

  @override
  String get salesToday => 'Sales today';

  @override
  String get milkThisShift => 'Milk this shift';

  @override
  String get stopsDone => 'stops done';

  @override
  String get allDone => 'All done';

  @override
  String get allRoutes => 'All routes';

  @override
  String get unassigned => 'No route';

  @override
  String get searchCustomer => 'Search customer';

  @override
  String get searchHint => 'Search name, phone, area or #';

  @override
  String get hideDone => 'Hide done';

  @override
  String get noStopsThisShift => 'No deliveries planned for this shift.';

  @override
  String get noMatches => 'No matches';

  @override
  String markRemainingDelivered(int count) {
    return 'Mark remaining $count delivered';
  }

  @override
  String get bulkConfirmTitle => 'Confirm deliveries';

  @override
  String bulkConfirmMessage(int count, String litres, String amount) {
    return '$count entries · $litres · $amount';
  }

  @override
  String get bulkConfirmNote =>
      'Only entries not yet recorded will be saved. Skipped or edited entries stay as they are.';

  @override
  String get confirmAll => 'Yes, confirm';

  @override
  String bulkSaved(int count) {
    return '$count entries saved';
  }

  @override
  String fillMissingDays(int count) {
    return 'Fill $count missing entries';
  }

  @override
  String editName(String noun) {
    return 'Edit $noun';
  }

  @override
  String get customerDetails => 'Customer details';

  @override
  String get supplierDetails => 'Milkman details';

  @override
  String get name => 'Name';

  @override
  String get customerNameHint => 'e.g. Ramesh Patil';

  @override
  String get supplierNameHint => 'e.g. Ganesh Dudhwala';

  @override
  String get phoneOptional => 'Mobile (optional)';

  @override
  String get duplicatePhoneWarning =>
      'Another entry has this number. That\'s OK if it\'s a different home.';

  @override
  String get addressOptional => 'Address / area (optional)';

  @override
  String get route => 'Route';

  @override
  String get milkType => 'Milk type';

  @override
  String get milkCow => 'Cow';

  @override
  String get milkBuffalo => 'Buffalo';

  @override
  String get milkMixed => 'Mixed';

  @override
  String get milkPacket => 'Packet';

  @override
  String get milkOther => 'Other';

  @override
  String get dailyMilk => 'Daily milk';

  @override
  String get whichDays => 'Which days?';

  @override
  String get everyDay => 'Every day';

  @override
  String get days => 'Days';

  @override
  String get noneShort => 'None';

  @override
  String get none => 'None';

  @override
  String get price => 'Price';

  @override
  String get startDate => 'Start date';

  @override
  String get oldBalance => 'Old balance (optional)';

  @override
  String get oldBalanceHelpCustomer =>
      'Money pending from before you started using the app.';

  @override
  String get oldBalanceHelpSupplier =>
      'What the customer owed (or paid in advance) before today.';

  @override
  String get customerOwes => 'Customer owes';

  @override
  String get iOwe => 'I owe';

  @override
  String addedName(String name) {
    return '$name added';
  }

  @override
  String get milkPlan => 'Milk plan';

  @override
  String get changeRate => 'Change rate';

  @override
  String get changeQuantity => 'Change quantity';

  @override
  String get pauseDelivery => 'Pause';

  @override
  String get pauseHelp => 'Pause milk (holiday / away)';

  @override
  String pausedFromTo(String from, String to) {
    return 'Paused $from – $to';
  }

  @override
  String get removePause => 'Remove pause';

  @override
  String rateChangesOn(String rate, String date) {
    return 'Changes to $rate from $date';
  }

  @override
  String get fromDate => 'From date';

  @override
  String oldRateIs(String rate) {
    return 'Current rate on that day: $rate';
  }

  @override
  String get rateChangeNote => 'Already recorded entries keep their old rate.';

  @override
  String get scheduleChangeNote => 'Recorded entries won\'t change.';

  @override
  String get collect => 'Collect';

  @override
  String get pay => 'Pay';

  @override
  String pendingThisMonth(int count) {
    return '$count entries pending this month';
  }

  @override
  String get paymentsReceived => 'Payments received';

  @override
  String get paymentsMade => 'Payments made';

  @override
  String get noPaymentsYet => 'No payments yet';

  @override
  String get balanceCorrection => 'Balance correction';

  @override
  String get increaseDue => 'Increase due';

  @override
  String get decreaseDue => 'Decrease due';

  @override
  String get reasonRequired => 'Reason *';

  @override
  String get archive => 'Archive';

  @override
  String get reactivate => 'Start again';

  @override
  String get archived => 'Stopped';

  @override
  String archiveTitle(String name) {
    return 'Stop $name?';
  }

  @override
  String get archiveMessage =>
      'No new deliveries will be expected. History and balance are kept and payments can still be recorded.';

  @override
  String get all => 'All';

  @override
  String countActive(int count) {
    return '$count active';
  }

  @override
  String get monthTotal => 'This month\'s milk bill';

  @override
  String advanceWith(String amount) {
    return 'Advance with milkmen: $amount';
  }

  @override
  String incompleteWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deliveries are not recorded. This bill may be incomplete.',
      one: '1 delivery is not recorded. This bill may be incomplete.',
    );
    return '$_temp0';
  }

  @override
  String get bySupplier => 'By milkman';

  @override
  String get noBillsYet => 'No bills yet';

  @override
  String pendingEntries(int count) {
    return '$count pending';
  }

  @override
  String get openingBalance => 'Opening balance';

  @override
  String get fromPreviousMonths => 'From earlier months';

  @override
  String get milkCharges => 'Milk charges';

  @override
  String deliveriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deliveries',
      one: '1 delivery',
    );
    return '$_temp0';
  }

  @override
  String get adjustments => 'Adjustment';

  @override
  String get recordPaymentReceived => 'Record payment received';

  @override
  String get recordPaymentMade => 'Record payment';

  @override
  String get details => 'Details';

  @override
  String get noEntriesThisMonth => 'No entries this month';

  @override
  String get statementDisclaimer =>
      'Based on entries recorded on this phone. Not a tax invoice.';

  @override
  String get payment => 'Payment';

  @override
  String get refund => 'Refund';

  @override
  String generatedOn(String time) {
    return 'Generated $time';
  }

  @override
  String get deletePaymentTitle => 'Delete payment?';

  @override
  String get deleteAdjustmentTitle => 'Delete adjustment?';

  @override
  String get deleteLedgerMessage =>
      'Balances will be recalculated. A record of this change is kept.';

  @override
  String get balances => 'Balances';

  @override
  String receivedIn(String month) {
    return 'Received in $month';
  }

  @override
  String get nothingHere => 'Nothing here';

  @override
  String get routes => 'Routes';

  @override
  String get routesHelp => 'Group customers and set delivery order';

  @override
  String get addRoute => 'Add route';

  @override
  String get renameRoute => 'Rename route';

  @override
  String get routeName => 'Route name';

  @override
  String get routeNameHint => 'e.g. Station Road';

  @override
  String get noRoutesTitle => 'No routes yet';

  @override
  String get noRoutesMessage =>
      'Make routes like a village, society or street, then arrange customers in delivery order.';

  @override
  String stopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count customers',
      one: '1 customer',
    );
    return '$_temp0';
  }

  @override
  String unassignedCount(int count) {
    return '$count customers have no route';
  }

  @override
  String deleteRouteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteRouteMessage =>
      'Customers stay; they just won\'t have a route.';

  @override
  String get addCustomersToRoute => 'Add customers';

  @override
  String get noStopsInRoute => 'No customers in this route';

  @override
  String get dragToReorder => 'Hold and drag to set delivery order';

  @override
  String get removeFromRoute => 'Remove from route';

  @override
  String get reports => 'Reports';

  @override
  String get milkSold => 'Milk sold';

  @override
  String get reportNote =>
      'Sales = milk recorded × rate. Received = money actually collected. This is not profit.';

  @override
  String get highestDues => 'Highest dues';

  @override
  String get myBusiness => 'My milk business';

  @override
  String get myHousehold => 'My household';

  @override
  String get supplierMode => 'Supplier mode';

  @override
  String get customerMode => 'Household mode';

  @override
  String get businessName => 'Business name';

  @override
  String get businessNameHint => 'e.g. Shree Dairy';

  @override
  String get business => 'Business';

  @override
  String get mySuppliers => 'My milkmen';

  @override
  String get appearance => 'Display';

  @override
  String get language => 'Language';

  @override
  String get largeText => 'Large text';

  @override
  String get largeTextHelp => 'Easier to read';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get mode => 'Mode';

  @override
  String get switchToCustomer => 'Switch to household mode';

  @override
  String get switchToSupplier => 'Switch to supplier mode';

  @override
  String get switchHelp => 'Each mode keeps its own separate records';

  @override
  String get privacyAndData => 'Privacy & data';

  @override
  String get dataOnPhone => 'Your data stays on this phone';

  @override
  String get dataOnPhoneHelp =>
      'No login, no internet needed. Nothing is uploaded.';

  @override
  String get deleteModeData => 'Delete this mode\'s data';

  @override
  String get deleteModeDataHelp => 'The other mode is not affected';

  @override
  String get deleteModeDataTitle => 'Delete all records?';

  @override
  String get deleteModeDataMessage =>
      'All entries, payments and contacts in this mode will be removed from this phone.';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get cannotUndo => 'This cannot be undone.';

  @override
  String get deleteForever => 'Delete forever';

  @override
  String get roleQuestion => 'How will you use the app?';

  @override
  String get roleHelp => 'You can switch or use both later.';

  @override
  String get roleCustomerTitle => 'I buy milk';

  @override
  String get roleCustomerBody =>
      'Daily milk diary for your home — know exactly what you owe.';

  @override
  String get roleSupplierTitle => 'I sell milk';

  @override
  String get roleSupplierBody =>
      'Customers, delivery checklist, collections and bills.';

  @override
  String get noLoginNote =>
      'No login or OTP. Works without internet. Your records stay on this phone.';

  @override
  String get optional => 'Optional';

  @override
  String get continueLabel => 'Continue';

  @override
  String get backupRestore => 'Backup & restore';

  @override
  String get lastBackupLabel => 'Last backup';

  @override
  String get neverBackedUp => 'Never';

  @override
  String get backupToday => 'Today';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get backupAdvice =>
      'Your records are only on this phone. Make a backup regularly and keep it in Google Drive or send it to yourself.';

  @override
  String get backupNeededSubtitle => 'No recent backup — tap to back up';

  @override
  String get createBackup => 'Create backup';

  @override
  String get createBackupHelp =>
      'Saves household and supplier records into one file. Choose Google Drive, Files or WhatsApp to keep it safe.';

  @override
  String get backupSaved => 'Backup created';

  @override
  String get backupNotSaved => 'Backup was not saved';

  @override
  String get backupPrivacyNote =>
      'The backup file has no password. Anyone who has the file can read your records, so keep it private.';

  @override
  String get restoreBackup => 'Restore from backup';

  @override
  String get restoreBackupHelp =>
      'Use this on a new phone, or after reinstalling the app.';

  @override
  String get chooseBackupFile => 'Choose backup file';

  @override
  String get pleaseWait => 'Please wait…';

  @override
  String get restorePreviewTitle => 'Restore this backup?';

  @override
  String backupMadeOn(String date) {
    return 'Backup made on $date';
  }

  @override
  String previewCounts(int people, int deliveries, int payments) {
    return '$people people · $deliveries milk entries · $payments payments';
  }

  @override
  String previewDates(String from, String to) {
    return 'Records from $from to $to';
  }

  @override
  String get backupEmpty => 'This backup has no records.';

  @override
  String get restoreWarning =>
      'Everything now on this phone will be replaced with this backup. A safety copy of your current data is kept so you can undo.';

  @override
  String get replaceAndRestore => 'Replace and restore';

  @override
  String get restoreDone => 'Backup restored';

  @override
  String get restoreFailed =>
      'Restore failed. Your existing data was not changed.';

  @override
  String get undoRestore => 'Undo last restore';

  @override
  String undoRestoreHelp(String date) {
    return 'Bring back the data that was on this phone before the restore on $date.';
  }

  @override
  String get backupErrInvalid => 'This is not a DudhCard backup file.';

  @override
  String get backupErrCorrupt =>
      'This backup file is damaged or was changed. It cannot be used.';

  @override
  String get backupErrNewer =>
      'This backup is from a newer version of DudhCard. Please update the app first.';

  @override
  String get backupErrTooLarge => 'This file is too large to be a backup.';

  @override
  String backupErrData(String detail) {
    return 'The backup has invalid records ($detail). It cannot be used.';
  }

  @override
  String get errDatabase =>
      'Couldn\'t save. Please close DudhCard completely and open it again.';

  @override
  String get errTryAgain => 'Something went wrong. Please try again.';

  @override
  String get cloudSync => 'Cloud sync';

  @override
  String get cloudSyncOffSubtitle => 'Off — your diary is only on this phone';

  @override
  String cloudSyncOnSubtitle(String id) {
    return 'On · Account $id';
  }

  @override
  String get cloudIntroTitle => 'Keep your diary safe online';

  @override
  String get cloudIntroBody =>
      'With cloud sync you get your diary back on a new phone, and you can link with your milkman or customers. No phone number or OTP — you get a recovery code instead.';

  @override
  String get turnOnSync => 'Turn on cloud sync';

  @override
  String get haveRecoveryCode => 'I already have a recovery code';

  @override
  String get recoveryCode => 'Recovery code';

  @override
  String get recoveryCodeTitle => 'Save your recovery code';

  @override
  String get recoveryCodeBody =>
      'This code is the only way to get your account back if you lose this phone or reinstall the app. Don\'t share it with anyone.';

  @override
  String get copyCode => 'Copy';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get shareCode => 'Save / send to myself';

  @override
  String get savedCodeCheck => 'I have saved this code somewhere safe';

  @override
  String get done => 'Done';

  @override
  String recoveryShareText(String code) {
    return 'My DudhCard recovery code: $code\nKeep it private. To restore: DudhCard → Settings → Cloud sync → I already have a recovery code.';
  }

  @override
  String get enterCodeTitle => 'Enter recovery code';

  @override
  String get enterCodeHelp =>
      'Type or paste the 20-character code you saved. Dashes and spaces don\'t matter.';

  @override
  String get useSavedCode => 'Use the code saved on this phone';

  @override
  String get paste => 'Paste';

  @override
  String get restoreAccount => 'Restore account';

  @override
  String codeProgress(int count) {
    return '$count / 20';
  }

  @override
  String get errCodeFormat =>
      'This code has a mistake. Please check each character.';

  @override
  String get errCodeWrong => 'No account found for this code. Please check it.';

  @override
  String get errOffline => 'No internet. Please connect and try again.';

  @override
  String get errTooMany =>
      'Too many attempts. Please wait a few minutes and try again.';

  @override
  String get errCloudNotReady =>
      'Cloud sync is not ready yet. Please try again later.';

  @override
  String get syncOnTitle => 'Cloud sync is on';

  @override
  String get accountLabel => 'Account';

  @override
  String get showRecoveryCode => 'Show recovery code';

  @override
  String get showCodeWarning => 'Make sure nobody else can see your screen.';

  @override
  String get codeNotOnPhone =>
      'The code is not stored on this phone. Use the copy you saved.';

  @override
  String get signOutPhone => 'Sign out from this phone';

  @override
  String get signOutWarning =>
      'Your cloud account stays safe, but you will need your recovery code to use it again. Have you saved the code?';

  @override
  String get signedOut => 'Signed out from this phone';

  @override
  String get accountRestored => 'Account restored';

  @override
  String get accountCreated => 'Cloud sync is on';

  @override
  String get comingNextNote =>
      'Coming next: your diary will be saved to the cloud automatically, and you can link with your milkman or customers using an invite code.';

  @override
  String get cloudUnavailable =>
      'Cloud sync is not available right now. Your diary works normally on this phone.';

  @override
  String get errLinkedReadOnly =>
      'Your milkman records this. Ask them to change it.';

  @override
  String get inviteCustomer => 'Invite to DudhCard';

  @override
  String get inviteCustomerHelp =>
      'Send this customer a code. Once they join, they see every delivery and payment you record, live.';

  @override
  String get linkWaiting => 'Invite sent — waiting to join';

  @override
  String get linkJoined => 'Linked';

  @override
  String get linkJoinedHelp =>
      'This customer sees your entries live in their DudhCard.';

  @override
  String get newInviteCode => 'New invite code';

  @override
  String get needCloudSyncHelp =>
      'To link, first turn on cloud sync on this phone.';

  @override
  String inviteCodeTitle(String name) {
    return 'Invite code for $name';
  }

  @override
  String get inviteCodeHelp =>
      'Works once and is valid for 7 days. The customer opens DudhCard → I buy milk → Join with code.';

  @override
  String inviteShareText(String seller, String code) {
    return 'Join my milk diary on DudhCard ($seller).\nCode: $code\nOpen DudhCard → I buy milk → Join with code. Valid for 7 days.';
  }

  @override
  String get sendCode => 'Send code';

  @override
  String get joinWithCode => 'Join with code';

  @override
  String get joinTitle => 'Join your milkman';

  @override
  String get joinHelp => 'Enter the 8-character code your milkman sent you.';

  @override
  String get checkCode => 'Check code';

  @override
  String get joinPreview => 'wants to share your milk diary with you.';

  @override
  String get joinPreviewHelp =>
      'You will see every delivery and payment they record, live. Only they can change entries.';

  @override
  String get acceptJoin => 'Join';

  @override
  String joinedDone(String name) {
    return 'Linked with $name';
  }

  @override
  String get errInviteNotFound =>
      'No invite found for this code. Please check it.';

  @override
  String get errInviteUsed =>
      'This code was already used. Ask your milkman for a new one.';

  @override
  String get errInviteExpired =>
      'This code has expired. Ask your milkman for a new one.';

  @override
  String get errInviteOwn =>
      'This is your own invite. Enter it on your customer\'s phone.';

  @override
  String get linkedBadge => 'Linked';

  @override
  String mirrorBanner(String name) {
    return 'Entries come from $name\'s DudhCard and update live. Only they can change them.';
  }

  @override
  String get mirrorPending => 'Not recorded by your milkman yet';
}
