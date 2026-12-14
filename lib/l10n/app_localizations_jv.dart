// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Swara urip';

  @override
  String get soundOff => 'Swara mati';

  @override
  String get navHome => 'Ngarep';

  @override
  String get navHistory => 'Rampung';

  @override
  String get navGame => 'Dolanan';

  @override
  String get navHelp => 'Pitulung';

  @override
  String get navSettings => 'Setelan';

  @override
  String get notFound => 'Kaca ora ketemu.';

  @override
  String get back => 'Bali';

  @override
  String get cancel => 'Batal';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Jajal maneh';

  @override
  String get coverTagline =>
      'Gunakna papat angka plat kanthi urut kanggo nggawe persamaan sing bener.';

  @override
  String get coverTap => 'TUTUL KANGGO MIWITI';

  @override
  String get loginSubtitle =>
      'Mlebu supaya angka sing wis mbok rampungake kasimpen.';

  @override
  String get loginTeam => 'TIM';

  @override
  String loginMember(int n) {
    return 'ANGGOTA $n';
  }

  @override
  String get loginCredit => 'Dolanan iki gagasane Prof. Walter A. Carnielli';

  @override
  String get loginOr => 'UTAWA';

  @override
  String get loginGoogle => 'Mlebu nganggo Google';

  @override
  String get loginGoogleError => 'Ora bisa mlebu nganggo Google. Jajal maneh.';

  @override
  String greeting(String name, int points) {
    return 'HALO, $name · $points POIN';
  }

  @override
  String stepOf(int step, int total) {
    return 'LANGKAH $step SAKA $total';
  }

  @override
  String get modeQuestion => 'Arep dolanan kepiye?';

  @override
  String get modeEducational => 'Sinau';

  @override
  String get modeEducationalDesc =>
      'Conto sing dirampungake langkah demi langkah kanggo kenal karo operator.';

  @override
  String get modeRandom => 'Acak';

  @override
  String get modeRandomDesc =>
      'Angkane dijupuk saka sing durung mbok rampungake.';

  @override
  String get modeSpecific => 'Angka pilihan';

  @override
  String get modeSpecificDesc =>
      'Kowe nulis dhewe angka 4 digit sing arep dirampungake.';

  @override
  String get modeChallenges => 'Tantangan';

  @override
  String get modeChallengesDesc =>
      'Dolanan nglawan wektu utawa nganggo aturan tambahan ing saben plat, lan jajal ngalahake rekormu.';

  @override
  String get modeAdventure => 'Petualangan';

  @override
  String get modeAdventureDesc =>
      'Kabeh plat ing dolanan iki ana ing siji dalan, saka Gampang nganti Angel. Saben tahap regane nganti 3 lintang.';

  @override
  String get modeDaily => 'Plat dina iki';

  @override
  String get modeDailyDesc =>
      'Saben dina ana angka anyar sing padha kanggo kabeh wong, lan wektune bebas.';

  @override
  String get dailyAlreadyPlayed =>
      'Plat dina iki wis mbok dolanake. Bali sesuk kanggo sing anyar!';

  @override
  String get dailyCopy => 'SALIN ASIL';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString wong wis dolanan dina iki',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Dina iki durung ana sing dolanan';

  @override
  String dailyDoneIn(String time) {
    return 'Rampung ing $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Luwih apik tinimbang $percent% pemain';
  }

  @override
  String get dailyFirstToday => 'Kowe sing pisanan dolanan dina iki';

  @override
  String get dailyMissedTitle => 'Durung saiki';

  @override
  String get dailyComeBack => 'Sesuk ana plat anyar';

  @override
  String get dailyShare => 'BAGIKAKE';

  @override
  String get dailyTimer => 'plat iki ora ana watesan wektu';

  @override
  String get dailyShareMissed => 'durung rampung';

  @override
  String get dailyYourSolution => 'SOLUSIMU';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dina terus-terusan',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'tanpa ndeleng';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pitunjuk',
      zero: 'tanpa pitunjuk',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'ENGGAL TEKA';

  @override
  String get continueLabel => 'TERUSAKE';

  @override
  String modeLabel(String mode) {
    return 'MODE: $mode';
  }

  @override
  String get chooseLevel => 'Pilih tingkat';

  @override
  String get levelEasy => 'Gampang';

  @override
  String get levelIntermediate => 'Tengahan';

  @override
  String get levelAdvanced => 'Lanjut';

  @override
  String get levelHard => 'Angel';

  @override
  String get levelEasyShort => 'Gampang';

  @override
  String get levelIntermediateShort => 'Tengah';

  @override
  String get levelAdvancedShort => 'Lanjut';

  @override
  String get levelHardShort => 'Angel';

  @override
  String get levelEasyNote =>
      'Siji-sijine tingkat sing nampa pembagian ora bunder (5 ÷ 2).';

  @override
  String get levelIntermediateNote => 'Pembagian kudu ngasilake angka bunder.';

  @override
  String get levelAdvancedNote => 'Tanpa oyot telu lan tanpa pangkat.';

  @override
  String get levelHardNote => 'Mung papat operasi lan nilai mutlak.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operator',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds dtk saben angka';
  }

  @override
  String levelBasePoints(int points) {
    return '$points poin dhasar';
  }

  @override
  String get fourDigitNumber => 'ANGKA 4 DIGIT';

  @override
  String get typeFourDigits => 'Tulisen 4 digit.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number ora duwe solusi ing $level. Jajal: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number ora duwe solusi ing tingkat endi wae. Pilih angka liya.';
  }

  @override
  String get start => 'MIWITI';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total rampung';
  }

  @override
  String get practiceMode => 'Gladhen (tanpa wektu)';

  @override
  String get practiceModeHint =>
      'Dolanan alon-alon wae. Ora ana poin lan ora mlebu riwayat.';

  @override
  String get practiceShort => 'gladhen';

  @override
  String get practiceTimer => 'tanpa wektu';

  @override
  String pointsShort(int points) {
    return '$points poin';
  }

  @override
  String get hintStart =>
      'Seret tandha menyang papan ing antarane rong angka, utawa tutul papane banjur pilih tandhane. Kanggo mbusak tandha, seret metu saka itungan.';

  @override
  String gapLabel(int n) {
    return 'papan $n';
  }

  @override
  String get removeOperator => 'Busak tandha';

  @override
  String hintTitle(int n) {
    return 'PITUNJUK $n SAKA 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Tandha = ana ing antarane $a lan $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Ing antarane $a lan $b ana $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Pitunjuk $n (nyuda 1/3 poin)';
  }

  @override
  String get hintTooltipReveal => 'Tuduhake solusi (tanpa poin)';

  @override
  String get hintRevealTitle => 'TUDUHAKE SOLUSI?';

  @override
  String get hintRevealBody =>
      'Angka iki rampung tanpa poin lan bali menyang undhian supaya bisa mbok jajal ing dina liya.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'kari $seconds detik';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Seret × menyang papan ing antarane $a lan $b.';
  }

  @override
  String get tutorialLinkThree => 'Saiki siji × maneh ing antarane 2 lan 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 asile 6. Gawanen = menyang papan ing antarane 3 lan 6.';

  @override
  String get tutorialVerify => '6 = 6! Tutul Priksa kanggo mesthekake.';

  @override
  String get tutorialOffScript =>
      'Monggo nyoba-nyoba! Kanggo nerusake tutorial, nganggo ↶ wurungake supaya mundur siji langkah.';

  @override
  String get tutorialSkip => 'LIWATI TUTORIAL';

  @override
  String get liveValuesShow => 'Tuduhake nilai langsung';

  @override
  String get liveValuesHide => 'Dhelikake nilai langsung';

  @override
  String get toggleParens => 'Kurung';

  @override
  String get undo => 'Wurungake';

  @override
  String get skip => 'LIWATI';

  @override
  String get skipTitle => 'LIWATI ANGKA IKI?';

  @override
  String get skipBody =>
      'Arep ndeleng solusi? Yen ora, ora ana sing dibukak: angkane bali menyang undhian lan bisa mbok jajal ing dina liya.';

  @override
  String get skipBodyAdventure =>
      'Arep ndeleng solusi? Yen ora, ora ana sing dibukak: tahape tetep mbukak ing dalan lan bisa mbok jajal mengko.';

  @override
  String get skipBodyDaily =>
      'Arep ndeleng solusi? Nglewati ngrampungake jajalan dina iki; sesuk ana plat anyar.';

  @override
  String get skipBodyRetry =>
      'Arep ndeleng solusi? Yen ora, ora ana sing dibukak lan kowe bisa njajal maneh kapan wae.';

  @override
  String get close => 'Tutup';

  @override
  String get skipYes => 'IYA, TUDUHNA';

  @override
  String get skipNo => 'ORA, LIWATI WAE';

  @override
  String get seeSolutionShort => 'SOLUSI';

  @override
  String get verify => 'PRIKSA';

  @override
  String get fixError => 'BENERAKE KALUPUTAN';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Wis disalin!';

  @override
  String get pause => 'Leren';

  @override
  String get pausedTitle => 'LEREN';

  @override
  String get pausedBody => 'Itungane didhelikake nalika leren.';

  @override
  String get resume => 'Terusake';

  @override
  String get timeUp => 'wektu entek';

  @override
  String get loadingNumber => 'NGUNDHI ANGKA…';

  @override
  String get allSolvedCatalog =>
      'Saiki kabeh angka ing tingkat iki wis mbok rampungake! Jajal tingkat liya utawa tulis angka ing mode Angka pilihan.';

  @override
  String get alreadySolved =>
      'Angka iki wis mbok rampungake ing tingkat iki. Kowe bisa dolanan maneh, nanging tanpa poin.';

  @override
  String get noGame => 'Ora ana dolanan sing lagi mlaku.';

  @override
  String get newGame => 'DOLANAN ANYAR';

  @override
  String get infoNumber => 'ANGKA';

  @override
  String get infoDigits => 'DIGIT';

  @override
  String get infoMode => 'MODE';

  @override
  String get infoLevel => 'TINGKAT';

  @override
  String get wrongTitle => 'PERSAMAAN LUPUT';

  @override
  String wrongBody(String left, String right) {
    return 'Sisih kiwa $left lan sisih tengen $right. Benerake banjur jajal maneh.';
  }

  @override
  String get errDivisionByZero => 'DIBAGI NOL';

  @override
  String get errDivisionByZeroBody =>
      'Ora bisa mbagi karo nol. Ganti tandha sing disorot.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'PEMBAGIAN ORA BUNDER: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Ing tingkat $level, saben pembagian kudu ngasilake angka bunder. Ganti tandha sing disorot utawa kuruge.';
  }

  @override
  String get errFactorialDomain => 'FAKTORIAL ORA SAH';

  @override
  String get errFactorialDomainBody =>
      'Faktorial mung kanggo angka bunder wiwit 0.';

  @override
  String get errFactorialTooLarge => 'FAKTORIAL KEGEDHEN';

  @override
  String get errFactorialTooLargeBody => 'Gunakna faktorial mung nganti 20!.';

  @override
  String get errEvenRoot => 'OYOT ANGKA NEGATIF';

  @override
  String get errEvenRootBody =>
      'Oyot kuadrat saka angka negatif dudu angka real.';

  @override
  String get errZeroNegPower => 'NOL PANGKAT NEGATIF';

  @override
  String get errZeroNegPowerBody => '0 pangkat negatif ora ana tegese.';

  @override
  String get errComplexPower => 'PANGKAT ORA REAL';

  @override
  String get errComplexPowerBody =>
      'Basis negatif karo pangkat ora bunder ora ngasilake angka real.';

  @override
  String get errTooLarge => 'ANGKA KEGEDHEN';

  @override
  String get errTooLargeBody => 'Asile ngliwati wates. Jajal itungan liya.';

  @override
  String get errNotAllowed => 'OPERATOR ORA ANA ING TINGKAT IKI';

  @override
  String get errNotAllowedBody => 'Operator iki ora kasedhiya ing tingkat iki.';

  @override
  String get resultTrue => 'PERSAMAAN BENER';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · rampung ing $seconds dtk';
  }

  @override
  String get resultLate => 'BENER, NANGING WEKTU ENTEK';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · wektune entek sadurunge dipriksa';
  }

  @override
  String get revealedTitle => 'SALAH SIJI SOLUSI';

  @override
  String revealedDetail(String number) {
    return 'Saiki tanpa poin. $number tetep ana ing undhian supaya bisa mbok jajal maneh.';
  }

  @override
  String get revealedDetailAdventure =>
      'Saiki tanpa lintang. Tahape tetep mbukak ing dalan supaya bisa mbok jajal maneh.';

  @override
  String get revealedDetailDaily => 'Saiki tanpa poin. Sesuk ana plat anyar.';

  @override
  String get revealedDetailRetry =>
      'Saiki tanpa poin. Kowe bisa njajal maneh kapan wae.';

  @override
  String get points => 'POIN';

  @override
  String get total => 'GUNGGUNG';

  @override
  String achievementUnlocked(String title) {
    return 'Prestasi: $title';
  }

  @override
  String get achievementBanner => 'PRESTASI KABUKAK';

  @override
  String savedReplay(String number) {
    return '$number wis ana ing angka sing mbok rampungake';
  }

  @override
  String get saving => 'Nyimpen…';

  @override
  String get saveError => 'Ora bisa nyimpen. Priksa sambunganmu.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'ANGKA SABANJURE';

  @override
  String get historyEyebrow => 'RIWAYATMU';

  @override
  String get historyTitle => 'Rampung';

  @override
  String get historyLoading => 'NGEMOT RIWAYATMU…';

  @override
  String get solvedCount => 'RAMPUNG';

  @override
  String get skippedCount => 'DILIWATI';

  @override
  String get filterAll => 'Kabeh';

  @override
  String get historyEmpty =>
      'Durung ana angka sing rampung ing kene. Ayo miwiti?';

  @override
  String get historyError => 'Riwayatmu ora bisa diemot.';

  @override
  String get today => 'DINA IKI';

  @override
  String get yesterday => 'WINGI';

  @override
  String get latexCopied => 'LaTeX wis disalin';

  @override
  String get lateTag => 'LIWAT WEKTU';

  @override
  String get skippedEmpty =>
      'Ora ana angka sing diliwati. Yen kowe nglewati siji, angkane katon ing kene supaya bisa dijajal maneh.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'diliwati $count kaping',
      one: 'diliwati sepisan',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'solusi wis dideleng';

  @override
  String get tryAgain => 'JAJAL';

  @override
  String achievementsTitle(int count, int total) {
    return 'PRESTASI · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'kabukak';

  @override
  String get achievementLocked => 'dikunci';

  @override
  String get achFirstSolve => 'Plat kapisan';

  @override
  String get achFirstSolveDesc => 'Rampungake angka kapisanmu.';

  @override
  String get achTenInTime => 'Ngalahake jam';

  @override
  String get achTenInTimeDesc => 'Rampungake 10 angka ing wektune.';

  @override
  String get achBlind => 'Mripat ketutup';

  @override
  String get achBlindDesc => 'Rampungake angka tanpa nilai langsung.';

  @override
  String get achThreeStars => 'Atos tenan';

  @override
  String get achThreeStarsDesc => 'Rampungake angka ★3.';

  @override
  String get achAllLevels => 'Kabeh undhak-undhakan';

  @override
  String get achAllLevelsDesc => 'Rampungake siji angka ing saben tingkat.';

  @override
  String get achStreak5 => 'Beruntun';

  @override
  String get achStreak5Desc =>
      'Bener 5 terus-terusan, ing wektune lan tanpa pitunjuk.';

  @override
  String get achDaily7 => 'Seminggu jangkep';

  @override
  String get achDaily7Desc =>
      'Rampungake siji plat saben dina suwene 7 dina terus-terusan.';

  @override
  String get achHundred => 'Satus';

  @override
  String get achHundredDesc => 'Rampungake 100 angka.';

  @override
  String get settingsEyebrow => 'PILIHAN';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get theme => 'TEMA';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Padhang';

  @override
  String get themeDark => 'Peteng';

  @override
  String get themeHint => 'Ngetutake tema pirantimu nganti kowe milih liyane.';

  @override
  String get settingsGame => 'DOLANAN';

  @override
  String get settingsLiveValues => 'Nilai langsung';

  @override
  String get settingsLiveValuesHint =>
      'Nuduhake regane saben sisih = nalika kowe nyusun.';

  @override
  String get settingsHaptics => 'Getaran';

  @override
  String get settingsReduceMotion => 'Kurangi obahan';

  @override
  String get settingsReduceMotionHint =>
      'Mateni animasi tandha, perayaan, lan pitunjuk.';

  @override
  String get settingsHints => 'Tutorial dolanan kapisan';

  @override
  String get settingsHintsHint =>
      'Uripna kanggo mbaleni pandhuan (1 × 2 × 3 = 6) ing dolanan sabanjure.';

  @override
  String get seedColor => 'WERNA DHASAR';

  @override
  String get pickColor => 'Pilih werna';

  @override
  String get fontFamily => 'JINIS AKSARA';

  @override
  String get fontSize => 'UKURAN TEKS';

  @override
  String get fontSample => 'Gunakna papat angka kanthi urut.';

  @override
  String get sound => 'SWARA';

  @override
  String get soundEffects => 'Efek swara';

  @override
  String get music => 'Musik';

  @override
  String get languageSection => 'BASA';

  @override
  String get signOut => 'Metu';

  @override
  String get accountTooltip => 'Akunmu';

  @override
  String get accountProfile => 'Deleng profil';

  @override
  String get settingsReset => 'BALEKAKE GAWAN';

  @override
  String get settingsResetTitle => 'Balekake setelan gawan?';

  @override
  String get settingsResetBody =>
      'Tema, werna, ukuran teks, pilihan dolanan, swara, lan basa bali menyang gawan. Kemajuan, poin, lan rekormu tetep.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'Email';

  @override
  String get player => 'Pemain';

  @override
  String get settingsGroupPlayer => 'Pemain';

  @override
  String get settingsGroupAppearance => 'Tampilan';

  @override
  String get settingsGroupGame => 'Dolanan';

  @override
  String get statDayStreak => 'DINA TERUS-TERUSAN';

  @override
  String get avatarCreate => 'Gawe avatarku';

  @override
  String get avatarYours => 'Avatarmu';

  @override
  String get openProfile => 'Bukak profilmu';

  @override
  String get avatarTitle => 'Robotmu';

  @override
  String get avatarPreview => 'Pratinjau robotmu';

  @override
  String get avatarShuffle => 'ACAK';

  @override
  String get avatarSave => 'SIMPEN AVATAR';

  @override
  String get avatarSaved => 'WIS DISIMPEN';

  @override
  String get avatarSaveError =>
      'Avatarmu durung bisa disimpen saiki. Jajal maneh sedhela engkas.';

  @override
  String get avatarGroupHead => 'SIRAH';

  @override
  String get avatarGroupTop => 'NDHUWUR';

  @override
  String get avatarGroupEyes => 'MRIPAT';

  @override
  String get avatarGroupMouth => 'CANGKEM';

  @override
  String get avatarGroupSide => 'SISIH';

  @override
  String get avatarGroupAcc => 'AKSESORI';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'bunder pinggire',
      'square': 'kothak',
      'capsule': 'kapsul',
      'round': 'bunder',
      'octagon': 'segi wolu',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ora ana',
      'antenna': 'antena',
      'twoAntennas': 'rong antena',
      'spring': 'per',
      'heart': 'ati',
      'propeller': 'baling-baling',
      'dome': 'kubah',
      'crown': 'makutha',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'bunder',
      'lashes': 'idep',
      'hearts': 'ati',
      'wink': 'kedhip',
      'sleepy': 'ngantuk',
      'glasses': 'kacamata',
      'visor': 'visor',
      'cyclops': 'siklop',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'mesem',
      'teeth': 'untu cilik',
      'open': 'mangap',
      'wave': 'bergelombang',
      'grille': 'jeruji',
      'line': 'lurus',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ora ana',
      'bolts': 'baut',
      'headphones': 'headphone',
      'gears': 'gir',
      'rods': 'batang',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ora ana',
      'cheeks': 'pipi',
      'bowTie': 'dasi kupu-kupu',
      'tie': 'dasi',
      'medal': 'medali',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Carane dolanan';

  @override
  String get helpTabPlay => 'DOLANAN';

  @override
  String get helpTabOperators => 'OPERATOR';

  @override
  String get helpTabScoring => 'POIN';

  @override
  String get helpExample => 'CONTO';

  @override
  String get helpExampleCaption =>
      'Nganggo plat 1236 bisa nggawe 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'KEYBOARD';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter priksa · Esc liwati · ← → geser kursor · Ctrl+Z wurungake · ⌫ busak · H pitunjuk\n+ − * / ^ = tandha · ( ) kurung · | nilai mutlak · [ ] bunderake mudhun · $lb $rb bunderake munggah · ! faktorial · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ ana ing antarane rong angka. √, ∛, lan −x ana ing ngarepe angka utawa kurung buka, lan ! ana ing mburine.';

  @override
  String get opAdd => 'Tambah';

  @override
  String get opSub => 'Suda';

  @override
  String get opMul => 'Ping';

  @override
  String get opDiv => 'Bagi';

  @override
  String get opPow => 'Pangkat';

  @override
  String get opNeg => 'Lawan (mbalik tandha)';

  @override
  String get opSqrt => 'Oyot kuadrat';

  @override
  String get opCbrt => 'Oyot telu';

  @override
  String get opFact => 'Faktorial';

  @override
  String get opAbs => 'Nilai mutlak';

  @override
  String get opFloor => 'Bunderake mudhun';

  @override
  String get opCeil => 'Bunderake munggah';

  @override
  String get lessonsTitle => 'Sinau operator';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done SAKA $total PELAJARAN';
  }

  @override
  String get lessonsIntro =>
      'Saben pelajaran nuduhake plat sing dirampungake langkah demi langkah nganggo siji operator. Banjur giliranmu, tanpa wektu.';

  @override
  String get lessonDone => 'pelajaran rampung';

  @override
  String get lessonPrev => 'Langkah sadurunge';

  @override
  String get lessonNext => 'Langkah sabanjure';

  @override
  String get lessonPlay => 'Puter';

  @override
  String get lessonNowYou => 'SAIKI KOWE';

  @override
  String lessonStepStart(String number) {
    return 'Plat $number: papat angka, kanthi urut.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Kita dokok $op ($name) ing antarane $a lan $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Kita tambahake $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Pungkasan, = ing antarane $a lan $b: sisih loro regane padha.';
  }

  @override
  String get help1 => 'Gunakna papat angka plat miturut urutane.';

  @override
  String get help2 =>
      'Tandha = ana ing antarane rong angka, mung sepisan, lan misahake sisih loro.';

  @override
  String get help3 =>
      'Seret tandha menyang papan ing antarane rong angka, utawa tutul papane banjur tandhane. Kurung lan pasangan liyane ana rong perangan: siji kanggo mbukak lan siji kanggo nutup. Seret tandha kanggo mindhah; kanggo mbusak, seret metu saka itungan utawa tutul tandhane banjur ✕.';

  @override
  String get help4 =>
      'Itungane katon ing LaTeX ing ngisore, lan Salin njupuk kodhe. Priksa ngecek apa sisih loro padha. Liwati takon apa kowe arep ndeleng solusi; yen ora, angkane bali ing dina liya.';

  @override
  String get helpFraction =>
      'Pembagian sing asile ora bunder (kaya 5 ÷ 2) mung oleh ing tingkat Gampang.';

  @override
  String get helpScoringTitle => 'PANILAIAN';

  @override
  String get helpScoringTime => 'WEKTU';

  @override
  String get helpScoringBaseCol => 'DHASAR';

  @override
  String get helpScoringBase =>
      'Saben angka sing rampung regane poin dhasar tingkate.';

  @override
  String get helpScoringBonus =>
      'Bonus wektu: +1 poin kanggo saben 5 detik sing isih kari nalika kowe mriksa.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Conto: ing Tengahan ($base dhasar), mriksa nalika kari $seconds dtk ngasilake $total poin.';
  }

  @override
  String get helpScoringLate =>
      'Yen wektune entek, kowe isih bisa ngrampungake lan angkane diitung rampung, nanging regane 0 poin.';

  @override
  String get helpScoringReplay =>
      'Mbaleni angka sing wis mbok rampungake ing tingkat sing padha ora menehi poin maneh.';

  @override
  String get helpScoringHints =>
      'Pitunjuk: sing kapisan nuduhake panggonane = (kowe tetep oleh 2/3 poin), sing kapindho nuduhake siji tandha lan panggonane (1/3), sing katelu mbukak solusi (0 poin; angkane bali menyang undhian).';

  @override
  String get helpScoringBlind =>
      'Tanpa ndeleng: dolanan sak angka kabeh kanthi nilai langsung mati marakake poine ping 1,25.';

  @override
  String get helpScoringCombo =>
      'Kombo: saben wangsulan bener terus-terusan, ing wektune lan tanpa pitunjuk, nambah +10% (nganti +50%). Nglewati mbalekake kombo menyang nol.';

  @override
  String get helpDayStreak =>
      'Dina terus-terusan: rampungake paling ora siji plat saben dina, ing mode apa wae, supaya rentetanmu tambah. Ndeleng solusi ora diitung.';

  @override
  String get helpScoringPractice => 'Gladhen lan pelajaran ora menehi poin.';

  @override
  String helpScoringPause(int seconds) {
    return 'Kowe duwe siji leren $seconds dtk saben angka; nalika leren, jame mandheg lan itungane didhelikake.';
  }

  @override
  String get helpGotIt => 'NGERTI';

  @override
  String get homePage => 'Kaca utama';

  @override
  String get adventureCurrent => 'saiki';

  @override
  String adventureCollapse(String level) {
    return 'Ciutake $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Tuduhake $level';
  }

  @override
  String adventureStage(int number) {
    return 'Tahap $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Kabukak sawise $count tahap rampung ing tingkat sadurunge.';
  }

  @override
  String get adventureLockedStage =>
      'Tahap iki kabukak sawise kowe ngrampungake sing sadurunge.';

  @override
  String get adventureStarsRule =>
      '★ yen rampung, ★★ ing wektune lan tanpa pitunjuk, ★★★ yen wektune isih kari paling ora separo';

  @override
  String helpAdventureUntimed(int count) {
    return '$count tahap kapisan Petualangan ora ana watesan wektu: wektune diukur, nanging ora tau entek.';
  }

  @override
  String adventureContinue(int number) {
    return 'TERUSAKE TAHAP $number';
  }

  @override
  String get adventureAllDone => 'Kowe wis ngrampungake kabeh dalan!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lintang',
      zero: 'Tanpa lintang',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'TAHAP SABANJURE';

  @override
  String get adventureTrail => 'DALAN';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Tahap $number, plat $plate, $state';
  }

  @override
  String get adventureStateDone => 'rampung';

  @override
  String get adventureStateOpen => 'mbukak';

  @override
  String get adventureStateLocked => 'dikunci';

  @override
  String get adventureOps => 'operator';

  @override
  String get challengeClockTitle => 'Nglawan wektu';

  @override
  String get challengeClockTag => '3 MNT';

  @override
  String get challengeClockDesc =>
      'Rampungake plat sakakehe ing 3 menit. Nglewati nyuda 10 detik. Munggah siji undhakan menehi +10 dtk.';

  @override
  String get challengeRestrictedTitle => 'Nganggo watesan';

  @override
  String get challengeRestrictedTag => 'ATURAN TAMBAHAN';

  @override
  String get challengeRestrictedDesc =>
      'Saben plat duwe aturan: tanpa +, = tetep, operator wajib… Kowe duwe 3 nyawa.';

  @override
  String get challengeLadder =>
      'Tantangan loro-lorone miwiti saka Gampang lan munggah siji undhakan saben 3 wangsulan bener, nganti Angel. Ora ana pitunjuk lan ora ana leren.';

  @override
  String get challengeRecord => 'REKOR';

  @override
  String get challengePlays => 'JAJALAN';

  @override
  String get challengePlay => 'DOLANAN';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plat',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'undhakan $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nyawa',
      zero: 'ora ana nyawa',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'LIWATI −$seconds dtk';
  }

  @override
  String get runSkipLife => 'LIWATI −♥';

  @override
  String get ruleTitle => 'ATURAN PLAT';

  @override
  String ruleForbid(String op) {
    return 'Ing plat iki kowe ora oleh nganggo $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'Ing plat iki itungane kudu nganggo $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Ing plat iki tandha = kudu ana ing antarane $a lan $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'tanpa $op';
  }

  @override
  String get ruleBroken => 'Bener, nanging nglanggar aturan';

  @override
  String get runRight => 'BENER!';

  @override
  String get runRightDetail => 'Plat sabanjure enggal teka.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Kowe munggah menyang undhakan $step lan oleh tambahan $seconds dtk.';
  }

  @override
  String get runPlateLost => 'PLAT ILANG';

  @override
  String get runPlateLostDetail =>
      'Kowe kelangan siji nyawa. Iki solusi sing manut aturan.';

  @override
  String get runOverClock => 'WEKTU ENTEK';

  @override
  String get runOverLives => 'NYAWA ENTEK';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plat rampung',
      zero: 'Durung ana plat sing rampung',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'REKOR ANYAR!';

  @override
  String runBest(int count) {
    return 'Rekor: $count';
  }

  @override
  String get runPlayAgain => 'DOLANAN MANEH';

  @override
  String get runNextPlate => 'PLAT SABANJURE';

  @override
  String get runLastSolution => 'Solusi kanggo plat pungkasan:';

  @override
  String get coverHaveAccount => 'Wis duwe akun?';

  @override
  String get coverSignIn => 'Mlebu';

  @override
  String get loginGuest => 'Terusake minangka tamu';

  @override
  String get guestError => 'Ora bisa miwiti minangka tamu. Jajal maneh.';

  @override
  String get guest => 'Tamu';

  @override
  String get guestSubtitle => 'Kemajuan mung kasimpen ing piranti iki';

  @override
  String get guestCreateAccount => 'Gawe akun';

  @override
  String get guestSignOutTitle => 'Metu saka mode tamu?';

  @override
  String get guestSignOutBody =>
      'Kemajuanmu minangka tamu bakal ilang. Gawe akun dhisik supaya kasimpen.';

  @override
  String get guestSignOutConfirm => 'Metu lan ilangake kemajuan';

  @override
  String get remindTitle => 'Simpen kemajuanmu';

  @override
  String get remindFirstGame =>
      'Seneng? Gawe akun supaya angka sing mbok rampungake kasimpen lan bisa dolanan ing piranti apa wae.';

  @override
  String get remindFirstAchievement =>
      'Prestasi kapisan! Minangka tamu, iki mung ana ing piranti iki. Gawe akun supaya ora ilang.';

  @override
  String remindSolved(int n) {
    return 'Kowe wis ngrampungake $n plat! Gawe akun supaya kemajuan iki ora ilang.';
  }

  @override
  String get remindLater => 'Mengko wae';

  @override
  String get linkTitle => 'Gawe akun';

  @override
  String get linkBody =>
      'Kabeh sing mbok lakoni minangka tamu pindhah menyang akun anyar.';

  @override
  String get linkGoogle => 'Terusake nganggo Google';

  @override
  String get linkEmail => 'Email';

  @override
  String get linkPassword => 'Tembung sandi';

  @override
  String get linkSubmit => 'Gawe akun nganggo email';

  @override
  String get linkDone => 'Akun wis digawe! Kemajuanmu kasimpen.';

  @override
  String get linkExistsTitle => 'Akun iki wis ana';

  @override
  String get linkExistsBody =>
      'Mlebu menyang akun iki mbusak kemajuan tamu ing piranti iki.';

  @override
  String get linkExistsConfirm => 'Tetep mlebu';

  @override
  String get linkWeakPassword => 'Tembung sandi paling ora 6 karakter.';

  @override
  String get linkInvalidEmail => 'Email ora sah.';

  @override
  String get linkWrongPassword => 'Tembung sandi kanggo akun iki luput.';

  @override
  String get linkError => 'Ora bisa nggawe akun. Jajal maneh.';

  @override
  String get save => 'Simpen';

  @override
  String get accountEditName => 'Ganti jeneng';

  @override
  String get accountNameLabel => 'Jeneng';

  @override
  String get accountNameEmpty => 'Tulisen jeneng.';

  @override
  String get accountNameSaved => 'Jeneng wis dianyari.';

  @override
  String get accountChangePassword => 'Ganti tembung sandi';

  @override
  String get accountCurrentPassword => 'Tembung sandi saiki';

  @override
  String get accountNewPassword => 'Tembung sandi anyar';

  @override
  String get accountPasswordSaved => 'Tembung sandi wis diganti.';

  @override
  String get accountWrongPassword => 'Tembung sandi saiki luput.';

  @override
  String get accountTooManyAttempts =>
      'Kakehan jajalan terus-terusan. Enteni sedhela banjur jajal maneh.';

  @override
  String get accountPasswordError =>
      'Ora bisa ngganti tembung sandi. Jajal maneh.';

  @override
  String get accountForgotPassword => 'Aku lali tembung sandi';

  @override
  String accountResetSent(String email) {
    return 'Awake dhewe ngirim pranala menyang $email kanggo nggawe tembung sandi anyar.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'papan ing antarane $a lan $b';
  }

  @override
  String slotStart(int a) {
    return 'papan sadurunge $a';
  }

  @override
  String slotEnd(int a) {
    return 'papan sawise $a';
  }

  @override
  String get verifyMissingSign => 'KURANG SIJI TANDHA';

  @override
  String verifyUnclosed(String sign) {
    return 'TUTUPEN $sign';
  }

  @override
  String verifyStray(String sign) {
    return '$sign KAKEHAN';
  }

  @override
  String get verifyMissingEquals => 'TANDHA = DURUNG ANA';

  @override
  String get paletteOps => 'OPERASI';

  @override
  String get paletteFunctions => 'FUNGSI';

  @override
  String get paletteBrackets => 'BUKAK LAN TUTUP';

  @override
  String get tipOpenParen => 'Kurung bukak';

  @override
  String get tipCloseParen => 'Kurung tutup';

  @override
  String tipOpen(String name) {
    return 'Mbukak · $name';
  }

  @override
  String tipClose(String name) {
    return 'Nutup · $name';
  }

  @override
  String get paletteCarryHint => 'tutul papan ing itungan';

  @override
  String get paletteSlotHint => 'pilih tandha';

  @override
  String get paletteSignHint => 'pilih tandha liya kanggo ngganti';

  @override
  String get treeTitle => 'WIT';

  @override
  String get showTree => 'Deleng wit';

  @override
  String get dropNowhere => 'Tandha kuwi ora cocog ing kono.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Saiki tutul papan ing antarane $a lan $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first lan $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Ing antarane $a lan $b ana $op, lan perangan kuwi ana ing njero kurung.';
  }

  @override
  String get settingsAbout => 'BAB';

  @override
  String get helpPrecedence =>
      'Itungane ngetutake urutan biasa: xʸ dhisik, banjur × lan ÷, pungkasan + lan −. Kanggo ngerjakake siji perangan luwih dhisik, dokok ing njero kurung.';
}
