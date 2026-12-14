// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Western Panjabi (`pnb`).
class AppLocalizationsPnb extends AppLocalizations {
  AppLocalizationsPnb([String locale = 'pnb']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'آواز چالو';

  @override
  String get soundOff => 'آواز بند';

  @override
  String get navHome => 'ہوم';

  @override
  String get navHistory => 'حل کیتے';

  @override
  String get navGame => 'کھیڈ';

  @override
  String get navHelp => 'مدد';

  @override
  String get navSettings => 'سیٹنگاں';

  @override
  String get notFound => 'صفحہ نئیں لبھیا۔';

  @override
  String get back => 'پچھے';

  @override
  String get cancel => 'رد کرو';

  @override
  String get ok => 'ٹھیک اے';

  @override
  String get retry => 'فیر کوشش کرو';

  @override
  String get coverTagline =>
      'نمبر پلیٹ دے چارے ہندسے اوسے ترتیب نال ورت کے اک سچی مساوات بناؤ۔';

  @override
  String get coverTap => 'شروع کرن لئی ٹیپ کرو';

  @override
  String get loginSubtitle =>
      'لاگ ان کرو تاں جو تہاڈے حل کیتے نمبر سانبھے رہن۔';

  @override
  String get loginTeam => 'ٹیم';

  @override
  String loginMember(int n) {
    return 'رکن $n';
  }

  @override
  String get loginCredit => 'کھیڈ دا خیال: پروفیسر Walter A. Carnielli';

  @override
  String get loginOr => 'یا';

  @override
  String get loginGoogle => 'Google نال لاگ ان کرو';

  @override
  String get loginGoogleError =>
      'Google نال لاگ ان نئیں ہو سکیا۔ فیر کوشش کرو۔';

  @override
  String greeting(String name, int points) {
    return 'سلام، $name · $points نمبر';
  }

  @override
  String stepOf(int step, int total) {
    return 'قدم $step/$total';
  }

  @override
  String get modeQuestion => 'کیویں کھیڈنا اے؟';

  @override
  String get modeEducational => 'سکھو';

  @override
  String get modeEducationalDesc =>
      'ہر آپریٹر نوں جانن لئی قدم بہ قدم حل کیتیاں مثالاں۔';

  @override
  String get modeRandom => 'کوئی وی';

  @override
  String get modeRandomDesc =>
      'اوہناں نمبراں وچوں چنیا جاندا اے جیہڑے تسیں حالے حل نئیں کیتے۔';

  @override
  String get modeSpecific => 'خاص نمبر';

  @override
  String get modeSpecificDesc =>
      'جیہڑا چار ہندسیاں دا نمبر حل کرنا اے، آپ لکھو۔';

  @override
  String get modeChallenges => 'چیلنج';

  @override
  String get modeChallengesDesc =>
      'گھڑی دے خلاف یا ہر پلیٹ تے اک وادھو اصول نال کھیڈو تے اپنا ریکارڈ توڑو۔';

  @override
  String get modeAdventure => 'سفر';

  @override
  String get modeAdventureDesc =>
      'کھیڈ دیاں ساریاں پلیٹاں سوکھی توں اوکھی تک اکو راہ تے۔ ہر پڑاء تے ودھ توں ودھ 3 تارے۔';

  @override
  String get modeDaily => 'اج دی پلیٹ';

  @override
  String get modeDailyDesc =>
      'ہر دن اک نواں نمبر، سب لئی اکو جیہا، تے جنا چاہو اونا ویلا۔';

  @override
  String get dailyAlreadyPlayed =>
      'اج دی پلیٹ تسیں کھیڈ چکے او۔ کل نویں پلیٹ لئی فیر آؤ!';

  @override
  String get dailyCopy => 'نتیجہ کاپی کرو';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اج $countString بندیاں نے کھیڈیا',
      one: 'اج $countString بندے نے کھیڈیا',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'اج حالے کسے نے نئیں کھیڈیا';

  @override
  String dailyDoneIn(String time) {
    return '$time وچ مکایا';
  }

  @override
  String dailyBetterThan(int percent) {
    return '$percent% کھڈاریاں توں چنگا';
  }

  @override
  String get dailyFirstToday => 'اج سب توں پہلاں تسیں کھیڈیا';

  @override
  String get dailyMissedTitle => 'ایس واری نئیں ہویا';

  @override
  String get dailyComeBack => 'کل نویں پلیٹ آوے گی';

  @override
  String get dailyShare => 'شیئر کرو';

  @override
  String get dailyTimer => 'ایس پلیٹ تے ویلے دی کوئی حد نئیں';

  @override
  String get dailyShareMissed => 'حل نئیں ہویا';

  @override
  String get dailyYourSolution => 'تہاڈا حل';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لگاتار $count دن',
      one: 'لگاتار $count دن',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'بِنا ویکھے';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشارے',
      one: '$count اشارہ',
      zero: 'کوئی اشارہ نئیں',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'چھیتی آ رہیا اے';

  @override
  String get continueLabel => 'جاری رکھو';

  @override
  String modeLabel(String mode) {
    return 'موڈ: $mode';
  }

  @override
  String get chooseLevel => 'پدھر چنو';

  @override
  String get levelEasy => 'سوکھا';

  @override
  String get levelIntermediate => 'وچکارلا';

  @override
  String get levelAdvanced => 'اگیرا';

  @override
  String get levelHard => 'اوکھا';

  @override
  String get levelEasyShort => 'سوکھا';

  @override
  String get levelIntermediateShort => 'وچکارلا';

  @override
  String get levelAdvancedShort => 'اگیرا';

  @override
  String get levelHardShort => 'اوکھا';

  @override
  String get levelEasyNote =>
      'اکو پدھر جتھے پوری نہ ونڈی جان والی ونڈ (5 ÷ 2) چلدی اے۔';

  @override
  String get levelIntermediateNote => 'ونڈ دا نتیجہ پورا عدد ہونا چاہیدا اے۔';

  @override
  String get levelAdvancedNote => 'نہ گھن جذر، نہ طاقت۔';

  @override
  String get levelHardNote => 'صرف چار بنیادی عمل تے مطلق قدر۔';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آپریٹر',
      one: '$count آپریٹر',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return 'ہر نمبر لئی $seconds سیکنٹ';
  }

