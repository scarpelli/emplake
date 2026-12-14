// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'শব্দ চালু';

  @override
  String get soundOff => 'শব্দ বন্ধ';

  @override
  String get navHome => 'হোম';

  @override
  String get navHistory => 'সমাধান করা';

  @override
  String get navGame => 'খেলা';

  @override
  String get navHelp => 'সাহায্য';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get notFound => 'পেজটি পাওয়া যায়নি।';

  @override
  String get back => 'ফিরে যান';

  @override
  String get cancel => 'বাতিল';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get coverTagline =>
      'নম্বর প্লেটের চারটি অঙ্ক একই ক্রমে ব্যবহার করে একটি সত্য সমীকরণ বানান।';

  @override
  String get coverTap => 'শুরু করতে ট্যাপ করুন';

  @override
  String get loginSubtitle =>
      'লগ ইন করলে আপনার সমাধান করা নম্বরগুলো সেভ থাকবে।';

  @override
  String get loginTeam => 'দল';

  @override
  String loginMember(int n) {
    return 'সদস্য $n';
  }

  @override
  String get loginCredit => 'খেলার ধারণা: অধ্যাপক Walter A. Carnielli';

  @override
  String get loginOr => 'অথবা';

  @override
  String get loginGoogle => 'Google দিয়ে লগ ইন করুন';

  @override
  String get loginGoogleError =>
      'Google দিয়ে লগ ইন করা গেল না। আবার চেষ্টা করুন।';

  @override
  String greeting(String name, int points) {
    return 'হ্যালো, $name · $points পয়েন্ট';
  }

  @override
  String stepOf(int step, int total) {
    return 'ধাপ $step/$total';
  }

  @override
  String get modeQuestion => 'কীভাবে খেলবেন?';

  @override
  String get modeEducational => 'শিখুন';

  @override
  String get modeEducationalDesc =>
      'প্রতিটি অপারেটর চেনার জন্য ধাপে ধাপে সমাধান করা উদাহরণ।';

  @override
  String get modeRandom => 'এলোমেলো';

  @override
  String get modeRandomDesc =>
      'যে নম্বরগুলো এখনো সমাধান করেননি, সেখান থেকে বেছে নেওয়া হয়।';

  @override
  String get modeSpecific => 'নির্দিষ্ট নম্বর';

  @override
  String get modeSpecificDesc =>
      'যে চার অঙ্কের নম্বরটি সমাধান করতে চান, নিজেই লিখুন।';

  @override
  String get modeChallenges => 'চ্যালেঞ্জ';

  @override
  String get modeChallengesDesc =>
      'ঘড়ির সাথে পাল্লা দিয়ে বা প্রতি প্লেটে বাড়তি নিয়ম নিয়ে খেলুন, নিজের রেকর্ড ভাঙুন।';

  @override
  String get modeAdventure => 'অভিযান';

  @override
  String get modeAdventureDesc =>
      'খেলার সব প্লেট সহজ থেকে কঠিন পর্যন্ত এক পথে সাজানো। প্রতিটি ধাপে সর্বোচ্চ ৩টি তারা।';

  @override
  String get modeDaily => 'আজকের প্লেট';

  @override
  String get modeDailyDesc =>
      'প্রতিদিন একটি নতুন নম্বর, সবার জন্য একই, আর যত খুশি সময়।';

  @override
  String get dailyAlreadyPlayed =>
      'আজকের প্লেট আপনি খেলে ফেলেছেন। কাল নতুন প্লেটের জন্য আবার আসুন!';

  @override
  String get dailyCopy => 'ফলাফল কপি করুন';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আজ $countString জন খেলেছে',
      one: 'আজ $countString জন খেলেছে',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'আজ এখনো কেউ খেলেনি';

  @override
  String dailyDoneIn(String time) {
    return '$time-এ শেষ';
  }

  @override
  String dailyBetterThan(int percent) {
    return '$percent% খেলোয়াড়ের চেয়ে ভালো';
  }

  @override
  String get dailyFirstToday => 'আজ আপনিই প্রথম খেললেন';

  @override
  String get dailyMissedTitle => 'এবার হলো না';

  @override
  String get dailyComeBack => 'কাল নতুন প্লেট আসবে';

  @override
  String get dailyShare => 'শেয়ার';

  @override
  String get dailyTimer => 'এই প্লেটে সময়ের সীমা নেই';

  @override
  String get dailyShareMissed => 'সমাধান হয়নি';

  @override
  String get dailyYourSolution => 'আপনার সমাধান';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $count দিন',
      one: 'টানা $count দিন',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'না দেখে';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ইঙ্গিত',
      one: '$countটি ইঙ্গিত',
      zero: 'কোনো ইঙ্গিত নেই',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'শীঘ্রই আসছে';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String modeLabel(String mode) {
    return 'মোড: $mode';
  }

  @override
  String get chooseLevel => 'স্তর বেছে নিন';

  @override
  String get levelEasy => 'সহজ';

  @override
  String get levelIntermediate => 'মাঝারি';

  @override
  String get levelAdvanced => 'উচ্চতর';

  @override
  String get levelHard => 'কঠিন';

  @override
  String get levelEasyShort => 'সহজ';

  @override
  String get levelIntermediateShort => 'মাঝারি';

  @override
  String get levelAdvancedShort => 'উচ্চতর';

  @override
  String get levelHardShort => 'কঠিন';

  @override
  String get levelEasyNote =>
      'একমাত্র স্তর যেখানে ভাগশেষ থাকা ভাগ (5 ÷ 2) চলে।';

  @override
  String get levelIntermediateNote => 'ভাগফল পূর্ণসংখ্যা হতে হবে।';

  @override
  String get levelAdvancedNote => 'ঘনমূল ও ঘাত নেই।';

  @override
  String get levelHardNote => 'শুধু চারটি মৌলিক প্রক্রিয়া আর পরমমান।';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অপারেটর',
      one: '$countটি অপারেটর',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return 'প্রতি নম্বরে $seconds সেকেন্ড';
  }

  @override
  String levelBasePoints(int points) {
    return 'মূল $points পয়েন্ট';
  }

  @override
  String get fourDigitNumber => 'চার অঙ্কের নম্বর';

  @override
  String get typeFourDigits => '৪টি অঙ্ক লিখুন।';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$level স্তরে $number-এর কোনো সমাধান নেই। এগুলোতে চেষ্টা করুন: $others।';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number-এর কোনো স্তরেই সমাধান নেই। অন্য নম্বর বেছে নিন।';
  }

  @override
  String get start => 'শুরু';

  @override
  String levelProgress(int done, int total) {
    return '$totalটির মধ্যে $doneটি সমাধান';
  }

  @override
  String get practiceMode => 'অনুশীলন (ঘড়ি ছাড়া)';

  @override
  String get practiceModeHint =>
      'নিজের গতিতে খেলুন। পয়েন্ট নেই, ইতিহাসেও কিছু যায় না।';

  @override
  String get practiceShort => 'অনুশীলন';

  @override
  String get practiceTimer => 'ঘড়ি ছাড়া';

  @override
  String pointsShort(int points) {
    return '$points পয়েন্ট';
  }

  @override
  String get hintStart =>
      'একটি চিহ্ন দুই অঙ্কের মাঝের ফাঁকে টেনে আনুন, অথবা আগে ফাঁকে ট্যাপ করে তারপর চিহ্ন বেছে নিন। চিহ্ন সরাতে সেটিকে সমীকরণের বাইরে টেনে দিন।';

  @override
  String gapLabel(int n) {
    return 'ফাঁক $n';
  }

  @override
  String get removeOperator => 'চিহ্ন সরান';

  @override
  String hintTitle(int n) {
    return 'ইঙ্গিত $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= বসবে $a আর $b-এর মাঝে।';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a আর $b-এর মাঝে বসবে $op।';
  }

  @override
  String hintTooltip(int n) {
    return 'ইঙ্গিত $n (পয়েন্টের 1/3 কাটা যাবে)';
  }

  @override
  String get hintTooltipReveal => 'সমাধান দেখান (পয়েন্ট নেই)';

  @override
  String get hintRevealTitle => 'সমাধান দেখাবেন?';

  @override
  String get hintRevealBody =>
      'এই নম্বরটি পয়েন্ট ছাড়া শেষ হবে এবং আবার লটারিতে ফিরে যাবে, যাতে অন্য কোনো দিন আবার চেষ্টা করতে পারেন।';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds সেকেন্ড বাকি';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× টেনে $a আর $b-এর মাঝের ফাঁকে আনুন।';
  }

  @override
  String get tutorialLinkThree => 'এবার 2 আর 3-এর মাঝে আরেকটি ×।';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 সমান 6। = বসান 3 আর 6-এর মাঝের ফাঁকে।';

  @override
  String get tutorialVerify => '6 = 6! নিশ্চিত করতে “যাচাই” ট্যাপ করুন।';

  @override
  String get tutorialOffScript =>
      'যা খুশি চেষ্টা করুন! টিউটোরিয়ালে ফিরতে ↶ পূর্বাবস্থা দিয়ে এক ধাপ পিছিয়ে যান।';

  @override
  String get tutorialSkip => 'টিউটোরিয়াল বাদ দিন';

  @override
  String get liveValuesShow => 'লাইভ মান দেখান';

  @override
  String get liveValuesHide => 'লাইভ মান লুকান';

  @override
  String get toggleParens => 'বন্ধনী';

  @override
  String get undo => 'পূর্বাবস্থা';

  @override
  String get skip => 'বাদ দিন';

  @override
  String get skipTitle => 'এই নম্বরটি বাদ দেবেন?';

  @override
  String get skipBody =>
      'একটি সমাধান দেখতে চান? না চাইলে আমরা কিছুই বলব না: নম্বরটি লটারিতে ফিরে যাবে, অন্য দিন আবার চেষ্টা করতে পারবেন।';

  @override
  String get skipBodyAdventure =>
      'একটি সমাধান দেখতে চান? না চাইলে আমরা কিছুই বলব না: ধাপটি পথে খোলা থাকবে, পরে আবার চেষ্টা করতে পারবেন।';

  @override
  String get skipBodyDaily =>
      'একটি সমাধান দেখতে চান? বাদ দিলে আজকের চেষ্টা শেষ হবে; কাল নতুন প্লেট আসবে।';

  @override
  String get skipBodyRetry =>
      'একটি সমাধান দেখতে চান? না চাইলে আমরা কিছুই বলব না, আর যখন খুশি আবার চেষ্টা করতে পারবেন।';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get skipYes => 'হ্যাঁ, দেখান';

  @override
  String get skipNo => 'না, শুধু বাদ দিন';

  @override
  String get seeSolutionShort => 'সমাধান';

  @override
  String get verify => 'যাচাই';

  @override
  String get fixError => 'ভুলটি ঠিক করুন';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'কপি';

  @override
  String get copied => 'কপি হয়েছে!';

  @override
  String get pause => 'বিরতি';

  @override
  String get pausedTitle => 'বিরতিতে';

  @override
  String get pausedBody => 'বিরতির সময় সমীকরণ লুকানো থাকে।';

  @override
  String get resume => 'আবার শুরু';

  @override
  String get timeUp => 'সময় শেষ';

  @override
  String get loadingNumber => 'নম্বর বাছাই হচ্ছে…';

  @override
  String get allSolvedCatalog =>
      'এই স্তরের সব নম্বর আপাতত আপনি সমাধান করে ফেলেছেন! অন্য স্তর চেষ্টা করুন বা “নির্দিষ্ট নম্বর” মোডে একটি নম্বর লিখুন।';

  @override
  String get alreadySolved =>
      'এই নম্বরটি আপনি এই স্তরে আগেই সমাধান করেছেন। আবার খেলতে পারেন, তবে পয়েন্ট পাবেন না।';

  @override
  String get noGame => 'কোনো খেলা চলছে না।';

  @override
  String get newGame => 'নতুন খেলা';

  @override
  String get infoNumber => 'নম্বর';

  @override
  String get infoDigits => 'অঙ্ক';

  @override
  String get infoMode => 'মোড';

  @override
  String get infoLevel => 'স্তর';

  @override
  String get wrongTitle => 'সমীকরণটি সত্য নয়';

  @override
  String wrongBody(String left, String right) {
    return 'বাম দিক $left, ডান দিক $right। ঠিক করে আবার চেষ্টা করুন।';
  }

  @override
  String get errDivisionByZero => 'শূন্য দিয়ে ভাগ';

  @override
  String get errDivisionByZeroBody =>
      'শূন্য দিয়ে ভাগ করা যায় না। চিহ্নিত চিহ্নটি বদলান।';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'ভাগশেষ থাকা ভাগ: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level স্তরে প্রতিটি ভাগফল পূর্ণসংখ্যা হতে হবে। চিহ্নিত চিহ্ন বা বন্ধনী বদলান।';
  }

  @override
  String get errFactorialDomain => 'অবৈধ ফ্যাক্টোরিয়াল';

  @override
  String get errFactorialDomainBody =>
      'ফ্যাক্টোরিয়াল শুধু 0 বা তার বেশি পূর্ণসংখ্যার হয়।';

  @override
  String get errFactorialTooLarge => 'ফ্যাক্টোরিয়াল অনেক বড়';

  @override
  String get errFactorialTooLargeBody =>
      '20! পর্যন্ত ফ্যাক্টোরিয়াল ব্যবহার করুন।';

  @override
  String get errEvenRoot => 'ঋণাত্মক সংখ্যার বর্গমূল';

  @override
  String get errEvenRootBody => 'ঋণাত্মক সংখ্যার বর্গমূল বাস্তব সংখ্যা নয়।';

  @override
  String get errZeroNegPower => 'শূন্যের ঋণাত্মক ঘাত';

  @override
  String get errZeroNegPowerBody => '0-এর ঋণাত্মক ঘাত সংজ্ঞায়িত নয়।';

  @override
  String get errComplexPower => 'অবাস্তব ঘাত';

  @override
  String get errComplexPowerBody =>
      'ঋণাত্মক ভিত্তি আর অপূর্ণ সূচক থেকে বাস্তব সংখ্যা আসে না।';

  @override
  String get errTooLarge => 'সংখ্যা অনেক বড়';

  @override
  String get errTooLargeBody =>
      'ফলাফল সীমা ছাড়িয়ে গেছে। অন্য সমীকরণ চেষ্টা করুন।';

  @override
  String get errNotAllowed => 'এই স্তরে এই অপারেটর নেই';

  @override
  String get errNotAllowedBody => 'এই অপারেটর এই স্তরে পাওয়া যায় না।';

  @override
  String get resultTrue => 'সমীকরণ সত্য';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds সেকেন্ডে সমাধান';
  }

  @override
  String get resultLate => 'সঠিক, তবে সময়ের পরে';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · যাচাইয়ের আগেই সময় শেষ';
  }

  @override
  String get revealedTitle => 'একটি সম্ভাব্য সমাধান';

  @override
  String revealedDetail(String number) {
    return 'এবার পয়েন্ট নেই। $number লটারিতে থাকবে, আবার চেষ্টা করতে পারবেন।';
  }

  @override
  String get revealedDetailAdventure =>
      'এবার তারা নেই। ধাপটি পথে খোলা থাকবে, আবার চেষ্টা করতে পারবেন।';

  @override
  String get revealedDetailDaily => 'এবার পয়েন্ট নেই। কাল নতুন প্লেট আসবে।';

  @override
  String get revealedDetailRetry =>
      'এবার পয়েন্ট নেই। যখন খুশি আবার চেষ্টা করতে পারেন।';

  @override
  String get points => 'পয়েন্ট';

  @override
  String get total => 'মোট';

  @override
  String achievementUnlocked(String title) {
    return 'অর্জন: $title';
  }

  @override
  String get achievementBanner => 'অর্জন খুলেছে';

  @override
  String savedReplay(String number) {
    return '$number আগে থেকেই আপনার সমাধান করা তালিকায় আছে';
  }

  @override
  String get saving => 'সেভ হচ্ছে…';

  @override
  String get saveError => 'সেভ করা গেল না। সংযোগ পরীক্ষা করুন।';

  @override
  String get menu => 'মেনু';

  @override
  String get nextNumber => 'পরের নম্বর';

  @override
  String get historyEyebrow => 'আপনার ইতিহাস';

  @override
  String get historyTitle => 'সমাধান করা';

  @override
  String get historyLoading => 'আপনার ইতিহাস লোড হচ্ছে…';

  @override
  String get solvedCount => 'সমাধান করা';

  @override
  String get skippedCount => 'বাদ দেওয়া';

  @override
  String get filterAll => 'সব';

  @override
  String get historyEmpty =>
      'এখানে এখনো কোনো সমাধান করা নম্বর নেই। শুরু করবেন?';

  @override
  String get historyError => 'আপনার ইতিহাস লোড করা গেল না।';

  @override
  String get today => 'আজ';

  @override
  String get yesterday => 'গতকাল';

  @override
  String get latexCopied => 'LaTeX কপি হয়েছে';

  @override
  String get lateTag => 'দেরিতে';

  @override
  String get skippedEmpty =>
      'কোনো বাদ দেওয়া নম্বর নেই। যেগুলো বাদ দেবেন, এখানে দেখাবে যাতে আবার চেষ্টা করতে পারেন।';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বার বাদ',
      one: '$count বার বাদ',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'সমাধান দেখা হয়েছে';

  @override
  String get tryAgain => 'চেষ্টা করুন';

  @override
  String achievementsTitle(int count, int total) {
    return 'অর্জন · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'খোলা';

  @override
  String get achievementLocked => 'বন্ধ';

  @override
  String get achFirstSolve => 'প্রথম প্লেট';

  @override
  String get achFirstSolveDesc => 'আপনার প্রথম নম্বর সমাধান করুন।';

  @override
  String get achTenInTime => 'ঘড়ির চেয়ে দ্রুত';

  @override
  String get achTenInTimeDesc => 'সময়ের মধ্যে ১০টি নম্বর সমাধান করুন।';

  @override
  String get achBlind => 'চোখ বেঁধে';

  @override
  String get achBlindDesc => 'লাইভ মান না দেখে একটি নম্বর সমাধান করুন।';

  @override
  String get achThreeStars => 'কঠিন প্রতিপক্ষ';

  @override
  String get achThreeStarsDesc => 'একটি ★3 নম্বর সমাধান করুন।';

  @override
  String get achAllLevels => 'সব সিঁড়ি';

  @override
  String get achAllLevelsDesc => 'প্রতিটি স্তরে একটি করে নম্বর সমাধান করুন।';

  @override
  String get achStreak5 => 'জয়ের ধারা';

  @override
  String get achStreak5Desc => 'সময়ের মধ্যে, ইঙ্গিত ছাড়া টানা ৫টি সঠিক।';

  @override
  String get achDaily7 => 'পুরো সপ্তাহ';

  @override
  String get achDaily7Desc => 'টানা ৭ দিন প্রতিদিন একটি প্লেট সমাধান করুন।';

  @override
  String get achHundred => 'শতক';

  @override
  String get achHundredDesc => '১০০টি নম্বর সমাধান করুন।';

  @override
  String get settingsEyebrow => 'পছন্দ';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get theme => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get themeHint => 'আপনি অন্যটি না বাছা পর্যন্ত ডিভাইসের থিম মেনে চলে।';

  @override
  String get settingsGame => 'খেলা';

  @override
  String get settingsLiveValues => 'লাইভ মান';

  @override
  String get settingsLiveValuesHint =>
      'সমীকরণ বানানোর সময় = চিহ্নের দুই পাশের মান দেখায়।';

  @override
  String get settingsHaptics => 'কম্পন';

  @override
  String get settingsReduceMotion => 'কম নড়াচড়া';

  @override
  String get settingsReduceMotionHint =>
      'চিহ্ন, উদযাপন আর ইঙ্গিতের অ্যানিমেশন বন্ধ করে।';

  @override
  String get settingsHints => 'প্রথম খেলার টিউটোরিয়াল';

  @override
  String get settingsHintsHint =>
      'চালু থাকলে পরের খেলায় নির্দেশনা (1 × 2 × 3 = 6) আবার দেখানো হবে।';

  @override
  String get seedColor => 'মূল রং';

  @override
  String get pickColor => 'রং বেছে নিন';

  @override
  String get fontFamily => 'ফন্ট';

  @override
  String get fontSize => 'লেখার আকার';

  @override
  String get fontSample => 'চারটি অঙ্ক ক্রম অনুযায়ী ব্যবহার করুন।';

  @override
  String get sound => 'শব্দ';

  @override
  String get soundEffects => 'শব্দ প্রভাব';

  @override
  String get music => 'সংগীত';

  @override
  String get languageSection => 'ভাষা';

  @override
  String get signOut => 'লগ আউট';

  @override
  String get accountTooltip => 'আপনার অ্যাকাউন্ট';

  @override
  String get accountProfile => 'প্রোফাইল দেখুন';

  @override
  String get settingsReset => 'ডিফল্টে ফিরুন';

  @override
  String get settingsResetTitle => 'ডিফল্ট সেটিংসে ফিরবেন?';

  @override
  String get settingsResetBody =>
      'থিম, রং, লেখার আকার, খেলার বিকল্প, শব্দ আর ভাষা ডিফল্টে ফিরবে। আপনার অগ্রগতি, পয়েন্ট আর রেকর্ড থাকবে।';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'ইমেইল';

  @override
  String get player => 'খেলোয়াড়';

  @override
  String get settingsGroupPlayer => 'খেলোয়াড়';

  @override
  String get settingsGroupAppearance => 'চেহারা';

  @override
  String get settingsGroupGame => 'খেলা';

  @override
  String get statDayStreak => 'টানা দিন';

  @override
  String get avatarCreate => 'আমার অবতার বানান';

  @override
  String get avatarYours => 'আপনার অবতার';

  @override
  String get openProfile => 'আপনার প্রোফাইল খুলুন';

  @override
  String get avatarTitle => 'আপনার রোবট';

  @override
  String get avatarPreview => 'রোবটের প্রিভিউ';

  @override
  String get avatarShuffle => 'এলোমেলো';

  @override
  String get avatarSave => 'অবতার সেভ করুন';

  @override
  String get avatarSaved => 'সেভ হয়েছে';

  @override
  String get avatarSaveError =>
      'এখন আপনার অবতার সেভ করা গেল না। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get avatarGroupHead => 'মাথা';

  @override
  String get avatarGroupTop => 'চূড়া';

  @override
  String get avatarGroupEyes => 'চোখ';

  @override
  String get avatarGroupMouth => 'মুখ';

  @override
  String get avatarGroupSide => 'পাশ';

  @override
  String get avatarGroupAcc => 'সাজ';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'গোল কোনা',
      'square': 'চৌকো',
      'capsule': 'ক্যাপসুল',
      'round': 'গোল',
      'octagon': 'অষ্টভুজ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'কিছু না',
      'antenna': 'অ্যান্টেনা',
      'twoAntennas': 'দুটি অ্যান্টেনা',
      'spring': 'স্প্রিং',
      'heart': 'হৃদয়',
      'propeller': 'প্রপেলার',
      'dome': 'গম্বুজ',
      'crown': 'মুকুট',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'গোল',
      'lashes': 'পাপড়ি',
      'hearts': 'হৃদয়',
      'wink': 'চোখ টিপ',
      'sleepy': 'ঘুমঘুম',
      'glasses': 'চশমা',
      'visor': 'ভাইজর',
      'cyclops': 'এক চোখ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'হাসি',
      'teeth': 'ছোট দাঁত',
      'open': 'খোলা',
      'wave': 'ঢেউ',
      'grille': 'জালি',
      'line': 'সোজা',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'কিছু না',
      'bolts': 'বল্টু',
      'headphones': 'হেডফোন',
      'gears': 'গিয়ার',
      'rods': 'দণ্ড',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'কিছু না',
      'cheeks': 'গাল',
      'bowTie': 'বো টাই',
      'tie': 'টাই',
      'medal': 'পদক',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'কীভাবে খেলবেন';

  @override
  String get helpTabPlay => 'খেলুন';

  @override
  String get helpTabOperators => 'অপারেটর';

  @override
  String get helpTabScoring => 'পয়েন্ট';

  @override
  String get helpExample => 'উদাহরণ';

  @override
  String get helpExampleCaption => 'প্লেট 1236 দিয়ে 1 × 2 × 3 = 6 হয়।';

  @override
  String get helpKeys => 'কীবোর্ড';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter যাচাই · Esc বাদ · ← → কার্সার সরান · Ctrl+Z পূর্বাবস্থা · ⌫ মুছুন · H ইঙ্গিত\n+ − * / ^ = চিহ্ন · ( ) বন্ধনী · | পরমমান · [ ] ফ্লোর · $lb $rb সিলিং · ! ফ্যাক্টোরিয়াল · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ দুই অঙ্কের মাঝে বসে। √, ∛ আর −x বসে কোনো অঙ্ক বা খোলা বন্ধনীর আগে, আর ! বসে পরে।';

  @override
  String get opAdd => 'যোগ';

  @override
  String get opSub => 'বিয়োগ';

  @override
  String get opMul => 'গুণ';

  @override
  String get opDiv => 'ভাগ';

  @override
  String get opPow => 'ঘাত';

  @override
  String get opNeg => 'চিহ্ন বদল';

  @override
  String get opSqrt => 'বর্গমূল';

  @override
  String get opCbrt => 'ঘনমূল';

  @override
  String get opFact => 'ফ্যাক্টোরিয়াল';

  @override
  String get opAbs => 'পরমমান';

  @override
  String get opFloor => 'ফ্লোর';

  @override
  String get opCeil => 'সিলিং';

  @override
  String get lessonsTitle => 'অপারেটর শিখুন';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$totalটির মধ্যে $doneটি পাঠ';
  }

  @override
  String get lessonsIntro =>
      'প্রতিটি পাঠে একটি অপারেটর দিয়ে একটি প্লেট ধাপে ধাপে সমাধান হয়। তারপর ঘড়ি ছাড়া আপনার পালা।';

  @override
  String get lessonDone => 'পাঠ শেষ';

  @override
  String get lessonPrev => 'আগের ধাপ';

  @override
  String get lessonNext => 'পরের ধাপ';

  @override
  String get lessonPlay => 'চালান';

  @override
  String get lessonNowYou => 'এবার আপনার পালা';

  @override
  String lessonStepStart(String number) {
    return 'প্লেট $number: চারটি অঙ্ক, একই ক্রমে।';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a আর $b-এর মাঝে $op ($name) বসাই।';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) যোগ করি।';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'শেষে $a আর $b-এর মাঝে =: দুই দিক সমান।';
  }

  @override
  String get help1 =>
      'প্লেটের চারটি অঙ্ক যে ক্রমে আছে, সেই ক্রমেই ব্যবহার করুন।';

  @override
  String get help2 =>
      '= দুই অঙ্কের মাঝে মাত্র একবার বসে এবং সমীকরণকে দুই দিকে ভাগ করে।';

  @override
  String get help3 =>
      'একটি চিহ্ন দুই অঙ্কের মাঝের ফাঁকে টেনে আনুন, অথবা ফাঁকে ট্যাপ করে তারপর চিহ্নে ট্যাপ করুন। বন্ধনী আর অন্যান্য জোড়া চিহ্ন দুই টুকরোয় আসে, একটি খোলার আর একটি বন্ধ করার। চিহ্ন সরাতে টেনে নিন; মুছতে সেটিকে সমীকরণের বাইরে টেনে দিন, অথবা চিহ্নে ট্যাপ করে ✕ চাপুন।';

  @override
  String get help4 =>
      'সমীকরণটি ঠিক নিচে LaTeX-এ দেখা যায়, আর “কপি” দিয়ে কোড নিতে পারেন। “যাচাই” দেখে দুই দিক সমান কিনা। “বাদ দিন” জানতে চায় সমাধান দেখবেন কিনা; না দেখলে নম্বরটি অন্য দিন আবার আসবে।';

  @override
  String get helpFraction => 'ভাগশেষ থাকা ভাগ (যেমন 5 ÷ 2) শুধু সহজ স্তরে চলে।';

  @override
  String get helpScoringTitle => 'পয়েন্টের হিসাব';

  @override
  String get helpScoringTime => 'সময়';

  @override
  String get helpScoringBaseCol => 'মূল';

  @override
  String get helpScoringBase =>
      'প্রতিটি সমাধান করা নম্বরে সেই স্তরের মূল পয়েন্ট পাবেন।';

  @override
  String get helpScoringBonus =>
      'সময়ের বোনাস: যাচাইয়ের সময় ঘড়িতে বাকি থাকা প্রতি ৫ সেকেন্ডে +১ পয়েন্ট।';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'উদাহরণ: মাঝারি (মূল $base) স্তরে $seconds সেকেন্ড বাকি থাকতে যাচাই করলে $total পয়েন্ট।';
  }

  @override
  String get helpScoringLate =>
      'সময় শেষ হওয়ার পরেও শেষ করতে পারেন: নম্বরটি সমাধান হিসেবে গণ্য হবে, তবে ০ পয়েন্ট।';

  @override
  String get helpScoringReplay =>
      'একই স্তরে আগে সমাধান করা নম্বর আবার সমাধান করলে পয়েন্ট নেই।';

  @override
  String get helpScoringHints =>
      'ইঙ্গিত: প্রথমটি = কোথায় বসবে দেখায় (2/3 পয়েন্ট থাকে), দ্বিতীয়টি একটি চিহ্ন আর তার জায়গা (1/3), আর তৃতীয়টি পুরো সমাধান দেখায় (০ পয়েন্ট; নম্বর লটারিতে ফেরে)।';

  @override
  String get helpScoringBlind =>
      'না দেখে: পুরো নম্বরটি লাইভ মান বন্ধ রেখে সমাধান করলে পয়েন্ট ×1.25।';

  @override
  String get helpScoringCombo =>
      'কম্বো: সময়ের মধ্যে, ইঙ্গিত ছাড়া প্রতিটি টানা সঠিক উত্তরে +10% (সর্বোচ্চ +50%)। বাদ দিলে কম্বো শূন্য হয়।';

  @override
  String get helpDayStreak =>
      'টানা দিন: যেকোনো মোডে প্রতিদিন অন্তত একটি প্লেট সমাধান করলে ধারা বাড়ে। সমাধান দেখা গণ্য হয় না।';

  @override
  String get helpScoringPractice => 'অনুশীলন আর পাঠে পয়েন্ট নেই।';

  @override
  String helpScoringPause(int seconds) {
    return 'প্রতি নম্বরে $seconds সেকেন্ডের একটি বিরতি নিতে পারেন; তখন ঘড়ি থামে আর সমীকরণ লুকিয়ে যায়।';
  }

  @override
  String get helpGotIt => 'বুঝেছি';

  @override
  String get homePage => 'প্রথম পাতা';

  @override
  String get adventureCurrent => 'এখন';

  @override
  String adventureCollapse(String level) {
    return '$level গুটিয়ে নিন';
  }

  @override
  String adventureExpand(String level) {
    return '$level খুলুন';
  }

  @override
  String adventureStage(int number) {
    return 'ধাপ $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'আগের স্তরে $countটি ধাপ শেষ করলে খুলবে।';
  }

  @override
  String get adventureLockedStage => 'আগের ধাপগুলো শেষ করলে এই ধাপ খুলবে।';

  @override
  String get adventureStarsRule =>
      'সমাধানে ★, সময়ের মধ্যে আর ইঙ্গিত ছাড়া ★★, অর্ধেক সময় হাতে রেখে ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'অভিযানের প্রথম $countটি ধাপে ঘড়ির চাপ নেই: সময় গোনা হয়, কিন্তু শেষ হয় না।';
  }

  @override
  String adventureContinue(int number) {
    return 'ধাপ $number চালিয়ে যান';
  }

  @override
  String get adventureAllDone => 'আপনি পুরো পথ পেরিয়ে গেছেন!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি তারা',
      one: '$countটি তারা',
      zero: 'কোনো তারা নেই',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'পরের ধাপ';

  @override
  String get adventureTrail => 'পথ';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'ধাপ $number, প্লেট $plate, $state';
  }

  @override
  String get adventureStateDone => 'শেষ';

  @override
  String get adventureStateOpen => 'খোলা';

  @override
  String get adventureStateLocked => 'বন্ধ';

  @override
  String get adventureOps => 'অপারেটর';

  @override
  String get challengeClockTitle => 'ঘড়ির সাথে পাল্লা';

  @override
  String get challengeClockTag => '৩ মিনিট';

  @override
  String get challengeClockDesc =>
      '৩ মিনিটে যত বেশি প্লেট পারেন সমাধান করুন। বাদ দিলে ১০ সেকেন্ড কাটা যায়। প্রতিটি নতুন সিঁড়িতে +১০ সেকেন্ড।';

  @override
  String get challengeRestrictedTitle => 'বাধাসহ';

  @override
  String get challengeRestrictedTag => 'বাড়তি নিয়ম';

  @override
  String get challengeRestrictedDesc =>
      'প্রতিটি প্লেটের সাথে একটি নিয়ম: + নিষেধ, = নির্দিষ্ট জায়গায়, কোনো অপারেটর বাধ্যতামূলক… আপনার ৩টি জীবন।';

  @override
  String get challengeLadder =>
      'দুই চ্যালেঞ্জই সহজ থেকে শুরু হয় এবং প্রতি ৩টি সঠিক উত্তরে এক সিঁড়ি ওঠে, কঠিন পর্যন্ত। ইঙ্গিত নেই, বিরতিও নেই।';

  @override
  String get challengeRecord => 'রেকর্ড';

  @override
  String get challengePlays => 'খেলা';

  @override
  String get challengePlay => 'খেলুন';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্লেট',
      one: '$countটি প্লেট',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'সিঁড়ি $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি জীবন',
      one: '$countটি জীবন',
      zero: 'কোনো জীবন নেই',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'বাদ −$seconds সে.';
  }

  @override
  String get runSkipLife => 'বাদ −♥';

  @override
  String get ruleTitle => 'প্লেটের নিয়ম';

  @override
  String ruleForbid(String op) {
    return 'এই প্লেটে $op চলবে না।';
  }

  @override
  String ruleRequire(String op) {
    return 'এই প্লেটে সমীকরণে $op থাকতেই হবে।';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'এই প্লেটে = থাকতে হবে $a আর $b-এর মাঝে।';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op ছাড়া';
  }

  @override
  String get ruleBroken => 'সত্য, কিন্তু নিয়ম ভাঙা';

  @override
  String get runRight => 'সঠিক!';

  @override
  String get runRightDetail => 'পরের প্লেট এখনই আসছে।';

  @override
  String runStepUp(int step, int seconds) {
    return 'আপনি সিঁড়ি $step-এ উঠলেন আর $seconds সেকেন্ড পেলেন।';
  }

  @override
  String get runPlateLost => 'প্লেট হাতছাড়া';

  @override
  String get runPlateLostDetail =>
      'একটি জীবন গেল। নিয়ম মেনে একটি সমাধান এই রইল।';

  @override
  String get runOverClock => 'সময় শেষ';

  @override
  String get runOverLives => 'জীবন শেষ';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্লেট সমাধান',
      one: '$countটি প্লেট সমাধান',
      zero: 'কোনো প্লেট সমাধান হয়নি',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'নতুন রেকর্ড!';

  @override
  String runBest(int count) {
    return 'রেকর্ড: $count';
  }

  @override
  String get runPlayAgain => 'আবার খেলুন';

  @override
  String get runNextPlate => 'পরের প্লেট';

  @override
  String get runLastSolution => 'শেষ প্লেটের একটি সমাধান:';

  @override
  String get coverHaveAccount => 'অ্যাকাউন্ট আছে?';

  @override
  String get coverSignIn => 'লগ ইন করুন';

  @override
  String get loginGuest => 'অতিথি হিসেবে চালিয়ে যান';

  @override
  String get guestError => 'অতিথি হিসেবে শুরু করা গেল না। আবার চেষ্টা করুন।';

  @override
  String get guest => 'অতিথি';

  @override
  String get guestSubtitle => 'অগ্রগতি শুধু এই ডিভাইসে সেভ থাকে';

  @override
  String get guestCreateAccount => 'অ্যাকাউন্ট খুলুন';

  @override
  String get guestSignOutTitle => 'অতিথি মোড ছাড়বেন?';

  @override
  String get guestSignOutBody =>
      'অতিথি হিসেবে আপনার অগ্রগতি হারিয়ে যাবে। রাখতে চাইলে আগে একটি অ্যাকাউন্ট খুলুন।';

  @override
  String get guestSignOutConfirm => 'বেরিয়ে অগ্রগতি ছেড়ে দিন';

  @override
  String get remindTitle => 'আপনার অগ্রগতি সেভ করুন';

  @override
  String get remindFirstGame =>
      'ভালো লাগছে? অ্যাকাউন্ট খুললে সমাধান করা নম্বরগুলো থাকবে আর যেকোনো ডিভাইসে খেলতে পারবেন।';

  @override
  String get remindFirstAchievement =>
      'প্রথম অর্জন! অতিথি হিসেবে এটি শুধু এই ডিভাইসে আছে। হারিয়ে না যেতে অ্যাকাউন্ট খুলুন।';

  @override
  String remindSolved(int n) {
    return 'আপনি $nটি প্লেট সমাধান করেছেন! এই অগ্রগতি যেন না হারায়, অ্যাকাউন্ট খুলুন।';
  }

  @override
  String get remindLater => 'পরে';

  @override
  String get linkTitle => 'অ্যাকাউন্ট খুলুন';

  @override
  String get linkBody => 'অতিথি হিসেবে যা করেছেন সব নতুন অ্যাকাউন্টে চলে যাবে।';

  @override
  String get linkGoogle => 'Google দিয়ে চালিয়ে যান';

  @override
  String get linkEmail => 'ইমেইল';

  @override
  String get linkPassword => 'পাসওয়ার্ড';

  @override
  String get linkSubmit => 'ইমেইল দিয়ে অ্যাকাউন্ট খুলুন';

  @override
  String get linkDone => 'অ্যাকাউন্ট খোলা হয়েছে! আপনার অগ্রগতি সেভ আছে।';

  @override
  String get linkExistsTitle => 'এই অ্যাকাউন্ট আগে থেকেই আছে';

  @override
  String get linkExistsBody =>
      'এই অ্যাকাউন্টে লগ ইন করলে এই ডিভাইসের অতিথি অগ্রগতি মুছে যাবে।';

  @override
  String get linkExistsConfirm => 'তবুও লগ ইন করুন';

  @override
  String get linkWeakPassword => 'পাসওয়ার্ডে অন্তত ৬টি অক্ষর থাকতে হবে।';

  @override
  String get linkInvalidEmail => 'ইমেইলটি সঠিক নয়।';

  @override
  String get linkWrongPassword => 'এই অ্যাকাউন্টের পাসওয়ার্ড ভুল।';

  @override
  String get linkError => 'অ্যাকাউন্ট খোলা গেল না। আবার চেষ্টা করুন।';

  @override
  String get save => 'সেভ করুন';

  @override
  String get accountEditName => 'নাম বদলান';

  @override
  String get accountNameLabel => 'নাম';

  @override
  String get accountNameEmpty => 'একটি নাম লিখুন।';

  @override
  String get accountNameSaved => 'নাম বদলানো হয়েছে।';

  @override
  String get accountChangePassword => 'পাসওয়ার্ড বদলান';

  @override
  String get accountCurrentPassword => 'বর্তমান পাসওয়ার্ড';

  @override
  String get accountNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get accountPasswordSaved => 'পাসওয়ার্ড বদলানো হয়েছে।';

  @override
  String get accountWrongPassword => 'বর্তমান পাসওয়ার্ড সঠিক নয়।';

  @override
  String get accountTooManyAttempts =>
      'পরপর অনেকবার চেষ্টা হয়েছে। একটু অপেক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get accountPasswordError =>
      'পাসওয়ার্ড বদলানো গেল না। আবার চেষ্টা করুন।';

  @override
  String get accountForgotPassword => 'পাসওয়ার্ড ভুলে গেছি';

  @override
  String accountResetSent(String email) {
    return 'নতুন পাসওয়ার্ড বানানোর জন্য $email-এ একটি লিংক পাঠিয়েছি।';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a আর $b-এর মাঝের ফাঁক';
  }

  @override
  String slotStart(int a) {
    return '$a-এর আগের ফাঁক';
  }

  @override
  String slotEnd(int a) {
    return '$a-এর পরের ফাঁক';
  }

  @override
  String get verifyMissingSign => 'একটি চিহ্ন কম';

  @override
  String verifyUnclosed(String sign) {
    return '$sign বন্ধ করুন';
  }

  @override
  String verifyStray(String sign) {
    return '$sign বাড়তি';
  }

  @override
  String get verifyMissingEquals => '= নেই';

  @override
  String get paletteOps => 'প্রক্রিয়া';

  @override
  String get paletteFunctions => 'ফাংশন';

  @override
  String get paletteBrackets => 'খোলা ও বন্ধ';

  @override
  String get tipOpenParen => 'খোলা বন্ধনী';

  @override
  String get tipCloseParen => 'বন্ধ বন্ধনী';

  @override
  String tipOpen(String name) {
    return 'খুলুন · $name';
  }

  @override
  String tipClose(String name) {
    return 'বন্ধ করুন · $name';
  }

  @override
  String get paletteCarryHint => 'সমীকরণে একটি ফাঁক ট্যাপ করুন';

  @override
  String get paletteSlotHint => 'একটি চিহ্ন বেছে নিন';

  @override
  String get paletteSignHint => 'বদলাতে অন্য চিহ্ন বেছে নিন';

  @override
  String get treeTitle => 'গাছ';

  @override
  String get showTree => 'গাছ দেখুন';

  @override
  String get dropNowhere => 'এই চিহ্নটি সেখানে বসে না।';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'এবার $a আর $b-এর মাঝের ফাঁকে ট্যাপ করুন।';
  }

  @override
  String teamNames(String first, String second) {
    return '$first ও $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a আর $b-এর মাঝে বসবে $op, আর এই অংশটি বন্ধনীর ভেতরে।';
  }

  @override
  String get settingsAbout => 'পরিচিতি';

  @override
  String get helpPrecedence =>
      'হিসাব হয় স্বাভাবিক ক্রমে: আগে xʸ, তারপর × আর ÷, শেষে + আর −। কোনো অংশ আগে হিসাব করতে চাইলে বন্ধনীতে রাখুন।';
}
