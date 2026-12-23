// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'दूधकार्ड';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get calendar => 'कैलेंडर';

  @override
  String get bills => 'बिल';

  @override
  String get bill => 'बिल';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get more => 'और';

  @override
  String get customers => 'ग्राहक';

  @override
  String get customer => 'ग्राहक';

  @override
  String get suppliers => 'दूधवाले';

  @override
  String get supplier => 'दूधवाला';

  @override
  String get collections => 'वसूली';

  @override
  String get deliveries => 'डिलीवरी';

  @override
  String get morning => 'सुबह';

  @override
  String get evening => 'शाम';

  @override
  String get extra => 'अतिरिक्त';

  @override
  String get extraMilk => 'अतिरिक्त दूध';

  @override
  String get addExtraMilk => 'अतिरिक्त दूध जोड़ें';

  @override
  String get delivered => 'दूध मिला';

  @override
  String get deliveredAction => 'दिया';

  @override
  String get skipped => 'दूध नहीं लिया';

  @override
  String get pending => 'एंट्री बाकी';

  @override
  String get partlyRecorded => 'आंशिक एंट्री';

  @override
  String get upcoming => 'आगामी';

  @override
  String get noDelivery => 'डिलीवरी नहीं';

  @override
  String get notTaken => 'नहीं लिया';

  @override
  String get changed => 'बदला';

  @override
  String get change => 'बदलें';

  @override
  String get milk => 'दूध';

  @override
  String get litres => 'लीटर';

  @override
  String get amount => 'राशि';

  @override
  String get paid => 'भुगतान';

  @override
  String get toPay => 'देना बाकी';

  @override
  String get toCollect => 'लेना बाकी';

  @override
  String get advance => 'अग्रिम';

  @override
  String get balance => 'बकाया';

  @override
  String get received => 'प्राप्त';

  @override
  String get statusDue => 'बकाया';

  @override
  String get statusSettled => 'चुकता';

  @override
  String get statusCredit => 'अग्रिम जमा';

  @override
  String get todaysMilk => 'आज का दूध';

  @override
  String milkOn(String date) {
    return '$date का दूध';
  }

  @override
  String monthBill(String month) {
    return '$month का बिल';
  }

  @override
  String get noMilkScheduled => 'इस दिन दूध तय नहीं है।';

  @override
  String gotQuantity(String qty) {
    return '$qty मिला';
  }

  @override
  String get markNotDelivered => 'दूध नहीं आया';

  @override
  String earlierPending(int count) {
    return 'पहले की $count एंट्री बाकी हैं';
  }

  @override
  String get review => 'देखें';

  @override
  String get emptyCustomerTitle => 'अपना दूधवाला जोड़ें';

  @override
  String get emptyCustomerMessage =>
      'कौन दूध लाता है, कितना और किस दर पर, यह जोड़ें। फिर रोज़ एक टैप में एंट्री करें।';

  @override
  String get emptySupplierTitle => 'पहला ग्राहक जोड़ें';

  @override
  String get emptySupplierMessage =>
      'ग्राहकों को ऐप की ज़रूरत नहीं। नाम, रोज़ का दूध और दर जोड़ें।';

  @override
  String get addSupplier => 'दूधवाला जोड़ें';

  @override
  String get addCustomer => 'ग्राहक जोड़ें';

  @override
  String get howMuchMilk => 'कितना दूध आया?';

  @override
  String usualQuantity(String qty) {
    return 'सामान्य: $qty';
  }

  @override
  String get ratePerLitre => 'प्रति लीटर दर';

  @override
  String get newRatePerLitre => 'नई प्रति लीटर दर';

  @override
  String get rateOneOffHelper => 'सिर्फ़ इस एंट्री के लिए';

  @override
  String rateLine(String rate) {
    return 'दर $rate/L · बदलें';
  }

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get note => 'नोट';

  @override
  String saveQuantity(String qty) {
    return '$qty सेव करें';
  }

  @override
  String get saved => 'सेव हो गया';

  @override
  String get savedSkipped => 'दूध नहीं आया दर्ज हुआ';

  @override
  String savedDelivered(String qty) {
    return '$qty दर्ज हुआ';
  }

  @override
  String get resetToPending => 'यह एंट्री हटाएँ';

  @override
  String get resetTitle => 'एंट्री हटाएँ?';

  @override
  String get resetMessage => 'यह फिर से \'बाकी\' दिखेगी और कुल बदलेगा।';

  @override
  String get reset => 'हटाएँ';

  @override
  String get deleteExtraTitle => 'अतिरिक्त दूध हटाएँ';

  @override
  String get deleteExtraMessage => 'यह अतिरिक्त एंट्री बिल से हट जाएगी।';

  @override
  String get delete => 'हटाएँ';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get ok => 'ठीक';

  @override
  String get save => 'सेव करें';

  @override
  String get add => 'जोड़ें';

  @override
  String get edit => 'बदलें';

  @override
  String get share => 'शेयर करें';

  @override
  String get decrease => 'कम';

  @override
  String get increase => 'ज़्यादा';

  @override
  String get quantityInLitres => 'लीटर में मात्रा';

  @override
  String get previousDay => 'पिछला दिन';

  @override
  String get nextDay => 'अगला दिन';

  @override
  String get previousMonth => 'पिछला महीना';

  @override
  String get nextMonth => 'अगला महीना';

  @override
  String get somethingWrong => 'कुछ गलत हुआ';

  @override
  String get errFuture => 'आगे की तारीख की एंट्री नहीं हो सकती।';

  @override
  String get errQuantity => 'सही मात्रा डालें (100 L तक)।';

  @override
  String get errRate => 'सही दर डालें, जैसे 60 या 62.50।';

  @override
  String get errAmount => 'सही राशि डालें।';

  @override
  String get errName => 'कृपया नाम डालें।';

  @override
  String get errSchedule => 'कम से कम एक समय की मात्रा और एक दिन चुनें।';

  @override
  String get errAdjustment => 'राशि और कारण डालें।';

  @override
  String get paymentReceivedTitle => 'भुगतान मिला';

  @override
  String get paymentMadeTitle => 'भुगतान किया';

  @override
  String fullDue(String amount) {
    return 'पूरा बकाया $amount';
  }

  @override
  String get paymentMode => 'कैसे दिया';

  @override
  String get modeCash => 'नकद';

  @override
  String get modeUpi => 'UPI';

  @override
  String get modeBank => 'बैंक';

  @override
  String get modeOther => 'अन्य';

  @override
  String get date => 'तारीख';

  @override
  String get savePayment => 'भुगतान सेव करें';

  @override
  String paymentSaved(String amount) {
    return '$amount का भुगतान दर्ज हुआ';
  }

  @override
  String get paymentDisclaimer =>
      'यह सिर्फ़ आपका रिकॉर्ड है। ऐप पैसे नहीं भेजता या जाँचता।';

  @override
  String get monthSales => 'महीने की बिक्री';

  @override
  String get salesToday => 'आज की बिक्री';

  @override
  String get milkThisShift => 'इस समय का दूध';

  @override
  String get stopsDone => 'घर पूरे';

  @override
  String get allDone => 'सब पूरे';

  @override
  String get allRoutes => 'सभी रूट';

  @override
  String get unassigned => 'रूट नहीं';

  @override
  String get searchCustomer => 'ग्राहक खोजें';

  @override
  String get searchHint => 'नाम, फ़ोन, इलाका या # खोजें';

  @override
  String get hideDone => 'पूरे छिपाएँ';

  @override
  String get noStopsThisShift => 'इस समय कोई डिलीवरी तय नहीं।';

  @override
  String get noMatches => 'कुछ नहीं मिला';

  @override
  String markRemainingDelivered(int count) {
    return 'बाकी $count दिया दर्ज करें';
  }

  @override
  String get bulkConfirmTitle => 'डिलीवरी पक्की करें';

  @override
  String bulkConfirmMessage(int count, String litres, String amount) {
    return '$count एंट्री · $litres · $amount';
  }

  @override
  String get bulkConfirmNote =>
      'सिर्फ़ बाकी एंट्री सेव होंगी। पहले की एंट्री नहीं बदलेंगी।';

  @override
  String get confirmAll => 'हाँ, दर्ज करें';

  @override
  String bulkSaved(int count) {
    return '$count एंट्री सेव हुईं';
  }

  @override
  String fillMissingDays(int count) {
    return 'बाकी $count एंट्री भरें';
  }

  @override
  String editName(String noun) {
    return '$noun बदलें';
  }

  @override
  String get customerDetails => 'ग्राहक जानकारी';

  @override
  String get supplierDetails => 'दूधवाले की जानकारी';

  @override
  String get name => 'नाम';

  @override
  String get customerNameHint => 'जैसे रमेश पाटिल';

  @override
  String get supplierNameHint => 'जैसे गणेश दूधवाला';

  @override
  String get phoneOptional => 'मोबाइल (वैकल्पिक)';

  @override
  String get duplicatePhoneWarning =>
      'यह नंबर पहले से है। अलग घर हो तो ठीक है।';

  @override
  String get addressOptional => 'पता / इलाका (वैकल्पिक)';

  @override
  String get route => 'रूट';

  @override
  String get milkType => 'दूध का प्रकार';

  @override
  String get milkCow => 'गाय का';

  @override
  String get milkBuffalo => 'भैंस का';

  @override
  String get milkMixed => 'मिक्स';

  @override
  String get milkPacket => 'पैकेट';

  @override
  String get milkOther => 'अन्य';

  @override
  String get dailyMilk => 'रोज़ का दूध';

  @override
  String get whichDays => 'किन दिनों?';

  @override
  String get everyDay => 'रोज़';

  @override
  String get days => 'दिन';

  @override
  String get noneShort => 'नहीं';

  @override
  String get none => 'कुछ नहीं';

  @override
  String get price => 'दर';

  @override
  String get startDate => 'शुरू की तारीख';

  @override
  String get oldBalance => 'पुराना बकाया (वैकल्पिक)';

  @override
  String get oldBalanceHelpCustomer => 'ऐप से पहले का बाकी पैसा।';

  @override
  String get oldBalanceHelpSupplier =>
      'आज से पहले ग्राहक का बकाया (या अग्रिम)।';

  @override
  String get customerOwes => 'ग्राहक पर बकाया';

  @override
  String get iOwe => 'मुझे देना है';

  @override
  String addedName(String name) {
    return '$name जोड़ा गया';
  }

  @override
  String get milkPlan => 'दूध योजना';

  @override
  String get changeRate => 'दर बदलें';

  @override
  String get changeQuantity => 'मात्रा बदलें';

  @override
  String get pauseDelivery => 'रोकें';

  @override
  String get pauseHelp => 'दूध रोकें (छुट्टी / बाहर)';

  @override
  String pausedFromTo(String from, String to) {
    return '$from – $to रुका';
  }

  @override
  String get removePause => 'रोक हटाएँ';

  @override
  String rateChangesOn(String rate, String date) {
    return '$date से $rate';
  }

  @override
  String get fromDate => 'इस तारीख से';

  @override
  String oldRateIs(String rate) {
    return 'उस दिन की दर: $rate';
  }

  @override
  String get rateChangeNote => 'पहले की एंट्री की दर नहीं बदलेगी।';

  @override
  String get scheduleChangeNote => 'पहले की एंट्री नहीं बदलेंगी।';

  @override
  String get collect => 'पैसे लें';

  @override
  String get pay => 'भुगतान करें';

  @override
  String pendingThisMonth(int count) {
    return 'इस महीने $count एंट्री बाकी';
  }

  @override
  String get paymentsReceived => 'प्राप्त भुगतान';

  @override
  String get paymentsMade => 'किए गए भुगतान';

  @override
  String get noPaymentsYet => 'अभी कोई भुगतान नहीं';

  @override
  String get balanceCorrection => 'बकाया सुधार';

  @override
  String get increaseDue => 'बकाया बढ़ाएँ';

  @override
  String get decreaseDue => 'बकाया घटाएँ';

  @override
  String get reasonRequired => 'कारण *';

  @override
  String get archive => 'बंद करें';

  @override
  String get reactivate => 'फिर शुरू करें';

  @override
  String get archived => 'बंद';

  @override
  String archiveTitle(String name) {
    return '$name बंद करें?';
  }

  @override
  String get archiveMessage =>
      'नई डिलीवरी नहीं दिखेंगी। पुराना हिसाब और बकाया रहेगा, भुगतान दर्ज हो सकेगा।';

  @override
  String get all => 'सभी';

  @override
  String countActive(int count) {
    return '$count चालू';
  }

  @override
  String get monthTotal => 'इस महीने का दूध बिल';

  @override
  String advanceWith(String amount) {
    return 'दूधवालों के पास अग्रिम: $amount';
  }

  @override
  String incompleteWarning(int count) {
    return '$count एंट्री बाकी हैं। यह बिल अधूरा हो सकता है।';
  }

  @override
  String get bySupplier => 'दूधवाले के अनुसार';

  @override
  String get noBillsYet => 'अभी कोई बिल नहीं';

  @override
  String pendingEntries(int count) {
    return '$count बाकी';
  }

  @override
  String get openingBalance => 'पिछला बकाया';

  @override
  String get fromPreviousMonths => 'पिछले महीनों का';

  @override
  String get milkCharges => 'दूध का खर्च';

  @override
  String deliveriesCount(int count) {
    return '$count बार';
  }

  @override
  String get adjustments => 'सुधार';

  @override
  String get recordPaymentReceived => 'प्राप्त भुगतान दर्ज करें';

  @override
  String get recordPaymentMade => 'भुगतान दर्ज करें';

  @override
  String get details => 'विवरण';

  @override
  String get noEntriesThisMonth => 'इस महीने कोई एंट्री नहीं';

  @override
  String get statementDisclaimer =>
      'इस फ़ोन की एंट्री पर आधारित। यह टैक्स बिल नहीं है।';

  @override
  String get payment => 'भुगतान';

  @override
  String get refund => 'वापसी';

  @override
  String generatedOn(String time) {
    return 'बनाया गया $time';
  }

  @override
  String get deletePaymentTitle => 'भुगतान हटाएँ?';

  @override
  String get deleteAdjustmentTitle => 'सुधार हटाएँ?';

  @override
  String get deleteLedgerMessage =>
      'बकाया फिर से गिना जाएगा। बदलाव का रिकॉर्ड रहेगा।';

  @override
  String get balances => 'बकाया';

  @override
  String receivedIn(String month) {
    return '$month में मिला';
  }

  @override
  String get nothingHere => 'कुछ नहीं';

  @override
  String get routes => 'रूट';

  @override
  String get routesHelp => 'ग्राहकों का समूह और क्रम तय करें';

  @override
  String get addRoute => 'रूट जोड़ें';

  @override
  String get renameRoute => 'रूट का नाम बदलें';

  @override
  String get routeName => 'रूट का नाम';

  @override
  String get routeNameHint => 'जैसे स्टेशन रोड';

  @override
  String get noRoutesTitle => 'अभी कोई रूट नहीं';

  @override
  String get noRoutesMessage =>
      'गाँव, सोसायटी या गली जैसे रूट बनाएँ और ग्राहकों को क्रम में लगाएँ।';

  @override
  String stopsCount(int count) {
    return '$count ग्राहक';
  }

  @override
  String unassignedCount(int count) {
    return '$count ग्राहकों का रूट नहीं';
  }

  @override
  String deleteRouteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get deleteRouteMessage => 'ग्राहक रहेंगे, बस रूट नहीं होगा।';

  @override
  String get addCustomersToRoute => 'ग्राहक जोड़ें';

  @override
  String get noStopsInRoute => 'इस रूट में ग्राहक नहीं';

  @override
  String get dragToReorder => 'क्रम बदलने के लिए पकड़कर खींचें';

  @override
  String get removeFromRoute => 'रूट से हटाएँ';

  @override
  String get reports => 'रिपोर्ट';

  @override
  String get milkSold => 'बिका दूध';

  @override
  String get reportNote =>
      'बिक्री = दर्ज दूध × दर। प्राप्त = असल में मिला पैसा। यह मुनाफ़ा नहीं है।';

  @override
  String get highestDues => 'सबसे ज़्यादा बकाया';

  @override
  String get myBusiness => 'मेरा दूध व्यवसाय';

  @override
  String get myHousehold => 'मेरा घर';

  @override
  String get supplierMode => 'दूधवाला मोड';

  @override
  String get customerMode => 'घरेलू मोड';

  @override
  String get businessName => 'व्यवसाय का नाम';

  @override
  String get businessNameHint => 'जैसे श्री डेयरी';

  @override
  String get business => 'व्यवसाय';

  @override
  String get mySuppliers => 'मेरे दूधवाले';

  @override
  String get appearance => 'डिस्प्ले';

  @override
  String get language => 'भाषा';

  @override
  String get largeText => 'बड़े अक्षर';

  @override
  String get largeTextHelp => 'पढ़ने में आसान';

  @override
  String get themeAuto => 'ऑटो';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get mode => 'मोड';

  @override
  String get switchToCustomer => 'घरेलू मोड पर जाएँ';

  @override
  String get switchToSupplier => 'दूधवाला मोड पर जाएँ';

  @override
  String get switchHelp => 'हर मोड का रिकॉर्ड अलग रहता है';

  @override
  String get privacyAndData => 'गोपनीयता और डेटा';

  @override
  String get dataOnPhone => 'आपका डेटा इसी फ़ोन पर रहता है';

  @override
  String get dataOnPhoneHelp =>
      'लॉगिन नहीं, इंटरनेट नहीं चाहिए। कुछ भी अपलोड नहीं होता।';

  @override
  String get deleteModeData => 'इस मोड का डेटा हटाएँ';

  @override
  String get deleteModeDataHelp => 'दूसरे मोड पर असर नहीं';

  @override
  String get deleteModeDataTitle => 'सारे रिकॉर्ड हटाएँ?';

  @override
  String get deleteModeDataMessage =>
      'इस मोड की सारी एंट्री, भुगतान और नाम इस फ़ोन से हट जाएँगे।';

  @override
  String get areYouSure => 'पक्का?';

  @override
  String get cannotUndo => 'इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteForever => 'हमेशा के लिए हटाएँ';

  @override
  String get roleQuestion => 'ऐप कैसे इस्तेमाल करेंगे?';

  @override
  String get roleHelp => 'बाद में बदल सकते हैं या दोनों इस्तेमाल कर सकते हैं।';

  @override
  String get roleCustomerTitle => 'मैं दूध लेता हूँ';

  @override
  String get roleCustomerBody =>
      'घर के लिए रोज़ की दूध डायरी — कितना देना है, सही पता चले।';

  @override
  String get roleSupplierTitle => 'मैं दूध बेचता हूँ';

  @override
  String get roleSupplierBody => 'ग्राहक, डिलीवरी सूची, वसूली और बिल।';

  @override
  String get noLoginNote =>
      'लॉगिन या OTP नहीं। बिना इंटरनेट चलता है। रिकॉर्ड इसी फ़ोन पर रहते हैं।';

  @override
  String get optional => 'वैकल्पिक';

  @override
  String get continueLabel => 'आगे';

  @override
  String get backupRestore => 'बैकअप और रिस्टोर';

  @override
  String get lastBackupLabel => 'आखिरी बैकअप';

  @override
  String get neverBackedUp => 'कभी नहीं';

  @override
  String get backupToday => 'आज';

  @override
  String daysAgo(int count) {
    return '$count दिन पहले';
  }

  @override
  String get backupAdvice =>
      'आपके रिकॉर्ड सिर्फ़ इसी फ़ोन पर हैं। नियमित बैकअप लें और Google Drive में रखें या खुद को भेजें।';

  @override
  String get backupNeededSubtitle =>
      'हाल में बैकअप नहीं — बैकअप के लिए टैप करें';

  @override
  String get createBackup => 'बैकअप बनाएँ';

  @override
  String get createBackupHelp =>
      'घरेलू और दूधवाला दोनों रिकॉर्ड एक फ़ाइल में सेव होते हैं। सुरक्षित रखने के लिए Google Drive, Files या WhatsApp चुनें।';

  @override
  String get backupSaved => 'बैकअप बन गया';

  @override
  String get backupNotSaved => 'बैकअप सेव नहीं हुआ';

  @override
  String get backupPrivacyNote =>
      'बैकअप फ़ाइल पर पासवर्ड नहीं है। जिसके पास फ़ाइल होगी वह रिकॉर्ड पढ़ सकता है, इसलिए इसे निजी रखें।';

  @override
  String get restoreBackup => 'बैकअप से वापस लाएँ';

  @override
  String get restoreBackupHelp =>
      'नए फ़ोन पर या ऐप दोबारा इंस्टॉल करने के बाद इस्तेमाल करें।';

  @override
  String get chooseBackupFile => 'बैकअप फ़ाइल चुनें';

  @override
  String get pleaseWait => 'कृपया रुकें…';

  @override
  String get restorePreviewTitle => 'यह बैकअप वापस लाएँ?';

  @override
  String backupMadeOn(String date) {
    return '$date को बना बैकअप';
  }

  @override
  String previewCounts(int people, int deliveries, int payments) {
    return '$people लोग · $deliveries दूध एंट्री · $payments भुगतान';
  }

  @override
  String previewDates(String from, String to) {
    return '$from से $to तक के रिकॉर्ड';
  }

  @override
  String get backupEmpty => 'इस बैकअप में कोई रिकॉर्ड नहीं है।';

  @override
  String get restoreWarning =>
      'इस फ़ोन का अभी का सारा डेटा इस बैकअप से बदल जाएगा। अभी के डेटा की सुरक्षित कॉपी रखी जाती है, ताकि आप वापस बदल सकें।';

  @override
  String get replaceAndRestore => 'बदलें और वापस लाएँ';

  @override
  String get restoreDone => 'बैकअप वापस आ गया';

  @override
  String get restoreFailed => 'वापस नहीं ला सके। आपका मौजूदा डेटा नहीं बदला।';

  @override
  String get undoRestore => 'पिछला रिस्टोर वापस लें';

  @override
  String undoRestoreHelp(String date) {
    return '$date के रिस्टोर से पहले का डेटा वापस लाएँ।';
  }

  @override
  String get backupErrInvalid => 'यह दूधकार्ड बैकअप फ़ाइल नहीं है।';

  @override
  String get backupErrCorrupt =>
      'यह बैकअप फ़ाइल खराब है या बदली गई है। इसे इस्तेमाल नहीं किया जा सकता।';

  @override
  String get backupErrNewer =>
      'यह बैकअप दूधकार्ड के नए वर्शन का है। पहले ऐप अपडेट करें।';

  @override
  String get backupErrTooLarge => 'यह फ़ाइल बैकअप के लिए बहुत बड़ी है।';

  @override
  String backupErrData(String detail) {
    return 'बैकअप में गलत रिकॉर्ड हैं ($detail)। इसे इस्तेमाल नहीं किया जा सकता।';
  }

  @override
  String get errDatabase =>
      'सेव नहीं हो सका। दूधकार्ड पूरी तरह बंद करके फिर खोलें।';

  @override
  String get errTryAgain => 'कुछ गलत हुआ। कृपया फिर से कोशिश करें।';

  @override
  String get cloudSync => 'क्लाउड सिंक';

  @override
  String get cloudSyncOffSubtitle => 'बंद — डायरी सिर्फ़ इस फ़ोन पर है';

  @override
  String cloudSyncOnSubtitle(String id) {
    return 'चालू · खाता $id';
  }

  @override
  String get cloudIntroTitle => 'डायरी ऑनलाइन सुरक्षित रखें';

  @override
  String get cloudIntroBody =>
      'क्लाउड सिंक से नए फ़ोन पर डायरी वापस मिलती है और दूधवाले या ग्राहकों से जुड़ सकते हैं। फ़ोन नंबर या OTP नहीं — इसकी जगह एक रिकवरी कोड मिलता है।';

  @override
  String get turnOnSync => 'क्लाउड सिंक चालू करें';

  @override
  String get haveRecoveryCode => 'मेरे पास रिकवरी कोड है';

  @override
  String get recoveryCode => 'रिकवरी कोड';

  @override
  String get recoveryCodeTitle => 'अपना रिकवरी कोड सँभालकर रखें';

  @override
  String get recoveryCodeBody =>
      'फ़ोन खो जाए या ऐप दोबारा इंस्टॉल करें तो खाता वापस पाने का यही एक तरीका है। यह कोड किसी को न दें।';

  @override
  String get copyCode => 'कॉपी';

  @override
  String get codeCopied => 'कोड कॉपी हो गया';

  @override
  String get shareCode => 'सेव करें / खुद को भेजें';

  @override
  String get savedCodeCheck => 'मैंने यह कोड सुरक्षित जगह सेव कर लिया है';

  @override
  String get done => 'हो गया';

  @override
  String recoveryShareText(String code) {
    return 'मेरा दूधकार्ड रिकवरी कोड: $code\nइसे निजी रखें। वापस पाने के लिए: दूधकार्ड → सेटिंग्स → क्लाउड सिंक → मेरे पास रिकवरी कोड है।';
  }

  @override
  String get enterCodeTitle => 'रिकवरी कोड डालें';

  @override
  String get enterCodeHelp =>
      'सेव किया हुआ 20 अक्षर का कोड टाइप या पेस्ट करें। डैश और स्पेस से फ़र्क नहीं पड़ता।';

  @override
  String get useSavedCode => 'इस फ़ोन पर सेव कोड इस्तेमाल करें';

  @override
  String get paste => 'पेस्ट';

  @override
  String get restoreAccount => 'खाता वापस लाएँ';

  @override
  String codeProgress(int count) {
    return '$count / 20';
  }

  @override
  String get errCodeFormat => 'इस कोड में गलती है। हर अक्षर जाँचें।';

  @override
  String get errCodeWrong => 'इस कोड का खाता नहीं मिला। कोड जाँचें।';

  @override
  String get errOffline => 'इंटरनेट नहीं है। कनेक्ट करके फिर कोशिश करें।';

  @override
  String get errTooMany =>
      'बहुत ज़्यादा कोशिशें हुईं। कुछ मिनट बाद फिर कोशिश करें।';

  @override
  String get errCloudNotReady =>
      'क्लाउड सिंक अभी तैयार नहीं है। बाद में कोशिश करें।';

  @override
  String get syncOnTitle => 'क्लाउड सिंक चालू है';

  @override
  String get accountLabel => 'खाता';

  @override
  String get showRecoveryCode => 'रिकवरी कोड दिखाएँ';

  @override
  String get showCodeWarning =>
      'ध्यान रखें कि कोई और आपकी स्क्रीन न देख रहा हो।';

  @override
  String get codeNotOnPhone =>
      'कोड इस फ़ोन पर सेव नहीं है। अपनी सेव की हुई कॉपी इस्तेमाल करें।';

  @override
  String get signOutPhone => 'इस फ़ोन से साइन आउट करें';

  @override
  String get signOutWarning =>
      'आपका क्लाउड खाता सुरक्षित रहेगा, पर दोबारा इस्तेमाल के लिए रिकवरी कोड चाहिए होगा। क्या कोड सेव किया है?';

  @override
  String get signedOut => 'इस फ़ोन से साइन आउट हो गया';

  @override
  String get accountRestored => 'खाता वापस आ गया';

  @override
  String get accountCreated => 'क्लाउड सिंक चालू हो गया';

  @override
  String get comingNextNote =>
      'अगले अपडेट में: आपकी डायरी अपने-आप क्लाउड पर सेव होगी और आमंत्रण कोड से दूधवाले या ग्राहकों से जुड़ सकेंगे।';

  @override
  String get cloudUnavailable =>
      'क्लाउड सिंक अभी उपलब्ध नहीं है। डायरी इस फ़ोन पर सामान्य रूप से चलती है।';

  @override
  String get errLinkedReadOnly =>
      'यह आपका दूधवाला दर्ज करता है। बदलने के लिए उनसे कहें।';

  @override
  String get inviteCustomer => 'दूधकार्ड पर आमंत्रित करें';

  @override
  String get inviteCustomerHelp =>
      'इस ग्राहक को कोड भेजें। जुड़ने के बाद उन्हें आपकी हर डिलीवरी और भुगतान तुरंत दिखेगा।';

  @override
  String get linkWaiting => 'आमंत्रण भेजा — जुड़ने का इंतज़ार';

  @override
  String get linkJoined => 'जुड़ा हुआ';

  @override
  String get linkJoinedHelp =>
      'यह ग्राहक आपकी एंट्री अपने दूधकार्ड में तुरंत देखता है।';

  @override
  String get newInviteCode => 'नया आमंत्रण कोड';

  @override
  String get needCloudSyncHelp =>
      'जोड़ने के लिए पहले इस फ़ोन पर क्लाउड सिंक चालू करें।';

  @override
  String inviteCodeTitle(String name) {
    return '$name के लिए आमंत्रण कोड';
  }

  @override
  String get inviteCodeHelp =>
      'एक बार चलता है, 7 दिन मान्य। ग्राहक दूधकार्ड खोलें → मैं दूध लेता हूँ → कोड से जुड़ें।';

  @override
  String inviteShareText(String seller, String code) {
    return 'दूधकार्ड पर मेरी दूध डायरी से जुड़ें ($seller)।\nकोड: $code\nदूधकार्ड खोलें → मैं दूध लेता हूँ → कोड से जुड़ें। 7 दिन मान्य।';
  }

  @override
  String get sendCode => 'कोड भेजें';

  @override
  String get joinWithCode => 'कोड से जुड़ें';

  @override
  String get joinTitle => 'दूधवाले से जुड़ें';

  @override
  String get joinHelp => 'दूधवाले का भेजा 8 अक्षर का कोड डालें।';

  @override
  String get checkCode => 'कोड जाँचें';

  @override
  String get joinPreview => 'आपकी दूध डायरी आपके साथ साझा करना चाहते हैं।';

  @override
  String get joinPreviewHelp =>
      'वे जो भी डिलीवरी और भुगतान दर्ज करेंगे, आपको तुरंत दिखेगा। एंट्री सिर्फ़ वही बदल सकते हैं।';

  @override
  String get acceptJoin => 'जुड़ें';

  @override
  String joinedDone(String name) {
    return '$name से जुड़ गए';
  }

  @override
  String get errInviteNotFound => 'इस कोड का आमंत्रण नहीं मिला। कोड जाँचें।';

  @override
  String get errInviteUsed =>
      'यह कोड पहले ही इस्तेमाल हो चुका है। दूधवाले से नया कोड लें।';

  @override
  String get errInviteExpired =>
      'इस कोड की अवधि खत्म हो गई। दूधवाले से नया कोड लें।';

  @override
  String get errInviteOwn =>
      'यह आपका अपना आमंत्रण है। ग्राहक के फ़ोन पर डालें।';

  @override
  String get linkedBadge => 'जुड़ा';

  @override
  String mirrorBanner(String name) {
    return 'एंट्री $name के दूधकार्ड से आती हैं और तुरंत अपडेट होती हैं। इन्हें सिर्फ़ वही बदल सकते हैं।';
  }

  @override
  String get mirrorPending => 'दूधवाले ने अभी एंट्री नहीं की';
}
