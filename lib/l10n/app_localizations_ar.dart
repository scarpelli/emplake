// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'الصوت مفعّل';

  @override
  String get soundOff => 'الصوت متوقف';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navHistory => 'المحلولة';

  @override
  String get navGame => 'اللعبة';

  @override
  String get navHelp => 'مساعدة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get notFound => 'الصفحة غير موجودة.';

  @override
  String get back => 'رجوع';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'حسنًا';

  @override
  String get retry => 'حاول مجددًا';

  @override
  String get coverTagline =>
      'استخدم أرقام اللوحة الأربعة بالترتيب نفسه لتكوين معادلة صحيحة.';

  @override
  String get coverTap => 'انقر للبدء';

  @override
  String get loginSubtitle => 'سجّل الدخول لحفظ الأرقام التي تحلّها.';

  @override
  String get loginTeam => 'الفريق';

  @override
  String loginMember(int n) {
    return 'العضو $n';
  }

  @override
  String get loginCredit => 'فكرة اللعبة: الأستاذ Walter A. Carnielli';

  @override
  String get loginOr => 'أو';

  @override
  String get loginGoogle => 'الدخول باستخدام Google';

  @override
  String get loginGoogleError => 'تعذّر الدخول باستخدام Google. حاول مجددًا.';

  @override
  String greeting(String name, int points) {
    return 'مرحبًا، $name · $points نقطة';
  }

  @override
  String stepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get modeQuestion => 'كيف تريد أن تلعب؟';

  @override
  String get modeEducational => 'تعلّم';

  @override
  String get modeEducationalDesc =>
      'أمثلة محلولة خطوة بخطوة للتعرّف على كل عامل.';

  @override
  String get modeRandom => 'عشوائي';

  @override
  String get modeRandomDesc => 'يُختار من الأرقام التي لم تحلّها بعد.';

  @override
  String get modeSpecific => 'رقم محدد';

  @override
  String get modeSpecificDesc =>
      'اكتب بنفسك الرقم ذا الأربع خانات الذي تريد حلّه.';

  @override
  String get modeChallenges => 'تحديات';

  @override
  String get modeChallengesDesc =>
      'العب ضد الوقت أو مع قاعدة إضافية في كل لوحة، وحطّم رقمك القياسي.';

  @override
  String get modeAdventure => 'مغامرة';

  @override
  String get modeAdventureDesc =>
      'كل لوحات اللعبة في طريق واحد من السهل إلى الصعب. حتى 3 نجوم في كل مرحلة.';

  @override
  String get modeDaily => 'لوحة اليوم';

  @override
  String get modeDailyDesc =>
      'رقم جديد كل يوم، هو نفسه للجميع، والوقت كما تشاء.';

  @override
  String get dailyAlreadyPlayed =>
      'لعبت لوحة اليوم بالفعل. عُد غدًا للوحة جديدة!';

  @override
  String get dailyCopy => 'نسخ النتيجة';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لعب $countString شخص اليوم',
      many: 'لعب $countString شخصًا اليوم',
      few: 'لعب $countString أشخاص اليوم',
      two: 'لعب شخصان اليوم',
      one: 'لعب شخص واحد اليوم',
      zero: 'لم يلعب أحد اليوم',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'لم يلعب أحد اليوم بعد';

  @override
  String dailyDoneIn(String time) {
    return 'أنهيتها في $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'أفضل من $percent% من اللاعبين';
  }

  @override
  String get dailyFirstToday => 'أنت أول من لعب اليوم';

  @override
  String get dailyMissedTitle => 'لم تنجح هذه المرة';

  @override
  String get dailyComeBack => 'لوحة جديدة غدًا';

  @override
  String get dailyShare => 'مشاركة';

  @override
  String get dailyTimer => 'هذه اللوحة بلا وقت محدد';

  @override
  String get dailyShareMissed => 'لم تُحل';

  @override
  String get dailyYourSolution => 'حلّك';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم متتالٍ',
      many: '$count يومًا متتاليًا',
      few: '$count أيام متتالية',
      two: 'يومان متتاليان',
      one: 'يوم واحد متتالٍ',
      zero: 'لا أيام متتالية',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'بلا نظر';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تلميح',
      many: '$count تلميحًا',
      few: '$count تلميحات',
      two: 'تلميحان',
      one: 'تلميح واحد',
      zero: 'بلا تلميحات',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get continueLabel => 'متابعة';

  @override
  String modeLabel(String mode) {
    return 'النمط: $mode';
  }

  @override
  String get chooseLevel => 'اختر المستوى';

  @override
  String get levelEasy => 'سهل';

  @override
  String get levelIntermediate => 'متوسط';

  @override
  String get levelAdvanced => 'متقدم';

  @override
  String get levelHard => 'صعب';

  @override
  String get levelEasyShort => 'سهل';

  @override
  String get levelIntermediateShort => 'متوسط';

  @override
  String get levelAdvancedShort => 'متقدم';

  @override
  String get levelHardShort => 'صعب';

  @override
  String get levelEasyNote =>
      'المستوى الوحيد الذي يقبل القسمة غير التامة (5 ÷ 2).';

  @override
  String get levelIntermediateNote => 'يجب أن تكون نتيجة القسمة عددًا صحيحًا.';

  @override
  String get levelAdvancedNote => 'لا جذر تكعيبي ولا قوى.';

  @override
  String get levelHardNote => 'العمليات الأربع والقيمة المطلقة فقط.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عامل',
      many: '$count عاملًا',
      few: '$count عوامل',
      two: 'عاملان',
      one: 'عامل واحد',
      zero: 'بلا عوامل',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds ث لكل رقم';
  }

  @override
  String levelBasePoints(int points) {
    return 'الأساس $points نقطة';
  }

  @override
  String get fourDigitNumber => 'رقم من أربع خانات';

  @override
  String get typeFourDigits => 'اكتب 4 أرقام.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return 'لا حلّ للرقم $number في المستوى $level. جرّب: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return 'لا حلّ للرقم $number في أي مستوى. اختر رقمًا آخر.';
  }

  @override
  String get start => 'ابدأ';

  @override
  String levelProgress(int done, int total) {
    return 'حُلّ $done من $total';
  }

  @override
  String get practiceMode => 'تدريب (بلا مؤقت)';

  @override
  String get practiceModeHint =>
      'العب على مهلك. لا نقاط ولا شيء يُسجَّل في السجل.';

  @override
  String get practiceShort => 'تدريب';

  @override
  String get practiceTimer => 'بلا مؤقت';

  @override
  String pointsShort(int points) {
    return '$points ن';
  }

  @override
  String get hintStart =>
      'اسحب رمزًا إلى الفراغ بين رقمين، أو انقر الفراغ أولًا ثم اختر الرمز. لإزالة رمز، اسحبه خارج المعادلة.';

  @override
  String gapLabel(int n) {
    return 'الفراغ $n';
  }

  @override
  String get removeOperator => 'إزالة الرمز';

  @override
  String hintTitle(int n) {
    return 'تلميح $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'علامة = تقع بين $a و$b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'بين $a و$b توجد $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'تلميح $n (يكلّف ثلث النقاط)';
  }

  @override
  String get hintTooltipReveal => 'اعرض الحل (بلا نقاط)';

  @override
  String get hintRevealTitle => 'عرض الحل؟';

  @override
  String get hintRevealBody =>
      'سينتهي هذا الرقم بلا نقاط ويعود إلى القرعة لتحاول مجددًا في يوم آخر.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'متبقٍ $seconds ثانية';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'اسحب × إلى الفراغ بين $a و$b.';
  }

  @override
  String get tutorialLinkThree => 'والآن × أخرى بين 2 و3.';

  @override
  String get tutorialEqualsGap => '1 × 2 × 3 يساوي 6. ضع = في الفراغ بين 3 و6.';

  @override
  String get tutorialVerify => '6 = 6! انقر «تحقّق» للتأكيد.';

  @override
  String get tutorialOffScript =>
      'جرّب ما تشاء! للعودة إلى الدرس، تراجع خطوة باستخدام ↶ تراجع.';

  @override
  String get tutorialSkip => 'تخطّي الدرس';

  @override
  String get liveValuesShow => 'إظهار القيم المباشرة';

  @override
  String get liveValuesHide => 'إخفاء القيم المباشرة';

  @override
  String get toggleParens => 'أقواس';

  @override
  String get undo => 'تراجع';

  @override
  String get skip => 'تخطّي';

  @override
  String get skipTitle => 'تخطّي هذا الرقم؟';

  @override
  String get skipBody =>
      'هل تريد رؤية حلّ؟ إن لم ترد فلن نكشف شيئًا: يعود الرقم إلى القرعة ويمكنك المحاولة في يوم آخر.';

  @override
  String get skipBodyAdventure =>
      'هل تريد رؤية حلّ؟ إن لم ترد فلن نكشف شيئًا: تبقى المرحلة مفتوحة في الطريق ويمكنك المحاولة لاحقًا.';

  @override
  String get skipBodyDaily =>
      'هل تريد رؤية حلّ؟ التخطّي ينهي محاولة اليوم، وغدًا لوحة جديدة.';

  @override
  String get skipBodyRetry =>
      'هل تريد رؤية حلّ؟ إن لم ترد فلن نكشف شيئًا، ويمكنك المحاولة متى شئت.';

  @override
  String get close => 'إغلاق';

  @override
  String get skipYes => 'نعم، أرني';

  @override
  String get skipNo => 'لا، تخطَّ فقط';

  @override
  String get seeSolutionShort => 'الحل';

  @override
  String get verify => 'تحقّق';

  @override
  String get fixError => 'صحّح الخطأ';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'تم النسخ!';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get pausedTitle => 'متوقف مؤقتًا';

  @override
  String get pausedBody => 'تبقى المعادلة مخفية أثناء الإيقاف.';

  @override
  String get resume => 'استئناف';

  @override
  String get timeUp => 'انتهى الوقت';

  @override
  String get loadingNumber => 'جارٍ اختيار الرقم…';

  @override
  String get allSolvedCatalog =>
      'حللت كل أرقام هذا المستوى حتى الآن! جرّب مستوى آخر أو اكتب رقمًا في نمط «رقم محدد».';

  @override
  String get alreadySolved =>
      'سبق أن حللت هذا الرقم في هذا المستوى. يمكنك اللعب مجددًا لكن بلا نقاط.';

  @override
  String get noGame => 'لا توجد لعبة جارية.';

  @override
  String get newGame => 'لعبة جديدة';

  @override
  String get infoNumber => 'الرقم';

  @override
  String get infoDigits => 'الخانات';

  @override
  String get infoMode => 'النمط';

  @override
  String get infoLevel => 'المستوى';

  @override
  String get wrongTitle => 'المعادلة غير صحيحة';

  @override
  String wrongBody(String left, String right) {
    return 'الطرف الأيسر $left والطرف الأيمن $right. عدّلها وحاول مجددًا.';
  }

  @override
  String get errDivisionByZero => 'قسمة على صفر';

  @override
  String get errDivisionByZeroBody =>
      'لا يمكن القسمة على صفر. غيّر الرمز المميَّز.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'قسمة غير تامة: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'في المستوى $level يجب أن تعطي كل قسمة عددًا صحيحًا. غيّر الرمز المميَّز أو الأقواس.';
  }

  @override
  String get errFactorialDomain => 'مضروب غير صالح';

  @override
  String get errFactorialDomainBody =>
      'المضروب للأعداد الصحيحة من 0 فما فوق فقط.';

  @override
  String get errFactorialTooLarge => 'مضروب كبير جدًا';

  @override
  String get errFactorialTooLargeBody => 'استخدم المضروب حتى !20 فقط.';

  @override
  String get errEvenRoot => 'جذر عدد سالب';

  @override
  String get errEvenRootBody => 'الجذر التربيعي لعدد سالب ليس عددًا حقيقيًا.';

  @override
  String get errZeroNegPower => 'صفر مرفوع لقوة سالبة';

  @override
  String get errZeroNegPowerBody => 'الصفر مرفوعًا لقوة سالبة غير معرَّف.';

  @override
  String get errComplexPower => 'قوة غير حقيقية';

  @override
  String get errComplexPowerBody =>
      'أساس سالب مع أسّ غير صحيح لا يعطي عددًا حقيقيًا.';

  @override
  String get errTooLarge => 'العدد كبير جدًا';

  @override
  String get errTooLargeBody => 'تجاوزت النتيجة الحدّ. جرّب معادلة أخرى.';

  @override
  String get errNotAllowed => 'عامل غير متاح في هذا المستوى';

  @override
  String get errNotAllowedBody => 'هذا العامل غير متاح في هذا المستوى.';

  @override
  String get resultTrue => 'المعادلة صحيحة';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · حُلّت في $seconds ث';
  }

  @override
  String get resultLate => 'صحيحة، لكن بعد انتهاء الوقت';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · انتهى الوقت قبل التحقّق';
  }

  @override
  String get revealedTitle => 'حلّ ممكن';

  @override
  String revealedDetail(String number) {
    return 'بلا نقاط هذه المرة. يبقى $number في القرعة لتحاول مجددًا.';
  }

  @override
  String get revealedDetailAdventure =>
      'بلا نجوم هذه المرة. تبقى المرحلة مفتوحة في الطريق لتحاول مجددًا.';

  @override
  String get revealedDetailDaily => 'بلا نقاط هذه المرة. غدًا لوحة جديدة.';

  @override
  String get revealedDetailRetry =>
      'بلا نقاط هذه المرة. يمكنك المحاولة متى شئت.';

  @override
  String get points => 'النقاط';

  @override
  String get total => 'المجموع';

  @override
  String achievementUnlocked(String title) {
    return 'إنجاز: $title';
  }

  @override
  String get achievementBanner => 'إنجاز جديد';

  @override
  String savedReplay(String number) {
    return '$number موجود بالفعل في أرقامك المحلولة';
  }

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get saveError => 'تعذّر الحفظ. تحقّق من اتصالك.';

  @override
  String get menu => 'القائمة';

  @override
  String get nextNumber => 'الرقم التالي';

  @override
  String get historyEyebrow => 'سجلّك';

  @override
  String get historyTitle => 'المحلولة';

  @override
  String get historyLoading => 'جارٍ تحميل سجلّك…';

  @override
  String get solvedCount => 'المحلولة';

  @override
  String get skippedCount => 'المتخطّاة';

  @override
  String get filterAll => 'الكل';

  @override
  String get historyEmpty => 'لا أرقام محلولة هنا بعد. نبدأ؟';

  @override
  String get historyError => 'تعذّر تحميل سجلّك.';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get latexCopied => 'تم نسخ LaTeX';

  @override
  String get lateTag => 'متأخر';

  @override
  String get skippedEmpty =>
      'لا أرقام متخطّاة. ما تتخطّاه يظهر هنا لتحاول مجددًا.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تُخطّي $count مرة',
      many: 'تُخطّي $count مرة',
      few: 'تُخطّي $count مرات',
      two: 'تُخطّي مرتين',
      one: 'تُخطّي مرة واحدة',
      zero: 'لم يُتخطَّ',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'رأيت الحل';

  @override
  String get tryAgain => 'حاول';

  @override
  String achievementsTitle(int count, int total) {
    return 'الإنجازات · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'مفتوح';

  @override
  String get achievementLocked => 'مقفل';

  @override
  String get achFirstSolve => 'أول لوحة';

  @override
  String get achFirstSolveDesc => 'حُلّ أول رقم لك.';

  @override
  String get achTenInTime => 'أسرع من الساعة';

  @override
  String get achTenInTimeDesc => 'حُلّ 10 أرقام ضمن الوقت.';

  @override
  String get achBlind => 'معصوب العينين';

  @override
  String get achBlindDesc => 'حُلّ رقمًا دون القيم المباشرة.';

  @override
  String get achThreeStars => 'خصم عنيد';

  @override
  String get achThreeStarsDesc => 'حُلّ رقمًا من فئة ★3.';

  @override
  String get achAllLevels => 'كل الدرجات';

  @override
  String get achAllLevelsDesc => 'حُلّ رقمًا في كل مستوى.';

  @override
  String get achStreak5 => 'سلسلة انتصارات';

  @override
  String get achStreak5Desc => '5 إجابات صحيحة متتالية ضمن الوقت وبلا تلميحات.';

  @override
  String get achDaily7 => 'أسبوع كامل';

  @override
  String get achDaily7Desc => 'حُلّ لوحة كل يوم لمدة 7 أيام متتالية.';

  @override
  String get achHundred => 'المئة';

  @override
  String get achHundredDesc => 'حُلّ 100 رقم.';

  @override
  String get settingsEyebrow => 'التفضيلات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get theme => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeHint => 'يتبع مظهر الجهاز إلى أن تختار غيره.';

  @override
  String get settingsGame => 'اللعبة';

  @override
  String get settingsLiveValues => 'القيم المباشرة';

  @override
  String get settingsLiveValuesHint =>
      'يعرض قيمة كل طرف من طرفي = أثناء بناء المعادلة.';

  @override
  String get settingsHaptics => 'الاهتزاز';

  @override
  String get settingsReduceMotion => 'تقليل الحركة';

  @override
  String get settingsReduceMotionHint =>
      'يوقف حركات الرموز والاحتفال والتلميحات.';

  @override
  String get settingsHints => 'درس اللعبة الأولى';

  @override
  String get settingsHintsHint =>
      'عند تفعيله يُعاد الإرشاد (1 × 2 × 3 = 6) في اللعبة التالية.';

  @override
  String get seedColor => 'اللون الأساسي';

  @override
  String get pickColor => 'اختر لونًا';

  @override
  String get fontFamily => 'الخط';

  @override
  String get fontSize => 'حجم الخط';

  @override
  String get fontSample => 'استخدم الأرقام الأربعة بالترتيب.';

  @override
  String get sound => 'الصوت';

  @override
  String get soundEffects => 'المؤثرات الصوتية';

  @override
  String get music => 'الموسيقى';

  @override
  String get languageSection => 'اللغة';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get accountTooltip => 'حسابك';

  @override
  String get accountProfile => 'عرض الملف الشخصي';

  @override
  String get settingsReset => 'استعادة الافتراضي';

  @override
  String get settingsResetTitle => 'استعادة الإعدادات الافتراضية؟';

  @override
  String get settingsResetBody =>
      'سيعود المظهر واللون وحجم الخط وخيارات اللعبة والصوت واللغة إلى الافتراضي. يبقى تقدّمك ونقاطك وأرقامك القياسية كما هي.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'البريد الإلكتروني';

  @override
  String get player => 'اللاعب';

  @override
  String get settingsGroupPlayer => 'اللاعب';

  @override
  String get settingsGroupAppearance => 'المظهر';

  @override
  String get settingsGroupGame => 'اللعبة';

  @override
  String get statDayStreak => 'أيام متتالية';

  @override
  String get avatarCreate => 'أنشئ صورتي الرمزية';

  @override
  String get avatarYours => 'صورتك الرمزية';

  @override
  String get openProfile => 'افتح ملفك الشخصي';

  @override
  String get avatarTitle => 'روبوتك';

  @override
  String get avatarPreview => 'معاينة الروبوت';

  @override
  String get avatarShuffle => 'عشوائي';

  @override
  String get avatarSave => 'حفظ الصورة الرمزية';

  @override
  String get avatarSaved => 'تم الحفظ';

  @override
  String get avatarSaveError => 'تعذّر حفظ صورتك الرمزية الآن. حاول بعد قليل.';

  @override
  String get avatarGroupHead => 'الرأس';

  @override
  String get avatarGroupTop => 'القمة';

  @override
  String get avatarGroupEyes => 'العينان';

  @override
  String get avatarGroupMouth => 'الفم';

  @override
  String get avatarGroupSide => 'الجانبان';

  @override
  String get avatarGroupAcc => 'إكسسوار';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'زوايا مستديرة',
      'square': 'مربع',
      'capsule': 'كبسولة',
      'round': 'دائري',
      'octagon': 'مثمّن',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'لا شيء',
      'antenna': 'هوائي',
      'twoAntennas': 'هوائيان',
      'spring': 'نابض',
      'heart': 'قلب',
      'propeller': 'مروحة',
      'dome': 'قبة',
      'crown': 'تاج',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'مستديرتان',
      'lashes': 'رموش',
      'hearts': 'قلوب',
      'wink': 'غمزة',
      'sleepy': 'ناعستان',
      'glasses': 'نظارة',
      'visor': 'واقٍ',
      'cyclops': 'عين واحدة',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'ابتسامة',
      'teeth': 'أسنان صغيرة',
      'open': 'مفتوح',
      'wave': 'موجة',
      'grille': 'شبكة',
      'line': 'خط',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'لا شيء',
      'bolts': 'براغٍ',
      'headphones': 'سماعات',
      'gears': 'تروس',
      'rods': 'قضبان',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'لا شيء',
      'cheeks': 'خدود',
      'bowTie': 'ربطة فراشة',
      'tie': 'ربطة عنق',
      'medal': 'ميدالية',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'طريقة اللعب';

  @override
  String get helpTabPlay => 'اللعب';

  @override
  String get helpTabOperators => 'العوامل';

  @override
  String get helpTabScoring => 'النقاط';

  @override
  String get helpExample => 'مثال';

  @override
  String get helpExampleCaption => 'اللوحة 1236 تعطي 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'لوحة المفاتيح';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter تحقّق · Esc تخطٍّ · ← → تحريك المؤشر · Ctrl+Z تراجع · ⌫ حذف · H تلميح\n+ − * / ^ = الرموز · ( ) أقواس · | القيمة المطلقة · [ ] الجزء الصحيح الأدنى · $lb $rb الجزء الصحيح الأعلى · ! المضروب · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ توضع بين رقمين. √ و∛ و−x توضع قبل رقم أو قوس مفتوح، و! بعده.';

  @override
  String get opAdd => 'الجمع';

  @override
  String get opSub => 'الطرح';

  @override
  String get opMul => 'الضرب';

  @override
  String get opDiv => 'القسمة';

  @override
  String get opPow => 'القوة';

  @override
  String get opNeg => 'عكس الإشارة';

  @override
  String get opSqrt => 'الجذر التربيعي';

  @override
  String get opCbrt => 'الجذر التكعيبي';

  @override
  String get opFact => 'المضروب';

  @override
  String get opAbs => 'القيمة المطلقة';

  @override
  String get opFloor => 'الجزء الصحيح الأدنى';

  @override
  String get opCeil => 'الجزء الصحيح الأعلى';

  @override
  String get lessonsTitle => 'تعلّم العوامل';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done من $total دروس';
  }

  @override
  String get lessonsIntro =>
      'كل درس يحلّ لوحة خطوة بخطوة باستخدام عامل واحد. ثم يأتي دورك بلا مؤقت.';

  @override
  String get lessonDone => 'اكتمل الدرس';

  @override
  String get lessonPrev => 'الخطوة السابقة';

  @override
  String get lessonNext => 'الخطوة التالية';

  @override
  String get lessonPlay => 'تشغيل';

  @override
  String get lessonNowYou => 'دورك الآن';

  @override
  String lessonStepStart(String number) {
    return 'اللوحة $number: أربعة أرقام بالترتيب نفسه.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'نضع $op ($name) بين $a و$b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'نضيف $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'أخيرًا = بين $a و$b: الطرفان متساويان.';
  }

  @override
  String get help1 => 'استخدم أرقام اللوحة الأربعة بالترتيب الذي تظهر به.';

  @override
  String get help2 =>
      'علامة = توضع مرة واحدة فقط بين رقمين وتقسم المعادلة إلى طرفين.';

  @override
  String get help3 =>
      'اسحب رمزًا إلى الفراغ بين رقمين، أو انقر الفراغ ثم انقر الرمز. الأقواس وغيرها من الرموز المزدوجة تأتي في قطعتين، واحدة للفتح وأخرى للإغلاق. لتحريك رمز اسحبه؛ ولإزالته اسحبه خارج المعادلة أو انقره ثم اضغط ✕.';

  @override
  String get help4 =>
      'تظهر المعادلة بصيغة LaTeX تحتها مباشرة، ويمكنك أخذ الشيفرة بزر «نسخ». زر «تحقّق» يرى إن كان الطرفان متساويين. زر «تخطّي» يسألك إن كنت تريد رؤية الحل؛ وإن لم ترد يعود الرقم في يوم آخر.';

  @override
  String get helpFraction =>
      'القسمة غير التامة (مثل 5 ÷ 2) مسموحة في المستوى السهل فقط.';

  @override
  String get helpScoringTitle => 'حساب النقاط';

  @override
  String get helpScoringTime => 'الوقت';

  @override
  String get helpScoringBaseCol => 'الأساس';

  @override
  String get helpScoringBase => 'كل رقم تحلّه يمنحك النقاط الأساسية لمستواه.';

  @override
  String get helpScoringBonus =>
      'مكافأة الوقت: +1 نقطة لكل 5 ثوانٍ متبقية على الساعة عند التحقّق.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'مثال: في المتوسط (الأساس $base)، التحقّق مع بقاء $seconds ث يعطي $total نقطة.';
  }

  @override
  String get helpScoringLate =>
      'يمكنك الإنهاء بعد انتهاء الوقت: يُحسب الرقم محلولًا لكن بصفر نقاط.';

  @override
  String get helpScoringReplay =>
      'إعادة حلّ رقم سبق حلّه في المستوى نفسه لا تمنح نقاطًا.';

  @override
  String get helpScoringHints =>
      'التلميحات: الأول يكشف موضع = (تبقى ثلثا النقاط)، والثاني رمزًا وموضعه (الثلث)، والثالث يعرض الحل (صفر نقاط، ويعود الرقم إلى القرعة).';

  @override
  String get helpScoringBlind =>
      'بلا نظر: إن حللت الرقم كله والقيم المباشرة مطفأة، تُضرب النقاط في 1.25.';

  @override
  String get helpScoringCombo =>
      'السلسلة: +10% لكل إجابة صحيحة متتالية ضمن الوقت وبلا تلميحات (حتى +50%). التخطّي يُصفّر السلسلة.';

  @override
  String get helpDayStreak =>
      'الأيام المتتالية: حُلّ لوحة واحدة على الأقل كل يوم في أي نمط لتنمو السلسلة. رؤية الحل لا تُحسب.';

  @override
  String get helpScoringPractice => 'التدريب والدروس بلا نقاط.';

  @override
  String helpScoringPause(int seconds) {
    return 'لكل رقم إيقاف مؤقت واحد مدته $seconds ث؛ تتوقف فيه الساعة وتُخفى المعادلة.';
  }

  @override
  String get helpGotIt => 'فهمت';

  @override
  String get homePage => 'الصفحة الرئيسية';

  @override
  String get adventureCurrent => 'الحالية';

  @override
  String adventureCollapse(String level) {
    return 'طيّ $level';
  }

  @override
  String adventureExpand(String level) {
    return 'توسيع $level';
  }

  @override
  String adventureStage(int number) {
    return 'المرحلة $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'تُفتح بعد إنهاء $count مراحل في المستوى السابق.';
  }

  @override
  String get adventureLockedStage => 'أنهِ المراحل السابقة لتُفتح هذه المرحلة.';

  @override
  String get adventureStarsRule =>
      '★ عند الحل، ★★ ضمن الوقت وبلا تلميحات، ★★★ مع بقاء نصف الوقت';

  @override
  String helpAdventureUntimed(int count) {
    return 'أول $count مراحل من المغامرة بلا ضغط وقت: يُقاس الوقت لكنه لا ينتهي.';
  }

  @override
  String adventureContinue(int number) {
    return 'متابعة المرحلة $number';
  }

  @override
  String get adventureAllDone => 'قطعت الطريق كله!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة',
      many: '$count نجمة',
      few: '$count نجوم',
      two: 'نجمتان',
      one: 'نجمة واحدة',
      zero: 'بلا نجوم',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'المرحلة التالية';

  @override
  String get adventureTrail => 'الطريق';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'المرحلة $number، اللوحة $plate، $state';
  }

  @override
  String get adventureStateDone => 'مكتملة';

  @override
  String get adventureStateOpen => 'مفتوحة';

  @override
  String get adventureStateLocked => 'مقفلة';

  @override
  String get adventureOps => 'العوامل';

  @override
  String get challengeClockTitle => 'ضد الساعة';

  @override
  String get challengeClockTag => '3 دقائق';

  @override
  String get challengeClockDesc =>
      'حُلّ أكبر عدد ممكن من اللوحات في 3 دقائق. التخطّي يكلّف 10 ثوانٍ. +10 ث مع كل درجة جديدة.';

  @override
  String get challengeRestrictedTitle => 'بقيود';

  @override
  String get challengeRestrictedTag => 'قاعدة إضافية';

  @override
  String get challengeRestrictedDesc =>
      'كل لوحة تأتي بقاعدة: لا +، أو = في موضع محدد، أو عامل إلزامي… لديك 3 أرواح.';

  @override
  String get challengeLadder =>
      'يبدأ التحديان من السهل ويصعدان درجة كل 3 إجابات صحيحة حتى الصعب. لا تلميحات ولا إيقاف مؤقت.';

  @override
  String get challengeRecord => 'الرقم القياسي';

  @override
  String get challengePlays => 'مرات اللعب';

  @override
  String get challengePlay => 'العب';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لوحة',
      many: '$count لوحة',
      few: '$count لوحات',
      two: 'لوحتان',
      one: 'لوحة واحدة',
      zero: 'بلا لوحات',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'الدرجة $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روح',
      many: '$count روحًا',
      few: '$count أرواح',
      two: 'روحان',
      one: 'روح واحدة',
      zero: 'بلا أرواح',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'تخطٍّ −$seconds ث';
  }

  @override
  String get runSkipLife => 'تخطٍّ −♥';

  @override
  String get ruleTitle => 'قاعدة اللوحة';

  @override
  String ruleForbid(String op) {
    return 'في هذه اللوحة لا يُسمح بـ $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'في هذه اللوحة يجب أن تستخدم المعادلة $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'في هذه اللوحة يجب أن تكون = بين $a و$b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'بلا $op';
  }

  @override
  String get ruleBroken => 'صحيحة، لكنها تخالف القاعدة';

  @override
  String get runRight => 'صحيح!';

  @override
  String get runRightDetail => 'اللوحة التالية قادمة الآن.';

  @override
  String runStepUp(int step, int seconds) {
    return 'صعدت إلى الدرجة $step وحصلت على $seconds ث.';
  }

  @override
  String get runPlateLost => 'خسرت اللوحة';

  @override
  String get runPlateLostDetail => 'خسرت روحًا. إليك حلًّا يلتزم بالقاعدة.';

  @override
  String get runOverClock => 'انتهى الوقت';

  @override
  String get runOverLives => 'نفدت الأرواح';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُلّت $count لوحة',
      many: 'حُلّت $count لوحة',
      few: 'حُلّت $count لوحات',
      two: 'حُلّت لوحتان',
      one: 'حُلّت لوحة واحدة',
      zero: 'لم تُحلّ أي لوحة',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'رقم قياسي جديد!';

  @override
  String runBest(int count) {
    return 'الرقم القياسي: $count';
  }

  @override
  String get runPlayAgain => 'العب مجددًا';

  @override
  String get runNextPlate => 'اللوحة التالية';

  @override
  String get runLastSolution => 'حلّ للوحة الأخيرة:';

  @override
  String get coverHaveAccount => 'لديك حساب؟';

  @override
  String get coverSignIn => 'تسجيل الدخول';

  @override
  String get loginGuest => 'المتابعة كضيف';

  @override
  String get guestError => 'تعذّر البدء كضيف. حاول مجددًا.';

  @override
  String get guest => 'ضيف';

  @override
  String get guestSubtitle => 'التقدّم محفوظ على هذا الجهاز فقط';

  @override
  String get guestCreateAccount => 'إنشاء حساب';

  @override
  String get guestSignOutTitle => 'الخروج من وضع الضيف؟';

  @override
  String get guestSignOutBody =>
      'سيضيع تقدّمك كضيف. إن أردت الاحتفاظ به، أنشئ حسابًا أولًا.';

  @override
  String get guestSignOutConfirm => 'اخرج وتخلَّ عن التقدّم';

  @override
  String get remindTitle => 'احفظ تقدّمك';

  @override
  String get remindFirstGame =>
      'هل تستمتع؟ أنشئ حسابًا لتحتفظ بأرقامك المحلولة وتلعب من أي جهاز.';

  @override
  String get remindFirstAchievement =>
      'أول إنجاز! كضيف يبقى على هذا الجهاز فقط. أنشئ حسابًا حتى لا تفقده.';

  @override
  String remindSolved(int n) {
    return 'حللت $n لوحات بالفعل! أنشئ حسابًا حتى لا تفقد هذا التقدّم.';
  }

  @override
  String get remindLater => 'لاحقًا';

  @override
  String get linkTitle => 'إنشاء حساب';

  @override
  String get linkBody => 'كل ما فعلته كضيف ينتقل إلى الحساب الجديد.';

  @override
  String get linkGoogle => 'المتابعة باستخدام Google';

  @override
  String get linkEmail => 'البريد الإلكتروني';

  @override
  String get linkPassword => 'كلمة المرور';

  @override
  String get linkSubmit => 'إنشاء حساب بالبريد الإلكتروني';

  @override
  String get linkDone => 'أُنشئ الحساب! تقدّمك محفوظ.';

  @override
  String get linkExistsTitle => 'هذا الحساب موجود بالفعل';

  @override
  String get linkExistsBody =>
      'تسجيل الدخول إلى هذا الحساب سيمحو تقدّم الضيف على هذا الجهاز.';

  @override
  String get linkExistsConfirm => 'سجّل الدخول على أي حال';

  @override
  String get linkWeakPassword =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل.';

  @override
  String get linkInvalidEmail => 'البريد الإلكتروني غير صالح.';

  @override
  String get linkWrongPassword => 'كلمة مرور هذا الحساب غير صحيحة.';

  @override
  String get linkError => 'تعذّر إنشاء الحساب. حاول مجددًا.';

  @override
  String get save => 'حفظ';

  @override
  String get accountEditName => 'تعديل الاسم';

  @override
  String get accountNameLabel => 'الاسم';

  @override
  String get accountNameEmpty => 'اكتب اسمًا.';

  @override
  String get accountNameSaved => 'تم تحديث الاسم.';

  @override
  String get accountChangePassword => 'تغيير كلمة المرور';

  @override
  String get accountCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get accountNewPassword => 'كلمة المرور الجديدة';

  @override
  String get accountPasswordSaved => 'تم تغيير كلمة المرور.';

  @override
  String get accountWrongPassword => 'كلمة المرور الحالية غير صحيحة.';

  @override
  String get accountTooManyAttempts =>
      'محاولات كثيرة متتالية. انتظر قليلًا ثم حاول مجددًا.';

  @override
  String get accountPasswordError => 'تعذّر تغيير كلمة المرور. حاول مجددًا.';

  @override
  String get accountForgotPassword => 'نسيت كلمة المرور';

  @override
  String accountResetSent(String email) {
    return 'أرسلنا إلى $email رابطًا لتعيين كلمة مرور جديدة.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'الفراغ بين $a و$b';
  }

  @override
  String slotStart(int a) {
    return 'الفراغ قبل $a';
  }

  @override
  String slotEnd(int a) {
    return 'الفراغ بعد $a';
  }

  @override
  String get verifyMissingSign => 'ينقص رمز';

  @override
  String verifyUnclosed(String sign) {
    return 'أغلق $sign';
  }

  @override
  String verifyStray(String sign) {
    return '$sign زائد';
  }

  @override
  String get verifyMissingEquals => 'لا توجد =';

  @override
  String get paletteOps => 'العمليات';

  @override
  String get paletteFunctions => 'الدوال';

  @override
  String get paletteBrackets => 'فتح وإغلاق';

  @override
  String get tipOpenParen => 'قوس فتح';

  @override
  String get tipCloseParen => 'قوس إغلاق';

  @override
  String tipOpen(String name) {
    return 'فتح · $name';
  }

  @override
  String tipClose(String name) {
    return 'إغلاق · $name';
  }

  @override
  String get paletteCarryHint => 'انقر فراغًا في المعادلة';

  @override
  String get paletteSlotHint => 'اختر رمزًا';

  @override
  String get paletteSignHint => 'اختر رمزًا آخر للتبديل';

  @override
  String get treeTitle => 'الشجرة';

  @override
  String get showTree => 'عرض الشجرة';

  @override
  String get dropNowhere => 'لا يمكن وضع هذا الرمز هناك.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'الآن انقر الفراغ بين $a و$b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first و$second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'بين $a و$b توجد $op، وهذا الجزء داخل أقواس.';
  }

  @override
  String get settingsAbout => 'حول';

  @override
  String get helpPrecedence =>
      'يُحسب بالترتيب المعتاد: أولًا xʸ، ثم × و÷، وأخيرًا + و−. لحساب جزء أولًا، ضعه بين قوسين.';
}
