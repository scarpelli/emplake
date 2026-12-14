// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'ஒலி இயக்கத்தில்';

  @override
  String get soundOff => 'ஒலி அணைப்பில்';

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navHistory => 'தீர்த்தவை';

  @override
  String get navGame => 'விளையாட்டு';

  @override
  String get navHelp => 'உதவி';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get notFound => 'பக்கம் கிடைக்கவில்லை.';

  @override
  String get back => 'பின்செல்';

  @override
  String get cancel => 'ரத்து';

  @override
  String get ok => 'சரி';

  @override
  String get retry => 'மீண்டும் முயல்க';

  @override
  String get coverTagline =>
      'எண் தகட்டின் நான்கு இலக்கங்களை அதே வரிசையில் பயன்படுத்தி ஒரு சரியான சமன்பாட்டை உருவாக்குங்கள்.';

  @override
  String get coverTap => 'தொடங்க தட்டுங்கள்';

  @override
  String get loginSubtitle =>
      'உள்நுழைந்தால் நீங்கள் தீர்த்த எண்கள் சேமிக்கப்படும்.';

  @override
  String get loginTeam => 'குழு';

  @override
  String loginMember(int n) {
    return 'உறுப்பினர் $n';
  }

  @override
  String get loginCredit =>
      'விளையாட்டை உருவாக்கியவர்: பேரா. Walter A. Carnielli';

  @override
  String get loginOr => 'அல்லது';

  @override
  String get loginGoogle => 'Google மூலம் உள்நுழைக';

  @override
  String get loginGoogleError =>
      'Google மூலம் உள்நுழைய முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String greeting(String name, int points) {
    return 'வணக்கம், $name · $points புள்ளிகள்';
  }

  @override
  String stepOf(int step, int total) {
    return 'படி $step/$total';
  }

  @override
  String get modeQuestion => 'எப்படி விளையாடலாம்?';

  @override
  String get modeEducational => 'கற்க';

  @override
  String get modeEducationalDesc =>
      'ஒவ்வொரு செயலியையும் அறிய, படிப்படியாகத் தீர்க்கப்பட்ட எடுத்துக்காட்டுகள்.';

  @override
  String get modeRandom => 'சீரற்ற';

  @override
  String get modeRandomDesc =>
      'நீங்கள் இன்னும் தீர்க்காத எண்களிலிருந்து தேர்ந்தெடுக்கப்படும்.';

  @override
  String get modeSpecific => 'குறிப்பிட்ட எண்';

  @override
  String get modeSpecificDesc =>
      'தீர்க்க விரும்பும் நான்கு இலக்க எண்ணை நீங்களே தட்டச்சிடுங்கள்.';

  @override
  String get modeChallenges => 'சவால்கள்';

  @override
  String get modeChallengesDesc =>
      'நேரத்துக்கு எதிராகவோ ஒவ்வொரு தகட்டிலும் ஒரு கூடுதல் விதியுடனோ விளையாடி உங்கள் சாதனையை முறியுங்கள்.';

  @override
  String get modeAdventure => 'பயணம்';

  @override
  String get modeAdventureDesc =>
      'விளையாட்டின் எல்லாத் தகடுகளும் எளிதிலிருந்து கடினம் வரை ஒரே பாதையில். ஒவ்வொரு நிலையிலும் அதிகபட்சம் 3 நட்சத்திரங்கள்.';

  @override
  String get modeDaily => 'இன்றைய தகடு';

  @override
  String get modeDailyDesc =>
      'ஒவ்வொரு நாளும் ஒரு புதிய எண், எல்லோருக்கும் ஒன்றே, நேரம் உங்கள் விருப்பம்.';

  @override
  String get dailyAlreadyPlayed =>
      'இன்றைய தகட்டை ஏற்கெனவே விளையாடிவிட்டீர்கள். நாளை புதிய தகட்டுக்கு வாருங்கள்!';

  @override
  String get dailyCopy => 'முடிவை நகலெடு';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்று $countString பேர் விளையாடினர்',
      one: 'இன்று $countString பேர் விளையாடினார்',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'இன்று இன்னும் யாரும் விளையாடவில்லை';

  @override
  String dailyDoneIn(String time) {
    return '$time இல் முடித்தீர்கள்';
  }

  @override
  String dailyBetterThan(int percent) {
    return '$percent% வீரர்களை விடச் சிறப்பு';
  }

  @override
  String get dailyFirstToday => 'இன்று முதலில் விளையாடியது நீங்கள்தான்';

  @override
  String get dailyMissedTitle => 'இந்த முறை முடியவில்லை';

  @override
  String get dailyComeBack => 'நாளை புதிய தகடு';

  @override
  String get dailyShare => 'பகிர்';

  @override
  String get dailyTimer => 'இந்தத் தகட்டுக்கு நேர வரம்பு இல்லை';

  @override
  String get dailyShareMissed => 'தீர்க்கவில்லை';

  @override
  String get dailyYourSolution => 'உங்கள் தீர்வு';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'தொடர்ந்து $count நாட்கள்',
      one: 'தொடர்ந்து $count நாள்',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'பார்க்காமல்';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count குறிப்புகள்',
      one: '$count குறிப்பு',
      zero: 'குறிப்பு இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'விரைவில்';

  @override
  String get continueLabel => 'தொடர்க';

  @override
  String modeLabel(String mode) {
    return 'முறை: $mode';
  }

  @override
  String get chooseLevel => 'நிலையைத் தேர்வுசெய்க';

  @override
  String get levelEasy => 'எளிது';

  @override
  String get levelIntermediate => 'நடுத்தரம்';

  @override
  String get levelAdvanced => 'மேம்பட்டது';

  @override
  String get levelHard => 'கடினம்';

  @override
  String get levelEasyShort => 'எளிது';

  @override
  String get levelIntermediateShort => 'நடுத்தரம்';

  @override
  String get levelAdvancedShort => 'மேம்பட்டது';

  @override
  String get levelHardShort => 'கடினம்';

  @override
  String get levelEasyNote =>
      'மீதி வரும் வகுத்தலை (5 ÷ 2) அனுமதிக்கும் ஒரே நிலை.';

  @override
  String get levelIntermediateNote =>
      'வகுத்தலின் விடை முழு எண்ணாக இருக்க வேண்டும்.';

  @override
  String get levelAdvancedNote => 'கனமூலமும் அடுக்கும் இல்லை.';

  @override
  String get levelHardNote =>
      'நான்கு அடிப்படைச் செயல்களும் தனி மதிப்பும் மட்டும்.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செயலிகள்',
      one: '$count செயலி',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return 'ஒரு எண்ணுக்கு $seconds வி';
  }

  @override
  String levelBasePoints(int points) {
    return 'அடிப்படை $points புள்ளிகள்';
  }

  @override
  String get fourDigitNumber => 'நான்கு இலக்க எண்';

  @override
  String get typeFourDigits => '4 இலக்கங்களைத் தட்டச்சிடுங்கள்.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$level நிலையில் $number க்குத் தீர்வு இல்லை. இவற்றில் முயலுங்கள்: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number க்கு எந்த நிலையிலும் தீர்வு இல்லை. வேறு எண்ணைத் தேர்வுசெய்யுங்கள்.';
  }

  @override
  String get start => 'தொடங்கு';

  @override
  String levelProgress(int done, int total) {
    return '$total இல் $done தீர்த்தவை';
  }

  @override
  String get practiceMode => 'பயிற்சி (நேரம் இல்லை)';

  @override
  String get practiceModeHint =>
      'உங்கள் வேகத்தில் விளையாடுங்கள். புள்ளிகள் இல்லை, வரலாற்றிலும் சேராது.';

  @override
  String get practiceShort => 'பயிற்சி';

  @override
  String get practiceTimer => 'நேரம் இல்லை';

  @override
  String pointsShort(int points) {
    return '$points புள்ளி';
  }

  @override
  String get hintStart =>
      'ஒரு குறியை இரண்டு இலக்கங்களுக்கு இடையிலான இடைவெளிக்கு இழுங்கள், அல்லது முதலில் இடைவெளியைத் தட்டிப் பின் குறியைத் தேர்வுசெய்யுங்கள். குறியை நீக்க, அதைச் சமன்பாட்டுக்கு வெளியே இழுங்கள்.';

  @override
  String gapLabel(int n) {
    return 'இடைவெளி $n';
  }

  @override
  String get removeOperator => 'குறியை நீக்கு';

  @override
  String hintTitle(int n) {
    return 'குறிப்பு $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= குறி $a க்கும் $b க்கும் இடையில் வரும்.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a க்கும் $b க்கும் இடையில் $op வரும்.';
  }

  @override
  String hintTooltip(int n) {
    return 'குறிப்பு $n (புள்ளிகளில் 1/3 கழியும்)';
  }

  @override
  String get hintTooltipReveal => 'தீர்வைக் காட்டு (புள்ளிகள் இல்லை)';

  @override
  String get hintRevealTitle => 'தீர்வைக் காட்டவா?';

  @override
  String get hintRevealBody =>
      'இந்த எண் புள்ளிகள் இல்லாமல் முடியும்; வேறொரு நாள் மீண்டும் முயல, அது தேர்வுப் பட்டியலுக்குத் திரும்பும்.';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds வினாடிகள் மீதம்';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× ஐ $a க்கும் $b க்கும் இடையிலான இடைவெளிக்கு இழுங்கள்.';
  }

  @override
  String get tutorialLinkThree =>
      'இப்போது 2 க்கும் 3 க்கும் இடையில் இன்னொரு ×.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 என்பது 6. = ஐ 3 க்கும் 6 க்கும் இடையிலான இடைவெளியில் வையுங்கள்.';

  @override
  String get tutorialVerify => '6 = 6! உறுதிசெய்ய “சரிபார்” தட்டுங்கள்.';

  @override
  String get tutorialOffScript =>
      'விருப்பம்போல் முயலுங்கள்! பயிற்சிக்குத் திரும்ப ↶ செயல்தவிர் மூலம் ஒரு படி பின்செல்லுங்கள்.';

  @override
  String get tutorialSkip => 'பயிற்சியைத் தவிர்';

  @override
  String get liveValuesShow => 'நேரடி மதிப்புகளைக் காட்டு';

  @override
  String get liveValuesHide => 'நேரடி மதிப்புகளை மறை';

  @override
  String get toggleParens => 'அடைப்புக்குறி';

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get skip => 'தவிர்';

  @override
  String get skipTitle => 'இந்த எண்ணைத் தவிர்க்கவா?';

  @override
  String get skipBody =>
      'ஒரு தீர்வைப் பார்க்க விரும்புகிறீர்களா? இல்லையெனில் எதையும் சொல்ல மாட்டோம்: எண் தேர்வுப் பட்டியலுக்குத் திரும்பும், வேறொரு நாள் மீண்டும் முயலலாம்.';

  @override
  String get skipBodyAdventure =>
      'ஒரு தீர்வைப் பார்க்க விரும்புகிறீர்களா? இல்லையெனில் எதையும் சொல்ல மாட்டோம்: நிலை பாதையில் திறந்தே இருக்கும், பின்னர் மீண்டும் முயலலாம்.';

  @override
  String get skipBodyDaily =>
      'ஒரு தீர்வைப் பார்க்க விரும்புகிறீர்களா? தவிர்த்தால் இன்றைய முயற்சி முடியும்; நாளை புதிய தகடு.';

  @override
  String get skipBodyRetry =>
      'ஒரு தீர்வைப் பார்க்க விரும்புகிறீர்களா? இல்லையெனில் எதையும் சொல்ல மாட்டோம், எப்போது வேண்டுமானாலும் மீண்டும் முயலலாம்.';

  @override
  String get close => 'மூடு';

  @override
  String get skipYes => 'ஆம், காட்டுங்கள்';

  @override
  String get skipNo => 'இல்லை, தவிர்த்தால் போதும்';

  @override
  String get seeSolutionShort => 'தீர்வு';

  @override
  String get verify => 'சரிபார்';

  @override
  String get fixError => 'பிழையைத் திருத்துங்கள்';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'நகலெடு';

  @override
  String get copied => 'நகலெடுக்கப்பட்டது!';

  @override
  String get pause => 'இடைநிறுத்து';

  @override
  String get pausedTitle => 'இடைநிறுத்தம்';

  @override
  String get pausedBody => 'இடைநிறுத்தத்தின்போது சமன்பாடு மறைக்கப்படும்.';

  @override
  String get resume => 'தொடர்க';

  @override
  String get timeUp => 'நேரம் முடிந்தது';

  @override
  String get loadingNumber => 'எண் தேர்ந்தெடுக்கப்படுகிறது…';

  @override
  String get allSolvedCatalog =>
      'இந்த நிலையின் எல்லா எண்களையும் இப்போதைக்குத் தீர்த்துவிட்டீர்கள்! வேறு நிலையை முயலுங்கள் அல்லது “குறிப்பிட்ட எண்” முறையில் ஒரு எண்ணைத் தட்டச்சிடுங்கள்.';

  @override
  String get alreadySolved =>
      'இந்த எண்ணை இந்த நிலையில் ஏற்கெனவே தீர்த்துவிட்டீர்கள். மீண்டும் விளையாடலாம், ஆனால் புள்ளிகள் கிடைக்காது.';

  @override
  String get noGame => 'நடப்பில் விளையாட்டு இல்லை.';

  @override
  String get newGame => 'புதிய விளையாட்டு';

  @override
  String get infoNumber => 'எண்';

  @override
  String get infoDigits => 'இலக்கங்கள்';

  @override
  String get infoMode => 'முறை';

  @override
  String get infoLevel => 'நிலை';

  @override
  String get wrongTitle => 'சமன்பாடு தவறு';

  @override
  String wrongBody(String left, String right) {
    return 'இடப்பக்கம் $left, வலப்பக்கம் $right. மாற்றிவிட்டு மீண்டும் முயலுங்கள்.';
  }

  @override
  String get errDivisionByZero => 'பூஜ்யத்தால் வகுத்தல்';

  @override
  String get errDivisionByZeroBody =>
      'பூஜ்யத்தால் வகுக்க முடியாது. ஒளிரும் குறியை மாற்றுங்கள்.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'மீதி வரும் வகுத்தல்: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level நிலையில் ஒவ்வொரு வகுத்தலும் முழு எண் தர வேண்டும். ஒளிரும் குறியையோ அடைப்புக்குறிகளையோ மாற்றுங்கள்.';
  }

  @override
  String get errFactorialDomain => 'தவறான தொடர்பெருக்கம்';

  @override
  String get errFactorialDomainBody =>
      'தொடர்பெருக்கம் 0 அல்லது அதற்கு மேற்பட்ட முழு எண்களுக்கு மட்டுமே.';

  @override
  String get errFactorialTooLarge => 'தொடர்பெருக்கம் மிகப் பெரியது';

  @override
  String get errFactorialTooLargeBody =>
      '20! வரையிலான தொடர்பெருக்கங்களை மட்டும் பயன்படுத்துங்கள்.';

  @override
  String get errEvenRoot => 'எதிர்ம எண்ணின் வர்க்கமூலம்';

  @override
  String get errEvenRootBody => 'எதிர்ம எண்ணின் வர்க்கமூலம் மெய்யெண் அல்ல.';

  @override
  String get errZeroNegPower => 'பூஜ்யத்தின் எதிர்ம அடுக்கு';

  @override
  String get errZeroNegPowerBody => '0 இன் எதிர்ம அடுக்கு வரையறுக்கப்படவில்லை.';

  @override
  String get errComplexPower => 'மெய்யெண் அல்லாத அடுக்கு';

  @override
  String get errComplexPowerBody =>
      'எதிர்ம அடியும் முழு எண் அல்லாத அடுக்கும் மெய்யெண் தராது.';

  @override
  String get errTooLarge => 'எண் மிகப் பெரியது';

  @override
  String get errTooLargeBody =>
      'விடை வரம்பைத் தாண்டியது. வேறு சமன்பாட்டை முயலுங்கள்.';

  @override
  String get errNotAllowed => 'இந்த நிலையில் இந்தச் செயலி இல்லை';

  @override
  String get errNotAllowedBody => 'இந்தச் செயலி இந்த நிலையில் கிடைக்காது.';

  @override
  String get resultTrue => 'சமன்பாடு சரி';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds வினாடிகளில் தீர்த்தது';
  }

  @override
  String get resultLate => 'சரி, ஆனால் நேரம் கடந்து';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · சரிபார்க்கும் முன் நேரம் முடிந்தது';
  }

  @override
  String get revealedTitle => 'சாத்தியமான ஒரு தீர்வு';

  @override
  String revealedDetail(String number) {
    return 'இந்த முறை புள்ளிகள் இல்லை. $number தேர்வுப் பட்டியலில் இருக்கும், மீண்டும் முயலலாம்.';
  }

  @override
  String get revealedDetailAdventure =>
      'இந்த முறை நட்சத்திரங்கள் இல்லை. நிலை பாதையில் திறந்தே இருக்கும், மீண்டும் முயலலாம்.';

  @override
  String get revealedDetailDaily =>
      'இந்த முறை புள்ளிகள் இல்லை. நாளை புதிய தகடு.';

  @override
  String get revealedDetailRetry =>
      'இந்த முறை புள்ளிகள் இல்லை. எப்போது வேண்டுமானாலும் மீண்டும் முயலலாம்.';

  @override
  String get points => 'புள்ளிகள்';

  @override
  String get total => 'மொத்தம்';

  @override
  String achievementUnlocked(String title) {
    return 'சாதனை: $title';
  }

  @override
  String get achievementBanner => 'சாதனை திறந்தது';

  @override
  String savedReplay(String number) {
    return '$number ஏற்கெனவே நீங்கள் தீர்த்தவற்றில் உள்ளது';
  }

  @override
  String get saving => 'சேமிக்கப்படுகிறது…';

  @override
  String get saveError => 'சேமிக்க முடியவில்லை. இணைப்பைச் சரிபாருங்கள்.';

  @override
  String get menu => 'பட்டி';

  @override
  String get nextNumber => 'அடுத்த எண்';

  @override
  String get historyEyebrow => 'உங்கள் வரலாறு';

  @override
  String get historyTitle => 'தீர்த்தவை';

  @override
  String get historyLoading => 'உங்கள் வரலாறு ஏற்றப்படுகிறது…';

  @override
  String get solvedCount => 'தீர்த்தவை';

  @override
  String get skippedCount => 'தவிர்த்தவை';

  @override
  String get filterAll => 'எல்லாம்';

  @override
  String get historyEmpty => 'இங்கே இன்னும் தீர்த்த எண் இல்லை. தொடங்கலாமா?';

  @override
  String get historyError => 'உங்கள் வரலாற்றை ஏற்ற முடியவில்லை.';

  @override
  String get today => 'இன்று';

  @override
  String get yesterday => 'நேற்று';

  @override
  String get latexCopied => 'LaTeX நகலெடுக்கப்பட்டது';

  @override
  String get lateTag => 'தாமதம்';

  @override
  String get skippedEmpty =>
      'தவிர்த்த எண்கள் இல்லை. நீங்கள் தவிர்ப்பவை இங்கே தோன்றும், மீண்டும் முயலலாம்.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முறை தவிர்த்தது',
      one: '$count முறை தவிர்த்தது',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'தீர்வு பார்த்தது';

  @override
  String get tryAgain => 'முயல்க';

  @override
  String achievementsTitle(int count, int total) {
    return 'சாதனைகள் · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'திறந்தது';

  @override
  String get achievementLocked => 'பூட்டியது';

  @override
  String get achFirstSolve => 'முதல் தகடு';

  @override
  String get achFirstSolveDesc => 'உங்கள் முதல் எண்ணைத் தீருங்கள்.';

  @override
  String get achTenInTime => 'கடிகாரத்தை விட வேகம்';

  @override
  String get achTenInTimeDesc => 'நேரத்துக்குள் 10 எண்களைத் தீருங்கள்.';

  @override
  String get achBlind => 'கண்ணைக் கட்டி';

  @override
  String get achBlindDesc => 'நேரடி மதிப்புகள் இல்லாமல் ஒரு எண்ணைத் தீருங்கள்.';

  @override
  String get achThreeStars => 'கடினமான எதிரி';

  @override
  String get achThreeStarsDesc => '★3 எண் ஒன்றைத் தீருங்கள்.';

  @override
  String get achAllLevels => 'எல்லாப் படிகளும்';

  @override
  String get achAllLevelsDesc => 'ஒவ்வொரு நிலையிலும் ஒரு எண்ணைத் தீருங்கள்.';

  @override
  String get achStreak5 => 'தொடர் வெற்றி';

  @override
  String get achStreak5Desc =>
      'நேரத்துக்குள், குறிப்பு இல்லாமல் தொடர்ந்து 5 சரி.';

  @override
  String get achDaily7 => 'முழு வாரம்';

  @override
  String get achDaily7Desc =>
      'தொடர்ந்து 7 நாட்கள் தினமும் ஒரு தகட்டைத் தீருங்கள்.';

  @override
  String get achHundred => 'சதம்';

  @override
  String get achHundredDesc => '100 எண்களைத் தீருங்கள்.';

  @override
  String get settingsEyebrow => 'விருப்பங்கள்';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get theme => 'தீம்';

  @override
  String get themeSystem => 'கணினி';

  @override
  String get themeLight => 'வெளிர்';

  @override
  String get themeDark => 'இருள்';

  @override
  String get themeHint =>
      'நீங்கள் வேறொன்றைத் தேர்வுசெய்யும் வரை சாதனத்தின் தீமைப் பின்பற்றும்.';

  @override
  String get settingsGame => 'விளையாட்டு';

  @override
  String get settingsLiveValues => 'நேரடி மதிப்புகள்';

  @override
  String get settingsLiveValuesHint =>
      'சமன்பாட்டை அமைக்கும்போது = இன் இரு பக்க மதிப்புகளையும் காட்டும்.';

  @override
  String get settingsHaptics => 'அதிர்வு';

  @override
  String get settingsReduceMotion => 'இயக்கத்தைக் குறை';

  @override
  String get settingsReduceMotionHint =>
      'குறிகள், கொண்டாட்டம், குறிப்புகளின் அசைவூட்டங்களை அணைக்கும்.';

  @override
  String get settingsHints => 'முதல் விளையாட்டுப் பயிற்சி';

  @override
  String get settingsHintsHint =>
      'இயக்கினால், அடுத்த விளையாட்டில் வழிகாட்டல் (1 × 2 × 3 = 6) மீண்டும் நடக்கும்.';

  @override
  String get seedColor => 'முதன்மை நிறம்';

  @override
  String get pickColor => 'நிறத்தைத் தேர்வுசெய்';

  @override
  String get fontFamily => 'எழுத்துரு';

  @override
  String get fontSize => 'எழுத்தளவு';

  @override
  String get fontSample => 'நான்கு இலக்கங்களையும் வரிசைப்படி பயன்படுத்துங்கள்.';

  @override
  String get sound => 'ஒலி';

  @override
  String get soundEffects => 'ஒலி விளைவுகள்';

  @override
  String get music => 'இசை';

  @override
  String get languageSection => 'மொழி';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get accountTooltip => 'உங்கள் கணக்கு';

  @override
  String get accountProfile => 'சுயவிவரத்தைப் பார்';

  @override
  String get settingsReset => 'இயல்புநிலைக்குத் திரும்பு';

  @override
  String get settingsResetTitle => 'இயல்புநிலை அமைப்புகளுக்குத் திரும்பவா?';

  @override
  String get settingsResetBody =>
      'தீம், நிறம், எழுத்தளவு, விளையாட்டு விருப்பங்கள், ஒலி, மொழி இயல்புநிலைக்குத் திரும்பும். உங்கள் முன்னேற்றம், புள்ளிகள், சாதனைகள் அப்படியே இருக்கும்.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'மின்னஞ்சல்';

  @override
  String get player => 'வீரர்';

  @override
  String get settingsGroupPlayer => 'வீரர்';

  @override
  String get settingsGroupAppearance => 'தோற்றம்';

  @override
  String get settingsGroupGame => 'விளையாட்டு';

  @override
  String get statDayStreak => 'தொடர் நாட்கள்';

  @override
  String get avatarCreate => 'என் அவதாரத்தை உருவாக்கு';

  @override
  String get avatarYours => 'உங்கள் அவதாரம்';

  @override
  String get openProfile => 'உங்கள் சுயவிவரத்தைத் திற';

  @override
  String get avatarTitle => 'உங்கள் ரோபோ';

  @override
  String get avatarPreview => 'ரோபோ முன்னோட்டம்';

  @override
  String get avatarShuffle => 'கலக்கு';

  @override
  String get avatarSave => 'அவதாரத்தைச் சேமி';

  @override
  String get avatarSaved => 'சேமிக்கப்பட்டது';

  @override
  String get avatarSaveError =>
      'இப்போது உங்கள் அவதாரத்தைச் சேமிக்க முடியவில்லை. சிறிது நேரம் கழித்து முயலுங்கள்.';

  @override
  String get avatarGroupHead => 'தலை';

  @override
  String get avatarGroupTop => 'உச்சி';

  @override
  String get avatarGroupEyes => 'கண்கள்';

  @override
  String get avatarGroupMouth => 'வாய்';

  @override
  String get avatarGroupSide => 'பக்கங்கள்';

  @override
  String get avatarGroupAcc => 'அணிகலன்';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'வட்ட மூலை',
      'square': 'சதுரம்',
      'capsule': 'மாத்திரை',
      'round': 'வட்டம்',
      'octagon': 'எண்கோணம்',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'எதுவும் இல்லை',
      'antenna': 'உணர்கொம்பு',
      'twoAntennas': 'இரு உணர்கொம்புகள்',
      'spring': 'சுருள்வில்',
      'heart': 'இதயம்',
      'propeller': 'விசிறி',
      'dome': 'குவிமாடம்',
      'crown': 'மகுடம்',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'வட்டக் கண்',
      'lashes': 'இமைமயிர்',
      'hearts': 'இதயங்கள்',
      'wink': 'கண்சிமிட்டல்',
      'sleepy': 'தூக்கக் கண்',
      'glasses': 'கண்ணாடி',
      'visor': 'முகமூடித் திரை',
      'cyclops': 'ஒற்றைக் கண்',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'புன்னகை',
      'teeth': 'சிறு பற்கள்',
      'open': 'திறந்த வாய்',
      'wave': 'அலை',
      'grille': 'கம்பிவலை',
      'line': 'நேர்கோடு',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'எதுவும் இல்லை',
      'bolts': 'போல்ட்கள்',
      'headphones': 'ஹெட்ஃபோன்',
      'gears': 'பற்சக்கரம்',
      'rods': 'கம்பிகள்',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'எதுவும் இல்லை',
      'cheeks': 'கன்னங்கள்',
      'bowTie': 'வில் டை',
      'tie': 'டை',
      'medal': 'பதக்கம்',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'எப்படி விளையாடுவது';

  @override
  String get helpTabPlay => 'விளையாடு';

  @override
  String get helpTabOperators => 'செயலிகள்';

  @override
  String get helpTabScoring => 'புள்ளிகள்';

  @override
  String get helpExample => 'எடுத்துக்காட்டு';

  @override
  String get helpExampleCaption =>
      '1236 தகட்டிலிருந்து 1 × 2 × 3 = 6 கிடைக்கும்.';

  @override
  String get helpKeys => 'விசைப்பலகை';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter சரிபார் · Esc தவிர் · ← → சுட்டியை நகர்த்து · Ctrl+Z செயல்தவிர் · ⌫ அழி · H குறிப்பு\n+ − * / ^ = குறிகள் · ( ) அடைப்புக்குறி · | தனி மதிப்பு · [ ] கீழ்முழு · $lb $rb மேல்முழு · ! தொடர்பெருக்கம் · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ இரண்டு இலக்கங்களுக்கு இடையில் வரும். √, ∛, −x ஒரு இலக்கம் அல்லது திறக்கும் அடைப்புக்குறிக்கு முன் வரும்; ! பின்னால் வரும்.';

  @override
  String get opAdd => 'கூட்டல்';

  @override
  String get opSub => 'கழித்தல்';

  @override
  String get opMul => 'பெருக்கல்';

  @override
  String get opDiv => 'வகுத்தல்';

  @override
  String get opPow => 'அடுக்கு';

  @override
  String get opNeg => 'குறி மாற்றம்';

  @override
  String get opSqrt => 'வர்க்கமூலம்';

  @override
  String get opCbrt => 'கனமூலம்';

  @override
  String get opFact => 'தொடர்பெருக்கம்';

  @override
  String get opAbs => 'தனி மதிப்பு';

  @override
  String get opFloor => 'கீழ்முழு';

  @override
  String get opCeil => 'மேல்முழு';

  @override
  String get lessonsTitle => 'செயலிகளைக் கற்க';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total இல் $done பாடங்கள்';
  }

  @override
  String get lessonsIntro =>
      'ஒவ்வொரு பாடத்திலும் ஒரு செயலியைக் கொண்டு ஒரு தகடு படிப்படியாகத் தீர்க்கப்படும். பிறகு நேரம் இல்லாமல் உங்கள் முறை.';

  @override
  String get lessonDone => 'பாடம் முடிந்தது';

  @override
  String get lessonPrev => 'முந்தைய படி';

  @override
  String get lessonNext => 'அடுத்த படி';

  @override
  String get lessonPlay => 'இயக்கு';

  @override
  String get lessonNowYou => 'இப்போது உங்கள் முறை';

  @override
  String lessonStepStart(String number) {
    return 'தகடு $number: நான்கு இலக்கங்கள், அதே வரிசையில்.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a க்கும் $b க்கும் இடையில் $op ($name) வைக்கிறோம்.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) சேர்க்கிறோம்.';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'கடைசியாக $a க்கும் $b க்கும் இடையில் =: இரு பக்கமும் சமம்.';
  }

  @override
  String get help1 =>
      'தகட்டின் நான்கு இலக்கங்களையும் அவை தோன்றும் வரிசையிலேயே பயன்படுத்துங்கள்.';

  @override
  String get help2 =>
      '= இரண்டு இலக்கங்களுக்கு இடையில் ஒரே ஒரு முறை வரும்; சமன்பாட்டை இரு பக்கங்களாகப் பிரிக்கும்.';

  @override
  String get help3 =>
      'ஒரு குறியை இரண்டு இலக்கங்களுக்கு இடையிலான இடைவெளிக்கு இழுங்கள், அல்லது இடைவெளியைத் தட்டிப் பின் குறியைத் தட்டுங்கள். அடைப்புக்குறிகளும் மற்ற இணைக் குறிகளும் இரண்டு துண்டுகளாக வரும்: ஒன்று திறக்க, ஒன்று மூட. குறியை நகர்த்த இழுங்கள்; நீக்க, அதைச் சமன்பாட்டுக்கு வெளியே இழுங்கள் அல்லது அதைத் தட்டி ✕ அழுத்துங்கள்.';

  @override
  String get help4 =>
      'சமன்பாடு கீழேயே LaTeX இல் தெரியும்; “நகலெடு” மூலம் குறியீட்டை எடுக்கலாம். “சரிபார்” இரு பக்கமும் சமமா என்று பார்க்கும். “தவிர்” தீர்வைப் பார்க்கவா என்று கேட்கும்; பார்க்காவிட்டால் எண் வேறொரு நாள் மீண்டும் வரும்.';

  @override
  String get helpFraction =>
      'மீதி வரும் வகுத்தல் (எ.கா. 5 ÷ 2) எளிது நிலையில் மட்டுமே.';

  @override
  String get helpScoringTitle => 'புள்ளிக் கணக்கு';

  @override
  String get helpScoringTime => 'நேரம்';

  @override
  String get helpScoringBaseCol => 'அடிப்படை';

  @override
  String get helpScoringBase =>
      'தீர்க்கும் ஒவ்வொரு எண்ணுக்கும் அந்த நிலையின் அடிப்படைப் புள்ளிகள் கிடைக்கும்.';

  @override
  String get helpScoringBonus =>
      'நேரப் போனஸ்: சரிபார்க்கும்போது கடிகாரத்தில் மீதமுள்ள ஒவ்வொரு 5 வினாடிக்கும் +1 புள்ளி.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'எடுத்துக்காட்டு: நடுத்தரம் (அடிப்படை $base), $seconds வினாடிகள் மீதமிருக்கச் சரிபார்த்தால் $total புள்ளிகள்.';
  }

  @override
  String get helpScoringLate =>
      'நேரம் முடிந்த பிறகும் முடிக்கலாம்: எண் தீர்த்ததாகக் கணக்கிடப்படும், ஆனால் 0 புள்ளிகள்.';

  @override
  String get helpScoringReplay =>
      'அதே நிலையில் ஏற்கெனவே தீர்த்த எண்ணை மீண்டும் தீர்த்தால் புள்ளிகள் இல்லை.';

  @override
  String get helpScoringHints =>
      'குறிப்புகள்: முதலாவது = இன் இடத்தைக் காட்டும் (2/3 புள்ளிகள் மீதம்), இரண்டாவது ஒரு குறியையும் அதன் இடத்தையும் (1/3), மூன்றாவது தீர்வையே காட்டும் (0 புள்ளி; எண் தேர்வுப் பட்டியலுக்குத் திரும்பும்).';

  @override
  String get helpScoringBlind =>
      'பார்க்காமல்: நேரடி மதிப்புகளை அணைத்தபடியே முழு எண்ணையும் தீர்த்தால் புள்ளிகள் ×1.25.';

  @override
  String get helpScoringCombo =>
      'காம்போ: நேரத்துக்குள், குறிப்பு இல்லாமல் தொடர்ந்து வரும் ஒவ்வொரு சரியான விடைக்கும் +10% (அதிகபட்சம் +50%). தவிர்த்தால் காம்போ பூஜ்யமாகும்.';

  @override
  String get helpDayStreak =>
      'தொடர் நாட்கள்: எந்த முறையிலும் தினமும் குறைந்தது ஒரு தகட்டைத் தீர்த்தால் தொடர் வளரும். தீர்வைப் பார்ப்பது கணக்கில் சேராது.';

  @override
  String get helpScoringPractice =>
      'பயிற்சிக்கும் பாடங்களுக்கும் புள்ளிகள் இல்லை.';

  @override
  String helpScoringPause(int seconds) {
    return 'ஒவ்வொரு எண்ணுக்கும் $seconds வினாடி இடைநிறுத்தம் ஒன்று உண்டு; அப்போது கடிகாரம் நிற்கும், சமன்பாடு மறையும்.';
  }

  @override
  String get helpGotIt => 'புரிந்தது';

  @override
  String get homePage => 'முகப்புப் பக்கம்';

  @override
  String get adventureCurrent => 'நடப்பு';

  @override
  String adventureCollapse(String level) {
    return '$level ஐச் சுருக்கு';
  }

  @override
  String adventureExpand(String level) {
    return '$level ஐ விரி';
  }

  @override
  String adventureStage(int number) {
    return 'நிலை $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'முந்தைய நிலையில் $count படிகளை முடித்ததும் திறக்கும்.';
  }

  @override
  String get adventureLockedStage =>
      'முந்தைய படிகளை முடித்ததும் இந்தப் படி திறக்கும்.';

  @override
  String get adventureStarsRule =>
      'தீர்த்தால் ★, நேரத்துக்குள் குறிப்பு இல்லாமல் ★★, பாதி நேரம் மீதம் வைத்தால் ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'பயணத்தின் முதல் $count படிகளுக்கு நேர அழுத்தம் இல்லை: நேரம் அளக்கப்படும், ஆனால் முடியாது.';
  }

  @override
  String adventureContinue(int number) {
    return 'நிலை $number ஐத் தொடர்க';
  }

  @override
  String get adventureAllDone => 'முழுப் பாதையையும் கடந்துவிட்டீர்கள்!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நட்சத்திரங்கள்',
      one: '$count நட்சத்திரம்',
      zero: 'நட்சத்திரம் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'அடுத்த நிலை';

  @override
  String get adventureTrail => 'பாதை';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'நிலை $number, தகடு $plate, $state';
  }

  @override
  String get adventureStateDone => 'முடிந்தது';

  @override
  String get adventureStateOpen => 'திறந்துள்ளது';

  @override
  String get adventureStateLocked => 'பூட்டியுள்ளது';

  @override
  String get adventureOps => 'செயலிகள்';

  @override
  String get challengeClockTitle => 'நேரத்துக்கு எதிராக';

  @override
  String get challengeClockTag => '3 நிமி';

  @override
  String get challengeClockDesc =>
      '3 நிமிடங்களில் முடிந்தவரை அதிகத் தகடுகளைத் தீருங்கள். தவிர்த்தால் 10 வினாடிகள் போகும். ஒவ்வொரு புதிய படிக்கும் +10 வி.';

  @override
  String get challengeRestrictedTitle => 'கட்டுப்பாடுடன்';

  @override
  String get challengeRestrictedTag => 'கூடுதல் விதி';

  @override
  String get challengeRestrictedDesc =>
      'ஒவ்வொரு தகட்டுக்கும் ஒரு விதி: + கூடாது, = நிலையான இடத்தில், கட்டாயச் செயலி… உங்களுக்கு 3 உயிர்கள்.';

  @override
  String get challengeLadder =>
      'இரண்டு சவால்களும் எளிதில் தொடங்கி, ஒவ்வொரு 3 சரியான விடைக்கும் ஒரு படி ஏறிக் கடினம் வரை செல்லும். குறிப்பும் இல்லை, இடைநிறுத்தமும் இல்லை.';

  @override
  String get challengeRecord => 'சாதனை';

  @override
  String get challengePlays => 'ஆட்டங்கள்';

  @override
  String get challengePlay => 'விளையாடு';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தகடுகள்',
      one: '$count தகடு',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'படி $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உயிர்கள்',
      one: '$count உயிர்',
      zero: 'உயிர் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'தவிர் −$seconds வி';
  }

  @override
  String get runSkipLife => 'தவிர் −♥';

  @override
  String get ruleTitle => 'தகட்டு விதி';

  @override
  String ruleForbid(String op) {
    return 'இந்தத் தகட்டில் $op பயன்படுத்தக் கூடாது.';
  }

  @override
  String ruleRequire(String op) {
    return 'இந்தத் தகட்டில் சமன்பாட்டில் $op கட்டாயம் இருக்க வேண்டும்.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'இந்தத் தகட்டில் = $a க்கும் $b க்கும் இடையில் இருக்க வேண்டும்.';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op இல்லாமல்';
  }

  @override
  String get ruleBroken => 'சரி, ஆனால் விதி மீறல்';

  @override
  String get runRight => 'சரி!';

  @override
  String get runRightDetail => 'அடுத்த தகடு இதோ வருகிறது.';

  @override
  String runStepUp(int step, int seconds) {
    return 'நீங்கள் படி $step க்கு ஏறி $seconds வினாடிகள் பெற்றீர்கள்.';
  }

  @override
  String get runPlateLost => 'தகடு போனது';

  @override
  String get runPlateLostDetail =>
      'ஒரு உயிரை இழந்தீர்கள். விதிக்கு ஏற்ற ஒரு தீர்வு இதோ.';

  @override
  String get runOverClock => 'நேரம் முடிந்தது';

  @override
  String get runOverLives => 'உயிர்கள் தீர்ந்தன';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தகடுகள் தீர்த்தவை',
      one: '$count தகடு தீர்த்தது',
      zero: 'எந்தத் தகடும் தீர்க்கவில்லை',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'புதிய சாதனை!';

  @override
  String runBest(int count) {
    return 'சாதனை: $count';
  }

  @override
  String get runPlayAgain => 'மீண்டும் விளையாடு';

  @override
  String get runNextPlate => 'அடுத்த தகடு';

  @override
  String get runLastSolution => 'கடைசித் தகட்டுக்கு ஒரு தீர்வு:';

  @override
  String get coverHaveAccount => 'ஏற்கெனவே கணக்கு உள்ளதா?';

  @override
  String get coverSignIn => 'உள்நுழைக';

  @override
  String get loginGuest => 'விருந்தினராகத் தொடர்க';

  @override
  String get guestError =>
      'விருந்தினராகத் தொடங்க முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get guest => 'விருந்தினர்';

  @override
  String get guestSubtitle =>
      'முன்னேற்றம் இந்தச் சாதனத்தில் மட்டும் சேமிக்கப்படும்';

  @override
  String get guestCreateAccount => 'கணக்கை உருவாக்கு';

  @override
  String get guestSignOutTitle => 'விருந்தினர் முறையிலிருந்து வெளியேறவா?';

  @override
  String get guestSignOutBody =>
      'விருந்தினராக உங்கள் முன்னேற்றம் இழக்கப்படும். வைத்துக்கொள்ள, முதலில் கணக்கை உருவாக்குங்கள்.';

  @override
  String get guestSignOutConfirm => 'வெளியேறி முன்னேற்றத்தைக் கைவிடு';

  @override
  String get remindTitle => 'உங்கள் முன்னேற்றத்தைச் சேமியுங்கள்';

  @override
  String get remindFirstGame =>
      'பிடித்திருக்கிறதா? கணக்கை உருவாக்கினால் தீர்த்த எண்கள் இருக்கும், எந்தச் சாதனத்திலும் விளையாடலாம்.';

  @override
  String get remindFirstAchievement =>
      'முதல் சாதனை! விருந்தினராக இது இந்தச் சாதனத்தில் மட்டுமே உள்ளது. இழக்காமல் இருக்கக் கணக்கை உருவாக்குங்கள்.';

  @override
  String remindSolved(int n) {
    return 'நீங்கள் $n தகடுகளைத் தீர்த்துவிட்டீர்கள்! இந்த முன்னேற்றத்தை இழக்காமல் இருக்கக் கணக்கை உருவாக்குங்கள்.';
  }

  @override
  String get remindLater => 'பிறகு';

  @override
  String get linkTitle => 'கணக்கை உருவாக்கு';

  @override
  String get linkBody =>
      'விருந்தினராகச் செய்த அனைத்தும் புதிய கணக்குக்கு மாறும்.';

  @override
  String get linkGoogle => 'Google மூலம் தொடர்க';

  @override
  String get linkEmail => 'மின்னஞ்சல்';

  @override
  String get linkPassword => 'கடவுச்சொல்';

  @override
  String get linkSubmit => 'மின்னஞ்சலுடன் கணக்கை உருவாக்கு';

  @override
  String get linkDone => 'கணக்கு உருவானது! உங்கள் முன்னேற்றம் சேமிக்கப்பட்டது.';

  @override
  String get linkExistsTitle => 'இந்தக் கணக்கு ஏற்கெனவே உள்ளது';

  @override
  String get linkExistsBody =>
      'இந்தக் கணக்கில் உள்நுழைந்தால் இந்தச் சாதனத்தில் உள்ள விருந்தினர் முன்னேற்றம் அழியும்.';

  @override
  String get linkExistsConfirm => 'இருந்தாலும் உள்நுழை';

  @override
  String get linkWeakPassword =>
      'கடவுச்சொல்லில் குறைந்தது 6 எழுத்துகள் வேண்டும்.';

  @override
  String get linkInvalidEmail => 'மின்னஞ்சல் தவறு.';

  @override
  String get linkWrongPassword => 'இந்தக் கணக்கின் கடவுச்சொல் தவறு.';

  @override
  String get linkError => 'கணக்கை உருவாக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get save => 'சேமி';

  @override
  String get accountEditName => 'பெயரை மாற்று';

  @override
  String get accountNameLabel => 'பெயர்';

  @override
  String get accountNameEmpty => 'ஒரு பெயரைத் தட்டச்சிடுங்கள்.';

  @override
  String get accountNameSaved => 'பெயர் மாற்றப்பட்டது.';

  @override
  String get accountChangePassword => 'கடவுச்சொல்லை மாற்று';

  @override
  String get accountCurrentPassword => 'தற்போதைய கடவுச்சொல்';

  @override
  String get accountNewPassword => 'புதிய கடவுச்சொல்';

  @override
  String get accountPasswordSaved => 'கடவுச்சொல் மாற்றப்பட்டது.';

  @override
  String get accountWrongPassword => 'தற்போதைய கடவுச்சொல் தவறு.';

  @override
  String get accountTooManyAttempts =>
      'தொடர்ந்து பல முறை முயன்றுவிட்டீர்கள். சிறிது நேரம் காத்திருந்து மீண்டும் முயலுங்கள்.';

  @override
  String get accountPasswordError =>
      'கடவுச்சொல்லை மாற்ற முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get accountForgotPassword => 'கடவுச்சொல்லை மறந்துவிட்டேன்';

  @override
  String accountResetSent(String email) {
    return 'புதிய கடவுச்சொல்லை அமைக்க $email க்கு ஒரு இணைப்பை அனுப்பியுள்ளோம்.';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a க்கும் $b க்கும் இடையிலான இடைவெளி';
  }

  @override
  String slotStart(int a) {
    return '$a க்கு முன் உள்ள இடைவெளி';
  }

  @override
  String slotEnd(int a) {
    return '$a க்குப் பின் உள்ள இடைவெளி';
  }

  @override
  String get verifyMissingSign => 'ஒரு குறி விடுபட்டுள்ளது';

  @override
  String verifyUnclosed(String sign) {
    return '$sign ஐ மூடுங்கள்';
  }

  @override
  String verifyStray(String sign) {
    return '$sign கூடுதலாக உள்ளது';
  }

  @override
  String get verifyMissingEquals => '= இல்லை';

  @override
  String get paletteOps => 'செயல்கள்';

  @override
  String get paletteFunctions => 'சார்புகள்';

  @override
  String get paletteBrackets => 'திற, மூடு';

  @override
  String get tipOpenParen => 'திறக்கும் அடைப்புக்குறி';

  @override
  String get tipCloseParen => 'மூடும் அடைப்புக்குறி';

  @override
  String tipOpen(String name) {
    return 'திற · $name';
  }

  @override
  String tipClose(String name) {
    return 'மூடு · $name';
  }

  @override
  String get paletteCarryHint => 'சமன்பாட்டில் ஒரு இடைவெளியைத் தட்டுங்கள்';

  @override
  String get paletteSlotHint => 'ஒரு குறியைத் தேர்வுசெய்யுங்கள்';

  @override
  String get paletteSignHint => 'மாற்ற வேறொரு குறியைத் தேர்வுசெய்யுங்கள்';

  @override
  String get treeTitle => 'மரம்';

  @override
  String get showTree => 'மரத்தைப் பார்';

  @override
  String get dropNowhere => 'அந்தக் குறி அங்கே பொருந்தாது.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'இப்போது $a க்கும் $b க்கும் இடையிலான இடைவெளியைத் தட்டுங்கள்.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first, $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a க்கும் $b க்கும் இடையில் $op வரும்; இந்தப் பகுதி அடைப்புக்குறிக்குள் உள்ளது.';
  }

  @override
  String get settingsAbout => 'பற்றி';

  @override
  String get helpPrecedence =>
      'கணக்கு வழக்கமான வரிசையில் நடக்கும்: முதலில் xʸ, பிறகு × மற்றும் ÷, கடைசியாக + மற்றும் −. ஒரு பகுதியை முதலில் கணக்கிட, அதை அடைப்புக்குறிக்குள் வையுங்கள்.';
}
