// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'दूधकार्ड';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'काल';

  @override
  String get calendar => 'दिनदर्शिका';

  @override
  String get bills => 'हिशोब';

  @override
  String get bill => 'बिल';

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get more => 'अधिक';

  @override
  String get customers => 'ग्राहक';

  @override
  String get customer => 'ग्राहक';

  @override
  String get suppliers => 'दूधवाले';

  @override
  String get supplier => 'दूधवाला';

  @override
  String get collections => 'वसुली';

  @override
  String get deliveries => 'डिलिव्हरी';

  @override
  String get morning => 'सकाळ';

  @override
  String get evening => 'संध्याकाळ';

  @override
  String get extra => 'जास्तीचे';

  @override
  String get extraMilk => 'जास्तीचे दूध';

  @override
  String get addExtraMilk => 'जास्तीचे दूध जोडा';

  @override
  String get delivered => 'दूध मिळाले';

  @override
  String get deliveredAction => 'दिले';

  @override
  String get skipped => 'दूध घेतले नाही';

  @override
  String get pending => 'नोंद बाकी';

  @override
  String get partlyRecorded => 'अर्धवट नोंद';

  @override
  String get upcoming => 'पुढे';

  @override
  String get noDelivery => 'डिलिव्हरी नाही';

  @override
  String get notTaken => 'घेतले नाही';

  @override
  String get changed => 'बदलले';

  @override
  String get change => 'बदला';

  @override
  String get milk => 'दूध';

  @override
  String get litres => 'लिटर';

  @override
  String get amount => 'रक्कम';

  @override
  String get paid => 'भरले';

  @override
  String get toPay => 'द्यायचे बाकी';

  @override
  String get toCollect => 'येणे बाकी';

  @override
  String get advance => 'आगाऊ';

  @override
  String get balance => 'बाकी';

  @override
  String get received => 'मिळाले';

  @override
  String get statusDue => 'बाकी';

  @override
  String get statusSettled => 'पूर्ण भरले';

  @override
  String get statusCredit => 'आगाऊ जमा';

  @override
  String get todaysMilk => 'आजचे दूध';

  @override
  String milkOn(String date) {
    return '$date चे दूध';
  }

  @override
  String monthBill(String month) {
    return '$month चा हिशोब';
  }

  @override
  String get noMilkScheduled => 'या दिवशी दूध ठरलेले नाही.';

  @override
  String gotQuantity(String qty) {
    return '$qty मिळाले';
  }

  @override
  String get markNotDelivered => 'दूध आले नाही';

  @override
  String earlierPending(int count) {
    return 'आधीच्या $count नोंदी बाकी आहेत';
  }

  @override
  String get review => 'पहा';

  @override
  String get emptyCustomerTitle => 'आपला दूधवाला जोडा';

  @override
  String get emptyCustomerMessage =>
      'कोण दूध आणतो, किती आणि दर काय ते जोडा. मग रोज एका टॅपने नोंद करा.';

  @override
  String get emptySupplierTitle => 'पहिला ग्राहक जोडा';

  @override
  String get emptySupplierMessage =>
      'ग्राहकांना ॲपची गरज नाही. नाव, रोजचे दूध आणि दर जोडा.';

  @override
  String get addSupplier => 'दूधवाला जोडा';

  @override
  String get addCustomer => 'ग्राहक जोडा';

  @override
  String get howMuchMilk => 'किती दूध आले?';

  @override
  String usualQuantity(String qty) {
    return 'नेहमी: $qty';
  }

  @override
  String get ratePerLitre => 'प्रति लिटर दर';

  @override
  String get newRatePerLitre => 'नवीन प्रति लिटर दर';

  @override
  String get rateOneOffHelper => 'फक्त या नोंदीसाठी';

  @override
  String rateLine(String rate) {
    return 'दर $rate/L · बदला';
  }

  @override
  String get noteOptional => 'टीप (ऐच्छिक)';

  @override
  String get note => 'टीप';

  @override
  String saveQuantity(String qty) {
    return '$qty जतन करा';
  }

  @override
  String get saved => 'जतन झाले';

  @override
  String get savedSkipped => 'दूध आले नाही अशी नोंद झाली';

  @override
  String savedDelivered(String qty) {
    return '$qty नोंदवले';
  }

  @override
  String get resetToPending => 'ही नोंद काढा';

  @override
  String get resetTitle => 'नोंद काढायची?';

  @override
  String get resetMessage => 'ही नोंद पुन्हा \'बाकी\' दिसेल आणि एकूण बदलेल.';

  @override
  String get reset => 'काढा';

  @override
  String get deleteExtraTitle => 'जास्तीचे दूध काढा';

  @override
  String get deleteExtraMessage => 'ही जास्तीची नोंद हिशोबातून काढली जाईल.';

  @override
  String get delete => 'काढून टाका';

  @override
  String get cancel => 'रद्द';

  @override
  String get ok => 'ठीक';

  @override
  String get save => 'जतन करा';

  @override
  String get add => 'जोडा';

  @override
  String get edit => 'बदला';

  @override
  String get share => 'शेअर करा';

  @override
  String get decrease => 'कमी';

  @override
  String get increase => 'जास्त';

  @override
  String get quantityInLitres => 'लिटरमध्ये प्रमाण';

  @override
  String get previousDay => 'मागील दिवस';

  @override
  String get nextDay => 'पुढील दिवस';

  @override
  String get previousMonth => 'मागील महिना';

  @override
  String get nextMonth => 'पुढील महिना';

  @override
  String get somethingWrong => 'काहीतरी चुकले';

  @override
  String get errFuture => 'पुढच्या तारखेची नोंद करता येत नाही.';

  @override
  String get errQuantity => 'योग्य प्रमाण टाका (100 L पर्यंत).';

  @override
  String get errRate => 'योग्य दर टाका, उदा. 60 किंवा 62.50.';

  @override
  String get errAmount => 'योग्य रक्कम टाका.';

  @override
  String get errName => 'कृपया नाव टाका.';

  @override
  String get errSchedule => 'किमान एका वेळेचे दूध आणि एक दिवस निवडा.';

  @override
  String get errAdjustment => 'रक्कम आणि कारण टाका.';

  @override
  String get paymentReceivedTitle => 'पैसे मिळाले';

  @override
  String get paymentMadeTitle => 'पैसे दिले';

  @override
  String fullDue(String amount) {
    return 'पूर्ण बाकी $amount';
  }

  @override
  String get paymentMode => 'कसे दिले';

  @override
  String get modeCash => 'रोख';

  @override
  String get modeUpi => 'UPI';

  @override
  String get modeBank => 'बँक';

  @override
  String get modeOther => 'इतर';

  @override
  String get date => 'तारीख';

  @override
  String get savePayment => 'पैसे नोंदवा';

  @override
  String paymentSaved(String amount) {
    return '$amount ची नोंद झाली';
  }

  @override
  String get paymentDisclaimer =>
      'ही फक्त तुमची नोंद आहे. ॲप पैसे पाठवत किंवा तपासत नाही.';

  @override
  String get monthSales => 'महिन्याची विक्री';

  @override
  String get salesToday => 'आजची विक्री';

  @override
  String get milkThisShift => 'या वेळचे दूध';

  @override
  String get stopsDone => 'घरे पूर्ण';

  @override
  String get allDone => 'सर्व पूर्ण';

  @override
  String get allRoutes => 'सर्व मार्ग';

  @override
  String get unassigned => 'मार्ग नाही';

  @override
  String get searchCustomer => 'ग्राहक शोधा';

  @override
  String get searchHint => 'नाव, फोन, भाग किंवा # शोधा';

  @override
  String get hideDone => 'पूर्ण लपवा';

  @override
  String get noStopsThisShift => 'या वेळेस डिलिव्हरी ठरलेली नाही.';

  @override
  String get noMatches => 'काही सापडले नाही';

  @override
  String markRemainingDelivered(int count) {
    return 'उरलेले $count दिले असे नोंदवा';
  }

  @override
  String get bulkConfirmTitle => 'डिलिव्हरी खात्री करा';

  @override
  String bulkConfirmMessage(int count, String litres, String amount) {
    return '$count नोंदी · $litres · $amount';
  }

  @override
  String get bulkConfirmNote =>
      'फक्त बाकी नोंदी जतन होतील. आधीच्या नोंदी बदलणार नाहीत.';

  @override
  String get confirmAll => 'होय, नोंदवा';

  @override
  String bulkSaved(int count) {
    return '$count नोंदी जतन झाल्या';
  }

  @override
  String fillMissingDays(int count) {
    return 'बाकी $count नोंदी भरा';
  }

  @override
  String editName(String noun) {
    return '$noun बदला';
  }

  @override
  String get customerDetails => 'ग्राहक माहिती';

  @override
  String get supplierDetails => 'दूधवाल्याची माहिती';

  @override
  String get name => 'नाव';

  @override
  String get customerNameHint => 'उदा. रमेश पाटील';

  @override
  String get supplierNameHint => 'उदा. गणेश दूधवाला';

  @override
  String get phoneOptional => 'मोबाईल (ऐच्छिक)';

  @override
  String get duplicatePhoneWarning =>
      'हा नंबर आधीच आहे. वेगळे घर असेल तर ठीक आहे.';

  @override
  String get addressOptional => 'पत्ता / भाग (ऐच्छिक)';

  @override
  String get route => 'मार्ग';

  @override
  String get milkType => 'दुधाचा प्रकार';

  @override
  String get milkCow => 'गाईचे';

  @override
  String get milkBuffalo => 'म्हशीचे';

  @override
  String get milkMixed => 'मिश्र';

  @override
  String get milkPacket => 'पिशवी';

  @override
  String get milkOther => 'इतर';

  @override
  String get dailyMilk => 'रोजचे दूध';

  @override
  String get whichDays => 'कोणत्या दिवशी?';

  @override
  String get everyDay => 'रोज';

  @override
  String get days => 'दिवस';

  @override
  String get noneShort => 'नाही';

  @override
  String get none => 'काही नाही';

  @override
  String get price => 'दर';

  @override
  String get startDate => 'सुरुवात तारीख';

  @override
  String get oldBalance => 'जुनी बाकी (ऐच्छिक)';

  @override
  String get oldBalanceHelpCustomer => 'ॲप वापरण्यापूर्वीची बाकी रक्कम.';

  @override
  String get oldBalanceHelpSupplier =>
      'आजपूर्वी ग्राहकाकडे बाकी (किंवा आगाऊ) रक्कम.';

  @override
  String get customerOwes => 'ग्राहकाकडे बाकी';

  @override
  String get iOwe => 'मला द्यायचे';

  @override
  String addedName(String name) {
    return '$name जोडले';
  }

  @override
  String get milkPlan => 'दुधाची योजना';

  @override
  String get changeRate => 'दर बदला';

  @override
  String get changeQuantity => 'प्रमाण बदला';

  @override
  String get pauseDelivery => 'थांबवा';

  @override
  String get pauseHelp => 'दूध थांबवा (सुट्टी / बाहेरगावी)';

  @override
  String pausedFromTo(String from, String to) {
    return '$from – $to थांबवले';
  }

  @override
  String get removePause => 'थांबवणे रद्द करा';

  @override
  String rateChangesOn(String rate, String date) {
    return '$date पासून $rate';
  }

  @override
  String get fromDate => 'या तारखेपासून';

  @override
  String oldRateIs(String rate) {
    return 'त्या दिवशीचा दर: $rate';
  }

  @override
  String get rateChangeNote => 'आधीच्या नोंदींचा दर बदलणार नाही.';

  @override
  String get scheduleChangeNote => 'आधीच्या नोंदी बदलणार नाहीत.';

  @override
  String get collect => 'पैसे घ्या';

  @override
  String get pay => 'पैसे द्या';

  @override
  String pendingThisMonth(int count) {
    return 'या महिन्यात $count नोंदी बाकी';
  }

  @override
  String get paymentsReceived => 'मिळालेले पैसे';

  @override
  String get paymentsMade => 'दिलेले पैसे';

  @override
  String get noPaymentsYet => 'अजून पैसे नोंदवले नाहीत';

  @override
  String get balanceCorrection => 'बाकी दुरुस्ती';

  @override
  String get increaseDue => 'बाकी वाढवा';

  @override
  String get decreaseDue => 'बाकी कमी करा';

  @override
  String get reasonRequired => 'कारण *';

  @override
  String get archive => 'बंद करा';

  @override
  String get reactivate => 'पुन्हा सुरू करा';

  @override
  String get archived => 'बंद';

  @override
  String archiveTitle(String name) {
    return '$name बंद करायचे?';
  }

  @override
  String get archiveMessage =>
      'नवीन डिलिव्हरी दिसणार नाहीत. जुना हिशोब आणि बाकी राहील, पैसे नोंदवता येतील.';

  @override
  String get all => 'सर्व';

  @override
  String countActive(int count) {
    return '$count चालू';
  }

  @override
  String get monthTotal => 'या महिन्याचा दुधाचा हिशोब';

  @override
  String advanceWith(String amount) {
    return 'दूधवाल्यांकडे आगाऊ: $amount';
  }

  @override
  String incompleteWarning(int count) {
    return '$count नोंदी बाकी आहेत. हा हिशोब अपूर्ण असू शकतो.';
  }

  @override
  String get bySupplier => 'दूधवाल्यानुसार';

  @override
  String get noBillsYet => 'अजून हिशोब नाही';

  @override
  String pendingEntries(int count) {
    return '$count बाकी';
  }

  @override
  String get openingBalance => 'मागील बाकी';

  @override
  String get fromPreviousMonths => 'आधीच्या महिन्यांचे';

  @override
  String get milkCharges => 'दुधाचे पैसे';

  @override
  String deliveriesCount(int count) {
    return '$count वेळा';
  }

  @override
  String get adjustments => 'दुरुस्ती';

  @override
  String get recordPaymentReceived => 'मिळालेले पैसे नोंदवा';

  @override
  String get recordPaymentMade => 'दिलेले पैसे नोंदवा';

  @override
  String get details => 'तपशील';

  @override
  String get noEntriesThisMonth => 'या महिन्यात नोंदी नाहीत';

  @override
  String get statementDisclaimer =>
      'या फोनवरील नोंदींवर आधारित. हे कर बिल नाही.';

  @override
  String get payment => 'पैसे';

  @override
  String get refund => 'परत केले';

  @override
  String generatedOn(String time) {
    return 'तयार केले $time';
  }

  @override
  String get deletePaymentTitle => 'पैशांची नोंद काढायची?';

  @override
  String get deleteAdjustmentTitle => 'दुरुस्ती काढायची?';

  @override
  String get deleteLedgerMessage =>
      'बाकी पुन्हा मोजली जाईल. या बदलाची नोंद राहील.';

  @override
  String get balances => 'बाकी';

  @override
  String receivedIn(String month) {
    return '$month मध्ये मिळाले';
  }

  @override
  String get nothingHere => 'काही नाही';

  @override
  String get routes => 'मार्ग';

  @override
  String get routesHelp => 'ग्राहकांचे गट आणि क्रम ठरवा';

  @override
  String get addRoute => 'मार्ग जोडा';

  @override
  String get renameRoute => 'मार्गाचे नाव बदला';

  @override
  String get routeName => 'मार्गाचे नाव';

  @override
  String get routeNameHint => 'उदा. स्टेशन रोड';

  @override
  String get noRoutesTitle => 'अजून मार्ग नाहीत';

  @override
  String get noRoutesMessage =>
      'गाव, सोसायटी किंवा गल्ली असे मार्ग बनवा आणि ग्राहक क्रमाने लावा.';

  @override
  String stopsCount(int count) {
    return '$count ग्राहक';
  }

  @override
  String unassignedCount(int count) {
    return '$count ग्राहकांना मार्ग नाही';
  }

  @override
  String deleteRouteTitle(String name) {
    return '$name काढायचा?';
  }

  @override
  String get deleteRouteMessage => 'ग्राहक राहतील, फक्त मार्ग नसेल.';

  @override
  String get addCustomersToRoute => 'ग्राहक जोडा';

  @override
  String get noStopsInRoute => 'या मार्गात ग्राहक नाहीत';

  @override
  String get dragToReorder => 'क्रम बदलण्यासाठी धरून ओढा';

  @override
  String get removeFromRoute => 'मार्गातून काढा';

  @override
  String get reports => 'अहवाल';

  @override
  String get milkSold => 'विकलेले दूध';

  @override
  String get reportNote =>
      'विक्री = नोंदवलेले दूध × दर. मिळाले = प्रत्यक्ष मिळालेले पैसे. हा नफा नाही.';

  @override
  String get highestDues => 'सर्वाधिक बाकी';

  @override
  String get myBusiness => 'माझा दूध व्यवसाय';

  @override
  String get myHousehold => 'माझे घर';

  @override
  String get supplierMode => 'दूधवाला मोड';

  @override
  String get customerMode => 'घरगुती मोड';

  @override
  String get businessName => 'व्यवसायाचे नाव';

  @override
  String get businessNameHint => 'उदा. श्री डेअरी';

  @override
  String get business => 'व्यवसाय';

  @override
  String get mySuppliers => 'माझे दूधवाले';

  @override
  String get appearance => 'दिसणे';

  @override
  String get language => 'भाषा';

  @override
  String get largeText => 'मोठी अक्षरे';

  @override
  String get largeTextHelp => 'वाचायला सोपे';

  @override
  String get themeAuto => 'आपोआप';

  @override
  String get themeLight => 'उजळ';

  @override
  String get themeDark => 'गडद';

  @override
  String get mode => 'मोड';

  @override
  String get switchToCustomer => 'घरगुती मोडवर जा';

  @override
  String get switchToSupplier => 'दूधवाला मोडवर जा';

  @override
  String get switchHelp => 'प्रत्येक मोडच्या नोंदी वेगळ्या राहतात';

  @override
  String get privacyAndData => 'गोपनीयता आणि माहिती';

  @override
  String get dataOnPhone => 'तुमची माहिती याच फोनवर राहते';

  @override
  String get dataOnPhoneHelp =>
      'लॉगिन नाही, इंटरनेट नको. काहीही अपलोड होत नाही.';

  @override
  String get deleteModeData => 'या मोडची माहिती काढा';

  @override
  String get deleteModeDataHelp => 'दुसऱ्या मोडवर परिणाम नाही';

  @override
  String get deleteModeDataTitle => 'सर्व नोंदी काढायच्या?';

  @override
  String get deleteModeDataMessage =>
      'या मोडमधील सर्व नोंदी, पैसे आणि नावे या फोनवरून काढली जातील.';

  @override
  String get areYouSure => 'नक्की?';

  @override
  String get cannotUndo => 'हे परत आणता येणार नाही.';

  @override
  String get deleteForever => 'कायमचे काढा';

  @override
  String get roleQuestion => 'ॲप कसे वापरणार?';

  @override
  String get roleHelp => 'नंतर बदलता किंवा दोन्ही वापरता येईल.';

  @override
  String get roleCustomerTitle => 'मी दूध घेतो';

  @override
  String get roleCustomerBody =>
      'घरासाठी रोजची दूध डायरी — किती द्यायचे ते अचूक कळेल.';

  @override
  String get roleSupplierTitle => 'मी दूध विकतो';

  @override
  String get roleSupplierBody => 'ग्राहक, डिलिव्हरी यादी, वसुली आणि बिल.';

  @override
  String get noLoginNote =>
      'लॉगिन किंवा OTP नाही. इंटरनेटशिवाय चालते. नोंदी याच फोनवर राहतात.';

  @override
  String get optional => 'ऐच्छिक';

  @override
  String get continueLabel => 'पुढे';

  @override
  String get backupRestore => 'बॅकअप आणि रिस्टोअर';

  @override
  String get lastBackupLabel => 'शेवटचा बॅकअप';

  @override
  String get neverBackedUp => 'कधीच नाही';

  @override
  String get backupToday => 'आज';

  @override
  String daysAgo(int count) {
    return '$count दिवसांपूर्वी';
  }

  @override
  String get backupAdvice =>
      'तुमच्या नोंदी फक्त या फोनवर आहेत. नियमित बॅकअप घ्या आणि Google Drive मध्ये ठेवा किंवा स्वतःला पाठवा.';

  @override
  String get backupNeededSubtitle => 'अलीकडे बॅकअप नाही — बॅकअपसाठी टॅप करा';

  @override
  String get createBackup => 'बॅकअप तयार करा';

  @override
  String get createBackupHelp =>
      'घरगुती आणि दूधवाला दोन्ही नोंदी एका फाइलमध्ये जतन होतात. सुरक्षित ठेवण्यासाठी Google Drive, Files किंवा WhatsApp निवडा.';

  @override
  String get backupSaved => 'बॅकअप तयार झाला';

  @override
  String get backupNotSaved => 'बॅकअप जतन झाला नाही';

  @override
  String get backupPrivacyNote =>
      'बॅकअप फाइलला पासवर्ड नाही. फाइल ज्याच्याकडे असेल तो नोंदी वाचू शकतो, म्हणून ती खाजगी ठेवा.';

  @override
  String get restoreBackup => 'बॅकअपमधून परत आणा';

  @override
  String get restoreBackupHelp =>
      'नवीन फोनवर किंवा ॲप पुन्हा इन्स्टॉल केल्यावर वापरा.';

  @override
  String get chooseBackupFile => 'बॅकअप फाइल निवडा';

  @override
  String get pleaseWait => 'कृपया थांबा…';

  @override
  String get restorePreviewTitle => 'हा बॅकअप परत आणायचा?';

  @override
  String backupMadeOn(String date) {
    return '$date रोजी घेतलेला बॅकअप';
  }

  @override
  String previewCounts(int people, int deliveries, int payments) {
    return '$people व्यक्ती · $deliveries दूध नोंदी · $payments पैसे नोंदी';
  }

  @override
  String previewDates(String from, String to) {
    return '$from ते $to पर्यंतच्या नोंदी';
  }

  @override
  String get backupEmpty => 'या बॅकअपमध्ये नोंदी नाहीत.';

  @override
  String get restoreWarning =>
      'या फोनवरील सध्याची सर्व माहिती या बॅकअपने बदलली जाईल. सध्याच्या माहितीची सुरक्षित प्रत ठेवली जाते, त्यामुळे परत बदलता येईल.';

  @override
  String get replaceAndRestore => 'बदलून परत आणा';

  @override
  String get restoreDone => 'बॅकअप परत आणला';

  @override
  String get restoreFailed =>
      'परत आणता आले नाही. तुमची सध्याची माहिती बदलली नाही.';

  @override
  String get undoRestore => 'मागचे रिस्टोअर रद्द करा';

  @override
  String undoRestoreHelp(String date) {
    return '$date रोजी रिस्टोअर करण्यापूर्वीची माहिती परत आणा.';
  }

  @override
  String get backupErrInvalid => 'ही दूधकार्ड बॅकअप फाइल नाही.';

  @override
  String get backupErrCorrupt =>
      'ही बॅकअप फाइल खराब झाली आहे किंवा बदलली आहे. ती वापरता येणार नाही.';

  @override
  String get backupErrNewer =>
      'हा बॅकअप दूधकार्डच्या नवीन आवृत्तीचा आहे. आधी ॲप अपडेट करा.';

  @override
  String get backupErrTooLarge => 'ही फाइल बॅकअपसाठी खूप मोठी आहे.';

  @override
  String backupErrData(String detail) {
    return 'बॅकअपमध्ये चुकीच्या नोंदी आहेत ($detail). तो वापरता येणार नाही.';
  }

  @override
  String get errDatabase =>
      'जतन करता आले नाही. दूधकार्ड पूर्ण बंद करून पुन्हा उघडा.';

  @override
  String get errTryAgain => 'काहीतरी चुकले. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get cloudSync => 'क्लाउड सिंक';

  @override
  String get cloudSyncOffSubtitle => 'बंद — डायरी फक्त या फोनवर आहे';

  @override
  String cloudSyncOnSubtitle(String id) {
    return 'चालू · खाते $id';
  }

  @override
  String get cloudIntroTitle => 'डायरी ऑनलाइन सुरक्षित ठेवा';

  @override
  String get cloudIntroBody =>
      'क्लाउड सिंकमुळे नवीन फोनवर डायरी परत मिळते आणि दूधवाला किंवा ग्राहकांशी जोडता येते. फोन नंबर किंवा OTP नाही — त्याऐवजी एक रिकव्हरी कोड मिळतो.';

  @override
  String get turnOnSync => 'क्लाउड सिंक चालू करा';

  @override
  String get haveRecoveryCode => 'माझ्याकडे रिकव्हरी कोड आहे';

  @override
  String get recoveryCode => 'रिकव्हरी कोड';

  @override
  String get recoveryCodeTitle => 'तुमचा रिकव्हरी कोड जपून ठेवा';

  @override
  String get recoveryCodeBody =>
      'फोन हरवला किंवा ॲप पुन्हा इन्स्टॉल केले तर खाते परत मिळवण्याचा हा एकमेव मार्ग आहे. हा कोड कोणालाही देऊ नका.';

  @override
  String get copyCode => 'कॉपी';

  @override
  String get codeCopied => 'कोड कॉपी झाला';

  @override
  String get shareCode => 'जतन करा / स्वतःला पाठवा';

  @override
  String get savedCodeCheck => 'मी हा कोड सुरक्षित ठिकाणी जतन केला आहे';

  @override
  String get done => 'झाले';

  @override
  String recoveryShareText(String code) {
    return 'माझा दूधकार्ड रिकव्हरी कोड: $code\nहा कोड खाजगी ठेवा. परत मिळवण्यासाठी: दूधकार्ड → सेटिंग्ज → क्लाउड सिंक → माझ्याकडे रिकव्हरी कोड आहे.';
  }

  @override
  String get enterCodeTitle => 'रिकव्हरी कोड टाका';

  @override
  String get enterCodeHelp =>
      'जतन केलेला 20 अक्षरी कोड टाइप किंवा पेस्ट करा. डॅश आणि स्पेस चालतात.';

  @override
  String get useSavedCode => 'या फोनवर जतन केलेला कोड वापरा';

  @override
  String get paste => 'पेस्ट';

  @override
  String get restoreAccount => 'खाते परत आणा';

  @override
  String codeProgress(int count) {
    return '$count / 20';
  }

  @override
  String get errCodeFormat => 'या कोडमध्ये चूक आहे. प्रत्येक अक्षर तपासा.';

  @override
  String get errCodeWrong => 'या कोडचे खाते सापडले नाही. कोड तपासा.';

  @override
  String get errOffline => 'इंटरनेट नाही. कनेक्ट करून पुन्हा प्रयत्न करा.';

  @override
  String get errTooMany =>
      'खूप प्रयत्न झाले. काही मिनिटांनी पुन्हा प्रयत्न करा.';

  @override
  String get errCloudNotReady =>
      'क्लाउड सिंक अजून तयार नाही. नंतर प्रयत्न करा.';

  @override
  String get syncOnTitle => 'क्लाउड सिंक चालू आहे';

  @override
  String get accountLabel => 'खाते';

  @override
  String get showRecoveryCode => 'रिकव्हरी कोड दाखवा';

  @override
  String get showCodeWarning =>
      'तुमची स्क्रीन दुसरे कोणी पाहत नाही याची खात्री करा.';

  @override
  String get codeNotOnPhone =>
      'कोड या फोनवर जतन नाही. तुम्ही जतन केलेली प्रत वापरा.';

  @override
  String get signOutPhone => 'या फोनवरून साइन आउट करा';

  @override
  String get signOutWarning =>
      'तुमचे क्लाउड खाते सुरक्षित राहील, पण पुन्हा वापरण्यासाठी रिकव्हरी कोड लागेल. कोड जतन केला आहे का?';

  @override
  String get signedOut => 'या फोनवरून साइन आउट झाले';

  @override
  String get accountRestored => 'खाते परत आले';

  @override
  String get accountCreated => 'क्लाउड सिंक चालू झाले';

  @override
  String get comingNextNote =>
      'पुढील अपडेटमध्ये: तुमची डायरी आपोआप क्लाउडवर जतन होईल आणि आमंत्रण कोडने दूधवाला किंवा ग्राहकांशी जोडता येईल.';

  @override
  String get cloudUnavailable =>
      'क्लाउड सिंक सध्या उपलब्ध नाही. डायरी या फोनवर नेहमीप्रमाणे चालते.';

  @override
  String get errLinkedReadOnly =>
      'हे तुमचा दूधवाला नोंदवतो. बदलासाठी त्यांना सांगा.';

  @override
  String get inviteCustomer => 'दूधकार्डवर आमंत्रित करा';

  @override
  String get inviteCustomerHelp =>
      'या ग्राहकाला कोड पाठवा. ते जोडले गेले की तुम्ही नोंदवलेली प्रत्येक डिलिव्हरी आणि पेमेंट त्यांना लगेच दिसेल.';

  @override
  String get linkWaiting => 'आमंत्रण पाठवले — जोडण्याची वाट';

  @override
  String get linkJoined => 'जोडलेले';

  @override
  String get linkJoinedHelp =>
      'हा ग्राहक तुमच्या नोंदी त्याच्या दूधकार्डमध्ये लगेच पाहतो.';

  @override
  String get newInviteCode => 'नवीन आमंत्रण कोड';

  @override
  String get needCloudSyncHelp =>
      'जोडण्यासाठी आधी या फोनवर क्लाउड सिंक चालू करा.';

  @override
  String inviteCodeTitle(String name) {
    return '$name साठी आमंत्रण कोड';
  }

  @override
  String get inviteCodeHelp =>
      'एकदाच चालतो, 7 दिवस वैध. ग्राहकाने दूधकार्ड उघडून → मी दूध घेतो → कोडने जोडा.';

  @override
  String inviteShareText(String seller, String code) {
    return 'दूधकार्डवर माझ्या दूध डायरीशी जोडा ($seller).\nकोड: $code\nदूधकार्ड उघडा → मी दूध घेतो → कोडने जोडा. 7 दिवस वैध.';
  }

  @override
  String get sendCode => 'कोड पाठवा';

  @override
  String get joinWithCode => 'कोडने जोडा';

  @override
  String get joinTitle => 'दूधवाल्याशी जोडा';

  @override
  String get joinHelp => 'दूधवाल्याने पाठवलेला 8 अक्षरी कोड टाका.';

  @override
  String get checkCode => 'कोड तपासा';

  @override
  String get joinPreview => 'तुमची दूध डायरी तुमच्याशी शेअर करू इच्छितात.';

  @override
  String get joinPreviewHelp =>
      'ते नोंदवलेली प्रत्येक डिलिव्हरी आणि पेमेंट तुम्हाला लगेच दिसेल. नोंदी फक्त तेच बदलू शकतात.';

  @override
  String get acceptJoin => 'जोडा';

  @override
  String joinedDone(String name) {
    return '$name शी जोडले';
  }

  @override
  String get errInviteNotFound => 'या कोडचे आमंत्रण सापडले नाही. कोड तपासा.';

  @override
  String get errInviteUsed =>
      'हा कोड आधीच वापरला आहे. दूधवाल्याकडून नवीन कोड घ्या.';

  @override
  String get errInviteExpired =>
      'या कोडची मुदत संपली. दूधवाल्याकडून नवीन कोड घ्या.';

  @override
  String get errInviteOwn => 'हे तुमचेच आमंत्रण आहे. ग्राहकाच्या फोनवर टाका.';

  @override
  String get linkedBadge => 'जोडलेले';

  @override
  String mirrorBanner(String name) {
    return 'नोंदी $name यांच्या दूधकार्डमधून येतात आणि लगेच अपडेट होतात. त्या फक्त तेच बदलू शकतात.';
  }

  @override
  String get mirrorPending => 'दूधवाल्याने अजून नोंद केली नाही';
}
