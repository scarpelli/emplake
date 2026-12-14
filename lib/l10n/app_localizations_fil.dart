// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Naka-on ang tunog';

  @override
  String get soundOff => 'Naka-off ang tunog';

  @override
  String get navHome => 'Home';

  @override
  String get navHistory => 'Nalutas';

  @override
  String get navGame => 'Laro';

  @override
  String get navHelp => 'Tulong';

  @override
  String get navSettings => 'Settings';

  @override
  String get notFound => 'Hindi nakita ang page.';

  @override
  String get back => 'Bumalik';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Subukan ulit';

  @override
  String get coverTagline =>
      'Gamitin ang apat na digit ng plaka, nang sunod-sunod, para makabuo ng tamang equation.';

  @override
  String get coverTap => 'I-TAP PARA MAGSIMULA';

  @override
  String get loginSubtitle =>
      'Mag-sign in para ma-save ang mga numerong nalutas mo.';

  @override
  String get loginTeam => 'TEAM';

  @override
  String loginMember(int n) {
    return 'MIYEMBRO $n';
  }

  @override
  String get loginCredit => 'Laro na inimbento ni Prof. Walter A. Carnielli';

  @override
  String get loginOr => 'O';

  @override
  String get loginGoogle => 'Mag-sign in gamit ang Google';

  @override
  String get loginGoogleError =>
      'Hindi naka-sign in gamit ang Google. Subukan ulit.';

  @override
  String greeting(String name, int points) {
    return 'HI, $name · $points PTS';
  }

  @override
  String stepOf(int step, int total) {
    return 'HAKBANG $step SA $total';
  }

  @override
  String get modeQuestion => 'Paano mo gustong maglaro?';

  @override
  String get modeEducational => 'Matuto';

  @override
  String get modeEducationalDesc =>
      'Mga halimbawang nilutas nang hakbang-hakbang para makilala ang mga operator.';

  @override
  String get modeRandom => 'Random';

  @override
  String get modeRandomDesc =>
      'Kinukuha ang mga numero mula sa mga hindi mo pa nalulutas.';

  @override
  String get modeSpecific => 'Piling numero';

  @override
  String get modeSpecificDesc =>
      'Ikaw ang magta-type ng 4-digit na numerong gusto mong lutasin.';

  @override
  String get modeChallenges => 'Mga hamon';

  @override
  String get modeChallengesDesc =>
      'Maglaro laban sa orasan o may dagdag na tuntunin sa bawat plaka, at subukang talunin ang mga record mo.';

  @override
  String get modeAdventure => 'Pakikipagsapalaran';

  @override
  String get modeAdventureDesc =>
      'Lahat ng plaka ng laro sa iisang daan, mula Madali hanggang Mahirap. Hanggang 3 bituin ang bawat yugto.';

  @override
  String get modeDaily => 'Plaka ng araw';

  @override
  String get modeDailyDesc =>
      'Bagong numero araw-araw, pareho para sa lahat, at walang limitasyon ang oras mo.';

  @override
  String get dailyAlreadyPlayed =>
      'Nalaro mo na ang plaka ngayong araw. Bumalik bukas para sa bago!';

  @override
  String get dailyCopy => 'KOPYAHIN ANG RESULTA';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tao ang naglaro ngayong araw',
      one: '1 tao ang naglaro ngayong araw',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Wala pang naglaro ngayong araw';

  @override
  String dailyDoneIn(String time) {
    return 'Natapos sa $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Mas magaling sa $percent% ng mga manlalaro';
  }

  @override
  String get dailyFirstToday => 'Ikaw ang unang naglaro ngayong araw';

  @override
  String get dailyMissedTitle => 'Hindi ngayon';

  @override
  String get dailyComeBack => 'May bagong plaka bukas';

  @override
  String get dailyShare => 'IBAHAGI';

  @override
  String get dailyTimer => 'walang limitasyon sa oras ang plakang ito';

  @override
  String get dailyShareMissed => 'hindi nalutas';

  @override
  String get dailyYourSolution => 'ANG SAGOT MO';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw na sunod-sunod',
      one: '1 araw na sunod-sunod',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'nakapikit';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hint',
      one: '1 hint',
      zero: 'walang hint',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'MALAPIT NA';

  @override
  String get continueLabel => 'ITULOY';

  @override
  String modeLabel(String mode) {
    return 'MODE: $mode';
  }

  @override
  String get chooseLevel => 'Pumili ng level';

  @override
  String get levelEasy => 'Madali';

  @override
  String get levelIntermediate => 'Katamtaman';

  @override
  String get levelAdvanced => 'Abante';

  @override
  String get levelHard => 'Mahirap';

  @override
  String get levelEasyShort => 'Madali';

  @override
  String get levelIntermediateShort => 'Katamt.';

  @override
  String get levelAdvancedShort => 'Abante';

  @override
  String get levelHardShort => 'Mahirap';

  @override
  String get levelEasyNote =>
      'Ang tanging level na tumatanggap ng division na hindi buo ang sagot (5 ÷ 2).';

  @override
  String get levelIntermediateNote =>
      'Dapat buong numero ang sagot ng bawat division.';

  @override
  String get levelAdvancedNote => 'Walang cube root at walang power.';

  @override
  String get levelHardNote => 'Ang apat na operasyon at absolute value lang.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operator',
      one: '1 operator',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '${seconds}s bawat numero';
  }

  @override
  String levelBasePoints(int points) {
    return '$points base pts';
  }

  @override
  String get fourDigitNumber => '4-DIGIT NA NUMERO';

  @override
  String get typeFourDigits => 'I-type ang 4 na digit.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return 'Walang sagot ang $number sa $level. Subukan: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return 'Walang sagot ang $number sa kahit anong level. Pumili ng ibang numero.';
  }

  @override
  String get start => 'SIMULAN';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total nalutas';
  }

  @override
  String get practiceMode => 'Practice (walang orasan)';

  @override
  String get practiceModeHint =>
      'Maglaro sa sarili mong bilis. Walang puntos at hindi ito nase-save sa history.';

  @override
  String get practiceShort => 'practice';

  @override
  String get practiceTimer => 'walang orasan';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String get hintStart =>
      'I-drag ang isang sign sa puwang sa pagitan ng dalawang numero, o i-tap ang puwang at piliin ang sign. Para alisin ang sign, i-drag ito palabas ng equation.';

  @override
  String gapLabel(int n) {
    return 'puwang $n';
  }

  @override
  String get removeOperator => 'Alisin ang sign';

  @override
  String hintTitle(int n) {
    return 'HINT $n SA 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Nasa pagitan ng $a at $b ang =.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Sa pagitan ng $a at $b ay $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Hint $n (bawas na 1/3 ng puntos)';
  }

  @override
  String get hintTooltipReveal => 'Ipakita ang sagot (walang puntos)';

  @override
  String get hintRevealTitle => 'IPAKITA ANG SAGOT?';

  @override
  String get hintRevealBody =>
      'Matatapos ang numerong ito nang walang puntos at babalik sa bunutan para masubukan mo ulit sa ibang araw.';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds segundo na lang';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'I-drag ang × sa puwang sa pagitan ng $a at $b.';
  }

  @override
  String get tutorialLinkThree => 'Ngayon, isa pang × sa pagitan ng 2 at 3.';

  @override
  String get tutorialEqualsGap =>
      '6 ang 1 × 2 × 3. Dalhin ang = sa puwang sa pagitan ng 3 at 6.';

  @override
  String get tutorialVerify => '6 = 6! I-tap ang Suriin para kumpirmahin.';

  @override
  String get tutorialOffScript =>
      'Ayos lang mag-eksperimento! Para sundan ang tutorial, gamitin ang ↶ undo para bumalik ng isang hakbang.';

  @override
  String get tutorialSkip => 'LAKTAWAN ANG TUTORIAL';

  @override
  String get liveValuesShow => 'Ipakita ang live values';

  @override
  String get liveValuesHide => 'Itago ang live values';

  @override
  String get toggleParens => 'Panaklong';

  @override
  String get undo => 'I-undo';

  @override
  String get skip => 'LAKTAWAN';

  @override
  String get skipTitle => 'LAKTAWAN ANG NUMERONG ITO?';

  @override
  String get skipBody =>
      'Gusto mo bang makita ang isang sagot? Kung hindi, wala kaming ibubunyag: babalik ang numero sa bunutan at masusubukan mo ito sa ibang araw.';

  @override
  String get skipBodyAdventure =>
      'Gusto mo bang makita ang isang sagot? Kung hindi, wala kaming ibubunyag: mananatiling bukas ang yugto sa daan at masusubukan mo mamaya.';

  @override
  String get skipBodyDaily =>
      'Gusto mo bang makita ang isang sagot? Ang paglaktaw ay tatapos sa subok mo ngayong araw; may bagong plaka bukas.';

  @override
  String get skipBodyRetry =>
      'Gusto mo bang makita ang isang sagot? Kung hindi, wala kaming ibubunyag at puwede kang sumubok ulit kahit kailan.';

  @override
  String get close => 'Isara';

  @override
  String get skipYes => 'OO, IPAKITA';

  @override
  String get skipNo => 'HINDI, LAKTAWAN LANG';

  @override
  String get seeSolutionShort => 'SAGOT';

  @override
  String get verify => 'SURIIN';

  @override
  String get fixError => 'AYUSIN ANG MALI';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Kopyahin';

  @override
  String get copied => 'Nakopya!';

  @override
  String get pause => 'I-pause';

  @override
  String get pausedTitle => 'NAKA-PAUSE';

  @override
  String get pausedBody => 'Nakatago ang equation habang naka-pause.';

  @override
  String get resume => 'Ituloy';

  @override
  String get timeUp => 'ubos na ang oras';

  @override
  String get loadingNumber => 'BUMUBUNOT NG NUMERO…';

  @override
  String get allSolvedCatalog =>
      'Sa ngayon, nalutas mo na ang lahat ng numero sa level na ito! Sumubok ng ibang level o mag-type ng numero sa Piling numero.';

  @override
  String get alreadySolved =>
      'Nalutas mo na ang numerong ito sa level na ito. Puwede mo itong laruin ulit, pero walang puntos.';

  @override
  String get noGame => 'Walang larong kasalukuyang tumatakbo.';

  @override
  String get newGame => 'BAGONG LARO';

  @override
  String get infoNumber => 'NUMERO';

  @override
  String get infoDigits => 'MGA DIGIT';

  @override
  String get infoMode => 'MODE';

  @override
  String get infoLevel => 'LEVEL';

  @override
  String get wrongTitle => 'MALING EQUATION';

  @override
  String wrongBody(String left, String right) {
    return '$left ang kaliwang panig at $right ang kanan. Ayusin at subukan ulit.';
  }

  @override
  String get errDivisionByZero => 'DIVISION SA ZERO';

  @override
  String get errDivisionByZeroBody =>
      'Hindi puwedeng mag-divide sa zero. Palitan ang naka-highlight na sign.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'DIVISION NA HINDI BUO: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Sa level na $level, dapat buong numero ang sagot ng bawat division. Palitan ang naka-highlight na sign o ang mga panaklong.';
  }

  @override
  String get errFactorialDomain => 'HINDI WASTONG FACTORIAL';

  @override
  String get errFactorialDomainBody =>
      'Para lang sa mga buong numero mula 0 pataas ang factorial.';

  @override
  String get errFactorialTooLarge => 'MASYADONG MALAKI ANG FACTORIAL';

  @override
  String get errFactorialTooLargeBody =>
      'Gamitin ang factorial hanggang 20! lang.';

  @override
  String get errEvenRoot => 'ROOT NG NEGATIBONG NUMERO';

  @override
  String get errEvenRootBody =>
      'Hindi real number ang square root ng negatibong numero.';

  @override
  String get errZeroNegPower => 'ZERO SA NEGATIBONG POWER';

  @override
  String get errZeroNegPowerBody =>
      'Hindi defined ang 0 na itinaas sa negatibong exponent.';

  @override
  String get errComplexPower => 'POWER NA HINDI REAL';

  @override
  String get errComplexPowerBody =>
      'Hindi nagbibigay ng real number ang negatibong base na may exponent na hindi buo.';

  @override
  String get errTooLarge => 'MASYADONG MALAKI ANG NUMERO';

  @override
  String get errTooLargeBody =>
      'Lumampas sa limitasyon ang resulta. Sumubok ng ibang equation.';

  @override
  String get errNotAllowed => 'WALA ANG OPERATOR SA LEVEL NA ITO';

  @override
  String get errNotAllowedBody =>
      'Hindi available ang operator na ito sa level na ito.';

  @override
  String get resultTrue => 'TAMANG EQUATION';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · nalutas sa ${seconds}s';
  }

  @override
  String get resultLate => 'TAMA, PERO UBOS NA ANG ORAS';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · naubos ang oras bago ang pagsuri';
  }

  @override
  String get revealedTitle => 'ISANG POSIBLENG SAGOT';

  @override
  String revealedDetail(String number) {
    return 'Walang puntos ngayon. Mananatili ang $number sa bunutan para masubukan mo ulit.';
  }

  @override
  String get revealedDetailAdventure =>
      'Walang bituin ngayon. Mananatiling bukas ang yugto sa daan para masubukan mo ulit.';

  @override
  String get revealedDetailDaily =>
      'Walang puntos ngayon. May bagong plaka bukas.';

  @override
  String get revealedDetailRetry =>
      'Walang puntos ngayon. Puwede kang sumubok ulit kahit kailan.';

  @override
  String get points => 'PUNTOS';

  @override
  String get total => 'KABUUAN';

  @override
  String achievementUnlocked(String title) {
    return 'Achievement: $title';
  }

  @override
  String get achievementBanner => 'NA-UNLOCK ANG ACHIEVEMENT';

  @override
  String savedReplay(String number) {
    return 'Nasa mga nalutas mo na ang $number';
  }

  @override
  String get saving => 'Nagse-save…';

  @override
  String get saveError => 'Hindi na-save. Tingnan ang koneksyon mo.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'SUSUNOD NA NUMERO';

  @override
  String get historyEyebrow => 'ANG HISTORY MO';

  @override
  String get historyTitle => 'Nalutas';

  @override
  String get historyLoading => 'LOADING ANG HISTORY MO…';

  @override
  String get solvedCount => 'NALUTAS';

  @override
  String get skippedCount => 'NILAKTAWAN';

  @override
  String get filterAll => 'Lahat';

  @override
  String get historyEmpty =>
      'Wala pang nalutas na numero dito. Simulan na natin?';

  @override
  String get historyError => 'Hindi ma-load ang history mo.';

  @override
  String get today => 'NGAYON';

  @override
  String get yesterday => 'KAHAPON';

  @override
  String get latexCopied => 'Nakopya ang LaTeX';

  @override
  String get lateTag => 'LAMPAS SA ORAS';

  @override
  String get skippedEmpty =>
      'Walang nilaktawang numero. Kapag may nilaktawan ka, lalabas ito dito para masubukan mo ulit.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nilaktawan nang $count beses',
      one: 'nilaktawan nang isang beses',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'nakita na ang sagot';

  @override
  String get tryAgain => 'SUBUKAN';

  @override
  String achievementsTitle(int count, int total) {
    return 'MGA ACHIEVEMENT · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'na-unlock';

  @override
  String get achievementLocked => 'naka-lock';

  @override
  String get achFirstSolve => 'Unang plaka';

  @override
  String get achFirstSolveDesc => 'Lutasin ang una mong numero.';

  @override
  String get achTenInTime => 'Talo ang orasan';

  @override
  String get achTenInTimeDesc => 'Lutasin ang 10 numero sa tamang oras.';

  @override
  String get achBlind => 'Nakapiring';

  @override
  String get achBlindDesc =>
      'Lutasin ang isang numero nang walang live values.';

  @override
  String get achThreeStars => 'Matigas na buto';

  @override
  String get achThreeStarsDesc => 'Lutasin ang isang ★3 na numero.';

  @override
  String get achAllLevels => 'Buong hagdan';

  @override
  String get achAllLevelsDesc => 'Lutasin ang isang numero sa bawat level.';

  @override
  String get achStreak5 => 'Tuloy-tuloy';

  @override
  String get achStreak5Desc =>
      'Makakuha ng 5 sunod-sunod, sa oras at walang hint.';

  @override
  String get achDaily7 => 'Buong linggo';

  @override
  String get achDaily7Desc =>
      'Lutasin ang isang plaka bawat araw, 7 araw na sunod-sunod.';

  @override
  String get achHundred => 'Sandaan';

  @override
  String get achHundredDesc => 'Lutasin ang 100 numero.';

  @override
  String get settingsEyebrow => 'MGA KAGUSTUHAN';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get theme => 'TEMA';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Maliwanag';

  @override
  String get themeDark => 'Madilim';

  @override
  String get themeHint =>
      'Sinusunod ang tema ng device mo hanggang pumili ka ng iba.';

  @override
  String get settingsGame => 'LARO';

  @override
  String get settingsLiveValues => 'Live values';

  @override
  String get settingsLiveValuesHint =>
      'Ipinapakita ang halaga ng bawat panig ng = habang bumubuo ka.';

  @override
  String get settingsHaptics => 'Vibration';

  @override
  String get settingsReduceMotion => 'Bawasan ang galaw';

  @override
  String get settingsReduceMotionHint =>
      'Pinapatay ang animation ng mga sign, ng selebrasyon at ng mga hint.';

  @override
  String get settingsHints => 'Tutorial sa unang laro';

  @override
  String get settingsHintsHint =>
      'I-on para ulitin ang gabay (1 × 2 × 3 = 6) sa susunod mong laro.';

  @override
  String get seedColor => 'PANGUNAHING KULAY';

  @override
  String get pickColor => 'Pumili ng kulay';

  @override
  String get fontFamily => 'FONT';

  @override
  String get fontSize => 'LAKI NG TEKSTO';

  @override
  String get fontSample => 'Gamitin ang apat na digit nang sunod-sunod.';

  @override
  String get sound => 'TUNOG';

  @override
  String get soundEffects => 'Sound effects';

  @override
  String get music => 'Musika';

  @override
  String get languageSection => 'WIKA';

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get accountTooltip => 'Ang account mo';

  @override
  String get accountProfile => 'Tingnan ang profile';

  @override
  String get settingsReset => 'IBALIK SA DEFAULT';

  @override
  String get settingsResetTitle => 'Ibalik ang default na settings?';

  @override
  String get settingsResetBody =>
      'Babalik sa default ang tema, kulay, laki ng teksto, mga opsyon ng laro, tunog at wika. Mananatili ang progreso, puntos at mga record mo.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'Email';

  @override
  String get player => 'Manlalaro';

  @override
  String get settingsGroupPlayer => 'Manlalaro';

  @override
  String get settingsGroupAppearance => 'Itsura';

  @override
  String get settingsGroupGame => 'Laro';

  @override
  String get statDayStreak => 'ARAW NA SUNOD-SUNOD';

  @override
  String get avatarCreate => 'Gawin ang avatar ko';

  @override
  String get avatarYours => 'Ang avatar mo';

  @override
  String get openProfile => 'Buksan ang profile mo';

  @override
  String get avatarTitle => 'Ang robot mo';

  @override
  String get avatarPreview => 'Preview ng robot mo';

  @override
  String get avatarShuffle => 'I-SHUFFLE';

  @override
  String get avatarSave => 'I-SAVE ANG AVATAR';

  @override
  String get avatarSaved => 'NA-SAVE';

  @override
  String get avatarSaveError =>
      'Hindi ma-save ang avatar mo ngayon. Subukan ulit maya-maya.';

  @override
  String get avatarGroupHead => 'ULO';

  @override
  String get avatarGroupTop => 'ITAAS';

  @override
  String get avatarGroupEyes => 'MATA';

  @override
  String get avatarGroupMouth => 'BIBIG';

  @override
  String get avatarGroupSide => 'GILID';

  @override
  String get avatarGroupAcc => 'ACCESSORIES';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'pabilog ang kanto',
      'square': 'parisukat',
      'capsule': 'kapsula',
      'round': 'bilog',
      'octagon': 'oktagon',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'wala',
      'antenna': 'antena',
      'twoAntennas': 'dalawang antena',
      'spring': 'spring',
      'heart': 'puso',
      'propeller': 'elisi',
      'dome': 'simboryo',
      'crown': 'korona',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'bilog',
      'lashes': 'may pilikmata',
      'hearts': 'puso',
      'wink': 'kumikindat',
      'sleepy': 'inaantok',
      'glasses': 'salamin',
      'visor': 'visor',
      'cyclops': 'isang mata',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'ngiti',
      'teeth': 'maliliit na ngipin',
      'open': 'nakabuka',
      'wave': 'kulot',
      'grille': 'rehas',
      'line': 'tuwid',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'wala',
      'bolts': 'turnilyo',
      'headphones': 'headphones',
      'gears': 'gear',
      'rods': 'baras',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'wala',
      'cheeks': 'pisngi',
      'bowTie': 'bow tie',
      'tie': 'kurbata',
      'medal': 'medalya',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Paano maglaro';

  @override
  String get helpTabPlay => 'MAGLARO';

  @override
  String get helpTabOperators => 'MGA OPERATOR';

  @override
  String get helpTabScoring => 'PUNTOS';

  @override
  String get helpExample => 'HALIMBAWA';

  @override
  String get helpExampleCaption =>
      'Sa plakang 1236, puwedeng gawin ang 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'KEYBOARD';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter suriin · Esc laktawan · ← → galawin ang cursor · Ctrl+Z i-undo · ⌫ burahin · H hint\n+ − * / ^ = mga sign · ( ) panaklong · | absolute value · [ ] floor · $lb $rb ceiling · ! factorial · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      'Nasa pagitan ng dalawang numero ang + − × ÷ xʸ. Nasa unahan ng numero o ng pambukas na panaklong ang √, ∛ at −x, at nasa hulihan ang !.';

  @override
  String get opAdd => 'Addition';

  @override
  String get opSub => 'Subtraction';

  @override
  String get opMul => 'Multiplication';

  @override
  String get opDiv => 'Division';

  @override
  String get opPow => 'Power';

  @override
  String get opNeg => 'Negation (binabaligtad ang sign)';

  @override
  String get opSqrt => 'Square root';

  @override
  String get opCbrt => 'Cube root';

  @override
  String get opFact => 'Factorial';

  @override
  String get opAbs => 'Absolute value';

  @override
  String get opFloor => 'Floor (ibinababa)';

  @override
  String get opCeil => 'Ceiling (itinataas)';

  @override
  String get lessonsTitle => 'Kilalanin ang mga operator';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done SA $total ARALIN';
  }

  @override
  String get lessonsIntro =>
      'Bawat aralin ay nagpapakita ng plakang nilutas nang hakbang-hakbang gamit ang isang operator. Pagkatapos, ikaw naman, walang orasan.';

  @override
  String get lessonDone => 'tapos na ang aralin';

  @override
  String get lessonPrev => 'Nakaraang hakbang';

  @override
  String get lessonNext => 'Susunod na hakbang';

  @override
  String get lessonPlay => 'I-play';

  @override
  String get lessonNowYou => 'IKAW NAMAN';

  @override
  String lessonStepStart(String number) {
    return 'Plaka $number: apat na digit, nang sunod-sunod.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Inilalagay natin ang $op ($name) sa pagitan ng $a at $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Idinadagdag natin ang $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Sa huli, ang = sa pagitan ng $a at $b: pareho ang halaga ng dalawang panig.';
  }

  @override
  String get help1 =>
      'Gamitin ang apat na digit ng plaka ayon sa pagkakasunod-sunod nila.';

  @override
  String get help2 =>
      'Nasa pagitan ng dalawang numero ang =, isang beses lang, at hinahati nito ang dalawang panig.';

  @override
  String get help3 =>
      'I-drag ang sign sa puwang sa pagitan ng dalawang numero, o i-tap ang puwang at saka ang sign. Dalawang piraso ang panaklong at ang iba pang pares, isa pambukas at isa pansara. I-drag ang sign para ilipat ito; para alisin, i-drag ito palabas ng equation o i-tap ito at saka ang ✕.';

  @override
  String get help4 =>
      'Lumalabas ang equation sa LaTeX sa ilalim mismo, at kinukuha ng Kopyahin ang code. Tinitingnan ng Suriin kung pantay ang dalawang panig. Tinatanong ng Laktawan kung gusto mong makita ang sagot; kung hindi, babalik ang numero sa ibang araw.';

  @override
  String get helpFraction =>
      'Sa Madali lang puwede ang division na hindi buo ang sagot (gaya ng 5 ÷ 2).';

  @override
  String get helpScoringTitle => 'PAGPUPUNTOS';

  @override
  String get helpScoringTime => 'ORAS';

  @override
  String get helpScoringBaseCol => 'BASE';

  @override
  String get helpScoringBase =>
      'Bawat nalutas na numero ay may base points ng level.';

  @override
  String get helpScoringBonus =>
      'Time bonus: +1 puntos sa bawat 5 segundong natitira sa orasan pagsuri mo.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Halimbawa: sa Katamtaman ($base base), ang pagsuri na may ${seconds}s pang natitira ay $total puntos.';
  }

  @override
  String get helpScoringLate =>
      'Kung maubos ang oras, puwede mo pa ring tapusin at bibilangin itong nalutas, pero 0 puntos ang halaga.';

  @override
  String get helpScoringReplay =>
      'Wala nang puntos ang pag-ulit sa numerong nalutas mo na sa parehong level.';

  @override
  String get helpScoringHints =>
      'Mga hint: ipinapakita ng 1st kung saan ang = (2/3 ng puntos ang matitira), ipinapakita ng 2nd ang isang sign at kung saan ito (1/3), ibinubunyag ng 3rd ang sagot (0 puntos; babalik ang numero sa bunutan).';

  @override
  String get helpScoringBlind =>
      'Nakapikit: kapag nilaro ang buong numero nang naka-off ang live values, × 1.25 ang puntos.';

  @override
  String get helpScoringCombo =>
      'Combo: bawat sunod-sunod na tamang sagot, sa oras at walang hint, ay may dagdag na +10% (hanggang +50%). Nire-reset ng paglaktaw ang combo.';

  @override
  String get helpDayStreak =>
      'Araw na sunod-sunod: lutasin ang kahit isang plaka bawat araw, sa kahit anong mode, para lumaki ang streak mo. Hindi bilang ang pagtingin sa sagot.';

  @override
  String get helpScoringPractice =>
      'Walang puntos ang practice at ang mga aralin.';

  @override
  String helpScoringPause(int seconds) {
    return 'May isang ${seconds}s na pause ka bawat numero; habang naka-pause, tumitigil ang orasan at nakatago ang equation.';
  }

  @override
  String get helpGotIt => 'SIGE';

  @override
  String get homePage => 'Home page';

  @override
  String get adventureCurrent => 'kasalukuyan';

  @override
  String adventureCollapse(String level) {
    return 'Itiklop ang $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Ipakita ang $level';
  }

  @override
  String adventureStage(int number) {
    return 'Yugto $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Bubukas kapag tapos na ang $count yugto sa naunang level.';
  }

  @override
  String get adventureLockedStage =>
      'Bubukas ang yugtong ito kapag natapos mo ang mga nauna.';

  @override
  String get adventureStarsRule =>
      '★ kapag nalutas, ★★ sa oras at walang hint, ★★★ kapag may natitira pang kalahati ng oras';

  @override
  String helpAdventureUntimed(int count) {
    return 'Walang orasan ang unang $count yugto ng Pakikipagsapalaran: sinusukat ang oras, pero hindi ito nauubos.';
  }

  @override
  String adventureContinue(int number) {
    return 'ITULOY ANG YUGTO $number';
  }

  @override
  String get adventureAllDone => 'Natapos mo ang buong daan!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bituin',
      one: '1 bituin',
      zero: 'Walang bituin',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'SUSUNOD NA YUGTO';

  @override
  String get adventureTrail => 'DAAN';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Yugto $number, plaka $plate, $state';
  }

  @override
  String get adventureStateDone => 'tapos na';

  @override
  String get adventureStateOpen => 'bukas';

  @override
  String get adventureStateLocked => 'naka-lock';

  @override
  String get adventureOps => 'mga operator';

  @override
  String get challengeClockTitle => 'Laban sa orasan';

  @override
  String get challengeClockTag => '3 MIN';

  @override
  String get challengeClockDesc =>
      'Lutasin ang pinakamaraming plaka sa loob ng 3 minuto. 10 segundo ang kapalit ng paglaktaw. +10s sa bawat akyat ng baitang.';

  @override
  String get challengeRestrictedTitle => 'May restriksyon';

  @override
  String get challengeRestrictedTag => 'DAGDAG NA TUNTUNIN';

  @override
  String get challengeRestrictedDesc =>
      'May tuntunin ang bawat plaka: walang +, nakapirming =, kailangang operator… May 3 buhay ka.';

  @override
  String get challengeLadder =>
      'Nagsisimula ang dalawang hamon sa Madali at umaakyat ng isang baitang bawat 3 tamang sagot, hanggang Mahirap. Walang hint at walang pause.';

  @override
  String get challengeRecord => 'RECORD';

  @override
  String get challengePlays => 'LARO';

  @override
  String get challengePlay => 'MAGLARO';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka',
      one: '1 plaka',
      zero: '0 plaka',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'baitang $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buhay',
      one: '1 buhay',
      zero: 'walang buhay',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'LAKTAWAN −${seconds}s';
  }

  @override
  String get runSkipLife => 'LAKTAWAN −♥';

  @override
  String get ruleTitle => 'TUNTUNIN NG PLAKA';

  @override
  String ruleForbid(String op) {
    return 'Sa plakang ito, hindi mo puwedeng gamitin ang $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'Sa plakang ito, kailangang may $op ang equation.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Sa plakang ito, dapat nasa pagitan ng $a at $b ang =.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'walang $op';
  }

  @override
  String get ruleBroken => 'Tama, pero labag sa tuntunin';

  @override
  String get runRight => 'TAMA!';

  @override
  String get runRightDetail => 'Lalabas na ang susunod na plaka.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Umakyat ka sa baitang $step at nakakuha ng ${seconds}s.';
  }

  @override
  String get runPlateLost => 'TALO ANG PLAKA';

  @override
  String get runPlateLostDetail =>
      'Nabawasan ka ng isang buhay. Heto ang sagot na sumusunod sa tuntunin.';

  @override
  String get runOverClock => 'UBOS NA ANG ORAS';

  @override
  String get runOverLives => 'UBOS NA ANG BUHAY';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka ang nalutas',
      one: '1 plaka ang nalutas',
      zero: 'Walang nalutas na plaka',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'BAGONG RECORD!';

  @override
  String runBest(int count) {
    return 'Record: $count';
  }

  @override
  String get runPlayAgain => 'MAGLARO ULIT';

  @override
  String get runNextPlate => 'SUSUNOD NA PLAKA';

  @override
  String get runLastSolution => 'Isang sagot sa huling plaka:';

  @override
  String get coverHaveAccount => 'May account ka na?';

  @override
  String get coverSignIn => 'Mag-sign in';

  @override
  String get loginGuest => 'Ituloy bilang guest';

  @override
  String get guestError => 'Hindi makapagsimula bilang guest. Subukan ulit.';

  @override
  String get guest => 'Guest';

  @override
  String get guestSubtitle => 'Sa device na ito lang naka-save ang progreso';

  @override
  String get guestCreateAccount => 'Gumawa ng account';

  @override
  String get guestSignOutTitle => 'Umalis sa guest mode?';

  @override
  String get guestSignOutBody =>
      'Mawawala ang progreso mo bilang guest. Gumawa muna ng account para mapanatili ito.';

  @override
  String get guestSignOutConfirm => 'Umalis at mawala ang progreso';

  @override
  String get remindTitle => 'I-save ang progreso mo';

  @override
  String get remindFirstGame =>
      'Nag-eenjoy ka? Gumawa ng account para mapanatili ang mga nalutas mo at makapaglaro sa kahit anong device.';

  @override
  String get remindFirstAchievement =>
      'Unang achievement! Bilang guest, nasa device na ito lang ito. Gumawa ng account para hindi ito mawala.';

  @override
  String remindSolved(int n) {
    return '$n plaka na ang nalutas mo! Gumawa ng account para hindi mawala ang progresong ito.';
  }

  @override
  String get remindLater => 'Hindi ngayon';

  @override
  String get linkTitle => 'Gumawa ng account';

  @override
  String get linkBody =>
      'Lahat ng ginawa mo bilang guest ay lilipat sa bagong account.';

  @override
  String get linkGoogle => 'Ituloy gamit ang Google';

  @override
  String get linkEmail => 'Email';

  @override
  String get linkPassword => 'Password';

  @override
  String get linkSubmit => 'Gumawa ng account gamit ang email';

  @override
  String get linkDone => 'Nagawa na ang account! Naka-save ang progreso mo.';

  @override
  String get linkExistsTitle => 'May ganitong account na';

  @override
  String get linkExistsBody =>
      'Kapag nag-sign in ka rito, mabubura ang progreso ng guest sa device na ito.';

  @override
  String get linkExistsConfirm => 'Mag-sign in pa rin';

  @override
  String get linkWeakPassword =>
      'Kailangan ng hindi bababa sa 6 na character ang password.';

  @override
  String get linkInvalidEmail => 'Hindi wastong email.';

  @override
  String get linkWrongPassword => 'Mali ang password para sa account na ito.';

  @override
  String get linkError => 'Hindi nagawa ang account. Subukan ulit.';

  @override
  String get save => 'I-save';

  @override
  String get accountEditName => 'Palitan ang pangalan';

  @override
  String get accountNameLabel => 'Pangalan';

  @override
  String get accountNameEmpty => 'Mag-type ng pangalan.';

  @override
  String get accountNameSaved => 'Na-update ang pangalan.';

  @override
  String get accountChangePassword => 'Palitan ang password';

  @override
  String get accountCurrentPassword => 'Kasalukuyang password';

  @override
  String get accountNewPassword => 'Bagong password';

  @override
  String get accountPasswordSaved => 'Napalitan ang password.';

  @override
  String get accountWrongPassword => 'Mali ang kasalukuyang password mo.';

  @override
  String get accountTooManyAttempts =>
      'Masyadong maraming subok nang sunod-sunod. Maghintay sandali at subukan ulit.';

  @override
  String get accountPasswordError =>
      'Hindi napalitan ang password. Subukan ulit.';

  @override
  String get accountForgotPassword => 'Nakalimutan ko ang password ko';

  @override
  String accountResetSent(String email) {
    return 'Nagpadala kami sa $email ng link para makagawa ka ng bagong password.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'puwang sa pagitan ng $a at $b';
  }

  @override
  String slotStart(int a) {
    return 'puwang bago ang $a';
  }

  @override
  String slotEnd(int a) {
    return 'puwang pagkatapos ng $a';
  }

  @override
  String get verifyMissingSign => 'KULANG ANG ISANG SIGN';

  @override
  String verifyUnclosed(String sign) {
    return 'ISARA ANG $sign';
  }

  @override
  String verifyStray(String sign) {
    return 'SOBRA ANG $sign';
  }

  @override
  String get verifyMissingEquals => 'WALA PA ANG =';

  @override
  String get paletteOps => 'MGA OPERASYON';

  @override
  String get paletteFunctions => 'MGA FUNCTION';

  @override
  String get paletteBrackets => 'BUKSAN AT ISARA';

  @override
  String get tipOpenParen => 'Pambukas na panaklong';

  @override
  String get tipCloseParen => 'Pansarang panaklong';

  @override
  String tipOpen(String name) {
    return 'Bumubukas · $name';
  }

  @override
  String tipClose(String name) {
    return 'Nagsasara · $name';
  }

  @override
  String get paletteCarryHint => 'i-tap ang isang puwang sa equation';

  @override
  String get paletteSlotHint => 'pumili ng sign';

  @override
  String get paletteSignHint => 'pumili ng ibang sign para ipalit';

  @override
  String get treeTitle => 'PUNO';

  @override
  String get showTree => 'Ipakita ang puno';

  @override
  String get dropNowhere => 'Hindi kasya roon ang sign na iyan.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Ngayon, i-tap ang puwang sa pagitan ng $a at $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first at $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Sa pagitan ng $a at $b ay $op, at nasa loob ng panaklong ang bahaging iyon.';
  }

  @override
  String get settingsAbout => 'TUNGKOL';

  @override
  String get helpPrecedence =>
      'Sinusunod ng equation ang karaniwang pagkakasunod: xʸ muna, saka × at ÷, at huli ang + at −. Para unahin ang isang bahagi, ilagay ito sa loob ng panaklong.';
}
