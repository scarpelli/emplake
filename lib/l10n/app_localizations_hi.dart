// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'आवाज़ चालू';

  @override
  String get soundOff => 'आवाज़ बंद';

  @override
  String get navHome => 'होम';

  @override
  String get navHistory => 'हल किए';

  @override
  String get navGame => 'खेल';

  @override
  String get navHelp => 'मदद';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get notFound => 'पेज नहीं मिला।';

  @override
  String get back => 'वापस';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get coverTagline =>
      'नंबर प्लेट के चार अंकों को उसी क्रम में इस्तेमाल करके एक सही समीकरण बनाइए।';

  @override
  String get coverTap => 'शुरू करने के लिए टैप करें';

  @override
  String get loginSubtitle => 'लॉग इन करें ताकि आपके हल किए नंबर सेव रहें।';

  @override
  String get loginTeam => 'टीम';

  @override
  String loginMember(int n) {
    return 'सदस्य $n';
  }

  @override
  String get loginCredit => 'खेल की कल्पना: प्रो. Walter A. Carnielli';

  @override
  String get loginOr => 'या';

  @override
  String get loginGoogle => 'Google से लॉग इन करें';

  @override
  String get loginGoogleError =>
      'Google से लॉग इन नहीं हो पाया। फिर कोशिश करें।';

  @override
  String greeting(String name, int points) {
    return 'नमस्ते, $name · $points अंक';
  }

  @override
  String stepOf(int step, int total) {
    return 'चरण $step/$total';
  }

  @override
  String get modeQuestion => 'कैसे खेलना है?';

  @override
  String get modeEducational => 'सीखें';

  @override
  String get modeEducationalDesc =>
      'हर ऑपरेटर को जानने के लिए क़दम-दर-क़दम हल किए उदाहरण।';

  @override
  String get modeRandom => 'कोई भी';

  @override
  String get modeRandomDesc =>
      'उन नंबरों में से चुना जाता है जो आपने अभी तक हल नहीं किए।';

  @override
  String get modeSpecific => 'चुना हुआ नंबर';

  @override
  String get modeSpecificDesc =>
      'जिस चार अंकों के नंबर को हल करना है, उसे खुद लिखें।';

  @override
  String get modeChallenges => 'चुनौतियाँ';

  @override
  String get modeChallengesDesc =>
      'घड़ी के ख़िलाफ़ या हर प्लेट पर एक अतिरिक्त नियम के साथ खेलें और अपना रिकॉर्ड तोड़ें।';

  @override
  String get modeAdventure => 'सफ़र';

  @override
  String get modeAdventureDesc =>
      'खेल की सारी प्लेटें आसान से कठिन तक एक रास्ते पर। हर पड़ाव पर ज़्यादा से ज़्यादा 3 सितारे।';

  @override
  String get modeDaily => 'आज की प्लेट';

  @override
  String get modeDailyDesc =>
      'हर दिन एक नया नंबर, सबके लिए एक जैसा, और जितना चाहें उतना समय।';

  @override
  String get dailyAlreadyPlayed =>
      'आज की प्लेट आप खेल चुके हैं। कल नई प्लेट के लिए फिर आइए!';

  @override
  String get dailyCopy => 'नतीजा कॉपी करें';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $countString लोगों ने खेला',
      one: 'आज $countString व्यक्ति ने खेला',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'आज अभी तक किसी ने नहीं खेला';

  @override
  String dailyDoneIn(String time) {
    return '$time में पूरा किया';
  }

  @override
  String dailyBetterThan(int percent) {
    return '$percent% खिलाड़ियों से बेहतर';
  }

  @override
  String get dailyFirstToday => 'आज सबसे पहले आपने खेला';

  @override
  String get dailyMissedTitle => 'इस बार नहीं हुआ';

  @override
  String get dailyComeBack => 'कल नई प्लेट आएगी';

  @override
  String get dailyShare => 'शेयर करें';

  @override
  String get dailyTimer => 'इस प्लेट पर कोई समय सीमा नहीं';

  @override
  String get dailyShareMissed => 'हल नहीं हुआ';

  @override
  String get dailyYourSolution => 'आपका हल';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगातार $count दिन',
      one: 'लगातार $count दिन',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'बिना देखे';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संकेत',
      one: '$count संकेत',
      zero: 'कोई संकेत नहीं',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'जल्द आ रहा है';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String modeLabel(String mode) {
    return 'मोड: $mode';
  }

  @override
  String get chooseLevel => 'स्तर चुनें';

  @override
  String get levelEasy => 'आसान';

  @override
  String get levelIntermediate => 'मध्यम';

  @override
  String get levelAdvanced => 'उन्नत';

  @override
  String get levelHard => 'कठिन';

  @override
  String get levelEasyShort => 'आसान';

  @override
  String get levelIntermediateShort => 'मध्यम';

  @override
  String get levelAdvancedShort => 'उन्नत';

  @override
  String get levelHardShort => 'कठिन';

  @override
  String get levelEasyNote =>
      'अकेला स्तर जहाँ पूरा न बँटने वाला भाग (5 ÷ 2) चलता है।';

  @override
  String get levelIntermediateNote => 'भाग का नतीजा पूर्णांक होना चाहिए।';

  @override
  String get levelAdvancedNote => 'न घनमूल, न घात।';

  @override
  String get levelHardNote => 'सिर्फ़ चार बुनियादी संक्रियाएँ और मापांक।';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऑपरेटर',
      one: '$count ऑपरेटर',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return 'हर नंबर के लिए $seconds सेकंड';
  }

  @override
  String levelBasePoints(int points) {
    return 'आधार $points अंक';
  }

  @override
  String get fourDigitNumber => 'चार अंकों का नंबर';

  @override
  String get typeFourDigits => '4 अंक लिखें।';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number का $level में कोई हल नहीं है। इनमें आज़माएँ: $others।';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number का किसी भी स्तर में हल नहीं है। कोई और नंबर चुनें।';
  }

  @override
  String get start => 'शुरू करें';

  @override
  String levelProgress(int done, int total) {
    return '$total में से $done हल किए';
  }

  @override
  String get practiceMode => 'अभ्यास (बिना घड़ी)';

  @override
  String get practiceModeHint =>
      'अपनी रफ़्तार से खेलें। न अंक मिलते हैं, न इतिहास में कुछ जाता है।';

  @override
  String get practiceShort => 'अभ्यास';

  @override
  String get practiceTimer => 'बिना घड़ी';

  @override
  String pointsShort(int points) {
    return '$points अंक';
  }

  @override
  String get hintStart =>
      'किसी चिह्न को दो अंकों के बीच की खाली जगह पर खींचें, या पहले खाली जगह पर टैप करके फिर चिह्न चुनें। चिह्न हटाने के लिए उसे समीकरण से बाहर खींच दें।';

  @override
  String gapLabel(int n) {
    return 'खाली जगह $n';
  }

  @override
  String get removeOperator => 'चिह्न हटाएँ';

  @override
  String hintTitle(int n) {
    return 'संकेत $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= चिह्न $a और $b के बीच आता है।';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a और $b के बीच $op आता है।';
  }

  @override
  String hintTooltip(int n) {
    return 'संकेत $n (अंकों का 1/3 कटेगा)';
  }

  @override
  String get hintTooltipReveal => 'हल दिखाएँ (कोई अंक नहीं)';

  @override
  String get hintRevealTitle => 'हल दिखाएँ?';

  @override
  String get hintRevealBody =>
      'यह नंबर बिना अंकों के ख़त्म होगा और ड्रॉ में लौट जाएगा, ताकि आप किसी और दिन फिर कोशिश कर सकें।';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds सेकंड बाकी';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× को $a और $b के बीच की खाली जगह पर खींचें।';
  }

  @override
  String get tutorialLinkThree => 'अब 2 और 3 के बीच एक और ×।';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 बराबर 6। = को 3 और 6 के बीच की खाली जगह पर रखें।';

  @override
  String get tutorialVerify => '6 = 6! पक्का करने के लिए “जाँचें” पर टैप करें।';

  @override
  String get tutorialOffScript =>
      'जो चाहें आज़माइए! ट्यूटोरियल पर लौटने के लिए ↶ पूर्ववत से एक क़दम पीछे जाएँ।';

  @override
  String get tutorialSkip => 'ट्यूटोरियल छोड़ें';

  @override
  String get liveValuesShow => 'लाइव मान दिखाएँ';

  @override
  String get liveValuesHide => 'लाइव मान छिपाएँ';

  @override
  String get toggleParens => 'कोष्ठक';

  @override
  String get undo => 'पूर्ववत';

  @override
  String get skip => 'छोड़ें';

  @override
  String get skipTitle => 'यह नंबर छोड़ें?';

  @override
  String get skipBody =>
      'क्या आप एक हल देखना चाहेंगे? अगर नहीं, तो हम कुछ नहीं बताएँगे: नंबर ड्रॉ में लौट जाएगा और आप किसी और दिन फिर कोशिश कर सकते हैं।';

  @override
  String get skipBodyAdventure =>
      'क्या आप एक हल देखना चाहेंगे? अगर नहीं, तो हम कुछ नहीं बताएँगे: पड़ाव रास्ते पर खुला रहेगा और आप बाद में फिर कोशिश कर सकते हैं।';

  @override
  String get skipBodyDaily =>
      'क्या आप एक हल देखना चाहेंगे? छोड़ने से आज की कोशिश ख़त्म हो जाएगी; कल नई प्लेट आएगी।';

  @override
  String get skipBodyRetry =>
      'क्या आप एक हल देखना चाहेंगे? अगर नहीं, तो हम कुछ नहीं बताएँगे और आप जब चाहें फिर कोशिश कर सकते हैं।';

  @override
  String get close => 'बंद करें';

  @override
  String get skipYes => 'हाँ, दिखाइए';

  @override
  String get skipNo => 'नहीं, बस छोड़ दें';

  @override
  String get seeSolutionShort => 'हल';

  @override
  String get verify => 'जाँचें';

  @override
  String get fixError => 'गलती ठीक करें';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'कॉपी';

  @override
  String get copied => 'कॉपी हो गया!';

  @override
  String get pause => 'रोकें';

  @override
  String get pausedTitle => 'रुका हुआ';

  @override
  String get pausedBody => 'रुके रहने तक समीकरण छिपा रहता है।';

  @override
  String get resume => 'जारी रखें';

  @override
  String get timeUp => 'समय ख़त्म';

  @override
  String get loadingNumber => 'नंबर निकाला जा रहा है…';

  @override
  String get allSolvedCatalog =>
      'आपने इस स्तर के सारे नंबर अभी के लिए हल कर लिए! कोई और स्तर आज़माएँ या “चुना हुआ नंबर” मोड में कोई नंबर लिखें।';

  @override
  String get alreadySolved =>
      'यह नंबर आप इस स्तर पर पहले ही हल कर चुके हैं। फिर खेल सकते हैं, पर अंक नहीं मिलेंगे।';

  @override
  String get noGame => 'कोई खेल चल नहीं रहा।';

  @override
  String get newGame => 'नया खेल';

  @override
  String get infoNumber => 'नंबर';

  @override
  String get infoDigits => 'अंक';

  @override
  String get infoMode => 'मोड';

  @override
  String get infoLevel => 'स्तर';

  @override
  String get wrongTitle => 'समीकरण सही नहीं';

  @override
  String wrongBody(String left, String right) {
    return 'बायाँ पक्ष $left है और दायाँ $right। बदलकर फिर कोशिश करें।';
  }

  @override
  String get errDivisionByZero => 'शून्य से भाग';

  @override
  String get errDivisionByZeroBody =>
      'शून्य से भाग नहीं हो सकता। चमकते चिह्न को बदलें।';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'पूरा न बँटने वाला भाग: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level में हर भाग का नतीजा पूर्णांक होना चाहिए। चमकते चिह्न या कोष्ठक बदलें।';
  }

  @override
  String get errFactorialDomain => 'अमान्य फ़ैक्टोरियल';

  @override
  String get errFactorialDomainBody =>
      'फ़ैक्टोरियल सिर्फ़ 0 या उससे बड़े पूर्णांकों का होता है।';

  @override
  String get errFactorialTooLarge => 'फ़ैक्टोरियल बहुत बड़ा';

  @override
  String get errFactorialTooLargeBody =>
      '20! तक के फ़ैक्टोरियल ही इस्तेमाल करें।';

  @override
  String get errEvenRoot => 'ऋणात्मक संख्या का वर्गमूल';

  @override
  String get errEvenRootBody =>
      'ऋणात्मक संख्या का वर्गमूल वास्तविक संख्या नहीं होता।';

  @override
  String get errZeroNegPower => 'शून्य की ऋणात्मक घात';

  @override
  String get errZeroNegPowerBody => '0 की ऋणात्मक घात परिभाषित नहीं है।';

  @override
  String get errComplexPower => 'अवास्तविक घात';

  @override
  String get errComplexPowerBody =>
      'ऋणात्मक आधार और अपूर्णांक घातांक से वास्तविक संख्या नहीं बनती।';

  @override
  String get errTooLarge => 'संख्या बहुत बड़ी';

  @override
  String get errTooLargeBody =>
      'नतीजा सीमा से बाहर चला गया। कोई और समीकरण आज़माएँ।';

  @override
  String get errNotAllowed => 'इस स्तर में यह ऑपरेटर नहीं है';

  @override
  String get errNotAllowedBody => 'यह ऑपरेटर इस स्तर में उपलब्ध नहीं है।';

  @override
  String get resultTrue => 'समीकरण सही है';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds सेकंड में हल';
  }

  @override
  String get resultLate => 'सही, पर समय के बाद';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · जाँचने से पहले समय ख़त्म हो गया';
  }

  @override
  String get revealedTitle => 'एक संभव हल';

  @override
  String revealedDetail(String number) {
    return 'इस बार अंक नहीं। $number ड्रॉ में रहेगा ताकि आप फिर कोशिश कर सकें।';
  }

  @override
  String get revealedDetailAdventure =>
      'इस बार सितारे नहीं। पड़ाव रास्ते पर खुला रहेगा ताकि आप फिर कोशिश कर सकें।';

  @override
  String get revealedDetailDaily => 'इस बार अंक नहीं। कल नई प्लेट आएगी।';

  @override
  String get revealedDetailRetry =>
      'इस बार अंक नहीं। आप जब चाहें फिर कोशिश कर सकते हैं।';

  @override
  String get points => 'अंक';

  @override
  String get total => 'कुल';

  @override
  String achievementUnlocked(String title) {
    return 'उपलब्धि: $title';
  }

  @override
  String get achievementBanner => 'उपलब्धि मिली';

  @override
  String savedReplay(String number) {
    return '$number पहले से आपके हल किए नंबरों में है';
  }

  @override
  String get saving => 'सेव हो रहा है…';

  @override
  String get saveError => 'सेव नहीं हो पाया। अपना कनेक्शन जाँचें।';

  @override
  String get menu => 'मेन्यू';

  @override
  String get nextNumber => 'अगला नंबर';

  @override
  String get historyEyebrow => 'आपका इतिहास';

  @override
  String get historyTitle => 'हल किए';

  @override
  String get historyLoading => 'आपका इतिहास लोड हो रहा है…';

  @override
  String get solvedCount => 'हल किए';

  @override
  String get skippedCount => 'छोड़े';

  @override
  String get filterAll => 'सभी';

  @override
  String get historyEmpty => 'यहाँ अभी कोई हल किया नंबर नहीं है। शुरू करें?';

  @override
  String get historyError => 'आपका इतिहास लोड नहीं हो पाया।';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get latexCopied => 'LaTeX कॉपी हो गया';

  @override
  String get lateTag => 'देर से';

  @override
  String get skippedEmpty =>
      'कोई छोड़ा हुआ नंबर नहीं। जो नंबर आप छोड़ेंगे, वे यहाँ दिखेंगे ताकि आप फिर कोशिश कर सकें।';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार छोड़ा',
      one: '$count बार छोड़ा',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'हल देखा';

  @override
  String get tryAgain => 'कोशिश करें';

  @override
  String achievementsTitle(int count, int total) {
    return 'उपलब्धियाँ · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'मिली';

  @override
  String get achievementLocked => 'बंद';

  @override
  String get achFirstSolve => 'पहली प्लेट';

  @override
  String get achFirstSolveDesc => 'अपना पहला नंबर हल करें।';

  @override
  String get achTenInTime => 'घड़ी से तेज़';

  @override
  String get achTenInTimeDesc => 'समय के अंदर 10 नंबर हल करें।';

  @override
  String get achBlind => 'आँखों पर पट्टी';

  @override
  String get achBlindDesc => 'लाइव मान देखे बिना एक नंबर हल करें।';

  @override
  String get achThreeStars => 'सख़्त मुक़ाबला';

  @override
  String get achThreeStarsDesc => '★3 वाला नंबर हल करें।';

  @override
  String get achAllLevels => 'हर सीढ़ी';

  @override
  String get achAllLevelsDesc => 'हर स्तर पर एक नंबर हल करें।';

  @override
  String get achStreak5 => 'लगातार जीत';

  @override
  String get achStreak5Desc => 'समय के अंदर और बिना संकेत के लगातार 5 सही।';

  @override
  String get achDaily7 => 'पूरा हफ़्ता';

  @override
  String get achDaily7Desc => 'लगातार 7 दिन रोज़ एक प्लेट हल करें।';

  @override
  String get achHundred => 'सौ का आँकड़ा';

  @override
  String get achHundredDesc => '100 नंबर हल करें।';

  @override
  String get settingsEyebrow => 'पसंद';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get theme => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get themeHint => 'जब तक आप कोई और न चुनें, डिवाइस की थीम चलती है।';

  @override
  String get settingsGame => 'खेल';

  @override
  String get settingsLiveValues => 'लाइव मान';

  @override
  String get settingsLiveValuesHint =>
      'समीकरण बनाते समय = के दोनों तरफ़ का मान दिखाता है।';

  @override
  String get settingsHaptics => 'कंपन';

  @override
  String get settingsReduceMotion => 'कम हलचल';

  @override
  String get settingsReduceMotionHint =>
      'चिह्नों, जश्न और संकेतों के एनिमेशन बंद करता है।';

  @override
  String get settingsHints => 'पहले खेल का ट्यूटोरियल';

  @override
  String get settingsHintsHint =>
      'चालू करने पर अगले खेल में मार्गदर्शन (1 × 2 × 3 = 6) फिर से होगा।';

  @override
  String get seedColor => 'मुख्य रंग';

  @override
  String get pickColor => 'रंग चुनें';

  @override
  String get fontFamily => 'फ़ॉन्ट';

  @override
  String get fontSize => 'अक्षर का आकार';

  @override
  String get fontSample => 'चारों अंकों को क्रम से इस्तेमाल करें।';

  @override
  String get sound => 'आवाज़';

  @override
  String get soundEffects => 'आवाज़ के प्रभाव';

  @override
  String get music => 'संगीत';

  @override
  String get languageSection => 'भाषा';

  @override
  String get signOut => 'लॉग आउट';

  @override
  String get accountTooltip => 'आपका खाता';

  @override
  String get accountProfile => 'प्रोफ़ाइल देखें';

  @override
  String get settingsReset => 'डिफ़ॉल्ट पर लौटें';

  @override
  String get settingsResetTitle => 'डिफ़ॉल्ट सेटिंग्स पर लौटें?';

  @override
  String get settingsResetBody =>
      'थीम, रंग, अक्षर का आकार, खेल के विकल्प, आवाज़ और भाषा डिफ़ॉल्ट पर लौट जाएँगे। आपकी प्रगति, अंक और रिकॉर्ड बने रहेंगे।';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'ईमेल';

  @override
  String get player => 'खिलाड़ी';

  @override
  String get settingsGroupPlayer => 'खिलाड़ी';

  @override
  String get settingsGroupAppearance => 'रूप';

  @override
  String get settingsGroupGame => 'खेल';

  @override
  String get statDayStreak => 'लगातार दिन';

  @override
  String get avatarCreate => 'मेरा अवतार बनाएँ';

  @override
  String get avatarYours => 'आपका अवतार';

  @override
  String get openProfile => 'अपनी प्रोफ़ाइल खोलें';

  @override
  String get avatarTitle => 'आपका रोबोट';

  @override
  String get avatarPreview => 'रोबोट की झलक';

  @override
  String get avatarShuffle => 'मिलाएँ';

  @override
  String get avatarSave => 'अवतार सेव करें';

  @override
  String get avatarSaved => 'सेव हो गया';

  @override
  String get avatarSaveError =>
      'अभी आपका अवतार सेव नहीं हो पाया। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get avatarGroupHead => 'सिर';

  @override
  String get avatarGroupTop => 'ऊपर';

  @override
  String get avatarGroupEyes => 'आँखें';

  @override
  String get avatarGroupMouth => 'मुँह';

  @override
  String get avatarGroupSide => 'बगल';

  @override
  String get avatarGroupAcc => 'सजावट';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'गोल कोने',
      'square': 'चौकोर',
      'capsule': 'कैप्सूल',
      'round': 'गोल',
      'octagon': 'अष्टकोण',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'कुछ नहीं',
      'antenna': 'एंटेना',
      'twoAntennas': 'दो एंटेना',
      'spring': 'स्प्रिंग',
      'heart': 'दिल',
      'propeller': 'पंखा',
      'dome': 'गुंबद',
      'crown': 'ताज',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'गोल',
      'lashes': 'पलकें',
      'hearts': 'दिल',
      'wink': 'आँख मारना',
      'sleepy': 'उनींदी',
      'glasses': 'चश्मा',
      'visor': 'वाइज़र',
      'cyclops': 'एक आँख',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'मुस्कान',
      'teeth': 'छोटे दाँत',
      'open': 'खुला',
      'wave': 'लहर',
      'grille': 'जाली',
      'line': 'सीधा',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'कुछ नहीं',
      'bolts': 'बोल्ट',
      'headphones': 'हेडफ़ोन',
      'gears': 'गियर',
      'rods': 'छड़ें',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'कुछ नहीं',
      'cheeks': 'गाल',
      'bowTie': 'बो टाई',
      'tie': 'टाई',
      'medal': 'पदक',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'कैसे खेलें';

  @override
  String get helpTabPlay => 'खेलें';

  @override
  String get helpTabOperators => 'ऑपरेटर';

  @override
  String get helpTabScoring => 'अंक';

  @override
  String get helpExample => 'उदाहरण';

  @override
  String get helpExampleCaption => 'प्लेट 1236 से 1 × 2 × 3 = 6 बनता है।';

  @override
  String get helpKeys => 'कीबोर्ड';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter जाँचें · Esc छोड़ें · ← → कर्सर चलाएँ · Ctrl+Z पूर्ववत · ⌫ मिटाएँ · H संकेत\n+ − * / ^ = चिह्न · ( ) कोष्ठक · | मापांक · [ ] फ़्लोर · $lb $rb सीलिंग · ! फ़ैक्टोरियल · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ दो अंकों के बीच आते हैं। √, ∛ और −x किसी अंक या खुलते कोष्ठक से पहले आते हैं, और ! बाद में।';

  @override
  String get opAdd => 'जोड़';

  @override
  String get opSub => 'घटाव';

  @override
  String get opMul => 'गुणा';

  @override
  String get opDiv => 'भाग';

  @override
  String get opPow => 'घात';

  @override
  String get opNeg => 'चिह्न बदलना';

  @override
  String get opSqrt => 'वर्गमूल';

  @override
  String get opCbrt => 'घनमूल';

  @override
  String get opFact => 'फ़ैक्टोरियल';

  @override
  String get opAbs => 'मापांक';

  @override
  String get opFloor => 'फ़्लोर';

  @override
  String get opCeil => 'सीलिंग';

  @override
  String get lessonsTitle => 'ऑपरेटर सीखें';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total में से $done पाठ';
  }

  @override
  String get lessonsIntro =>
      'हर पाठ में एक ऑपरेटर से एक प्लेट क़दम-दर-क़दम हल होती है। फिर बिना घड़ी के आपकी बारी।';

  @override
  String get lessonDone => 'पाठ पूरा';

  @override
  String get lessonPrev => 'पिछला चरण';

  @override
  String get lessonNext => 'अगला चरण';

  @override
  String get lessonPlay => 'चलाएँ';

  @override
  String get lessonNowYou => 'अब आपकी बारी';

  @override
  String lessonStepStart(String number) {
    return 'प्लेट $number: चार अंक, उसी क्रम में।';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a और $b के बीच $op ($name) रखते हैं।';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) लगाते हैं।';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'आख़िर में $a और $b के बीच =: दोनों पक्ष बराबर।';
  }

  @override
  String get help1 =>
      'प्लेट के चारों अंक उसी क्रम में इस्तेमाल करें जिसमें वे दिखते हैं।';

  @override
  String get help2 =>
      '= दो अंकों के बीच सिर्फ़ एक बार आता है और समीकरण को दो पक्षों में बाँटता है।';

  @override
  String get help3 =>
      'किसी चिह्न को दो अंकों के बीच की खाली जगह पर खींचें, या खाली जगह पर टैप करके फिर चिह्न पर टैप करें। कोष्ठक और बाकी जोड़ी वाले चिह्न दो टुकड़ों में आते हैं, एक खोलने का और एक बंद करने का। चिह्न को खिसकाने के लिए खींचें; हटाने के लिए उसे समीकरण से बाहर खींचें, या उस पर टैप करके ✕ दबाएँ।';

  @override
  String get help4 =>
      'समीकरण ठीक नीचे LaTeX में दिखता है, और “कॉपी” से कोड ले सकते हैं। “जाँचें” देखता है कि दोनों पक्ष बराबर हैं या नहीं। “छोड़ें” पूछता है कि क्या आप हल देखना चाहते हैं; न देखें तो नंबर किसी और दिन फिर आएगा।';

  @override
  String get helpFraction =>
      'पूरा न बँटने वाला भाग (जैसे 5 ÷ 2) सिर्फ़ आसान स्तर में चलता है।';

  @override
  String get helpScoringTitle => 'अंक कैसे मिलते हैं';

  @override
  String get helpScoringTime => 'समय';

  @override
  String get helpScoringBaseCol => 'आधार';

  @override
  String get helpScoringBase =>
      'हर हल किए नंबर पर उस स्तर के आधार अंक मिलते हैं।';

  @override
  String get helpScoringBonus =>
      'समय बोनस: जाँचते समय घड़ी पर बचे हर 5 सेकंड पर +1 अंक।';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'उदाहरण: मध्यम (आधार $base) में $seconds सेकंड बचे रहते जाँचने पर $total अंक।';
  }

  @override
  String get helpScoringLate =>
      'समय ख़त्म होने के बाद भी पूरा कर सकते हैं: नंबर हल माना जाएगा, पर 0 अंक।';

  @override
  String get helpScoringReplay =>
      'उसी स्तर पर पहले से हल किया नंबर दोबारा हल करने पर अंक नहीं मिलते।';

  @override
  String get helpScoringHints =>
      'संकेत: पहला = की जगह दिखाता है (2/3 अंक बचते हैं), दूसरा एक चिह्न और उसकी जगह (1/3), और तीसरा पूरा हल दिखा देता है (0 अंक; नंबर ड्रॉ में लौटता है)।';

  @override
  String get helpScoringBlind =>
      'बिना देखे: पूरा नंबर लाइव मान बंद रखकर हल करें तो अंक ×1.25।';

  @override
  String get helpScoringCombo =>
      'कॉम्बो: समय के अंदर और बिना संकेत के लगातार हर सही जवाब पर +10% (ज़्यादा से ज़्यादा +50%)। छोड़ने पर कॉम्बो शून्य हो जाता है।';

  @override
  String get helpDayStreak =>
      'लगातार दिन: किसी भी मोड में रोज़ कम से कम एक प्लेट हल करें तो सिलसिला बढ़ता है। हल देखना नहीं गिना जाता।';

  @override
  String get helpScoringPractice => 'अभ्यास और पाठ में अंक नहीं मिलते।';

  @override
  String helpScoringPause(int seconds) {
    return 'हर नंबर पर $seconds सेकंड का एक विराम ले सकते हैं; उस दौरान घड़ी रुकती है और समीकरण छिप जाता है।';
  }

  @override
  String get helpGotIt => 'समझ गया';

  @override
  String get homePage => 'मुख्य पेज';

  @override
  String get adventureCurrent => 'अभी';

  @override
  String adventureCollapse(String level) {
    return '$level छिपाएँ';
  }

  @override
  String adventureExpand(String level) {
    return '$level दिखाएँ';
  }

  @override
  String adventureStage(int number) {
    return 'पड़ाव $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'पिछले स्तर के $count पड़ाव पूरे करने पर खुलेगा।';
  }

  @override
  String get adventureLockedStage =>
      'पिछले पड़ाव पूरे करने पर यह पड़ाव खुलेगा।';

  @override
  String get adventureStarsRule =>
      'हल करने पर ★, समय के अंदर और बिना संकेत के ★★, आधा समय बचाकर ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'सफ़र के पहले $count पड़ावों में घड़ी नहीं रुकती: समय गिना जाता है, पर ख़त्म नहीं होता।';
  }

  @override
  String adventureContinue(int number) {
    return 'पड़ाव $number जारी रखें';
  }

  @override
  String get adventureAllDone => 'आपने पूरा रास्ता तय कर लिया!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सितारे',
      one: '$count सितारा',
      zero: 'कोई सितारा नहीं',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'अगला पड़ाव';

  @override
  String get adventureTrail => 'रास्ता';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'पड़ाव $number, प्लेट $plate, $state';
  }

  @override
  String get adventureStateDone => 'पूरा';

  @override
  String get adventureStateOpen => 'खुला';

  @override
  String get adventureStateLocked => 'बंद';

  @override
  String get adventureOps => 'ऑपरेटर';

  @override
  String get challengeClockTitle => 'घड़ी के ख़िलाफ़';

  @override
  String get challengeClockTag => '3 मिनट';

  @override
  String get challengeClockDesc =>
      '3 मिनट में जितनी हो सकें उतनी प्लेटें हल करें। छोड़ने पर 10 सेकंड कटते हैं। हर नई सीढ़ी पर +10 सेकंड।';

  @override
  String get challengeRestrictedTitle => 'पाबंदी वाला';

  @override
  String get challengeRestrictedTag => 'अतिरिक्त नियम';

  @override
  String get challengeRestrictedDesc =>
      'हर प्लेट के साथ एक नियम आता है: + नहीं, = तय जगह पर, कोई ज़रूरी ऑपरेटर… आपके पास 3 जानें हैं।';

  @override
  String get challengeLadder =>
      'दोनों चुनौतियाँ आसान से शुरू होती हैं और हर 3 सही जवाब पर एक सीढ़ी ऊपर जाती हैं, कठिन तक। न संकेत, न विराम।';

  @override
  String get challengeRecord => 'रिकॉर्ड';

  @override
  String get challengePlays => 'बार खेला';

  @override
  String get challengePlay => 'खेलें';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लेटें',
      one: '$count प्लेट',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'सीढ़ी $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जानें',
      one: '$count जान',
      zero: 'कोई जान नहीं',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'छोड़ें −$seconds से.';
  }

  @override
  String get runSkipLife => 'छोड़ें −♥';

  @override
  String get ruleTitle => 'प्लेट का नियम';

  @override
  String ruleForbid(String op) {
    return 'इस प्लेट पर $op नहीं चलेगा।';
  }

  @override
  String ruleRequire(String op) {
    return 'इस प्लेट पर समीकरण में $op होना ज़रूरी है।';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'इस प्लेट पर = को $a और $b के बीच होना चाहिए।';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op के बिना';
  }

  @override
  String get ruleBroken => 'सही, पर नियम टूटा';

  @override
  String get runRight => 'सही!';

  @override
  String get runRightDetail => 'अगली प्लेट अभी आ रही है।';

  @override
  String runStepUp(int step, int seconds) {
    return 'आप सीढ़ी $step पर पहुँचे और $seconds सेकंड मिले।';
  }

  @override
  String get runPlateLost => 'प्लेट हाथ से गई';

  @override
  String get runPlateLostDetail =>
      'आपकी एक जान गई। नियम के मुताबिक़ एक हल यह रहा।';

  @override
  String get runOverClock => 'समय ख़त्म';

  @override
  String get runOverLives => 'जानें ख़त्म';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लेटें हल हुईं',
      one: '$count प्लेट हल हुई',
      zero: 'कोई प्लेट हल नहीं हुई',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'नया रिकॉर्ड!';

  @override
  String runBest(int count) {
    return 'रिकॉर्ड: $count';
  }

  @override
  String get runPlayAgain => 'फिर खेलें';

  @override
  String get runNextPlate => 'अगली प्लेट';

  @override
  String get runLastSolution => 'पिछली प्लेट का एक हल:';

  @override
  String get coverHaveAccount => 'पहले से खाता है?';

  @override
  String get coverSignIn => 'लॉग इन करें';

  @override
  String get loginGuest => 'मेहमान के रूप में जारी रखें';

  @override
  String get guestError =>
      'मेहमान के रूप में शुरू नहीं हो पाया। फिर कोशिश करें।';

  @override
  String get guest => 'मेहमान';

  @override
  String get guestSubtitle => 'प्रगति सिर्फ़ इस डिवाइस पर सेव है';

  @override
  String get guestCreateAccount => 'खाता बनाएँ';

  @override
  String get guestSignOutTitle => 'मेहमान मोड से बाहर निकलें?';

  @override
  String get guestSignOutBody =>
      'मेहमान के रूप में आपकी प्रगति मिट जाएगी। अगर रखना चाहते हैं, तो पहले खाता बनाएँ।';

  @override
  String get guestSignOutConfirm => 'निकलें और प्रगति छोड़ें';

  @override
  String get remindTitle => 'अपनी प्रगति सेव करें';

  @override
  String get remindFirstGame =>
      'मज़ा आ रहा है? खाता बनाइए ताकि हल किए नंबर बने रहें और आप किसी भी डिवाइस पर खेल सकें।';

  @override
  String get remindFirstAchievement =>
      'पहली उपलब्धि! मेहमान के रूप में यह सिर्फ़ इस डिवाइस पर है। खोए नहीं, इसलिए खाता बनाइए।';

  @override
  String remindSolved(int n) {
    return 'आप $n प्लेटें हल कर चुके हैं! यह प्रगति न खोए, इसलिए खाता बनाइए।';
  }

  @override
  String get remindLater => 'बाद में';

  @override
  String get linkTitle => 'खाता बनाएँ';

  @override
  String get linkBody => 'मेहमान के रूप में किया सब कुछ नए खाते में चला जाएगा।';

  @override
  String get linkGoogle => 'Google से जारी रखें';

  @override
  String get linkEmail => 'ईमेल';

  @override
  String get linkPassword => 'पासवर्ड';

  @override
  String get linkSubmit => 'ईमेल से खाता बनाएँ';

  @override
  String get linkDone => 'खाता बन गया! आपकी प्रगति सेव है।';

  @override
  String get linkExistsTitle => 'यह खाता पहले से है';

  @override
  String get linkExistsBody =>
      'इस खाते में लॉग इन करने से इस डिवाइस पर मेहमान की प्रगति मिट जाएगी।';

  @override
  String get linkExistsConfirm => 'फिर भी लॉग इन करें';

  @override
  String get linkWeakPassword => 'पासवर्ड में कम से कम 6 अक्षर होने चाहिए।';

  @override
  String get linkInvalidEmail => 'ईमेल सही नहीं है।';

  @override
  String get linkWrongPassword => 'इस खाते का पासवर्ड गलत है।';

  @override
  String get linkError => 'खाता नहीं बन पाया। फिर कोशिश करें।';

  @override
  String get save => 'सेव करें';

  @override
  String get accountEditName => 'नाम बदलें';

  @override
  String get accountNameLabel => 'नाम';

  @override
  String get accountNameEmpty => 'कोई नाम लिखें।';

  @override
  String get accountNameSaved => 'नाम बदल गया।';

  @override
  String get accountChangePassword => 'पासवर्ड बदलें';

  @override
  String get accountCurrentPassword => 'मौजूदा पासवर्ड';

  @override
  String get accountNewPassword => 'नया पासवर्ड';

  @override
  String get accountPasswordSaved => 'पासवर्ड बदल गया।';

  @override
  String get accountWrongPassword => 'मौजूदा पासवर्ड सही नहीं है।';

  @override
  String get accountTooManyAttempts =>
      'लगातार बहुत ज़्यादा कोशिशें हुईं। थोड़ा रुककर फिर कोशिश करें।';

  @override
  String get accountPasswordError => 'पासवर्ड नहीं बदल पाया। फिर कोशिश करें।';

  @override
  String get accountForgotPassword => 'मैं पासवर्ड भूल गया';

  @override
  String accountResetSent(String email) {
    return 'हमने $email पर नया पासवर्ड बनाने का लिंक भेजा है।';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a और $b के बीच की खाली जगह';
  }

  @override
  String slotStart(int a) {
    return '$a से पहले की खाली जगह';
  }

  @override
  String slotEnd(int a) {
    return '$a के बाद की खाली जगह';
  }

  @override
  String get verifyMissingSign => 'एक चिह्न कम है';

  @override
  String verifyUnclosed(String sign) {
    return '$sign बंद करें';
  }

  @override
  String verifyStray(String sign) {
    return '$sign फ़ालतू है';
  }

  @override
  String get verifyMissingEquals => '= नहीं है';

  @override
  String get paletteOps => 'संक्रियाएँ';

  @override
  String get paletteFunctions => 'फ़ंक्शन';

  @override
  String get paletteBrackets => 'खोलें और बंद करें';

  @override
  String get tipOpenParen => 'खुलता कोष्ठक';

  @override
  String get tipCloseParen => 'बंद होता कोष्ठक';

  @override
  String tipOpen(String name) {
    return 'खोलें · $name';
  }

  @override
  String tipClose(String name) {
    return 'बंद करें · $name';
  }

  @override
  String get paletteCarryHint => 'समीकरण में कोई खाली जगह टैप करें';

  @override
  String get paletteSlotHint => 'कोई चिह्न चुनें';

  @override
  String get paletteSignHint => 'बदलने के लिए दूसरा चिह्न चुनें';

  @override
  String get treeTitle => 'पेड़';

  @override
  String get showTree => 'पेड़ देखें';

  @override
  String get dropNowhere => 'यह चिह्न वहाँ नहीं आ सकता।';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'अब $a और $b के बीच की खाली जगह पर टैप करें।';
  }

  @override
  String teamNames(String first, String second) {
    return '$first और $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a और $b के बीच $op आता है, और यह हिस्सा कोष्ठक में है।';
  }

  @override
  String get settingsAbout => 'बारे में';

  @override
  String get helpPrecedence =>
      'हिसाब सामान्य क्रम में होता है: पहले xʸ, फिर × और ÷, आख़िर में + और −। किसी हिस्से को पहले हल करना हो तो उसे कोष्ठक में रखें।';
}
