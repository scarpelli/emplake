// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'ശബ്ദം ഓൺ';

  @override
  String get soundOff => 'ശബ്ദം ഓഫ്';

  @override
  String get navHome => 'ഹോം';

  @override
  String get navHistory => 'പരിഹരിച്ചവ';

  @override
  String get navGame => 'കളി';

  @override
  String get navHelp => 'സഹായം';

  @override
  String get navSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get notFound => 'പേജ് കണ്ടെത്തിയില്ല.';

  @override
  String get back => 'തിരികെ';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get ok => 'ശരി';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get coverTagline =>
      'നമ്പർ പ്ലേറ്റിലെ നാല് അക്കങ്ങൾ അതേ ക്രമത്തിൽ ഉപയോഗിച്ച് ശരിയായ ഒരു സമവാക്യം ഉണ്ടാക്കൂ.';

  @override
  String get coverTap => 'തുടങ്ങാൻ ടാപ്പ് ചെയ്യൂ';

  @override
  String get loginSubtitle =>
      'ലോഗിൻ ചെയ്താൽ നിങ്ങൾ പരിഹരിച്ച നമ്പറുകൾ സേവ് ആകും.';

  @override
  String get loginTeam => 'ടീം';

  @override
  String loginMember(int n) {
    return 'അംഗം $n';
  }

  @override
  String get loginCredit => 'കളി രൂപകൽപ്പന: പ്രൊഫ. Walter A. Carnielli';

  @override
  String get loginOr => 'അല്ലെങ്കിൽ';

  @override
  String get loginGoogle => 'Google ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക';

  @override
  String get loginGoogleError =>
      'Google ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String greeting(String name, int points) {
    return 'ഹലോ, $name · $points പോയിന്റ്';
  }

  @override
  String stepOf(int step, int total) {
    return 'ഘട്ടം $step/$total';
  }

  @override
  String get modeQuestion => 'എങ്ങനെ കളിക്കണം?';

  @override
  String get modeEducational => 'പഠിക്കാം';

  @override
  String get modeEducationalDesc =>
      'ഓരോ ഓപ്പറേറ്ററും പരിചയപ്പെടാൻ, ഘട്ടം ഘട്ടമായി പരിഹരിച്ച ഉദാഹരണങ്ങൾ.';

  @override
  String get modeRandom => 'ക്രമരഹിതം';

  @override
  String get modeRandomDesc =>
      'നിങ്ങൾ ഇതുവരെ പരിഹരിക്കാത്ത നമ്പറുകളിൽ നിന്ന് തിരഞ്ഞെടുക്കും.';

  @override
  String get modeSpecific => 'നിശ്ചിത നമ്പർ';

  @override
  String get modeSpecificDesc =>
      'പരിഹരിക്കേണ്ട നാലക്ക നമ്പർ നിങ്ങൾ തന്നെ ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get modeChallenges => 'വെല്ലുവിളികൾ';

  @override
  String get modeChallengesDesc =>
      'സമയത്തോട് മത്സരിച്ചോ ഓരോ പ്ലേറ്റിലും ഒരു അധിക നിയമത്തോടെയോ കളിച്ച് നിങ്ങളുടെ റെക്കോർഡ് തകർക്കൂ.';

  @override
  String get modeAdventure => 'യാത്ര';

  @override
  String get modeAdventureDesc =>
      'കളിയിലെ എല്ലാ പ്ലേറ്റുകളും എളുപ്പം മുതൽ കഠിനം വരെ ഒരൊറ്റ വഴിയിൽ. ഓരോ ഘട്ടത്തിലും പരമാവധി 3 നക്ഷത്രങ്ങൾ.';

  @override
  String get modeDaily => 'ഇന്നത്തെ പ്ലേറ്റ്';

  @override
  String get modeDailyDesc =>
      'എല്ലാ ദിവസവും ഒരു പുതിയ നമ്പർ, എല്ലാവർക്കും ഒന്നുതന്നെ, സമയം നിങ്ങളുടെ ഇഷ്ടം.';

  @override
  String get dailyAlreadyPlayed =>
      'ഇന്നത്തെ പ്ലേറ്റ് നിങ്ങൾ കളിച്ചുകഴിഞ്ഞു. നാളെ പുതിയ പ്ലേറ്റിനായി വരൂ!';

  @override
  String get dailyCopy => 'ഫലം പകർത്തുക';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഇന്ന് $countString പേർ കളിച്ചു',
      one: 'ഇന്ന് $countString പേർ കളിച്ചു',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'ഇന്ന് ഇതുവരെ ആരും കളിച്ചിട്ടില്ല';

  @override
  String dailyDoneIn(String time) {
    return '$time കൊണ്ട് പൂർത്തിയാക്കി';
  }

  @override
  String dailyBetterThan(int percent) {
    return '$percent% കളിക്കാരേക്കാൾ മികച്ചത്';
  }

  @override
  String get dailyFirstToday => 'ഇന്ന് ആദ്യം കളിച്ചത് നിങ്ങളാണ്';

  @override
  String get dailyMissedTitle => 'ഇത്തവണ നടന്നില്ല';

  @override
  String get dailyComeBack => 'നാളെ പുതിയ പ്ലേറ്റ്';

  @override
  String get dailyShare => 'പങ്കിടുക';

  @override
  String get dailyTimer => 'ഈ പ്ലേറ്റിന് സമയപരിധിയില്ല';

  @override
  String get dailyShareMissed => 'പരിഹരിച്ചില്ല';

  @override
  String get dailyYourSolution => 'നിങ്ങളുടെ പരിഹാരം';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'തുടർച്ചയായി $count ദിവസം',
      one: 'തുടർച്ചയായി $count ദിവസം',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'കാണാതെ';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സൂചനകൾ',
      one: '$count സൂചന',
      zero: 'സൂചനയില്ല',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'ഉടൻ വരുന്നു';

  @override
  String get continueLabel => 'തുടരുക';

  @override
  String modeLabel(String mode) {
    return 'മോഡ്: $mode';
  }

  @override
  String get chooseLevel => 'നില തിരഞ്ഞെടുക്കുക';

  @override
  String get levelEasy => 'എളുപ്പം';

  @override
  String get levelIntermediate => 'ഇടത്തരം';

  @override
  String get levelAdvanced => 'ഉയർന്നത്';

  @override
  String get levelHard => 'കഠിനം';

  @override
  String get levelEasyShort => 'എളുപ്പം';

  @override
  String get levelIntermediateShort => 'ഇടത്തരം';

  @override
  String get levelAdvancedShort => 'ഉയർന്നത്';

  @override
  String get levelHardShort => 'കഠിനം';

  @override
  String get levelEasyNote =>
      'ശിഷ്ടം വരുന്ന ഹരണം (5 ÷ 2) അനുവദിക്കുന്ന ഒരേയൊരു നില.';

  @override
  String get levelIntermediateNote => 'ഹരണഫലം പൂർണസംഖ്യയായിരിക്കണം.';

  @override
  String get levelAdvancedNote => 'ഘനമൂലവും ഘാതവും ഇല്ല.';

  @override
  String get levelHardNote => 'നാല് അടിസ്ഥാന ക്രിയകളും കേവലമൂല്യവും മാത്രം.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഓപ്പറേറ്ററുകൾ',
      one: '$count ഓപ്പറേറ്റർ',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return 'ഓരോ നമ്പറിനും $seconds സെ';
  }

  @override
  String levelBasePoints(int points) {
    return 'അടിസ്ഥാനം $points പോയിന്റ്';
  }

  @override
  String get fourDigitNumber => 'നാലക്ക നമ്പർ';

  @override
  String get typeFourDigits => '4 അക്കങ്ങൾ ടൈപ്പ് ചെയ്യൂ.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$level നിലയിൽ $number-ന് പരിഹാരമില്ല. ഇവയിൽ ശ്രമിക്കൂ: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number-ന് ഒരു നിലയിലും പരിഹാരമില്ല. മറ്റൊരു നമ്പർ തിരഞ്ഞെടുക്കൂ.';
  }

  @override
  String get start => 'തുടങ്ങുക';

  @override
  String levelProgress(int done, int total) {
    return '$total-ൽ $done പരിഹരിച്ചു';
  }

  @override
  String get practiceMode => 'പരിശീലനം (സമയമില്ലാതെ)';

  @override
  String get practiceModeHint =>
      'നിങ്ങളുടെ വേഗത്തിൽ കളിക്കൂ. പോയിന്റില്ല, ചരിത്രത്തിലും ഒന്നും ചേരില്ല.';

  @override
  String get practiceShort => 'പരിശീലനം';

  @override
  String get practiceTimer => 'സമയമില്ല';

  @override
  String pointsShort(int points) {
    return '$points പോ';
  }

  @override
  String get hintStart =>
      'ഒരു ചിഹ്നം രണ്ട് അക്കങ്ങൾക്കിടയിലെ വിടവിലേക്ക് വലിച്ചിടൂ, അല്ലെങ്കിൽ ആദ്യം വിടവിൽ ടാപ്പ് ചെയ്ത് പിന്നെ ചിഹ്നം തിരഞ്ഞെടുക്കൂ. ചിഹ്നം മാറ്റാൻ അത് സമവാക്യത്തിന് പുറത്തേക്ക് വലിച്ചിടൂ.';

  @override
  String gapLabel(int n) {
    return 'വിടവ് $n';
  }

  @override
  String get removeOperator => 'ചിഹ്നം നീക്കുക';

  @override
  String hintTitle(int n) {
    return 'സൂചന $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= വരുന്നത് $a-നും $b-നും ഇടയിലാണ്.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a-നും $b-നും ഇടയിൽ $op വരും.';
  }

  @override
  String hintTooltip(int n) {
    return 'സൂചന $n (പോയിന്റിന്റെ 1/3 കുറയും)';
  }

  @override
  String get hintTooltipReveal => 'പരിഹാരം കാണിക്കുക (പോയിന്റില്ല)';

  @override
  String get hintRevealTitle => 'പരിഹാരം കാണിക്കണോ?';

  @override
  String get hintRevealBody =>
      'ഈ നമ്പർ പോയിന്റില്ലാതെ അവസാനിക്കും; മറ്റൊരു ദിവസം വീണ്ടും ശ്രമിക്കാൻ അത് നറുക്കിലേക്ക് തിരികെ പോകും.';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds സെക്കൻഡ് ബാക്കി';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× നെ $a-നും $b-നും ഇടയിലെ വിടവിലേക്ക് വലിച്ചിടൂ.';
  }

  @override
  String get tutorialLinkThree => 'ഇനി 2-നും 3-നും ഇടയിൽ ഒരു × കൂടി.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 = 6. = നെ 3-നും 6-നും ഇടയിലെ വിടവിൽ വയ്ക്കൂ.';

  @override
  String get tutorialVerify =>
      '6 = 6! ഉറപ്പിക്കാൻ “പരിശോധിക്കുക” ടാപ്പ് ചെയ്യൂ.';

  @override
  String get tutorialOffScript =>
      'ഇഷ്ടം പോലെ പരീക്ഷിക്കൂ! ട്യൂട്ടോറിയലിലേക്ക് മടങ്ങാൻ ↶ പഴയപടിയാക്കുക ഉപയോഗിച്ച് ഒരു ഘട്ടം പിന്നോട്ട് പോകൂ.';

  @override
  String get tutorialSkip => 'ട്യൂട്ടോറിയൽ ഒഴിവാക്കുക';

  @override
  String get liveValuesShow => 'തത്സമയ മൂല്യങ്ങൾ കാണിക്കുക';

  @override
  String get liveValuesHide => 'തത്സമയ മൂല്യങ്ങൾ മറയ്ക്കുക';

  @override
  String get toggleParens => 'ബ്രാക്കറ്റ്';

  @override
  String get undo => 'പഴയപടിയാക്കുക';

  @override
  String get skip => 'ഒഴിവാക്കുക';

  @override
  String get skipTitle => 'ഈ നമ്പർ ഒഴിവാക്കണോ?';

  @override
  String get skipBody =>
      'ഒരു പരിഹാരം കാണണോ? വേണ്ടെങ്കിൽ ഞങ്ങൾ ഒന്നും പറയില്ല: നമ്പർ നറുക്കിലേക്ക് മടങ്ങും, മറ്റൊരു ദിവസം വീണ്ടും ശ്രമിക്കാം.';

  @override
  String get skipBodyAdventure =>
      'ഒരു പരിഹാരം കാണണോ? വേണ്ടെങ്കിൽ ഞങ്ങൾ ഒന്നും പറയില്ല: ഘട്ടം വഴിയിൽ തുറന്നുതന്നെ ഇരിക്കും, പിന്നീട് വീണ്ടും ശ്രമിക്കാം.';

  @override
  String get skipBodyDaily =>
      'ഒരു പരിഹാരം കാണണോ? ഒഴിവാക്കിയാൽ ഇന്നത്തെ ശ്രമം അവസാനിക്കും; നാളെ പുതിയ പ്ലേറ്റ്.';

  @override
  String get skipBodyRetry =>
      'ഒരു പരിഹാരം കാണണോ? വേണ്ടെങ്കിൽ ഞങ്ങൾ ഒന്നും പറയില്ല, എപ്പോൾ വേണമെങ്കിലും വീണ്ടും ശ്രമിക്കാം.';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get skipYes => 'അതെ, കാണിക്കൂ';

  @override
  String get skipNo => 'വേണ്ട, ഒഴിവാക്കിയാൽ മതി';

  @override
  String get seeSolutionShort => 'പരിഹാരം';

  @override
  String get verify => 'പരിശോധിക്കുക';

  @override
  String get fixError => 'പിശക് തിരുത്തൂ';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'പകർത്തുക';

  @override
  String get copied => 'പകർത്തി!';

  @override
  String get pause => 'നിർത്തുക';

  @override
  String get pausedTitle => 'നിർത്തിയിരിക്കുന്നു';

  @override
  String get pausedBody => 'നിർത്തിയിരിക്കുമ്പോൾ സമവാക്യം മറഞ്ഞിരിക്കും.';

  @override
  String get resume => 'തുടരുക';

  @override
  String get timeUp => 'സമയം കഴിഞ്ഞു';

  @override
  String get loadingNumber => 'നമ്പർ തിരഞ്ഞെടുക്കുന്നു…';

  @override
  String get allSolvedCatalog =>
      'ഈ നിലയിലെ എല്ലാ നമ്പറുകളും ഇപ്പോൾ നിങ്ങൾ പരിഹരിച്ചു! മറ്റൊരു നില ശ്രമിക്കൂ, അല്ലെങ്കിൽ “നിശ്ചിത നമ്പർ” മോഡിൽ ഒരു നമ്പർ ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get alreadySolved =>
      'ഈ നമ്പർ ഈ നിലയിൽ നിങ്ങൾ മുമ്പേ പരിഹരിച്ചതാണ്. വീണ്ടും കളിക്കാം, പക്ഷേ പോയിന്റ് കിട്ടില്ല.';

  @override
  String get noGame => 'നടക്കുന്ന കളിയൊന്നുമില്ല.';

  @override
  String get newGame => 'പുതിയ കളി';

  @override
  String get infoNumber => 'നമ്പർ';

  @override
  String get infoDigits => 'അക്കങ്ങൾ';

  @override
  String get infoMode => 'മോഡ്';

  @override
  String get infoLevel => 'നില';

  @override
  String get wrongTitle => 'സമവാക്യം ശരിയല്ല';

  @override
  String wrongBody(String left, String right) {
    return 'ഇടതുവശം $left, വലതുവശം $right. മാറ്റം വരുത്തി വീണ്ടും ശ്രമിക്കൂ.';
  }

  @override
  String get errDivisionByZero => 'പൂജ്യം കൊണ്ടുള്ള ഹരണം';

  @override
  String get errDivisionByZeroBody =>
      'പൂജ്യം കൊണ്ട് ഹരിക്കാനാവില്ല. എടുത്തുകാണിച്ച ചിഹ്നം മാറ്റൂ.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'ശിഷ്ടം വരുന്ന ഹരണം: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level നിലയിൽ ഓരോ ഹരണവും പൂർണസംഖ്യ നൽകണം. എടുത്തുകാണിച്ച ചിഹ്നമോ ബ്രാക്കറ്റുകളോ മാറ്റൂ.';
  }

  @override
  String get errFactorialDomain => 'അസാധുവായ ഫാക്ടോറിയൽ';

  @override
  String get errFactorialDomainBody =>
      'ഫാക്ടോറിയൽ 0-ഓ അതിൽ കൂടുതലോ ഉള്ള പൂർണസംഖ്യകൾക്ക് മാത്രം.';

  @override
  String get errFactorialTooLarge => 'ഫാക്ടോറിയൽ വളരെ വലുത്';

  @override
  String get errFactorialTooLargeBody =>
      '20! വരെയുള്ള ഫാക്ടോറിയലുകൾ മാത്രം ഉപയോഗിക്കൂ.';

  @override
  String get errEvenRoot => 'ന്യൂനസംഖ്യയുടെ വർഗമൂലം';

  @override
  String get errEvenRootBody => 'ന്യൂനസംഖ്യയുടെ വർഗമൂലം വാസ്തവിക സംഖ്യയല്ല.';

  @override
  String get errZeroNegPower => 'പൂജ്യത്തിന്റെ ന്യൂന ഘാതം';

  @override
  String get errZeroNegPowerBody => '0-ന്റെ ന്യൂന ഘാതം നിർവചിച്ചിട്ടില്ല.';

  @override
  String get errComplexPower => 'വാസ്തവികമല്ലാത്ത ഘാതം';

  @override
  String get errComplexPowerBody =>
      'ന്യൂന അടിസ്ഥാനവും പൂർണസംഖ്യയല്ലാത്ത ഘാതാങ്കവും വാസ്തവിക സംഖ്യ നൽകില്ല.';

  @override
  String get errTooLarge => 'സംഖ്യ വളരെ വലുത്';

  @override
  String get errTooLargeBody => 'ഫലം പരിധി കടന്നു. മറ്റൊരു സമവാക്യം ശ്രമിക്കൂ.';

  @override
  String get errNotAllowed => 'ഈ നിലയിൽ ഈ ഓപ്പറേറ്റർ ഇല്ല';

  @override
  String get errNotAllowedBody => 'ഈ ഓപ്പറേറ്റർ ഈ നിലയിൽ ലഭ്യമല്ല.';

  @override
  String get resultTrue => 'സമവാക്യം ശരി';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds സെക്കൻഡിൽ പരിഹരിച്ചു';
  }

  @override
  String get resultLate => 'ശരി, പക്ഷേ സമയം കഴിഞ്ഞ്';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · പരിശോധിക്കും മുമ്പ് സമയം കഴിഞ്ഞു';
  }

  @override
  String get revealedTitle => 'സാധ്യമായ ഒരു പരിഹാരം';

  @override
  String revealedDetail(String number) {
    return 'ഇത്തവണ പോയിന്റില്ല. $number നറുക്കിൽ തുടരും, വീണ്ടും ശ്രമിക്കാം.';
  }

  @override
  String get revealedDetailAdventure =>
      'ഇത്തവണ നക്ഷത്രമില്ല. ഘട്ടം വഴിയിൽ തുറന്നുതന്നെ ഇരിക്കും, വീണ്ടും ശ്രമിക്കാം.';

  @override
  String get revealedDetailDaily => 'ഇത്തവണ പോയിന്റില്ല. നാളെ പുതിയ പ്ലേറ്റ്.';

  @override
  String get revealedDetailRetry =>
      'ഇത്തവണ പോയിന്റില്ല. എപ്പോൾ വേണമെങ്കിലും വീണ്ടും ശ്രമിക്കാം.';

  @override
  String get points => 'പോയിന്റ്';

  @override
  String get total => 'ആകെ';

  @override
  String achievementUnlocked(String title) {
    return 'നേട്ടം: $title';
  }

  @override
  String get achievementBanner => 'നേട്ടം തുറന്നു';

  @override
  String savedReplay(String number) {
    return '$number ഇതിനകം നിങ്ങൾ പരിഹരിച്ചവയിലുണ്ട്';
  }

  @override
  String get saving => 'സേവ് ചെയ്യുന്നു…';

  @override
  String get saveError => 'സേവ് ചെയ്യാനായില്ല. കണക്ഷൻ പരിശോധിക്കൂ.';

  @override
  String get menu => 'മെനു';

  @override
  String get nextNumber => 'അടുത്ത നമ്പർ';

  @override
  String get historyEyebrow => 'നിങ്ങളുടെ ചരിത്രം';

  @override
  String get historyTitle => 'പരിഹരിച്ചവ';

  @override
  String get historyLoading => 'നിങ്ങളുടെ ചരിത്രം ലോഡ് ചെയ്യുന്നു…';

  @override
  String get solvedCount => 'പരിഹരിച്ചവ';

  @override
  String get skippedCount => 'ഒഴിവാക്കിയവ';

  @override
  String get filterAll => 'എല്ലാം';

  @override
  String get historyEmpty => 'ഇവിടെ ഇതുവരെ പരിഹരിച്ച നമ്പറില്ല. തുടങ്ങാമോ?';

  @override
  String get historyError => 'നിങ്ങളുടെ ചരിത്രം ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get today => 'ഇന്ന്';

  @override
  String get yesterday => 'ഇന്നലെ';

  @override
  String get latexCopied => 'LaTeX പകർത്തി';

  @override
  String get lateTag => 'വൈകി';

  @override
  String get skippedEmpty =>
      'ഒഴിവാക്കിയ നമ്പറുകളില്ല. നിങ്ങൾ ഒഴിവാക്കുന്നവ ഇവിടെ കാണാം, വീണ്ടും ശ്രമിക്കാം.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തവണ ഒഴിവാക്കി',
      one: '$count തവണ ഒഴിവാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'പരിഹാരം കണ്ടു';

  @override
  String get tryAgain => 'ശ്രമിക്കുക';

  @override
  String achievementsTitle(int count, int total) {
    return 'നേട്ടങ്ങൾ · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'തുറന്നു';

  @override
  String get achievementLocked => 'പൂട്ടിയത്';

  @override
  String get achFirstSolve => 'ആദ്യ പ്ലേറ്റ്';

  @override
  String get achFirstSolveDesc => 'നിങ്ങളുടെ ആദ്യ നമ്പർ പരിഹരിക്കൂ.';

  @override
  String get achTenInTime => 'ഘടികാരത്തേക്കാൾ വേഗം';

  @override
  String get achTenInTimeDesc => 'സമയത്തിനുള്ളിൽ 10 നമ്പറുകൾ പരിഹരിക്കൂ.';

  @override
  String get achBlind => 'കണ്ണുകെട്ടി';

  @override
  String get achBlindDesc => 'തത്സമയ മൂല്യങ്ങളില്ലാതെ ഒരു നമ്പർ പരിഹരിക്കൂ.';

  @override
  String get achThreeStars => 'കടുത്ത എതിരാളി';

  @override
  String get achThreeStarsDesc => 'ഒരു ★3 നമ്പർ പരിഹരിക്കൂ.';

  @override
  String get achAllLevels => 'എല്ലാ പടികളും';

  @override
  String get achAllLevelsDesc => 'ഓരോ നിലയിലും ഓരോ നമ്പർ പരിഹരിക്കൂ.';

  @override
  String get achStreak5 => 'വിജയപരമ്പര';

  @override
  String get achStreak5Desc =>
      'സമയത്തിനുള്ളിൽ, സൂചനയില്ലാതെ തുടർച്ചയായി 5 ശരി.';

  @override
  String get achDaily7 => 'ഒരാഴ്ച മുഴുവൻ';

  @override
  String get achDaily7Desc =>
      'തുടർച്ചയായ 7 ദിവസം ദിവസവും ഒരു പ്ലേറ്റ് പരിഹരിക്കൂ.';

  @override
  String get achHundred => 'സെഞ്ചുറി';

  @override
  String get achHundredDesc => '100 നമ്പറുകൾ പരിഹരിക്കൂ.';

  @override
  String get settingsEyebrow => 'മുൻഗണനകൾ';

  @override
  String get settingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get theme => 'തീം';

  @override
  String get themeSystem => 'സിസ്റ്റം';

  @override
  String get themeLight => 'ഇളം';

  @override
  String get themeDark => 'ഇരുണ്ട';

  @override
  String get themeHint =>
      'നിങ്ങൾ മറ്റൊന്ന് തിരഞ്ഞെടുക്കും വരെ ഉപകരണത്തിന്റെ തീം പിന്തുടരും.';

  @override
  String get settingsGame => 'കളി';

  @override
  String get settingsLiveValues => 'തത്സമയ മൂല്യങ്ങൾ';

  @override
  String get settingsLiveValuesHint =>
      'സമവാക്യം നിർമിക്കുമ്പോൾ = ന്റെ ഇരുവശത്തെയും മൂല്യം കാണിക്കും.';

  @override
  String get settingsHaptics => 'വൈബ്രേഷൻ';

  @override
  String get settingsReduceMotion => 'ചലനം കുറയ്ക്കുക';

  @override
  String get settingsReduceMotionHint =>
      'ചിഹ്നങ്ങൾ, ആഘോഷം, സൂചനകൾ എന്നിവയുടെ ആനിമേഷനുകൾ ഓഫാക്കും.';

  @override
  String get settingsHints => 'ആദ്യ കളിയിലെ ട്യൂട്ടോറിയൽ';

  @override
  String get settingsHintsHint =>
      'ഓണാക്കിയാൽ അടുത്ത കളിയിൽ മാർഗനിർദേശം (1 × 2 × 3 = 6) വീണ്ടും കാണിക്കും.';

  @override
  String get seedColor => 'പ്രധാന നിറം';

  @override
  String get pickColor => 'നിറം തിരഞ്ഞെടുക്കുക';

  @override
  String get fontFamily => 'ഫോണ്ട്';

  @override
  String get fontSize => 'അക്ഷര വലുപ്പം';

  @override
  String get fontSample => 'നാല് അക്കങ്ങളും ക്രമത്തിൽ ഉപയോഗിക്കൂ.';

  @override
  String get sound => 'ശബ്ദം';

  @override
  String get soundEffects => 'ശബ്ദ ഇഫക്റ്റുകൾ';

  @override
  String get music => 'സംഗീതം';

  @override
  String get languageSection => 'ഭാഷ';

  @override
  String get signOut => 'ലോഗ് ഔട്ട്';

  @override
  String get accountTooltip => 'നിങ്ങളുടെ അക്കൗണ്ട്';

  @override
  String get accountProfile => 'പ്രൊഫൈൽ കാണുക';

  @override
  String get settingsReset => 'ഡിഫോൾട്ടിലേക്ക് മടങ്ങുക';

  @override
  String get settingsResetTitle => 'ഡിഫോൾട്ട് ക്രമീകരണങ്ങളിലേക്ക് മടങ്ങണോ?';

  @override
  String get settingsResetBody =>
      'തീം, നിറം, അക്ഷര വലുപ്പം, കളിയുടെ ഓപ്ഷനുകൾ, ശബ്ദം, ഭാഷ എന്നിവ ഡിഫോൾട്ടിലേക്ക് മടങ്ങും. നിങ്ങളുടെ പുരോഗതിയും പോയിന്റും റെക്കോർഡുകളും അതേപടി ഇരിക്കും.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'ഇമെയിൽ';

  @override
  String get player => 'കളിക്കാരൻ';

  @override
  String get settingsGroupPlayer => 'കളിക്കാരൻ';

  @override
  String get settingsGroupAppearance => 'രൂപം';

  @override
  String get settingsGroupGame => 'കളി';

  @override
  String get statDayStreak => 'തുടർച്ചയായ ദിവസങ്ങൾ';

  @override
  String get avatarCreate => 'എന്റെ അവതാർ ഉണ്ടാക്കുക';

  @override
  String get avatarYours => 'നിങ്ങളുടെ അവതാർ';

  @override
  String get openProfile => 'നിങ്ങളുടെ പ്രൊഫൈൽ തുറക്കുക';

  @override
  String get avatarTitle => 'നിങ്ങളുടെ റോബോട്ട്';

  @override
  String get avatarPreview => 'റോബോട്ട് പ്രിവ്യൂ';

  @override
  String get avatarShuffle => 'കലർത്തുക';

  @override
  String get avatarSave => 'അവതാർ സേവ് ചെയ്യുക';

  @override
  String get avatarSaved => 'സേവ് ചെയ്തു';

  @override
  String get avatarSaveError =>
      'ഇപ്പോൾ നിങ്ങളുടെ അവതാർ സേവ് ചെയ്യാനായില്ല. അൽപം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get avatarGroupHead => 'തല';

  @override
  String get avatarGroupTop => 'മുകൾഭാഗം';

  @override
  String get avatarGroupEyes => 'കണ്ണുകൾ';

  @override
  String get avatarGroupMouth => 'വായ';

  @override
  String get avatarGroupSide => 'വശങ്ങൾ';

  @override
  String get avatarGroupAcc => 'ആഭരണം';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'ഉരുണ്ട മൂല',
      'square': 'ചതുരം',
      'capsule': 'ക്യാപ്സ്യൂൾ',
      'round': 'വൃത്തം',
      'octagon': 'അഷ്ടഭുജം',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ഒന്നുമില്ല',
      'antenna': 'ആന്റിന',
      'twoAntennas': 'രണ്ട് ആന്റിന',
      'spring': 'സ്പ്രിങ്',
      'heart': 'ഹൃദയം',
      'propeller': 'പ്രൊപ്പല്ലർ',
      'dome': 'താഴികക്കുടം',
      'crown': 'കിരീടം',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'ഉരുണ്ട കണ്ണ്',
      'lashes': 'കൺപീലി',
      'hearts': 'ഹൃദയങ്ങൾ',
      'wink': 'കണ്ണിറുക്കൽ',
      'sleepy': 'ഉറക്കക്കണ്ണ്',
      'glasses': 'കണ്ണട',
      'visor': 'വൈസർ',
      'cyclops': 'ഒറ്റക്കണ്ണ്',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'പുഞ്ചിരി',
      'teeth': 'ചെറുപല്ലുകൾ',
      'open': 'തുറന്ന വായ',
      'wave': 'തിരമാല',
      'grille': 'ഗ്രിൽ',
      'line': 'നേർവര',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ഒന്നുമില്ല',
      'bolts': 'ബോൾട്ടുകൾ',
      'headphones': 'ഹെഡ്ഫോൺ',
      'gears': 'ഗിയറുകൾ',
      'rods': 'ദണ്ഡുകൾ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ഒന്നുമില്ല',
      'cheeks': 'കവിളുകൾ',
      'bowTie': 'ബോ ടൈ',
      'tie': 'ടൈ',
      'medal': 'മെഡൽ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'എങ്ങനെ കളിക്കാം';

  @override
  String get helpTabPlay => 'കളിക്കുക';

  @override
  String get helpTabOperators => 'ഓപ്പറേറ്ററുകൾ';

  @override
  String get helpTabScoring => 'പോയിന്റ്';

  @override
  String get helpExample => 'ഉദാഹരണം';

  @override
  String get helpExampleCaption =>
      '1236 എന്ന പ്ലേറ്റിൽ നിന്ന് 1 × 2 × 3 = 6 കിട്ടും.';

  @override
  String get helpKeys => 'കീബോർഡ്';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter പരിശോധിക്കുക · Esc ഒഴിവാക്കുക · ← → കഴ്സർ നീക്കുക · Ctrl+Z പഴയപടി · ⌫ മായ്ക്കുക · H സൂചന\n+ − * / ^ = ചിഹ്നങ്ങൾ · ( ) ബ്രാക്കറ്റ് · | കേവലമൂല്യം · [ ] ഫ്ലോർ · $lb $rb സീലിങ് · ! ഫാക്ടോറിയൽ · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ രണ്ട് അക്കങ്ങൾക്കിടയിൽ വരും. √, ∛, −x ഒരു അക്കത്തിനോ തുറക്കുന്ന ബ്രാക്കറ്റിനോ മുമ്പും, ! പിന്നിലും വരും.';

  @override
  String get opAdd => 'സങ്കലനം';

  @override
  String get opSub => 'വ്യവകലനം';

  @override
  String get opMul => 'ഗുണനം';

  @override
  String get opDiv => 'ഹരണം';

  @override
  String get opPow => 'ഘാതം';

  @override
  String get opNeg => 'ചിഹ്നം മാറ്റൽ';

  @override
  String get opSqrt => 'വർഗമൂലം';

  @override
  String get opCbrt => 'ഘനമൂലം';

  @override
  String get opFact => 'ഫാക്ടോറിയൽ';

  @override
  String get opAbs => 'കേവലമൂല്യം';

  @override
  String get opFloor => 'ഫ്ലോർ';

  @override
  String get opCeil => 'സീലിങ്';

  @override
  String get lessonsTitle => 'ഓപ്പറേറ്ററുകൾ പഠിക്കാം';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total-ൽ $done പാഠങ്ങൾ';
  }

  @override
  String get lessonsIntro =>
      'ഓരോ പാഠത്തിലും ഒരു ഓപ്പറേറ്റർ ഉപയോഗിച്ച് ഒരു പ്ലേറ്റ് ഘട്ടം ഘട്ടമായി പരിഹരിക്കും. പിന്നെ സമയമില്ലാതെ നിങ്ങളുടെ ഊഴം.';

  @override
  String get lessonDone => 'പാഠം പൂർത്തിയായി';

  @override
  String get lessonPrev => 'മുൻ ഘട്ടം';

  @override
  String get lessonNext => 'അടുത്ത ഘട്ടം';

  @override
  String get lessonPlay => 'പ്ലേ';

  @override
  String get lessonNowYou => 'ഇനി നിങ്ങളുടെ ഊഴം';

  @override
  String lessonStepStart(String number) {
    return 'പ്ലേറ്റ് $number: നാല് അക്കങ്ങൾ, അതേ ക്രമത്തിൽ.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a-നും $b-നും ഇടയിൽ $op ($name) വയ്ക്കുന്നു.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) ചേർക്കുന്നു.';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'ഒടുവിൽ $a-നും $b-നും ഇടയിൽ =: ഇരുവശവും തുല്യം.';
  }

  @override
  String get help1 =>
      'പ്ലേറ്റിലെ നാല് അക്കങ്ങളും അവ കാണുന്ന ക്രമത്തിൽ തന്നെ ഉപയോഗിക്കൂ.';

  @override
  String get help2 =>
      '= രണ്ട് അക്കങ്ങൾക്കിടയിൽ ഒരിക്കൽ മാത്രം വരും; സമവാക്യത്തെ രണ്ട് വശങ്ങളായി വിഭജിക്കും.';

  @override
  String get help3 =>
      'ഒരു ചിഹ്നം രണ്ട് അക്കങ്ങൾക്കിടയിലെ വിടവിലേക്ക് വലിച്ചിടൂ, അല്ലെങ്കിൽ വിടവിൽ ടാപ്പ് ചെയ്ത് പിന്നെ ചിഹ്നത്തിൽ ടാപ്പ് ചെയ്യൂ. ബ്രാക്കറ്റുകളും മറ്റ് ജോഡി ചിഹ്നങ്ങളും രണ്ട് കഷണങ്ങളായാണ്: ഒന്ന് തുറക്കാൻ, ഒന്ന് അടയ്ക്കാൻ. ചിഹ്നം നീക്കാൻ വലിച്ചിടൂ; മാറ്റാൻ അത് സമവാക്യത്തിന് പുറത്തേക്ക് വലിച്ചിടൂ, അല്ലെങ്കിൽ അതിൽ ടാപ്പ് ചെയ്ത് ✕ അമർത്തൂ.';

  @override
  String get help4 =>
      'സമവാക്യം തൊട്ടുതാഴെ LaTeX-ൽ കാണാം; “പകർത്തുക” വഴി കോഡ് എടുക്കാം. “പരിശോധിക്കുക” ഇരുവശവും തുല്യമാണോ എന്ന് നോക്കും. “ഒഴിവാക്കുക” പരിഹാരം കാണണോ എന്ന് ചോദിക്കും; കാണുന്നില്ലെങ്കിൽ നമ്പർ മറ്റൊരു ദിവസം വീണ്ടും വരും.';

  @override
  String get helpFraction =>
      'ശിഷ്ടം വരുന്ന ഹരണം (ഉദാ. 5 ÷ 2) എളുപ്പം നിലയിൽ മാത്രം.';

  @override
  String get helpScoringTitle => 'പോയിന്റ് കണക്ക്';

  @override
  String get helpScoringTime => 'സമയം';

  @override
  String get helpScoringBaseCol => 'അടിസ്ഥാനം';

  @override
  String get helpScoringBase =>
      'പരിഹരിക്കുന്ന ഓരോ നമ്പറിനും ആ നിലയുടെ അടിസ്ഥാന പോയിന്റ് കിട്ടും.';

  @override
  String get helpScoringBonus =>
      'സമയ ബോണസ്: പരിശോധിക്കുമ്പോൾ ഘടികാരത്തിൽ ബാക്കിയുള്ള ഓരോ 5 സെക്കൻഡിനും +1 പോയിന്റ്.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'ഉദാഹരണം: ഇടത്തരം (അടിസ്ഥാനം $base), $seconds സെക്കൻഡ് ബാക്കിയുള്ളപ്പോൾ പരിശോധിച്ചാൽ $total പോയിന്റ്.';
  }

  @override
  String get helpScoringLate =>
      'സമയം കഴിഞ്ഞാലും പൂർത്തിയാക്കാം: നമ്പർ പരിഹരിച്ചതായി കണക്കാക്കും, പക്ഷേ 0 പോയിന്റ്.';

  @override
  String get helpScoringReplay =>
      'ഒരേ നിലയിൽ മുമ്പ് പരിഹരിച്ച നമ്പർ വീണ്ടും പരിഹരിച്ചാൽ പോയിന്റില്ല.';

  @override
  String get helpScoringHints =>
      'സൂചനകൾ: ഒന്നാമത്തേത് = ന്റെ സ്ഥാനം കാണിക്കും (2/3 പോയിന്റ് ബാക്കി), രണ്ടാമത്തേത് ഒരു ചിഹ്നവും അതിന്റെ സ്ഥാനവും (1/3), മൂന്നാമത്തേത് പരിഹാരം തന്നെ (0 പോയിന്റ്; നമ്പർ നറുക്കിലേക്ക് മടങ്ങും).';

  @override
  String get helpScoringBlind =>
      'കാണാതെ: തത്സമയ മൂല്യങ്ങൾ ഓഫാക്കിയ നിലയിൽ നമ്പർ മുഴുവൻ പരിഹരിച്ചാൽ പോയിന്റ് ×1.25.';

  @override
  String get helpScoringCombo =>
      'കോംബോ: സമയത്തിനുള്ളിൽ, സൂചനയില്ലാതെ തുടർച്ചയായി വരുന്ന ഓരോ ശരിക്കും +10% (പരമാവധി +50%). ഒഴിവാക്കിയാൽ കോംബോ പൂജ്യമാകും.';

  @override
  String get helpDayStreak =>
      'തുടർച്ചയായ ദിവസങ്ങൾ: ഏത് മോഡിലും ദിവസവും ഒരു പ്ലേറ്റെങ്കിലും പരിഹരിച്ചാൽ പരമ്പര വളരും. പരിഹാരം കാണുന്നത് കണക്കാക്കില്ല.';

  @override
  String get helpScoringPractice => 'പരിശീലനത്തിനും പാഠങ്ങൾക്കും പോയിന്റില്ല.';

  @override
  String helpScoringPause(int seconds) {
    return 'ഓരോ നമ്പറിലും $seconds സെക്കൻഡിന്റെ ഒരു ഇടവേള എടുക്കാം; അപ്പോൾ ഘടികാരം നിൽക്കും, സമവാക്യം മറയും.';
  }

  @override
  String get helpGotIt => 'മനസ്സിലായി';

  @override
  String get homePage => 'പ്രധാന പേജ്';

  @override
  String get adventureCurrent => 'ഇപ്പോൾ';

  @override
  String adventureCollapse(String level) {
    return '$level ചുരുക്കുക';
  }

  @override
  String adventureExpand(String level) {
    return '$level വികസിപ്പിക്കുക';
  }

  @override
  String adventureStage(int number) {
    return 'ഘട്ടം $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'മുൻ നിലയിൽ $count ഘട്ടങ്ങൾ പൂർത്തിയാക്കുമ്പോൾ തുറക്കും.';
  }

  @override
  String get adventureLockedStage =>
      'മുമ്പത്തെ ഘട്ടങ്ങൾ പൂർത്തിയാക്കുമ്പോൾ ഈ ഘട്ടം തുറക്കും.';

  @override
  String get adventureStarsRule =>
      'പരിഹരിച്ചാൽ ★, സമയത്തിനുള്ളിൽ സൂചനയില്ലാതെ ★★, പകുതി സമയം ബാക്കി വച്ചാൽ ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'യാത്രയിലെ ആദ്യ $count ഘട്ടങ്ങൾക്ക് സമയസമ്മർദമില്ല: സമയം അളക്കും, പക്ഷേ തീരില്ല.';
  }

  @override
  String adventureContinue(int number) {
    return 'ഘട്ടം $number തുടരുക';
  }

  @override
  String get adventureAllDone => 'നിങ്ങൾ വഴി മുഴുവൻ പിന്നിട്ടു!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നക്ഷത്രങ്ങൾ',
      one: '$count നക്ഷത്രം',
      zero: 'നക്ഷത്രമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'അടുത്ത ഘട്ടം';

  @override
  String get adventureTrail => 'വഴി';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'ഘട്ടം $number, പ്ലേറ്റ് $plate, $state';
  }

  @override
  String get adventureStateDone => 'പൂർത്തിയായി';

  @override
  String get adventureStateOpen => 'തുറന്നത്';

  @override
  String get adventureStateLocked => 'പൂട്ടിയത്';

  @override
  String get adventureOps => 'ഓപ്പറേറ്ററുകൾ';

  @override
  String get challengeClockTitle => 'സമയത്തോട് മത്സരം';

  @override
  String get challengeClockTag => '3 മിനിറ്റ്';

  @override
  String get challengeClockDesc =>
      '3 മിനിറ്റിൽ കഴിയുന്നത്ര പ്ലേറ്റുകൾ പരിഹരിക്കൂ. ഒഴിവാക്കിയാൽ 10 സെക്കൻഡ് പോകും. ഓരോ പുതിയ പടിക്കും +10 സെ.';

  @override
  String get challengeRestrictedTitle => 'നിയന്ത്രണത്തോടെ';

  @override
  String get challengeRestrictedTag => 'അധിക നിയമം';

  @override
  String get challengeRestrictedDesc =>
      'ഓരോ പ്ലേറ്റിനും ഒരു നിയമം: + പാടില്ല, = നിശ്ചിത സ്ഥാനത്ത്, നിർബന്ധിത ഓപ്പറേറ്റർ… നിങ്ങൾക്ക് 3 ജീവനുകൾ.';

  @override
  String get challengeLadder =>
      'രണ്ട് വെല്ലുവിളികളും എളുപ്പത്തിൽ തുടങ്ങി, ഓരോ 3 ശരിക്കും ഒരു പടി കയറി കഠിനം വരെ പോകും. സൂചനയില്ല, ഇടവേളയുമില്ല.';

  @override
  String get challengeRecord => 'റെക്കോർഡ്';

  @override
  String get challengePlays => 'കളികൾ';

  @override
  String get challengePlay => 'കളിക്കുക';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്ലേറ്റുകൾ',
      one: '$count പ്ലേറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'പടി $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ജീവനുകൾ',
      one: '$count ജീവൻ',
      zero: 'ജീവനില്ല',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'ഒഴിവാക്കുക −$seconds സെ';
  }

  @override
  String get runSkipLife => 'ഒഴിവാക്കുക −♥';

  @override
  String get ruleTitle => 'പ്ലേറ്റിന്റെ നിയമം';

  @override
  String ruleForbid(String op) {
    return 'ഈ പ്ലേറ്റിൽ $op ഉപയോഗിക്കാൻ പാടില്ല.';
  }

  @override
  String ruleRequire(String op) {
    return 'ഈ പ്ലേറ്റിൽ സമവാക്യത്തിൽ $op നിർബന്ധമായും വേണം.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'ഈ പ്ലേറ്റിൽ = $a-നും $b-നും ഇടയിലായിരിക്കണം.';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op ഇല്ലാതെ';
  }

  @override
  String get ruleBroken => 'ശരി, പക്ഷേ നിയമം ലംഘിച്ചു';

  @override
  String get runRight => 'ശരി!';

  @override
  String get runRightDetail => 'അടുത്ത പ്ലേറ്റ് ഇതാ വരുന്നു.';

  @override
  String runStepUp(int step, int seconds) {
    return 'നിങ്ങൾ പടി $step-ലേക്ക് കയറി, $seconds സെക്കൻഡ് കിട്ടി.';
  }

  @override
  String get runPlateLost => 'പ്ലേറ്റ് നഷ്ടമായി';

  @override
  String get runPlateLostDetail =>
      'ഒരു ജീവൻ പോയി. നിയമം പാലിക്കുന്ന ഒരു പരിഹാരം ഇതാ.';

  @override
  String get runOverClock => 'സമയം കഴിഞ്ഞു';

  @override
  String get runOverLives => 'ജീവനുകൾ തീർന്നു';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്ലേറ്റുകൾ പരിഹരിച്ചു',
      one: '$count പ്ലേറ്റ് പരിഹരിച്ചു',
      zero: 'ഒരു പ്ലേറ്റും പരിഹരിച്ചില്ല',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'പുതിയ റെക്കോർഡ്!';

  @override
  String runBest(int count) {
    return 'റെക്കോർഡ്: $count';
  }

  @override
  String get runPlayAgain => 'വീണ്ടും കളിക്കുക';

  @override
  String get runNextPlate => 'അടുത്ത പ്ലേറ്റ്';

  @override
  String get runLastSolution => 'അവസാന പ്ലേറ്റിന് ഒരു പരിഹാരം:';

  @override
  String get coverHaveAccount => 'അക്കൗണ്ട് ഉണ്ടോ?';

  @override
  String get coverSignIn => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get loginGuest => 'അതിഥിയായി തുടരുക';

  @override
  String get guestError => 'അതിഥിയായി തുടങ്ങാനായില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get guest => 'അതിഥി';

  @override
  String get guestSubtitle => 'പുരോഗതി ഈ ഉപകരണത്തിൽ മാത്രം സേവ് ചെയ്യുന്നു';

  @override
  String get guestCreateAccount => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get guestSignOutTitle => 'അതിഥി മോഡിൽ നിന്ന് പുറത്തുകടക്കണോ?';

  @override
  String get guestSignOutBody =>
      'അതിഥിയായുള്ള നിങ്ങളുടെ പുരോഗതി നഷ്ടമാകും. സൂക്ഷിക്കണമെങ്കിൽ ആദ്യം അക്കൗണ്ട് ഉണ്ടാക്കൂ.';

  @override
  String get guestSignOutConfirm => 'പുറത്തുകടന്ന് പുരോഗതി ഉപേക്ഷിക്കുക';

  @override
  String get remindTitle => 'നിങ്ങളുടെ പുരോഗതി സേവ് ചെയ്യൂ';

  @override
  String get remindFirstGame =>
      'ഇഷ്ടപ്പെടുന്നുണ്ടോ? അക്കൗണ്ട് ഉണ്ടാക്കിയാൽ പരിഹരിച്ച നമ്പറുകൾ നിലനിൽക്കും, ഏത് ഉപകരണത്തിലും കളിക്കാം.';

  @override
  String get remindFirstAchievement =>
      'ആദ്യ നേട്ടം! അതിഥിയായി ഇത് ഈ ഉപകരണത്തിൽ മാത്രമാണ്. നഷ്ടപ്പെടാതിരിക്കാൻ അക്കൗണ്ട് ഉണ്ടാക്കൂ.';

  @override
  String remindSolved(int n) {
    return 'നിങ്ങൾ $n പ്ലേറ്റുകൾ പരിഹരിച്ചു! ഈ പുരോഗതി നഷ്ടപ്പെടാതിരിക്കാൻ അക്കൗണ്ട് ഉണ്ടാക്കൂ.';
  }

  @override
  String get remindLater => 'പിന്നീട്';

  @override
  String get linkTitle => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get linkBody => 'അതിഥിയായി ചെയ്തതെല്ലാം പുതിയ അക്കൗണ്ടിലേക്ക് മാറും.';

  @override
  String get linkGoogle => 'Google ഉപയോഗിച്ച് തുടരുക';

  @override
  String get linkEmail => 'ഇമെയിൽ';

  @override
  String get linkPassword => 'പാസ്‌വേഡ്';

  @override
  String get linkSubmit => 'ഇമെയിൽ ഉപയോഗിച്ച് അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get linkDone => 'അക്കൗണ്ട് ഉണ്ടാക്കി! നിങ്ങളുടെ പുരോഗതി സേവ് ആയി.';

  @override
  String get linkExistsTitle => 'ഈ അക്കൗണ്ട് ഇതിനകം ഉണ്ട്';

  @override
  String get linkExistsBody =>
      'ഈ അക്കൗണ്ടിൽ ലോഗിൻ ചെയ്താൽ ഈ ഉപകരണത്തിലെ അതിഥി പുരോഗതി മായും.';

  @override
  String get linkExistsConfirm => 'എന്നാലും ലോഗിൻ ചെയ്യുക';

  @override
  String get linkWeakPassword => 'പാസ്‌വേഡിൽ കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ വേണം.';

  @override
  String get linkInvalidEmail => 'ഇമെയിൽ ശരിയല്ല.';

  @override
  String get linkWrongPassword => 'ഈ അക്കൗണ്ടിന്റെ പാസ്‌വേഡ് തെറ്റാണ്.';

  @override
  String get linkError => 'അക്കൗണ്ട് ഉണ്ടാക്കാനായില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String get accountEditName => 'പേര് മാറ്റുക';

  @override
  String get accountNameLabel => 'പേര്';

  @override
  String get accountNameEmpty => 'ഒരു പേര് ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get accountNameSaved => 'പേര് മാറ്റി.';

  @override
  String get accountChangePassword => 'പാസ്‌വേഡ് മാറ്റുക';

  @override
  String get accountCurrentPassword => 'നിലവിലെ പാസ്‌വേഡ്';

  @override
  String get accountNewPassword => 'പുതിയ പാസ്‌വേഡ്';

  @override
  String get accountPasswordSaved => 'പാസ്‌വേഡ് മാറ്റി.';

  @override
  String get accountWrongPassword => 'നിലവിലെ പാസ്‌വേഡ് ശരിയല്ല.';

  @override
  String get accountTooManyAttempts =>
      'തുടർച്ചയായി വളരെയധികം ശ്രമങ്ങൾ. അൽപം കാത്തിരുന്ന് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get accountPasswordError =>
      'പാസ്‌വേഡ് മാറ്റാനായില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get accountForgotPassword => 'പാസ്‌വേഡ് മറന്നുപോയി';

  @override
  String accountResetSent(String email) {
    return 'പുതിയ പാസ്‌വേഡ് സജ്ജീകരിക്കാൻ $email-ലേക്ക് ഒരു ലിങ്ക് അയച്ചിട്ടുണ്ട്.';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a-നും $b-നും ഇടയിലെ വിടവ്';
  }

  @override
  String slotStart(int a) {
    return '$a-ന് മുമ്പുള്ള വിടവ്';
  }

  @override
  String slotEnd(int a) {
    return '$a-ന് ശേഷമുള്ള വിടവ്';
  }

  @override
  String get verifyMissingSign => 'ഒരു ചിഹ്നം കുറവാണ്';

  @override
  String verifyUnclosed(String sign) {
    return '$sign അടയ്ക്കൂ';
  }

  @override
  String verifyStray(String sign) {
    return '$sign അധികമാണ്';
  }

  @override
  String get verifyMissingEquals => '= ഇല്ല';

  @override
  String get paletteOps => 'ക്രിയകൾ';

  @override
  String get paletteFunctions => 'ഫംഗ്ഷനുകൾ';

  @override
  String get paletteBrackets => 'തുറക്കലും അടയ്ക്കലും';

  @override
  String get tipOpenParen => 'തുറക്കുന്ന ബ്രാക്കറ്റ്';

  @override
  String get tipCloseParen => 'അടയ്ക്കുന്ന ബ്രാക്കറ്റ്';

  @override
  String tipOpen(String name) {
    return 'തുറക്കുക · $name';
  }

  @override
  String tipClose(String name) {
    return 'അടയ്ക്കുക · $name';
  }

  @override
  String get paletteCarryHint => 'സമവാക്യത്തിലെ ഒരു വിടവിൽ ടാപ്പ് ചെയ്യൂ';

  @override
  String get paletteSlotHint => 'ഒരു ചിഹ്നം തിരഞ്ഞെടുക്കൂ';

  @override
  String get paletteSignHint => 'മാറ്റാൻ മറ്റൊരു ചിഹ്നം തിരഞ്ഞെടുക്കൂ';

  @override
  String get treeTitle => 'മരം';

  @override
  String get showTree => 'മരം കാണുക';

  @override
  String get dropNowhere => 'ആ ചിഹ്നം അവിടെ ചേരില്ല.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'ഇനി $a-നും $b-നും ഇടയിലെ വിടവിൽ ടാപ്പ് ചെയ്യൂ.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first, $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a-നും $b-നും ഇടയിൽ $op വരും, ആ ഭാഗം ബ്രാക്കറ്റിനുള്ളിലാണ്.';
  }

  @override
  String get settingsAbout => 'വിവരം';

  @override
  String get helpPrecedence =>
      'കണക്ക് സാധാരണ ക്രമത്തിലാണ്: ആദ്യം xʸ, പിന്നെ × ഉം ÷ ഉം, ഒടുവിൽ + ഉം − ഉം. ഒരു ഭാഗം ആദ്യം കണക്കാക്കണമെങ്കിൽ അത് ബ്രാക്കറ്റിനുള്ളിലാക്കൂ.';
}
