// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'آواز آن';

  @override
  String get soundOff => 'آواز بند';

  @override
  String get navHome => 'ہوم';

  @override
  String get navHistory => 'حل شدہ';

  @override
  String get navGame => 'کھیل';

  @override
  String get navHelp => 'مدد';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get notFound => 'صفحہ نہیں ملا۔';

  @override
  String get back => 'واپس';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get coverTagline =>
      'نمبر پلیٹ کے چاروں ہندسے اسی ترتیب سے استعمال کر کے ایک درست مساوات بنائیں۔';

  @override
  String get coverTap => 'شروع کرنے کے لیے ٹیپ کریں';

  @override
  String get loginSubtitle =>
      'لاگ ان کریں تاکہ آپ کے حل کیے ہوئے نمبر محفوظ رہیں۔';

  @override
  String get loginTeam => 'ٹیم';

  @override
  String loginMember(int n) {
    return 'رکن $n';
  }

  @override
  String get loginCredit => 'کھیل کا خیال: پروفیسر Walter A. Carnielli';

  @override
  String get loginOr => 'یا';

  @override
  String get loginGoogle => 'Google سے لاگ ان کریں';

  @override
  String get loginGoogleError =>
      'Google سے لاگ ان نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String greeting(String name, int points) {
    return 'سلام، $name · $points پوائنٹس';
  }

  @override
  String stepOf(int step, int total) {
    return 'مرحلہ $step/$total';
  }

  @override
  String get modeQuestion => 'کیسے کھیلنا ہے؟';

  @override
  String get modeEducational => 'سیکھیں';

  @override
  String get modeEducationalDesc =>
      'ہر آپریٹر کو جاننے کے لیے مرحلہ وار حل کی گئی مثالیں۔';

  @override
  String get modeRandom => 'کوئی بھی';

  @override
  String get modeRandomDesc =>
      'ان نمبروں میں سے چنا جاتا ہے جو آپ نے ابھی حل نہیں کیے۔';

  @override
  String get modeSpecific => 'مخصوص نمبر';

  @override
  String get modeSpecificDesc => 'جو چار ہندسوں کا نمبر حل کرنا ہے، خود لکھیں۔';

  @override
  String get modeChallenges => 'چیلنج';

  @override
  String get modeChallengesDesc =>
      'گھڑی کے خلاف یا ہر پلیٹ پر ایک اضافی اصول کے ساتھ کھیلیں اور اپنا ریکارڈ توڑیں۔';

  @override
  String get modeAdventure => 'سفر';

  @override
  String get modeAdventureDesc =>
      'کھیل کی ساری پلیٹیں آسان سے مشکل تک ایک ہی راستے پر۔ ہر مرحلے پر زیادہ سے زیادہ 3 ستارے۔';

  @override
  String get modeDaily => 'آج کی پلیٹ';

  @override
  String get modeDailyDesc =>
      'ہر دن ایک نیا نمبر، سب کے لیے ایک جیسا، اور جتنا چاہیں وقت۔';

  @override
  String get dailyAlreadyPlayed =>
      'آج کی پلیٹ آپ کھیل چکے ہیں۔ کل نئی پلیٹ کے لیے پھر آئیں!';

  @override
  String get dailyCopy => 'نتیجہ کاپی کریں';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آج $countString لوگوں نے کھیلا',
      one: 'آج $countString شخص نے کھیلا',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'آج ابھی تک کسی نے نہیں کھیلا';

  @override
  String dailyDoneIn(String time) {
    return '$time میں مکمل';
  }

  @override
  String dailyBetterThan(int percent) {
    return '$percent% کھلاڑیوں سے بہتر';
  }

  @override
  String get dailyFirstToday => 'آج سب سے پہلے آپ نے کھیلا';

  @override
  String get dailyMissedTitle => 'اس بار نہیں ہوا';

  @override
  String get dailyComeBack => 'کل نئی پلیٹ آئے گی';

  @override
  String get dailyShare => 'شیئر کریں';

  @override
  String get dailyTimer => 'اس پلیٹ پر وقت کی کوئی حد نہیں';

  @override
  String get dailyShareMissed => 'حل نہیں ہوا';

  @override
  String get dailyYourSolution => 'آپ کا حل';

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
  String get blindShort => 'بنا دیکھے';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشارے',
      one: '$count اشارہ',
      zero: 'کوئی اشارہ نہیں',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'جلد آ رہا ہے';

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String modeLabel(String mode) {
    return 'موڈ: $mode';
  }

  @override
  String get chooseLevel => 'سطح چنیں';

  @override
  String get levelEasy => 'آسان';

  @override
  String get levelIntermediate => 'درمیانہ';

  @override
  String get levelAdvanced => 'اعلیٰ';

  @override
  String get levelHard => 'مشکل';

  @override
  String get levelEasyShort => 'آسان';

  @override
  String get levelIntermediateShort => 'درمیانہ';

  @override
  String get levelAdvancedShort => 'اعلیٰ';

  @override
  String get levelHardShort => 'مشکل';

  @override
  String get levelEasyNote =>
      'واحد سطح جہاں پوری تقسیم نہ ہونے والی تقسیم (5 ÷ 2) چلتی ہے۔';

  @override
  String get levelIntermediateNote => 'تقسیم کا نتیجہ پورا عدد ہونا چاہیے۔';

  @override
  String get levelAdvancedNote => 'نہ جذرِ مکعب، نہ قوت۔';

  @override
  String get levelHardNote => 'صرف چار بنیادی عمل اور مطلق قدر۔';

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
    return 'ہر نمبر کے لیے $seconds سیکنڈ';
  }

  @override
  String levelBasePoints(int points) {
    return 'بنیادی $points پوائنٹس';
  }

  @override
  String get fourDigitNumber => 'چار ہندسوں کا نمبر';

  @override
  String get typeFourDigits => '4 ہندسے لکھیں۔';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number کا $level میں کوئی حل نہیں۔ ان میں آزمائیں: $others۔';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number کا کسی بھی سطح پر حل نہیں۔ کوئی اور نمبر چنیں۔';
  }

  @override
  String get start => 'شروع کریں';

  @override
  String levelProgress(int done, int total) {
    return '$total میں سے $done حل';
  }

  @override
  String get practiceMode => 'مشق (بغیر گھڑی)';

  @override
  String get practiceModeHint =>
      'اپنی رفتار سے کھیلیں۔ نہ پوائنٹس، نہ تاریخ میں کچھ جاتا ہے۔';

  @override
  String get practiceShort => 'مشق';

  @override
  String get practiceTimer => 'بغیر گھڑی';

  @override
  String pointsShort(int points) {
    return '$points پوائنٹ';
  }

  @override
  String get hintStart =>
      'کسی علامت کو دو ہندسوں کے بیچ خالی جگہ پر گھسیٹیں، یا پہلے خالی جگہ پر ٹیپ کر کے پھر علامت چنیں۔ علامت ہٹانے کے لیے اسے مساوات سے باہر گھسیٹ دیں۔';

  @override
  String gapLabel(int n) {
    return 'خالی جگہ $n';
  }

  @override
  String get removeOperator => 'علامت ہٹائیں';

  @override
  String hintTitle(int n) {
    return 'اشارہ $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= کی علامت $a اور $b کے بیچ آتی ہے۔';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a اور $b کے بیچ $op آتا ہے۔';
  }

  @override
  String hintTooltip(int n) {
    return 'اشارہ $n (پوائنٹس کا 1/3 کٹے گا)';
  }

  @override
  String get hintTooltipReveal => 'حل دکھائیں (کوئی پوائنٹ نہیں)';

  @override
  String get hintRevealTitle => 'حل دکھائیں؟';

  @override
  String get hintRevealBody =>
      'یہ نمبر بغیر پوائنٹس کے ختم ہو گا اور قرعے میں واپس چلا جائے گا، تاکہ آپ کسی اور دن پھر کوشش کر سکیں۔';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds سیکنڈ باقی';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× کو $a اور $b کے بیچ خالی جگہ پر گھسیٹیں۔';
  }

  @override
  String get tutorialLinkThree => 'اب 2 اور 3 کے بیچ ایک اور ×۔';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 برابر 6۔ = کو 3 اور 6 کے بیچ خالی جگہ پر رکھیں۔';

  @override
  String get tutorialVerify => '6 = 6! تصدیق کے لیے “جانچیں” پر ٹیپ کریں۔';

  @override
  String get tutorialOffScript =>
      'جو چاہیں آزمائیں! سبق پر واپس آنے کے لیے ↶ واپس لیں سے ایک قدم پیچھے جائیں۔';

  @override
  String get tutorialSkip => 'سبق چھوڑیں';

  @override
  String get liveValuesShow => 'لائیو قدریں دکھائیں';

  @override
  String get liveValuesHide => 'لائیو قدریں چھپائیں';

  @override
  String get toggleParens => 'قوسین';

  @override
  String get undo => 'واپس لیں';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get skipTitle => 'یہ نمبر چھوڑیں؟';

  @override
  String get skipBody =>
      'کیا آپ ایک حل دیکھنا چاہیں گے؟ اگر نہیں تو ہم کچھ نہیں بتائیں گے: نمبر قرعے میں واپس جائے گا اور آپ کسی اور دن پھر کوشش کر سکتے ہیں۔';

  @override
  String get skipBodyAdventure =>
      'کیا آپ ایک حل دیکھنا چاہیں گے؟ اگر نہیں تو ہم کچھ نہیں بتائیں گے: مرحلہ راستے پر کھلا رہے گا اور آپ بعد میں پھر کوشش کر سکتے ہیں۔';

  @override
  String get skipBodyDaily =>
      'کیا آپ ایک حل دیکھنا چاہیں گے؟ چھوڑنے سے آج کی کوشش ختم ہو جائے گی؛ کل نئی پلیٹ آئے گی۔';

  @override
  String get skipBodyRetry =>
      'کیا آپ ایک حل دیکھنا چاہیں گے؟ اگر نہیں تو ہم کچھ نہیں بتائیں گے اور آپ جب چاہیں پھر کوشش کر سکتے ہیں۔';

  @override
  String get close => 'بند کریں';

  @override
  String get skipYes => 'ہاں، دکھائیں';

  @override
  String get skipNo => 'نہیں، بس چھوڑ دیں';

  @override
  String get seeSolutionShort => 'حل';

  @override
  String get verify => 'جانچیں';

  @override
  String get fixError => 'غلطی ٹھیک کریں';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'کاپی';

  @override
  String get copied => 'کاپی ہو گیا!';

  @override
  String get pause => 'روکیں';

  @override
  String get pausedTitle => 'رکا ہوا';

  @override
  String get pausedBody => 'رکے رہنے کے دوران مساوات چھپی رہتی ہے۔';

  @override
  String get resume => 'جاری رکھیں';

  @override
  String get timeUp => 'وقت ختم';

  @override
  String get loadingNumber => 'نمبر نکالا جا رہا ہے…';

  @override
  String get allSolvedCatalog =>
      'آپ نے اس سطح کے سارے نمبر فی الحال حل کر لیے! کوئی اور سطح آزمائیں یا “مخصوص نمبر” موڈ میں کوئی نمبر لکھیں۔';

  @override
  String get alreadySolved =>
      'یہ نمبر آپ اس سطح پر پہلے ہی حل کر چکے ہیں۔ پھر کھیل سکتے ہیں، مگر پوائنٹس نہیں ملیں گے۔';

  @override
  String get noGame => 'کوئی کھیل جاری نہیں۔';

  @override
  String get newGame => 'نیا کھیل';

  @override
  String get infoNumber => 'نمبر';

  @override
  String get infoDigits => 'ہندسے';

  @override
  String get infoMode => 'موڈ';

  @override
  String get infoLevel => 'سطح';

  @override
  String get wrongTitle => 'مساوات درست نہیں';

  @override
  String wrongBody(String left, String right) {
    return 'بایاں طرف $left ہے اور دایاں $right۔ بدل کر پھر کوشش کریں۔';
  }

  @override
  String get errDivisionByZero => 'صفر سے تقسیم';

  @override
  String get errDivisionByZeroBody =>
      'صفر سے تقسیم نہیں ہو سکتی۔ نمایاں علامت بدلیں۔';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'پوری نہ ہونے والی تقسیم: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level میں ہر تقسیم کا نتیجہ پورا عدد ہونا چاہیے۔ نمایاں علامت یا قوسین بدلیں۔';
  }

  @override
  String get errFactorialDomain => 'غلط فیکٹوریل';

  @override
  String get errFactorialDomainBody =>
      'فیکٹوریل صرف 0 یا اس سے بڑے پورے اعداد کا ہوتا ہے۔';

  @override
  String get errFactorialTooLarge => 'فیکٹوریل بہت بڑا';

  @override
  String get errFactorialTooLargeBody => '!20 تک کے فیکٹوریل ہی استعمال کریں۔';

  @override
  String get errEvenRoot => 'منفی عدد کا جذر';

  @override
  String get errEvenRootBody => 'منفی عدد کا جذرِ مربع حقیقی عدد نہیں ہوتا۔';

  @override
  String get errZeroNegPower => 'صفر کی منفی قوت';

  @override
  String get errZeroNegPowerBody => '0 کی منفی قوت کی تعریف نہیں ہے۔';

  @override
  String get errComplexPower => 'غیر حقیقی قوت';

  @override
  String get errComplexPowerBody =>
      'منفی اساس اور غیر صحیح قوت نما سے حقیقی عدد نہیں بنتا۔';

  @override
  String get errTooLarge => 'عدد بہت بڑا';

  @override
  String get errTooLargeBody =>
      'نتیجہ حد سے باہر چلا گیا۔ کوئی اور مساوات آزمائیں۔';

  @override
  String get errNotAllowed => 'اس سطح میں یہ آپریٹر نہیں';

  @override
  String get errNotAllowedBody => 'یہ آپریٹر اس سطح میں دستیاب نہیں۔';

  @override
  String get resultTrue => 'مساوات درست ہے';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds سیکنڈ میں حل';
  }

  @override
  String get resultLate => 'درست، مگر وقت کے بعد';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · جانچنے سے پہلے وقت ختم ہو گیا';
  }

  @override
  String get revealedTitle => 'ایک ممکنہ حل';

  @override
  String revealedDetail(String number) {
    return 'اس بار پوائنٹس نہیں۔ $number قرعے میں رہے گا تاکہ آپ پھر کوشش کر سکیں۔';
  }

  @override
  String get revealedDetailAdventure =>
      'اس بار ستارے نہیں۔ مرحلہ راستے پر کھلا رہے گا تاکہ آپ پھر کوشش کر سکیں۔';

  @override
  String get revealedDetailDaily => 'اس بار پوائنٹس نہیں۔ کل نئی پلیٹ آئے گی۔';

  @override
  String get revealedDetailRetry =>
      'اس بار پوائنٹس نہیں۔ آپ جب چاہیں پھر کوشش کر سکتے ہیں۔';

  @override
  String get points => 'پوائنٹس';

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
    return '$number پہلے سے آپ کے حل شدہ نمبروں میں ہے';
  }

  @override
  String get saving => 'محفوظ ہو رہا ہے…';

  @override
  String get saveError => 'محفوظ نہیں ہو سکا۔ اپنا کنکشن جانچیں۔';

  @override
  String get menu => 'مینو';

  @override
  String get nextNumber => 'اگلا نمبر';

  @override
  String get historyEyebrow => 'آپ کی تاریخ';

  @override
  String get historyTitle => 'حل شدہ';

  @override
  String get historyLoading => 'آپ کی تاریخ لوڈ ہو رہی ہے…';

  @override
  String get solvedCount => 'حل شدہ';

  @override
  String get skippedCount => 'چھوڑے ہوئے';

  @override
  String get filterAll => 'سب';

  @override
  String get historyEmpty => 'یہاں ابھی کوئی حل شدہ نمبر نہیں۔ شروع کریں؟';

  @override
  String get historyError => 'آپ کی تاریخ لوڈ نہیں ہو سکی۔';

  @override
  String get today => 'آج';

  @override
  String get yesterday => 'کل';

  @override
  String get latexCopied => 'LaTeX کاپی ہو گیا';

  @override
  String get lateTag => 'دیر سے';

  @override
  String get skippedEmpty =>
      'کوئی چھوڑا ہوا نمبر نہیں۔ جو نمبر آپ چھوڑیں گے وہ یہاں دکھیں گے تاکہ پھر کوشش کر سکیں۔';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار چھوڑا',
      one: '$count بار چھوڑا',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'حل دیکھا';

  @override
  String get tryAgain => 'کوشش کریں';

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
  String get achFirstSolveDesc => 'اپنا پہلا نمبر حل کریں۔';

  @override
  String get achTenInTime => 'گھڑی سے تیز';

  @override
  String get achTenInTimeDesc => 'وقت کے اندر 10 نمبر حل کریں۔';

  @override
  String get achBlind => 'آنکھوں پر پٹی';

  @override
  String get achBlindDesc => 'لائیو قدریں دیکھے بغیر ایک نمبر حل کریں۔';

  @override
  String get achThreeStars => 'سخت مقابلہ';

  @override
  String get achThreeStarsDesc => '★3 والا نمبر حل کریں۔';

  @override
  String get achAllLevels => 'ہر سیڑھی';

  @override
  String get achAllLevelsDesc => 'ہر سطح پر ایک نمبر حل کریں۔';

  @override
  String get achStreak5 => 'لگاتار جیت';

  @override
  String get achStreak5Desc => 'وقت کے اندر اور بغیر اشارے کے لگاتار 5 درست۔';

  @override
  String get achDaily7 => 'پورا ہفتہ';

  @override
  String get achDaily7Desc => 'لگاتار 7 دن روز ایک پلیٹ حل کریں۔';

  @override
  String get achHundred => 'سنچری';

  @override
  String get achHundredDesc => '100 نمبر حل کریں۔';

  @override
  String get settingsEyebrow => 'پسند';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get theme => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'ہلکی';

  @override
  String get themeDark => 'گہری';

  @override
  String get themeHint => 'جب تک آپ کوئی اور نہ چنیں، ڈیوائس کی تھیم چلتی ہے۔';

  @override
  String get settingsGame => 'کھیل';

  @override
  String get settingsLiveValues => 'لائیو قدریں';

  @override
  String get settingsLiveValuesHint =>
      'مساوات بناتے وقت = کے دونوں طرف کی قدر دکھاتا ہے۔';

  @override
  String get settingsHaptics => 'تھرتھراہٹ';

  @override
  String get settingsReduceMotion => 'کم حرکت';

  @override
  String get settingsReduceMotionHint =>
      'علامتوں، جشن اور اشاروں کی اینیمیشن بند کرتا ہے۔';

  @override
  String get settingsHints => 'پہلے کھیل کا سبق';

  @override
  String get settingsHintsHint =>
      'آن کرنے پر اگلے کھیل میں رہنمائی (1 × 2 × 3 = 6) دوبارہ ہو گی۔';

  @override
  String get seedColor => 'بنیادی رنگ';

  @override
  String get pickColor => 'رنگ چنیں';

  @override
  String get fontFamily => 'فونٹ';

  @override
  String get fontSize => 'حروف کا سائز';

  @override
  String get fontSample => 'چاروں ہندسے ترتیب سے استعمال کریں۔';

  @override
  String get sound => 'آواز';

  @override
  String get soundEffects => 'آواز کے اثرات';

  @override
  String get music => 'موسیقی';

  @override
  String get languageSection => 'زبان';

  @override
  String get signOut => 'لاگ آؤٹ';

  @override
  String get accountTooltip => 'آپ کا اکاؤنٹ';

  @override
  String get accountProfile => 'پروفائل دیکھیں';

  @override
  String get settingsReset => 'ڈیفالٹ پر واپس';

  @override
  String get settingsResetTitle => 'ڈیفالٹ ترتیبات پر واپس جائیں؟';

  @override
  String get settingsResetBody =>
      'تھیم، رنگ، حروف کا سائز، کھیل کے اختیارات، آواز اور زبان ڈیفالٹ پر لوٹ جائیں گے۔ آپ کی پیش رفت، پوائنٹس اور ریکارڈ برقرار رہیں گے۔';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'ای میل';

  @override
  String get player => 'کھلاڑی';

  @override
  String get settingsGroupPlayer => 'کھلاڑی';

  @override
  String get settingsGroupAppearance => 'ظاہری شکل';

  @override
  String get settingsGroupGame => 'کھیل';

  @override
  String get statDayStreak => 'لگاتار دن';

  @override
  String get avatarCreate => 'میرا اوتار بنائیں';

  @override
  String get avatarYours => 'آپ کا اوتار';

  @override
  String get openProfile => 'اپنی پروفائل کھولیں';

  @override
  String get avatarTitle => 'آپ کا روبوٹ';

  @override
  String get avatarPreview => 'روبوٹ کی جھلک';

  @override
  String get avatarShuffle => 'ملائیں';

  @override
  String get avatarSave => 'اوتار محفوظ کریں';

  @override
  String get avatarSaved => 'محفوظ ہو گیا';

  @override
  String get avatarSaveError =>
      'ابھی آپ کا اوتار محفوظ نہیں ہو سکا۔ تھوڑی دیر بعد پھر کوشش کریں۔';

  @override
  String get avatarGroupHead => 'سر';

  @override
  String get avatarGroupTop => 'اوپر';

  @override
  String get avatarGroupEyes => 'آنکھیں';

  @override
  String get avatarGroupMouth => 'منہ';

  @override
  String get avatarGroupSide => 'اطراف';

  @override
  String get avatarGroupAcc => 'سجاوٹ';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'گول کونے',
      'square': 'چوکور',
      'capsule': 'کیپسول',
      'round': 'گول',
      'octagon': 'ہشت پہلو',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'کچھ نہیں',
      'antenna': 'اینٹینا',
      'twoAntennas': 'دو اینٹینا',
      'spring': 'اسپرنگ',
      'heart': 'دل',
      'propeller': 'پنکھا',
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
      'lashes': 'پلکیں',
      'hearts': 'دل',
      'wink': 'آنکھ مارنا',
      'sleepy': 'اونگھتی',
      'glasses': 'عینک',
      'visor': 'وائزر',
      'cyclops': 'ایک آنکھ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'مسکراہٹ',
      'teeth': 'چھوٹے دانت',
      'open': 'کھلا',
      'wave': 'لہر',
      'grille': 'جالی',
      'line': 'سیدھا',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'کچھ نہیں',
      'bolts': 'بولٹ',
      'headphones': 'ہیڈفون',
      'gears': 'گراریاں',
      'rods': 'سلاخیں',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'کچھ نہیں',
      'cheeks': 'گال',
      'bowTie': 'بو ٹائی',
      'tie': 'ٹائی',
      'medal': 'تمغہ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'کیسے کھیلیں';

  @override
  String get helpTabPlay => 'کھیلیں';

  @override
  String get helpTabOperators => 'آپریٹر';

  @override
  String get helpTabScoring => 'پوائنٹس';

  @override
  String get helpExample => 'مثال';

  @override
  String get helpExampleCaption => 'پلیٹ 1236 سے 1 × 2 × 3 = 6 بنتا ہے۔';

  @override
  String get helpKeys => 'کی بورڈ';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter جانچیں · Esc چھوڑیں · ← → کرسر ہلائیں · Ctrl+Z واپس لیں · ⌫ مٹائیں · H اشارہ\n+ − * / ^ = علامتیں · ( ) قوسین · | مطلق قدر · [ ] فلور · $lb $rb سیلنگ · ! فیکٹوریل · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ دو ہندسوں کے بیچ آتے ہیں۔ √، ∛ اور −x کسی ہندسے یا کھلتی قوس سے پہلے آتے ہیں، اور ! بعد میں۔';

  @override
  String get opAdd => 'جمع';

  @override
  String get opSub => 'تفریق';

  @override
  String get opMul => 'ضرب';

  @override
  String get opDiv => 'تقسیم';

  @override
  String get opPow => 'قوت';

  @override
  String get opNeg => 'علامت بدلنا';

  @override
  String get opSqrt => 'جذرِ مربع';

  @override
  String get opCbrt => 'جذرِ مکعب';

  @override
  String get opFact => 'فیکٹوریل';

  @override
  String get opAbs => 'مطلق قدر';

  @override
  String get opFloor => 'فلور';

  @override
  String get opCeil => 'سیلنگ';

  @override
  String get lessonsTitle => 'آپریٹر سیکھیں';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total میں سے $done اسباق';
  }

  @override
  String get lessonsIntro =>
      'ہر سبق میں ایک آپریٹر سے ایک پلیٹ مرحلہ وار حل ہوتی ہے۔ پھر بغیر گھڑی کے آپ کی باری۔';

  @override
  String get lessonDone => 'سبق مکمل';

  @override
  String get lessonPrev => 'پچھلا مرحلہ';

  @override
  String get lessonNext => 'اگلا مرحلہ';

  @override
  String get lessonPlay => 'چلائیں';

  @override
  String get lessonNowYou => 'اب آپ کی باری';

  @override
  String lessonStepStart(String number) {
    return 'پلیٹ $number: چار ہندسے، اسی ترتیب میں۔';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a اور $b کے بیچ $op ($name) رکھتے ہیں۔';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) لگاتے ہیں۔';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'آخر میں $a اور $b کے بیچ =: دونوں طرف برابر۔';
  }

  @override
  String get help1 =>
      'پلیٹ کے چاروں ہندسے اسی ترتیب سے استعمال کریں جس میں وہ دکھتے ہیں۔';

  @override
  String get help2 =>
      '= دو ہندسوں کے بیچ صرف ایک بار آتا ہے اور مساوات کو دو طرفوں میں بانٹتا ہے۔';

  @override
  String get help3 =>
      'کسی علامت کو دو ہندسوں کے بیچ خالی جگہ پر گھسیٹیں، یا خالی جگہ پر ٹیپ کر کے پھر علامت پر ٹیپ کریں۔ قوسین اور باقی جوڑی والی علامتیں دو ٹکڑوں میں آتی ہیں، ایک کھولنے کا اور ایک بند کرنے کا۔ علامت کو سرکانے کے لیے گھسیٹیں؛ ہٹانے کے لیے اسے مساوات سے باہر گھسیٹیں، یا اس پر ٹیپ کر کے ✕ دبائیں۔';

  @override
  String get help4 =>
      'مساوات بالکل نیچے LaTeX میں دکھتی ہے، اور “کاپی” سے کوڈ لے سکتے ہیں۔ “جانچیں” دیکھتا ہے کہ دونوں طرف برابر ہیں یا نہیں۔ “چھوڑیں” پوچھتا ہے کہ کیا آپ حل دیکھنا چاہتے ہیں؛ نہ دیکھیں تو نمبر کسی اور دن پھر آئے گا۔';

  @override
  String get helpFraction =>
      'پوری نہ ہونے والی تقسیم (جیسے 5 ÷ 2) صرف آسان سطح میں چلتی ہے۔';

  @override
  String get helpScoringTitle => 'پوائنٹس کیسے ملتے ہیں';

  @override
  String get helpScoringTime => 'وقت';

  @override
  String get helpScoringBaseCol => 'بنیادی';

  @override
  String get helpScoringBase =>
      'ہر حل کیے نمبر پر اس سطح کے بنیادی پوائنٹس ملتے ہیں۔';

  @override
  String get helpScoringBonus =>
      'وقت کا بونس: جانچتے وقت گھڑی پر بچے ہر 5 سیکنڈ پر +1 پوائنٹ۔';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'مثال: درمیانہ (بنیادی $base) میں $seconds سیکنڈ باقی رہتے جانچنے پر $total پوائنٹس۔';
  }

  @override
  String get helpScoringLate =>
      'وقت ختم ہونے کے بعد بھی مکمل کر سکتے ہیں: نمبر حل شمار ہو گا، مگر 0 پوائنٹس۔';

  @override
  String get helpScoringReplay =>
      'اسی سطح پر پہلے سے حل کیا نمبر دوبارہ حل کرنے پر پوائنٹس نہیں ملتے۔';

  @override
  String get helpScoringHints =>
      'اشارے: پہلا = کی جگہ دکھاتا ہے (2/3 پوائنٹس بچتے ہیں)، دوسرا ایک علامت اور اس کی جگہ (1/3)، اور تیسرا پورا حل دکھا دیتا ہے (0 پوائنٹس؛ نمبر قرعے میں لوٹتا ہے)۔';

  @override
  String get helpScoringBlind =>
      'بنا دیکھے: پورا نمبر لائیو قدریں بند رکھ کر حل کریں تو پوائنٹس ×1.25۔';

  @override
  String get helpScoringCombo =>
      'کومبو: وقت کے اندر اور بغیر اشارے کے ہر لگاتار درست جواب پر +10% (زیادہ سے زیادہ +50%)۔ چھوڑنے پر کومبو صفر ہو جاتا ہے۔';

  @override
  String get helpDayStreak =>
      'لگاتار دن: کسی بھی موڈ میں روز کم از کم ایک پلیٹ حل کریں تو سلسلہ بڑھتا ہے۔ حل دیکھنا شمار نہیں ہوتا۔';

  @override
  String get helpScoringPractice => 'مشق اور اسباق میں پوائنٹس نہیں ملتے۔';

  @override
  String helpScoringPause(int seconds) {
    return 'ہر نمبر پر $seconds سیکنڈ کا ایک وقفہ لے سکتے ہیں؛ اس دوران گھڑی رکتی ہے اور مساوات چھپ جاتی ہے۔';
  }

  @override
  String get helpGotIt => 'سمجھ گیا';

  @override
  String get homePage => 'مرکزی صفحہ';

  @override
  String get adventureCurrent => 'موجودہ';

  @override
  String adventureCollapse(String level) {
    return '$level سمیٹیں';
  }

  @override
  String adventureExpand(String level) {
    return '$level کھولیں';
  }

  @override
  String adventureStage(int number) {
    return 'مرحلہ $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'پچھلی سطح کے $count مراحل مکمل کرنے پر کھلے گا۔';
  }

  @override
  String get adventureLockedStage =>
      'پچھلے مراحل مکمل کرنے پر یہ مرحلہ کھلے گا۔';

  @override
  String get adventureStarsRule =>
      'حل کرنے پر ★، وقت کے اندر اور بغیر اشارے کے ★★، آدھا وقت بچا کر ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'سفر کے پہلے $count مراحل میں وقت کا دباؤ نہیں: وقت ناپا جاتا ہے مگر ختم نہیں ہوتا۔';
  }

  @override
  String adventureContinue(int number) {
    return 'مرحلہ $number جاری رکھیں';
  }

  @override
  String get adventureAllDone => 'آپ نے پورا راستہ طے کر لیا!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ستارے',
      one: '$count ستارہ',
      zero: 'کوئی ستارہ نہیں',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'اگلا مرحلہ';

  @override
  String get adventureTrail => 'راستہ';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'مرحلہ $number، پلیٹ $plate، $state';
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
  String get challengeClockTitle => 'گھڑی کے خلاف';

  @override
  String get challengeClockTag => '3 منٹ';

  @override
  String get challengeClockDesc =>
      '3 منٹ میں جتنی ہو سکیں پلیٹیں حل کریں۔ چھوڑنے پر 10 سیکنڈ کٹتے ہیں۔ ہر نئی سیڑھی پر +10 سیکنڈ۔';

  @override
  String get challengeRestrictedTitle => 'پابندی والا';

  @override
  String get challengeRestrictedTag => 'اضافی اصول';

  @override
  String get challengeRestrictedDesc =>
      'ہر پلیٹ کے ساتھ ایک اصول آتا ہے: + نہیں، = مقررہ جگہ پر، کوئی لازمی آپریٹر… آپ کے پاس 3 جانیں ہیں۔';

  @override
  String get challengeLadder =>
      'دونوں چیلنج آسان سے شروع ہوتے ہیں اور ہر 3 درست جوابوں پر ایک سیڑھی اوپر جاتے ہیں، مشکل تک۔ نہ اشارے، نہ وقفہ۔';

  @override
  String get challengeRecord => 'ریکارڈ';

  @override
  String get challengePlays => 'بار کھیلا';

  @override
  String get challengePlay => 'کھیلیں';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹیں',
      one: '$count پلیٹ',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'سیڑھی $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جانیں',
      one: '$count جان',
      zero: 'کوئی جان نہیں',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'چھوڑیں −$seconds سیکنڈ';
  }

  @override
  String get runSkipLife => 'چھوڑیں −♥';

  @override
  String get ruleTitle => 'پلیٹ کا اصول';

  @override
  String ruleForbid(String op) {
    return 'اس پلیٹ پر $op نہیں چلے گا۔';
  }

  @override
  String ruleRequire(String op) {
    return 'اس پلیٹ پر مساوات میں $op ہونا لازمی ہے۔';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'اس پلیٹ پر = کو $a اور $b کے بیچ ہونا چاہیے۔';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op کے بغیر';
  }

  @override
  String get ruleBroken => 'درست، مگر اصول ٹوٹا';

  @override
  String get runRight => 'درست!';

  @override
  String get runRightDetail => 'اگلی پلیٹ ابھی آ رہی ہے۔';

  @override
  String runStepUp(int step, int seconds) {
    return 'آپ سیڑھی $step پر پہنچے اور $seconds سیکنڈ ملے۔';
  }

  @override
  String get runPlateLost => 'پلیٹ ہاتھ سے گئی';

  @override
  String get runPlateLostDetail =>
      'آپ کی ایک جان گئی۔ اصول کے مطابق ایک حل یہ رہا۔';

  @override
  String get runOverClock => 'وقت ختم';

  @override
  String get runOverLives => 'جانیں ختم';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹیں حل ہوئیں',
      one: '$count پلیٹ حل ہوئی',
      zero: 'کوئی پلیٹ حل نہیں ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'نیا ریکارڈ!';

  @override
  String runBest(int count) {
    return 'ریکارڈ: $count';
  }

  @override
  String get runPlayAgain => 'پھر کھیلیں';

  @override
  String get runNextPlate => 'اگلی پلیٹ';

  @override
  String get runLastSolution => 'پچھلی پلیٹ کا ایک حل:';

  @override
  String get coverHaveAccount => 'پہلے سے اکاؤنٹ ہے؟';

  @override
  String get coverSignIn => 'لاگ ان کریں';

  @override
  String get loginGuest => 'مہمان کے طور پر جاری رکھیں';

  @override
  String get guestError =>
      'مہمان کے طور پر شروع نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get guest => 'مہمان';

  @override
  String get guestSubtitle => 'پیش رفت صرف اس ڈیوائس پر محفوظ ہے';

  @override
  String get guestCreateAccount => 'اکاؤنٹ بنائیں';

  @override
  String get guestSignOutTitle => 'مہمان موڈ سے باہر نکلیں؟';

  @override
  String get guestSignOutBody =>
      'مہمان کے طور پر آپ کی پیش رفت مٹ جائے گی۔ رکھنا چاہتے ہیں تو پہلے اکاؤنٹ بنائیں۔';

  @override
  String get guestSignOutConfirm => 'نکلیں اور پیش رفت چھوڑیں';

  @override
  String get remindTitle => 'اپنی پیش رفت محفوظ کریں';

  @override
  String get remindFirstGame =>
      'مزہ آ رہا ہے؟ اکاؤنٹ بنائیں تاکہ حل کیے نمبر برقرار رہیں اور آپ کسی بھی ڈیوائس پر کھیل سکیں۔';

  @override
  String get remindFirstAchievement =>
      'پہلی کامیابی! مہمان کے طور پر یہ صرف اس ڈیوائس پر ہے۔ کھونے سے بچانے کے لیے اکاؤنٹ بنائیں۔';

  @override
  String remindSolved(int n) {
    return 'آپ $n پلیٹیں حل کر چکے ہیں! یہ پیش رفت نہ کھوئے، اس لیے اکاؤنٹ بنائیں۔';
  }

  @override
  String get remindLater => 'بعد میں';

  @override
  String get linkTitle => 'اکاؤنٹ بنائیں';

  @override
  String get linkBody =>
      'مہمان کے طور پر کیا سب کچھ نئے اکاؤنٹ میں چلا جائے گا۔';

  @override
  String get linkGoogle => 'Google سے جاری رکھیں';

  @override
  String get linkEmail => 'ای میل';

  @override
  String get linkPassword => 'پاس ورڈ';

  @override
  String get linkSubmit => 'ای میل سے اکاؤنٹ بنائیں';

  @override
  String get linkDone => 'اکاؤنٹ بن گیا! آپ کی پیش رفت محفوظ ہے۔';

  @override
  String get linkExistsTitle => 'یہ اکاؤنٹ پہلے سے موجود ہے';

  @override
  String get linkExistsBody =>
      'اس اکاؤنٹ میں لاگ ان کرنے سے اس ڈیوائس پر مہمان کی پیش رفت مٹ جائے گی۔';

  @override
  String get linkExistsConfirm => 'پھر بھی لاگ ان کریں';

  @override
  String get linkWeakPassword => 'پاس ورڈ میں کم از کم 6 حروف ہونے چاہییں۔';

  @override
  String get linkInvalidEmail => 'ای میل درست نہیں۔';

  @override
  String get linkWrongPassword => 'اس اکاؤنٹ کا پاس ورڈ غلط ہے۔';

  @override
  String get linkError => 'اکاؤنٹ نہیں بن سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get accountEditName => 'نام بدلیں';

  @override
  String get accountNameLabel => 'نام';

  @override
  String get accountNameEmpty => 'کوئی نام لکھیں۔';

  @override
  String get accountNameSaved => 'نام بدل گیا۔';

  @override
  String get accountChangePassword => 'پاس ورڈ بدلیں';

  @override
  String get accountCurrentPassword => 'موجودہ پاس ورڈ';

  @override
  String get accountNewPassword => 'نیا پاس ورڈ';

  @override
  String get accountPasswordSaved => 'پاس ورڈ بدل گیا۔';

  @override
  String get accountWrongPassword => 'موجودہ پاس ورڈ درست نہیں۔';

  @override
  String get accountTooManyAttempts =>
      'لگاتار بہت زیادہ کوششیں ہوئیں۔ تھوڑا رک کر پھر کوشش کریں۔';

  @override
  String get accountPasswordError => 'پاس ورڈ نہیں بدل سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get accountForgotPassword => 'میں پاس ورڈ بھول گیا';

  @override
  String accountResetSent(String email) {
    return 'ہم نے $email پر نیا پاس ورڈ بنانے کا لنک بھیجا ہے۔';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a اور $b کے بیچ خالی جگہ';
  }

  @override
  String slotStart(int a) {
    return '$a سے پہلے خالی جگہ';
  }

  @override
  String slotEnd(int a) {
    return '$a کے بعد خالی جگہ';
  }

  @override
  String get verifyMissingSign => 'ایک علامت کم ہے';

  @override
  String verifyUnclosed(String sign) {
    return '$sign بند کریں';
  }

  @override
  String verifyStray(String sign) {
    return '$sign فالتو ہے';
  }

  @override
  String get verifyMissingEquals => '= نہیں ہے';

  @override
  String get paletteOps => 'عمل';

  @override
  String get paletteFunctions => 'فنکشن';

  @override
  String get paletteBrackets => 'کھولیں اور بند کریں';

  @override
  String get tipOpenParen => 'کھلتی قوس';

  @override
  String get tipCloseParen => 'بند ہوتی قوس';

  @override
  String tipOpen(String name) {
    return 'کھولیں · $name';
  }

  @override
  String tipClose(String name) {
    return 'بند کریں · $name';
  }

  @override
  String get paletteCarryHint => 'مساوات میں کوئی خالی جگہ ٹیپ کریں';

  @override
  String get paletteSlotHint => 'کوئی علامت چنیں';

  @override
  String get paletteSignHint => 'بدلنے کے لیے دوسری علامت چنیں';

  @override
  String get treeTitle => 'درخت';

  @override
  String get showTree => 'درخت دیکھیں';

  @override
  String get dropNowhere => 'یہ علامت وہاں نہیں آ سکتی۔';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'اب $a اور $b کے بیچ خالی جگہ پر ٹیپ کریں۔';
  }

  @override
  String teamNames(String first, String second) {
    return '$first اور $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a اور $b کے بیچ $op آتا ہے، اور یہ حصہ قوسین میں ہے۔';
  }

  @override
  String get settingsAbout => 'تعارف';

  @override
  String get helpPrecedence =>
      'حساب معمول کی ترتیب سے ہوتا ہے: پہلے xʸ، پھر × اور ÷، آخر میں + اور −۔ کوئی حصہ پہلے حل کرنا ہو تو اسے قوسین میں رکھیں۔';
}