  @override
  String levelBasePoints(int points) {
    return 'بنیادی $points نمبر';
  }

  @override
  String get fourDigitNumber => 'چار ہندسیاں دا نمبر';

  @override
  String get typeFourDigits => '4 ہندسے لکھو۔';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number دا $level وچ کوئی حل نئیں۔ ایہناں وچ ویکھو: $others۔';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number دا کسے وی پدھر تے حل نئیں۔ کوئی ہور نمبر چنو۔';
  }

  @override
  String get start => 'شروع کرو';

  @override
  String levelProgress(int done, int total) {
    return '$total وچوں $done حل';
  }

  @override
  String get practiceMode => 'مشق (بِنا گھڑی)';

  @override
  String get practiceModeHint =>
      'اپنی رفتار نال کھیڈو۔ نہ نمبر ملدے نیں، نہ تاریخ وچ کجھ جاندا اے۔';

  @override
  String get practiceShort => 'مشق';

  @override
  String get practiceTimer => 'بِنا گھڑی';

  @override
  String pointsShort(int points) {
    return '$points نمبر';
  }

  @override
  String get hintStart =>
      'کسے نشان نوں دو ہندسیاں دے وچکار خالی تھاں تے کھچو، یا پہلاں خالی تھاں تے ٹیپ کر کے فیر نشان چنو۔ نشان ہٹان لئی اوہنوں مساوات توں باہر کھچ دیو۔';

  @override
  String gapLabel(int n) {
    return 'خالی تھاں $n';
  }

  @override
  String get removeOperator => 'نشان ہٹاؤ';

  @override
  String hintTitle(int n) {
    return 'اشارہ $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= دا نشان $a تے $b دے وچکار آؤندا اے۔';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a تے $b دے وچکار $op آؤندا اے۔';
  }

  @override
  String hintTooltip(int n) {
    return 'اشارہ $n (نمبراں دا 1/3 کٹے گا)';
  }

  @override
  String get hintTooltipReveal => 'حل وکھاؤ (کوئی نمبر نئیں)';

  @override
  String get hintRevealTitle => 'حل وکھاواں؟';

  @override
  String get hintRevealBody =>
      'ایہہ نمبر بِنا نمبراں دے مکے گا تے قرعے وچ واپس چلا جاوے گا، تاں جو تسیں کسے ہور دن فیر کوشش کر سکو۔';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds سیکنٹ باقی';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× نوں $a تے $b دے وچکار خالی تھاں تے کھچو۔';
  }

  @override
  String get tutorialLinkThree => 'ہن 2 تے 3 دے وچکار اک ہور ×۔';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 برابر 6۔ = نوں 3 تے 6 دے وچکار خالی تھاں تے رکھو۔';

  @override
  String get tutorialVerify => '6 = 6! پکا کرن لئی “جانچو” تے ٹیپ کرو۔';

  @override
  String get tutorialOffScript =>
      'جو چاہو ازماؤ! سبق تے واپس آؤن لئی ↶ واپس نال اک قدم پچھے جاؤ۔';

  @override
  String get tutorialSkip => 'سبق چھڈو';

  @override
  String get liveValuesShow => 'لائیو قدراں وکھاؤ';

  @override
  String get liveValuesHide => 'لائیو قدراں لکاؤ';

  @override
  String get toggleParens => 'قوساں';

  @override
  String get undo => 'واپس';

  @override
  String get skip => 'چھڈو';

  @override
  String get skipTitle => 'ایہہ نمبر چھڈنا اے؟';

  @override
  String get skipBody =>
      'کیہ تسیں اک حل ویکھنا چاہو گے؟ جے نئیں تاں اسیں کجھ نئیں دساں گے: نمبر قرعے وچ واپس جاوے گا تے تسیں کسے ہور دن فیر کوشش کر سکدے او۔';

  @override
  String get skipBodyAdventure =>
      'کیہ تسیں اک حل ویکھنا چاہو گے؟ جے نئیں تاں اسیں کجھ نئیں دساں گے: پڑاء راہ تے کھلا رہوے گا تے تسیں بعد وچ فیر کوشش کر سکدے او۔';

  @override
  String get skipBodyDaily =>
      'کیہ تسیں اک حل ویکھنا چاہو گے؟ چھڈن نال اج دی کوشش مک جاوے گی؛ کل نویں پلیٹ آوے گی۔';

  @override
  String get skipBodyRetry =>
      'کیہ تسیں اک حل ویکھنا چاہو گے؟ جے نئیں تاں اسیں کجھ نئیں دساں گے، تے تسیں جدوں چاہو فیر کوشش کر سکدے او۔';

  @override
  String get close => 'بند کرو';

  @override
  String get skipYes => 'ہاں، وکھاؤ';

  @override
  String get skipNo => 'نئیں، بس چھڈ دیو';

  @override
  String get seeSolutionShort => 'حل';

  @override
  String get verify => 'جانچو';

  @override
  String get fixError => 'غلطی ٹھیک کرو';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'کاپی';

  @override
  String get copied => 'کاپی ہو گیا!';

  @override
  String get pause => 'روکو';

  @override
  String get pausedTitle => 'رکیا ہویا';

  @override
  String get pausedBody => 'رکے رہن دوران مساوات لکی رہندی اے۔';

  @override
  String get resume => 'جاری رکھو';

  @override
  String get timeUp => 'ویلا مک گیا';

  @override
  String get loadingNumber => 'نمبر کڈھیا جا رہیا اے…';

  @override
  String get allSolvedCatalog =>
      'تسیں ایس پدھر دے سارے نمبر حالے لئی حل کر لئے! کوئی ہور پدھر ازماؤ یا “خاص نمبر” موڈ وچ کوئی نمبر لکھو۔';

  @override
  String get alreadySolved =>
      'ایہہ نمبر تسیں ایس پدھر تے پہلاں ای حل کر چکے او۔ فیر کھیڈ سکدے او، پر نمبر نئیں ملن گے۔';

  @override
  String get noGame => 'کوئی کھیڈ نئیں چل رہی۔';

  @override
  String get newGame => 'نویں کھیڈ';

  @override
  String get infoNumber => 'نمبر';

  @override
  String get infoDigits => 'ہندسے';

  @override
  String get infoMode => 'موڈ';

  @override
  String get infoLevel => 'پدھر';

  @override
  String get wrongTitle => 'مساوات سچی نئیں';

  @override
  String wrongBody(String left, String right) {
    return 'کھبا پاسا $left اے تے سجا $right۔ بدل کے فیر کوشش کرو۔';
  }

  @override
  String get errDivisionByZero => 'صفر نال ونڈ';

  @override
  String get errDivisionByZeroBody =>
      'صفر نال ونڈ نئیں ہو سکدی۔ چمکدا نشان بدلو۔';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'پوری نہ ہون والی ونڈ: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level وچ ہر ونڈ دا نتیجہ پورا عدد ہونا چاہیدا اے۔ چمکدا نشان یا قوساں بدلو۔';
  }

  @override
  String get errFactorialDomain => 'غلط فیکٹوریل';

  @override
  String get errFactorialDomainBody =>
      'فیکٹوریل صرف 0 یا اوہدے توں وڈے پورے عدداں دا ہوندا اے۔';

  @override
  String get errFactorialTooLarge => 'فیکٹوریل بہت وڈا';

  @override
  String get errFactorialTooLargeBody => '!20 تک دے فیکٹوریل ای ورتو۔';

  @override
  String get errEvenRoot => 'منفی عدد دا جذر';

  @override
  String get errEvenRootBody => 'منفی عدد دا مربع جذر اصلی عدد نئیں ہوندا۔';

  @override
  String get errZeroNegPower => 'صفر دی منفی طاقت';

  @override
  String get errZeroNegPowerBody => '0 دی منفی طاقت دی تعریف نئیں۔';

  @override
  String get errComplexPower => 'غیر اصلی طاقت';

  @override
  String get errComplexPowerBody =>
      'منفی بنیاد تے ادھورے طاقت نما نال اصلی عدد نئیں بندا۔';

  @override
  String get errTooLarge => 'عدد بہت وڈا';

  @override
  String get errTooLargeBody =>
      'نتیجہ حد توں باہر چلا گیا۔ کوئی ہور مساوات ازماؤ۔';

  @override
  String get errNotAllowed => 'ایس پدھر وچ ایہہ آپریٹر نئیں';

  @override
  String get errNotAllowedBody => 'ایہہ آپریٹر ایس پدھر وچ نئیں ملدا۔';

  @override
  String get resultTrue => 'مساوات سچی اے';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds سیکنٹ وچ حل';
  }

  @override
  String get resultLate => 'ٹھیک، پر ویلے توں بعد';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · جانچن توں پہلاں ویلا مک گیا';
  }

  @override
  String get revealedTitle => 'اک ممکن حل';

  @override
  String revealedDetail(String number) {
    return 'ایس واری نمبر نئیں۔ $number قرعے وچ رہوے گا تاں جو تسیں فیر کوشش کر سکو۔';
  }

  @override
  String get revealedDetailAdventure =>
      'ایس واری تارے نئیں۔ پڑاء راہ تے کھلا رہوے گا تاں جو تسیں فیر کوشش کر سکو۔';

  @override
  String get revealedDetailDaily => 'ایس واری نمبر نئیں۔ کل نویں پلیٹ آوے گی۔';

  @override
  String get revealedDetailRetry =>
      'ایس واری نمبر نئیں۔ تسیں جدوں چاہو فیر کوشش کر سکدے او۔';

  @override
  String get points => 'نمبر';

  @override
  String get total => 'کل';

  @override
  String achievementUnlocked(String title) {
    return 'کامیابی: $title';
  }

  @override
  String get achievementBanner => 'کامیابی ملی';

  @override
  String savedReplay(String number) {
    return '$number پہلاں توں تہاڈے حل کیتے نمبراں وچ اے';
  }

  @override
  String get saving => 'سانبھیا جا رہیا اے…';

  @override
  String get saveError => 'سانبھیا نئیں جا سکیا۔ اپنا کنکشن ویکھو۔';

  @override
  String get menu => 'مینو';

  @override
  String get nextNumber => 'اگلا نمبر';

  @override
  String get historyEyebrow => 'تہاڈی تاریخ';

  @override
  String get historyTitle => 'حل کیتے';

  @override
  String get historyLoading => 'تہاڈی تاریخ لوڈ ہو رہی اے…';

  @override
  String get solvedCount => 'حل کیتے';

  @override
  String get skippedCount => 'چھڈے';

  @override
  String get filterAll => 'سارے';

  @override
  String get historyEmpty => 'ایتھے حالے کوئی حل کیتا نمبر نئیں۔ شروع کریے؟';

  @override
  String get historyError => 'تہاڈی تاریخ لوڈ نئیں ہو سکی۔';

  @override
  String get today => 'اج';

  @override
  String get yesterday => 'کل';

  @override
  String get latexCopied => 'LaTeX کاپی ہو گیا';

  @override
  String get lateTag => 'دیر نال';

  @override
  String get skippedEmpty =>
      'کوئی چھڈیا نمبر نئیں۔ جیہڑے نمبر تسیں چھڈو گے اوہ ایتھے دسن گے تاں جو فیر کوشش کر سکو۔';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count واری چھڈیا',
      one: '$count واری چھڈیا',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'حل ویکھیا';

  @override
  String get tryAgain => 'کوشش کرو';

  @override
  String achievementsTitle(int count, int total) {
    return 'کامیابیاں · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'کھلی';

  @override
  String get achievementLocked => 'بند';

  @override
  String get achFirstSolve => 'پہلی پلیٹ';

  @override
  String get achFirstSolveDesc => 'اپنا پہلا نمبر حل کرو۔';

  @override
  String get achTenInTime => 'گھڑی توں تیز';

  @override
  String get achTenInTimeDesc => 'ویلے دے اندر 10 نمبر حل کرو۔';

  @override
  String get achBlind => 'اکھاں تے پٹی';

  @override
  String get achBlindDesc => 'لائیو قدراں ویکھے بِنا اک نمبر حل کرو۔';

  @override
  String get achThreeStars => 'سخت مقابلہ';

  @override
  String get achThreeStarsDesc => '★3 والا نمبر حل کرو۔';

  @override
  String get achAllLevels => 'ہر پوڑی';

  @override
  String get achAllLevelsDesc => 'ہر پدھر تے اک نمبر حل کرو۔';

  @override
  String get achStreak5 => 'لگاتار جت';

  @override
  String get achStreak5Desc => 'ویلے دے اندر تے بِنا اشارے لگاتار 5 ٹھیک۔';

  @override
  String get achDaily7 => 'پورا ہفتہ';

  @override
  String get achDaily7Desc => 'لگاتار 7 دن روز اک پلیٹ حل کرو۔';

  @override
  String get achHundred => 'سینکڑا';

  @override
  String get achHundredDesc => '100 نمبر حل کرو۔';

  @override
  String get settingsEyebrow => 'پسند';

  @override
  String get settingsTitle => 'سیٹنگاں';

  @override
  String get theme => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'ہلکی';

  @override
  String get themeDark => 'گوڑھی';

  @override
  String get themeHint =>
      'جدوں تک تسیں کوئی ہور نہ چنو، ڈیوائس دی تھیم چلدی اے۔';

  @override
  String get settingsGame => 'کھیڈ';

  @override
  String get settingsLiveValues => 'لائیو قدراں';

  @override
  String get settingsLiveValuesHint =>
      'مساوات بناندیاں = دے دوویں پاسیاں دی قدر وکھاندا اے۔';

  @override
  String get settingsHaptics => 'کمبنی';

  @override
  String get settingsReduceMotion => 'گھٹ حرکت';

  @override
  String get settingsReduceMotionHint =>
      'نشاناں، جشن تے اشاریاں دی اینیمیشن بند کردا اے۔';

  @override
  String get settingsHints => 'پہلی کھیڈ دا سبق';

  @override
  String get settingsHintsHint =>
      'چالو کرن تے اگلی کھیڈ وچ رہنمائی (1 × 2 × 3 = 6) فیر ہووے گی۔';

  @override
  String get seedColor => 'مڈھلا رنگ';

  @override
  String get pickColor => 'رنگ چنو';

  @override
  String get fontFamily => 'فونٹ';

  @override
  String get fontSize => 'اکھراں دا سائز';

  @override
  String get fontSample => 'چارے ہندسے ترتیب نال ورتو۔';

  @override
  String get sound => 'آواز';

  @override
  String get soundEffects => 'آواز دے اثر';

  @override
  String get music => 'سنگیت';

  @override
  String get languageSection => 'بولی';

  @override
  String get signOut => 'لاگ آؤٹ';

  @override
  String get accountTooltip => 'تہاڈا اکاؤنٹ';

  @override
  String get accountProfile => 'پروفائل ویکھو';

  @override
  String get settingsReset => 'ڈیفالٹ تے واپس';

  @override
  String get settingsResetTitle => 'ڈیفالٹ سیٹنگاں تے واپس جانا اے؟';

  @override
  String get settingsResetBody =>
      'تھیم، رنگ، اکھراں دا سائز، کھیڈ دیاں چوناں، آواز تے بولی ڈیفالٹ تے واپس آ جان گے۔ تہاڈی پیش رفت، نمبر تے ریکارڈ اوویں رہن گے۔';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'ای میل';

  @override
  String get player => 'کھڈاری';

  @override
  String get settingsGroupPlayer => 'کھڈاری';

  @override
  String get settingsGroupAppearance => 'شکل';

  @override
  String get settingsGroupGame => 'کھیڈ';

  @override
  String get statDayStreak => 'لگاتار دن';

  @override
  String get avatarCreate => 'میرا اوتار بناؤ';

  @override
  String get avatarYours => 'تہاڈا اوتار';

  @override
  String get openProfile => 'اپنی پروفائل کھولو';

  @override
  String get avatarTitle => 'تہاڈا روبوٹ';

  @override
  String get avatarPreview => 'روبوٹ دی جھلک';

  @override
  String get avatarShuffle => 'رلاؤ';

  @override
  String get avatarSave => 'اوتار سانبھو';

  @override
  String get avatarSaved => 'سانبھیا گیا';

  @override
  String get avatarSaveError =>
      'حالے تہاڈا اوتار سانبھیا نئیں جا سکیا۔ تھوڑی دیر بعد فیر کوشش کرو۔';

  @override
  String get avatarGroupHead => 'سر';

  @override
  String get avatarGroupTop => 'اتلا حصہ';

  @override
  String get avatarGroupEyes => 'اکھاں';

  @override
  String get avatarGroupMouth => 'منہ';

  @override
  String get avatarGroupSide => 'پاسے';

  @override
  String get avatarGroupAcc => 'سجاوٹ';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'گول کونے',
      'square': 'چورس',
      'capsule': 'کیپسول',
      'round': 'گول',
      'octagon': 'اٹھ کونا',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'کجھ نئیں',
      'antenna': 'اینٹینا',
      'twoAntennas': 'دو اینٹینے',
      'spring': 'اسپرنگ',
      'heart': 'دل',
      'propeller': 'پکھا',
      'dome': 'گنبد',
      'crown': 'تاج',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'گول',
      'lashes': 'پلکاں',
      'hearts': 'دل',
      'wink': 'اکھ مارنا',
      'sleepy': 'اونگھیاں',
      'glasses': 'عینک',
      'visor': 'وائزر',
      'cyclops': 'اک اکھ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'مسکان',
      'teeth': 'نکے دند',
      'open': 'کھلا',
      'wave': 'لہر',
      'grille': 'جالی',
      'line': 'سدھا',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'کجھ نئیں',
      'bolts': 'بولٹ',
      'headphones': 'ہیڈفون',
      'gears': 'گراریاں',
      'rods': 'سلاخاں',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'کجھ نئیں',
      'cheeks': 'گلھاں',
      'bowTie': 'بو ٹائی',
      'tie': 'ٹائی',
      'medal': 'تمغہ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'کیویں کھیڈیے';

  @override
  String get helpTabPlay => 'کھیڈو';

  @override
  String get helpTabOperators => 'آپریٹر';

  @override
  String get helpTabScoring => 'نمبر';

  @override
  String get helpExample => 'مثال';

  @override
  String get helpExampleCaption => 'پلیٹ 1236 نال 1 × 2 × 3 = 6 بندا اے۔';

  @override
  String get helpKeys => 'کی بورڈ';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter جانچو · Esc چھڈو · ← → کرسر ہلاؤ · Ctrl+Z واپس · ⌫ مٹاؤ · H اشارہ\n+ − * / ^ = نشان · ( ) قوساں · | مطلق قدر · [ ] فلور · $lb $rb سیلنگ · ! فیکٹوریل · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ دو ہندسیاں دے وچکار آؤندے نیں۔ √، ∛ تے −x کسے ہندسے یا کھلدی قوس توں پہلاں آؤندے نیں، تے ! بعد وچ۔';

  @override
  String get opAdd => 'جمع';

  @override
  String get opSub => 'منفی';

  @override
  String get opMul => 'ضرب';

  @override
  String get opDiv => 'ونڈ';

  @override
  String get opPow => 'طاقت';

  @override
  String get opNeg => 'نشان بدلنا';

  @override
  String get opSqrt => 'مربع جذر';

  @override
  String get opCbrt => 'گھن جذر';

  @override
  String get opFact => 'فیکٹوریل';

  @override
  String get opAbs => 'مطلق قدر';

  @override
  String get opFloor => 'فلور';

  @override
  String get opCeil => 'سیلنگ';

  @override
  String get lessonsTitle => 'آپریٹر سکھو';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total وچوں $done سبق';
  }

  @override
  String get lessonsIntro =>
      'ہر سبق وچ اک آپریٹر نال اک پلیٹ قدم بہ قدم حل ہوندی اے۔ فیر بِنا گھڑی تہاڈی واری۔';

  @override
  String get lessonDone => 'سبق مکمل';

  @override
  String get lessonPrev => 'پچھلا قدم';

  @override
  String get lessonNext => 'اگلا قدم';

  @override
  String get lessonPlay => 'چلاؤ';

  @override
  String get lessonNowYou => 'ہن تہاڈی واری';

  @override
  String lessonStepStart(String number) {
    return 'پلیٹ $number: چار ہندسے، اوسے ترتیب وچ۔';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a تے $b دے وچکار $op ($name) رکھدے آں۔';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) لاندے آں۔';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'اخیر وچ $a تے $b دے وچکار =: دوویں پاسے برابر۔';
  }

  @override
  String get help1 =>
      'پلیٹ دے چارے ہندسے اوسے ترتیب نال ورتو جیویں اوہ دسدے نیں۔';

  @override
  String get help2 =>
      '= دو ہندسیاں دے وچکار صرف اک واری آؤندا اے تے مساوات نوں دو پاسیاں وچ ونڈدا اے۔';

  @override
  String get help3 =>
      'کسے نشان نوں دو ہندسیاں دے وچکار خالی تھاں تے کھچو، یا خالی تھاں تے ٹیپ کر کے فیر نشان تے ٹیپ کرو۔ قوساں تے باقی جوڑی والے نشان دو ٹکڑیاں وچ آؤندے نیں، اک کھولن دا تے اک بند کرن دا۔ نشان نوں سرکان لئی کھچو؛ ہٹان لئی اوہنوں مساوات توں باہر کھچو، یا اوہدے تے ٹیپ کر کے ✕ دباؤ۔';

  @override
  String get help4 =>
      'مساوات بالکل تھلے LaTeX وچ دسدی اے، تے “کاپی” نال کوڈ لے سکدے او۔ “جانچو” ویکھدا اے پئی دوویں پاسے برابر نیں یا نئیں۔ “چھڈو” پچھدا اے پئی تسیں حل ویکھنا چاہندے او؛ نہ ویکھو تاں نمبر کسے ہور دن فیر آوے گا۔';

  @override
  String get helpFraction =>
      'پوری نہ ہون والی ونڈ (جیویں 5 ÷ 2) صرف سوکھے پدھر وچ چلدی اے۔';

  @override
  String get helpScoringTitle => 'نمبر کیویں ملدے نیں';

  @override
  String get helpScoringTime => 'ویلا';

  @override
  String get helpScoringBaseCol => 'بنیادی';

  @override
  String get helpScoringBase =>
      'ہر حل کیتے نمبر تے اوس پدھر دے بنیادی نمبر ملدے نیں۔';

  @override
  String get helpScoringBonus =>
      'ویلے دا بونس: جانچن ویلے گھڑی تے بچے ہر 5 سیکنٹ تے +1 نمبر۔';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'مثال: وچکارلا (بنیادی $base) وچ $seconds سیکنٹ باقی رہندیاں جانچن تے $total نمبر۔';
  }

  @override
  String get helpScoringLate =>
      'ویلا مکن توں بعد وی مکا سکدے او: نمبر حل گنیا جاوے گا، پر 0 نمبر۔';

  @override
  String get helpScoringReplay =>
      'اوسے پدھر تے پہلاں حل کیتا نمبر دوبارہ حل کرن تے نمبر نئیں ملدے۔';

  @override
  String get helpScoringHints =>
      'اشارے: پہلا = دی تھاں دسدا اے (2/3 نمبر بچدے نیں)، دوجا اک نشان تے اوہدی تھاں (1/3)، تے تیجا پورا حل وکھا دیندا اے (0 نمبر؛ نمبر قرعے وچ مڑدا اے)۔';

  @override
  String get helpScoringBlind =>
      'بِنا ویکھے: پورا نمبر لائیو قدراں بند رکھ کے حل کرو تاں نمبر ×1.25۔';

  @override
  String get helpScoringCombo =>
      'کومبو: ویلے دے اندر تے بِنا اشارے ہر لگاتار ٹھیک جواب تے +10% (ودھ توں ودھ +50%)۔ چھڈن نال کومبو صفر ہو جاندا اے۔';

  @override
  String get helpDayStreak =>
      'لگاتار دن: کسے وی موڈ وچ روز گھٹو گھٹ اک پلیٹ حل کرو تاں لڑی ودھدی اے۔ حل ویکھنا نئیں گنیا جاندا۔';

  @override
  String get helpScoringPractice => 'مشق تے سبقاں وچ نمبر نئیں ملدے۔';

  @override
  String helpScoringPause(int seconds) {
    return 'ہر نمبر تے $seconds سیکنٹ دا اک وقفہ لے سکدے او؛ اوس ویلے گھڑی رکدی اے تے مساوات لک جاندی اے۔';
  }

  @override
  String get helpGotIt => 'سمجھ گیا';

  @override
  String get homePage => 'مڈھلا صفحہ';

  @override
  String get adventureCurrent => 'ہن والا';

  @override
  String adventureCollapse(String level) {
    return '$level سمیٹو';
  }

  @override
  String adventureExpand(String level) {
    return '$level کھولو';
  }

  @override
  String adventureStage(int number) {
    return 'پڑاء $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'پچھلے پدھر دے $count پڑاء مکان تے کھلے گا۔';
  }

  @override
  String get adventureLockedStage => 'پچھلے پڑاء مکان تے ایہہ پڑاء کھلے گا۔';

  @override
  String get adventureStarsRule =>
      'حل کرن تے ★، ویلے دے اندر تے بِنا اشارے ★★، ادھا ویلا بچا کے ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'سفر دے پہلے $count پڑاواں وچ ویلے دا دباء نئیں: ویلا مِنیا جاندا اے پر مکدا نئیں۔';
  }

  @override
  String adventureContinue(int number) {
    return 'پڑاء $number جاری رکھو';
  }

  @override
  String get adventureAllDone => 'تسیں پوری راہ مکا لئی!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تارے',
      one: '$count تارا',
      zero: 'کوئی تارا نئیں',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'اگلا پڑاء';

  @override
  String get adventureTrail => 'راہ';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'پڑاء $number، پلیٹ $plate، $state';
  }

  @override
  String get adventureStateDone => 'مکمل';

  @override
  String get adventureStateOpen => 'کھلا';

  @override
  String get adventureStateLocked => 'بند';

  @override
  String get adventureOps => 'آپریٹر';

  @override
  String get challengeClockTitle => 'گھڑی دے خلاف';

  @override
  String get challengeClockTag => '3 منٹ';

  @override
  String get challengeClockDesc =>
      '3 منٹاں وچ جنیاں ہو سکن پلیٹاں حل کرو۔ چھڈن تے 10 سیکنٹ کٹدے نیں۔ ہر نویں پوڑی تے +10 سیکنٹ۔';

  @override
  String get challengeRestrictedTitle => 'پابندی والا';

  @override
  String get challengeRestrictedTag => 'وادھو اصول';

  @override
  String get challengeRestrictedDesc =>
      'ہر پلیٹ نال اک اصول آؤندا اے: + نئیں، = پکی تھاں تے، کوئی لازمی آپریٹر… تہاڈے کول 3 جاناں نیں۔';

  @override
  String get challengeLadder =>
      'دوویں چیلنج سوکھے توں شروع ہوندے نیں تے ہر 3 ٹھیک جواباں تے اک پوڑی اتے جاندے نیں، اوکھے تک۔ نہ اشارے، نہ وقفہ۔';

  @override
  String get challengeRecord => 'ریکارڈ';

  @override
  String get challengePlays => 'واری کھیڈیا';

  @override
  String get challengePlay => 'کھیڈو';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹاں',
      one: '$count پلیٹ',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'پوڑی $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جاناں',
      one: '$count جان',
      zero: 'کوئی جان نئیں',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'چھڈو −$seconds سیکنٹ';
  }

  @override
  String get runSkipLife => 'چھڈو −♥';

  @override
  String get ruleTitle => 'پلیٹ دا اصول';

  @override
  String ruleForbid(String op) {
    return 'ایس پلیٹ تے $op نئیں چلے گا۔';
  }

  @override
  String ruleRequire(String op) {
    return 'ایس پلیٹ تے مساوات وچ $op ہونا لازمی اے۔';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'ایس پلیٹ تے = نوں $a تے $b دے وچکار ہونا چاہیدا اے۔';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op توں بِنا';
  }

  @override
  String get ruleBroken => 'سچی، پر اصول ٹٹیا';

  @override
  String get runRight => 'ٹھیک!';

  @override
  String get runRightDetail => 'اگلی پلیٹ ہنے آ رہی اے۔';

  @override
  String runStepUp(int step, int seconds) {
    return 'تسیں پوڑی $step تے اپڑے تے $seconds سیکنٹ ملے۔';
  }

  @override
  String get runPlateLost => 'پلیٹ ہتھوں گئی';

  @override
  String get runPlateLostDetail =>
      'تہاڈی اک جان گئی۔ اصول مطابق اک حل ایہہ اے۔';

  @override
  String get runOverClock => 'ویلا مک گیا';

  @override
  String get runOverLives => 'جاناں مک گئیاں';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹاں حل ہوئیاں',
      one: '$count پلیٹ حل ہوئی',
      zero: 'کوئی پلیٹ حل نئیں ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'نواں ریکارڈ!';

  @override
  String runBest(int count) {
    return 'ریکارڈ: $count';
  }

  @override
  String get runPlayAgain => 'فیر کھیڈو';

  @override
  String get runNextPlate => 'اگلی پلیٹ';

  @override
  String get runLastSolution => 'پچھلی پلیٹ دا اک حل:';

  @override
  String get coverHaveAccount => 'پہلاں توں اکاؤنٹ اے؟';

  @override
  String get coverSignIn => 'لاگ ان کرو';

  @override
  String get loginGuest => 'مہمان وجوں جاری رکھو';

  @override
  String get guestError => 'مہمان وجوں شروع نئیں ہو سکیا۔ فیر کوشش کرو۔';

  @override
  String get guest => 'مہمان';

  @override
  String get guestSubtitle => 'پیش رفت صرف ایس ڈیوائس تے سانبھی اے';

  @override
  String get guestCreateAccount => 'اکاؤنٹ بناؤ';

  @override
  String get guestSignOutTitle => 'مہمان موڈ توں باہر نکلنا اے؟';

  @override
  String get guestSignOutBody =>
      'مہمان وجوں تہاڈی پیش رفت مٹ جاوے گی۔ رکھنی اے تاں پہلاں اکاؤنٹ بناؤ۔';

  @override
  String get guestSignOutConfirm => 'نکلو تے پیش رفت چھڈو';

  @override
  String get remindTitle => 'اپنی پیش رفت سانبھو';

  @override
  String get remindFirstGame =>
      'مزا آ رہیا اے؟ اکاؤنٹ بناؤ تاں جو حل کیتے نمبر رہن تے تسیں کسے وی ڈیوائس تے کھیڈ سکو۔';

  @override
  String get remindFirstAchievement =>
      'پہلی کامیابی! مہمان وجوں ایہہ صرف ایس ڈیوائس تے اے۔ گوان توں بچان لئی اکاؤنٹ بناؤ۔';

  @override
  String remindSolved(int n) {
    return 'تسیں $n پلیٹاں حل کر چکے او! ایہہ پیش رفت نہ گواچے، ایس لئی اکاؤنٹ بناؤ۔';
  }

  @override
  String get remindLater => 'بعد وچ';

  @override
  String get linkTitle => 'اکاؤنٹ بناؤ';

  @override
  String get linkBody => 'مہمان وجوں کیتا سب کجھ نویں اکاؤنٹ وچ چلا جاوے گا۔';

  @override
  String get linkGoogle => 'Google نال جاری رکھو';

  @override
  String get linkEmail => 'ای میل';

  @override
  String get linkPassword => 'پاس ورڈ';

  @override
  String get linkSubmit => 'ای میل نال اکاؤنٹ بناؤ';

  @override
  String get linkDone => 'اکاؤنٹ بن گیا! تہاڈی پیش رفت سانبھی گئی۔';

  @override
  String get linkExistsTitle => 'ایہہ اکاؤنٹ پہلاں توں ہے';

  @override
  String get linkExistsBody =>
      'ایس اکاؤنٹ وچ لاگ ان کرن نال ایس ڈیوائس تے مہمان دی پیش رفت مٹ جاوے گی۔';

  @override
  String get linkExistsConfirm => 'فیر وی لاگ ان کرو';

  @override
  String get linkWeakPassword => 'پاس ورڈ وچ گھٹو گھٹ 6 اکھر ہونے چاہیدے نیں۔';

  @override
  String get linkInvalidEmail => 'ای میل ٹھیک نئیں۔';

  @override
  String get linkWrongPassword => 'ایس اکاؤنٹ دا پاس ورڈ غلط اے۔';

  @override
  String get linkError => 'اکاؤنٹ نئیں بن سکیا۔ فیر کوشش کرو۔';

  @override
  String get save => 'سانبھو';

  @override
  String get accountEditName => 'ناں بدلو';

  @override
  String get accountNameLabel => 'ناں';

  @override
  String get accountNameEmpty => 'کوئی ناں لکھو۔';

  @override
  String get accountNameSaved => 'ناں بدل گیا۔';

  @override
  String get accountChangePassword => 'پاس ورڈ بدلو';

  @override
  String get accountCurrentPassword => 'ہن والا پاس ورڈ';

  @override
  String get accountNewPassword => 'نواں پاس ورڈ';

  @override
  String get accountPasswordSaved => 'پاس ورڈ بدل گیا۔';

  @override
  String get accountWrongPassword => 'ہن والا پاس ورڈ ٹھیک نئیں۔';

  @override
  String get accountTooManyAttempts =>
      'لگاتار بہت ساریاں کوششاں ہوئیاں۔ تھوڑا رک کے فیر کوشش کرو۔';

  @override
  String get accountPasswordError => 'پاس ورڈ نئیں بدل سکیا۔ فیر کوشش کرو۔';

  @override
  String get accountForgotPassword => 'میں پاس ورڈ بھل گیا';

  @override
  String accountResetSent(String email) {
    return 'اسیں $email تے نواں پاس ورڈ بنان دا لنک گھلیا اے۔';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a تے $b دے وچکار خالی تھاں';
  }

  @override
  String slotStart(int a) {
    return '$a توں پہلاں خالی تھاں';
  }

  @override
  String slotEnd(int a) {
    return '$a توں بعد خالی تھاں';
  }

  @override
  String get verifyMissingSign => 'اک نشان گھٹ اے';

  @override
  String verifyUnclosed(String sign) {
    return '$sign بند کرو';
  }

  @override
  String verifyStray(String sign) {
    return '$sign وادھو اے';
  }

  @override
  String get verifyMissingEquals => '= نئیں اے';

  @override
  String get paletteOps => 'عمل';

  @override
  String get paletteFunctions => 'فنکشن';

  @override
  String get paletteBrackets => 'کھولو تے بند کرو';

  @override
  String get tipOpenParen => 'کھلدی قوس';

  @override
  String get tipCloseParen => 'بند ہوندی قوس';

  @override
  String tipOpen(String name) {
    return 'کھولو · $name';
  }

  @override
  String tipClose(String name) {
    return 'بند کرو · $name';
  }

  @override
  String get paletteCarryHint => 'مساوات وچ کوئی خالی تھاں ٹیپ کرو';

  @override
  String get paletteSlotHint => 'کوئی نشان چنو';

  @override
  String get paletteSignHint => 'بدلن لئی دوجا نشان چنو';

  @override
  String get treeTitle => 'رکھ';

  @override
  String get showTree => 'رکھ ویکھو';

  @override
  String get dropNowhere => 'ایہہ نشان اوتھے نئیں آ سکدا۔';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'ہن $a تے $b دے وچکار خالی تھاں تے ٹیپ کرو۔';
  }

  @override
  String teamNames(String first, String second) {
    return '$first تے $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a تے $b دے وچکار $op آؤندا اے، تے ایہہ حصہ قوساں وچ اے۔';
  }

  @override
  String get settingsAbout => 'بارے';

  @override
  String get helpPrecedence =>
      'حساب عام ترتیب نال ہوندا اے: پہلاں xʸ، فیر × تے ÷، اخیر وچ + تے −۔ کوئی حصہ پہلاں حل کرنا ہووے تاں اوہنوں قوساں وچ رکھو۔';
}
