// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Ses açık';

  @override
  String get soundOff => 'Ses kapalı';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navHistory => 'Çözülenler';

  @override
  String get navGame => 'Oyun';

  @override
  String get navHelp => 'Yardım';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get notFound => 'Sayfa bulunamadı.';

  @override
  String get back => 'Geri';

  @override
  String get cancel => 'İptal';

  @override
  String get ok => 'Tamam';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get coverTagline =>
      'Plakadaki dört rakamı sırasıyla kullanarak doğru bir eşitlik kur.';

  @override
  String get coverTap => 'BAŞLAMAK İÇİN DOKUN';

  @override
  String get loginSubtitle => 'Çözdüğün sayıları kaydetmek için giriş yap.';

  @override
  String get loginTeam => 'EKİP';

  @override
  String loginMember(int n) {
    return 'ÜYE $n';
  }

  @override
  String get loginCredit => 'Oyunun fikri Prof. Walter A. Carnielli\'ye ait';

  @override
  String get loginOr => 'VEYA';

  @override
  String get loginGoogle => 'Google ile giriş yap';

  @override
  String get loginGoogleError =>
      'Google ile giriş yapılamadı. Lütfen tekrar dene.';

  @override
  String greeting(String name, int points) {
    return 'MERHABA, $name · $points PUAN';
  }

  @override
  String stepOf(int step, int total) {
    return 'ADIM $step / $total';
  }

  @override
  String get modeQuestion => 'Nasıl oynamak istersin?';

  @override
  String get modeEducational => 'Öğren';

  @override
  String get modeEducationalDesc =>
      'Operatörleri tanımak için adım adım çözülmüş örnekler.';

  @override
  String get modeRandom => 'Rastgele';

  @override
  String get modeRandomDesc => 'Sayılar henüz çözmediklerin arasından çekilir.';

  @override
  String get modeSpecific => 'Belirli sayı';

  @override
  String get modeSpecificDesc =>
      'Çözmek istediğin 4 basamaklı sayıyı sen yazarsın.';

  @override
  String get modeChallenges => 'Meydan okumalar';

  @override
  String get modeChallengesDesc =>
      'Zamana karşı ya da her plakada ek bir kuralla oyna ve rekorlarını geçmeye çalış.';

  @override
  String get modeAdventure => 'Macera';

  @override
  String get modeAdventureDesc =>
      'Oyundaki tüm plakalar tek bir yolda, Kolay\'dan Zor\'a. Her etap 3 yıldıza kadar kazandırır.';

  @override
  String get modeDaily => 'Günün plakası';

  @override
  String get modeDailyDesc =>
      'Her gün herkes için aynı yeni bir sayı, istediğin kadar sürebilirsin.';

  @override
  String get dailyAlreadyPlayed =>
      'Bugünün plakasını zaten oynadın. Yenisi için yarın gel!';

  @override
  String get dailyCopy => 'SONUCU KOPYALA';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün $countString kişi oynadı',
      one: 'Bugün 1 kişi oynadı',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Bugün henüz kimse oynamadı';

  @override
  String dailyDoneIn(String time) {
    return '$time içinde bitti';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Oyuncuların %$percent\'inden iyi';
  }

  @override
  String get dailyFirstToday => 'Bugün ilk oynayan sendin';

  @override
  String get dailyMissedTitle => 'Bu sefer olmadı';

  @override
  String get dailyComeBack => 'Yarın yeni bir plaka var';

  @override
  String get dailyShare => 'PAYLAŞ';

  @override
  String get dailyTimer => 'bu plakada süre sınırı yok';

  @override
  String get dailyShareMissed => 'çözülmedi';

  @override
  String get dailyYourSolution => 'SENİN ÇÖZÜMÜN';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Art arda $count gün',
      one: 'Art arda 1 gün',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'körlemesine';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ipucu',
      one: '1 ipucu',
      zero: 'ipucu yok',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'YAKINDA';

  @override
  String get continueLabel => 'DEVAM';

  @override
  String modeLabel(String mode) {
    return 'MOD: $mode';
  }

  @override
  String get chooseLevel => 'Seviyeyi seç';

  @override
  String get levelEasy => 'Kolay';

  @override
  String get levelIntermediate => 'Orta';

  @override
  String get levelAdvanced => 'İleri';

  @override
  String get levelHard => 'Zor';

  @override
  String get levelEasyShort => 'Kolay';

  @override
  String get levelIntermediateShort => 'Orta';

  @override
  String get levelAdvancedShort => 'İleri';

  @override
  String get levelHardShort => 'Zor';

  @override
  String get levelEasyNote =>
      'Tam sayı vermeyen bölmeyi (5 ÷ 2) kabul eden tek seviye.';

  @override
  String get levelIntermediateNote => 'Bölmeler tam sayı vermeli.';

  @override
  String get levelAdvancedNote => 'Küp kök ve üs yok.';

  @override
  String get levelHardNote => 'Yalnızca dört işlem ve mutlak değer.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operatör',
      one: '1 operatör',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return 'sayı başına $seconds sn';
  }

  @override
  String levelBasePoints(int points) {
    return '$points taban puan';
  }

  @override
  String get fourDigitNumber => '4 BASAMAKLI SAYI';

  @override
  String get typeFourDigits => '4 rakamı yaz.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number sayısının $level seviyesinde çözümü yok. Şunları dene: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number sayısının hiçbir seviyede çözümü yok. Başka bir sayı seç.';
  }

  @override
  String get start => 'BAŞLA';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total çözüldü';
  }

  @override
  String get practiceMode => 'Alıştırma (süresiz)';

  @override
  String get practiceModeHint =>
      'Kendi hızında oyna. Puan yok ve geçmişe kaydedilmez.';

  @override
  String get practiceShort => 'alıştırma';

  @override
  String get practiceTimer => 'süresiz';

  @override
  String pointsShort(int points) {
    return '$points puan';
  }

  @override
  String get hintStart =>
      'Bir işareti iki sayı arasındaki boşluğa sürükle ya da boşluğa dokunup işareti seç. Bir işareti kaldırmak için onu işlemin dışına sürükle.';

  @override
  String gapLabel(int n) {
    return 'boşluk $n';
  }

  @override
  String get removeOperator => 'İşareti kaldır';

  @override
  String hintTitle(int n) {
    return 'İPUCU $n / 3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= işareti $a ile $b arasına gelir.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a ile $b arasına $op gelir.';
  }

  @override
  String hintTooltip(int n) {
    return 'İpucu $n (puanın 1/3\'ü gider)';
  }

  @override
  String get hintTooltipReveal => 'Çözümü göster (puansız)';

  @override
  String get hintRevealTitle => 'ÇÖZÜM GÖSTERİLSİN Mİ?';

  @override
  String get hintRevealBody =>
      'Bu sayı puansız biter ve başka bir gün denemen için tekrar çekilişe girer.';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds saniye kaldı';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× işaretini $a ile $b arasındaki boşluğa sürükle.';
  }

  @override
  String get tutorialLinkThree => 'Şimdi 2 ile 3 arasına bir × daha.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3, 6 eder. = işaretini 3 ile 6 arasındaki boşluğa götür.';

  @override
  String get tutorialVerify => '6 = 6! Onaylamak için Kontrol et\'e dokun.';

  @override
  String get tutorialOffScript =>
      'Denemekte sorun yok! Eğitime dönmek için ↶ geri al ile bir adım geri git.';

  @override
  String get tutorialSkip => 'EĞİTİMİ ATLA';

  @override
  String get liveValuesShow => 'Canlı değerleri göster';

  @override
  String get liveValuesHide => 'Canlı değerleri gizle';

  @override
  String get toggleParens => 'Parantez';

  @override
  String get undo => 'Geri al';

  @override
  String get skip => 'ATLA';

  @override
  String get skipTitle => 'BU SAYI ATLANSIN MI?';

  @override
  String get skipBody =>
      'Bir çözüm görmek ister misin? İstemezsen hiçbir şey göstermeyiz: sayı tekrar çekilişe girer ve başka bir gün deneyebilirsin.';

  @override
  String get skipBodyAdventure =>
      'Bir çözüm görmek ister misin? İstemezsen hiçbir şey göstermeyiz: etap yolda açık kalır ve sonra deneyebilirsin.';

  @override
  String get skipBodyDaily =>
      'Bir çözüm görmek ister misin? Atlamak bugünkü denemeyi bitirir; yarın yeni bir plaka var.';

  @override
  String get skipBodyRetry =>
      'Bir çözüm görmek ister misin? İstemezsen hiçbir şey göstermeyiz ve istediğin zaman tekrar deneyebilirsin.';

  @override
  String get close => 'Kapat';

  @override
  String get skipYes => 'EVET, GÖSTER';

  @override
  String get skipNo => 'HAYIR, SADECE ATLA';

  @override
  String get seeSolutionShort => 'ÇÖZÜM';

  @override
  String get verify => 'KONTROL ET';

  @override
  String get fixError => 'HATAYI DÜZELT';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı!';

  @override
  String get pause => 'Duraklat';

  @override
  String get pausedTitle => 'DURAKLATILDI';

  @override
  String get pausedBody => 'Duraklatıldığında işlem gizlenir.';

  @override
  String get resume => 'Devam et';

  @override
  String get timeUp => 'süre doldu';

  @override
  String get loadingNumber => 'SAYI ÇEKİLİYOR…';

  @override
  String get allSolvedCatalog =>
      'Şimdilik bu seviyedeki bütün sayıları çözdün! Başka bir seviye dene ya da Belirli sayı modunda bir sayı yaz.';

  @override
  String get alreadySolved =>
      'Bu sayıyı bu seviyede zaten çözdün. Tekrar oynayabilirsin ama puan kazanmazsın.';

  @override
  String get noGame => 'Devam eden oyun yok.';

  @override
  String get newGame => 'YENİ OYUN';

  @override
  String get infoNumber => 'SAYI';

  @override
  String get infoDigits => 'RAKAMLAR';

  @override
  String get infoMode => 'MOD';

  @override
  String get infoLevel => 'SEVİYE';

  @override
  String get wrongTitle => 'YANLIŞ EŞİTLİK';

  @override
  String wrongBody(String left, String right) {
    return 'Sol taraf $left, sağ taraf $right ediyor. Düzelt ve tekrar dene.';
  }

  @override
  String get errDivisionByZero => 'SIFIRA BÖLME';

  @override
  String get errDivisionByZeroBody =>
      'Sıfıra bölünemez. İşaretli işareti değiştir.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'TAM SAYI VERMEYEN BÖLME: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level seviyesinde her bölme tam sayı vermeli. İşaretli işareti ya da parantezleri değiştir.';
  }

  @override
  String get errFactorialDomain => 'GEÇERSİZ FAKTÖRİYEL';

  @override
  String get errFactorialDomainBody =>
      'Faktöriyel yalnızca 0 ve üstündeki tam sayılar için geçerli.';

  @override
  String get errFactorialTooLarge => 'FAKTÖRİYEL ÇOK BÜYÜK';

  @override
  String get errFactorialTooLargeBody =>
      'Faktöriyeli en fazla 20! için kullan.';

  @override
  String get errEvenRoot => 'NEGATİF SAYININ KÖKÜ';

  @override
  String get errEvenRootBody =>
      'Negatif bir sayının karekökü gerçel sayı değildir.';

  @override
  String get errZeroNegPower => 'SIFIRIN NEGATİF KUVVETİ';

  @override
  String get errZeroNegPowerBody => '0\'ın negatif kuvveti tanımsızdır.';

  @override
  String get errComplexPower => 'GERÇEL OLMAYAN KUVVET';

  @override
  String get errComplexPowerBody =>
      'Negatif bir taban ve tam sayı olmayan bir üs gerçel sayı vermez.';

  @override
  String get errTooLarge => 'SAYI ÇOK BÜYÜK';

  @override
  String get errTooLargeBody => 'Sonuç sınırı aştı. Başka bir işlem dene.';

  @override
  String get errNotAllowed => 'BU SEVİYEDE OLMAYAN OPERATÖR';

  @override
  String get errNotAllowedBody => 'Bu operatör bu seviyede kullanılamaz.';

  @override
  String get resultTrue => 'DOĞRU EŞİTLİK';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds sn\'de çözüldü';
  }

  @override
  String get resultLate => 'DOĞRU AMA SÜRE DOLDU';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · kontrol etmeden önce süre doldu';
  }

  @override
  String get revealedTitle => 'OLASI BİR ÇÖZÜM';

  @override
  String revealedDetail(String number) {
    return 'Bu sefer puan yok. $number tekrar denemen için çekilişte kalıyor.';
  }

  @override
  String get revealedDetailAdventure =>
      'Bu sefer yıldız yok. Etap tekrar denemen için yolda açık kalıyor.';

  @override
  String get revealedDetailDaily =>
      'Bu sefer puan yok. Yarın yeni bir plaka var.';

  @override
  String get revealedDetailRetry =>
      'Bu sefer puan yok. İstediğin zaman tekrar deneyebilirsin.';

  @override
  String get points => 'PUAN';

  @override
  String get total => 'TOPLAM';

  @override
  String achievementUnlocked(String title) {
    return 'Başarım: $title';
  }

  @override
  String get achievementBanner => 'BAŞARIM AÇILDI';

  @override
  String savedReplay(String number) {
    return '$number zaten çözdüklerin arasındaydı';
  }

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get saveError => 'Kaydedilemedi. Bağlantını kontrol et.';

  @override
  String get menu => 'MENÜ';

  @override
  String get nextNumber => 'SONRAKİ SAYI';

  @override
  String get historyEyebrow => 'GEÇMİŞİN';

  @override
  String get historyTitle => 'Çözülenler';

  @override
  String get historyLoading => 'GEÇMİŞİN YÜKLENİYOR…';

  @override
  String get solvedCount => 'ÇÖZÜLEN';

  @override
  String get skippedCount => 'ATLANAN';

  @override
  String get filterAll => 'Tümü';

  @override
  String get historyEmpty => 'Burada henüz çözülmüş sayı yok. Başlayalım mı?';

  @override
  String get historyError => 'Geçmişin yüklenemedi.';

  @override
  String get today => 'BUGÜN';

  @override
  String get yesterday => 'DÜN';

  @override
  String get latexCopied => 'LaTeX kopyalandı';

  @override
  String get lateTag => 'SÜRE DIŞI';

  @override
  String get skippedEmpty =>
      'Atlanan sayı yok. Bir sayıyı atladığında burada görünür, böylece tekrar deneyebilirsin.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez atlandı',
      one: 'bir kez atlandı',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'çözüm görüldü';

  @override
  String get tryAgain => 'DENE';

  @override
  String achievementsTitle(int count, int total) {
    return 'BAŞARIMLAR · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'açıldı';

  @override
  String get achievementLocked => 'kilitli';

  @override
  String get achFirstSolve => 'İlk plaka';

  @override
  String get achFirstSolveDesc => 'İlk sayını çöz.';

  @override
  String get achTenInTime => 'Saatten hızlı';

  @override
  String get achTenInTimeDesc => 'Süresi içinde 10 sayı çöz.';

  @override
  String get achBlind => 'Gözü kapalı';

  @override
  String get achBlindDesc => 'Canlı değerler olmadan bir sayı çöz.';

  @override
  String get achThreeStars => 'Zorlu ceviz';

  @override
  String get achThreeStarsDesc => '★3 bir sayı çöz.';

  @override
  String get achAllLevels => 'Tüm merdiven';

  @override
  String get achAllLevelsDesc => 'Her seviyede bir sayı çöz.';

  @override
  String get achStreak5 => 'Seri';

  @override
  String get achStreak5Desc => 'Süresi içinde ve ipucusuz art arda 5 tane çöz.';

  @override
  String get achDaily7 => 'Tam hafta';

  @override
  String get achDaily7Desc => '7 gün boyunca her gün bir plaka çöz.';

  @override
  String get achHundred => 'Yüzlük';

  @override
  String get achHundredDesc => '100 sayı çöz.';

  @override
  String get settingsEyebrow => 'TERCİHLER';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get theme => 'TEMA';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeHint =>
      'Sen başka bir tema seçene kadar cihazının temasını izler.';

  @override
  String get settingsGame => 'OYUN';

  @override
  String get settingsLiveValues => 'Canlı değerler';

  @override
  String get settingsLiveValuesHint =>
      'Kurarken = işaretinin iki tarafının değerini gösterir.';

  @override
  String get settingsHaptics => 'Titreşim';

  @override
  String get settingsReduceMotion => 'Hareketi azalt';

  @override
  String get settingsReduceMotionHint =>
      'İşaretlerin, kutlamanın ve ipuçlarının animasyonlarını kapatır.';

  @override
  String get settingsHints => 'İlk oyun eğitimi';

  @override
  String get settingsHintsHint =>
      'Bir sonraki oyunda tanıtımı (1 × 2 × 3 = 6) tekrar yapmak için aç.';

  @override
  String get seedColor => 'ANA RENK';

  @override
  String get pickColor => 'Renk seç';

  @override
  String get fontFamily => 'YAZI TİPİ';

  @override
  String get fontSize => 'YAZI BOYUTU';

  @override
  String get fontSample => 'Dört rakamı sırasıyla kullan.';

  @override
  String get sound => 'SES';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get music => 'Müzik';

  @override
  String get languageSection => 'DİL';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get accountTooltip => 'Hesabın';

  @override
  String get accountProfile => 'Profili gör';

  @override
  String get settingsReset => 'VARSAYILANLARA DÖN';

  @override
  String get settingsResetTitle => 'Varsayılan ayarlara dönülsün mü?';

  @override
  String get settingsResetBody =>
      'Tema, renk, yazı boyutu, oyun seçenekleri, ses ve dil varsayılana döner. İlerlemen, puanların ve rekorların kalır.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'E-posta';

  @override
  String get player => 'Oyuncu';

  @override
  String get settingsGroupPlayer => 'Oyuncu';

  @override
  String get settingsGroupAppearance => 'Görünüm';

  @override
  String get settingsGroupGame => 'Oyun';

  @override
  String get statDayStreak => 'ART ARDA GÜN';

  @override
  String get avatarCreate => 'Avatarımı oluştur';

  @override
  String get avatarYours => 'Avatarın';

  @override
  String get openProfile => 'Profilini aç';

  @override
  String get avatarTitle => 'Robotun';

  @override
  String get avatarPreview => 'Robotunun önizlemesi';

  @override
  String get avatarShuffle => 'KARIŞTIR';

  @override
  String get avatarSave => 'AVATARI KAYDET';

  @override
  String get avatarSaved => 'KAYDEDİLDİ';

  @override
  String get avatarSaveError =>
      'Avatarın şu anda kaydedilemedi. Biraz sonra tekrar dene.';

  @override
  String get avatarGroupHead => 'KAFA';

  @override
  String get avatarGroupTop => 'ÜST';

  @override
  String get avatarGroupEyes => 'GÖZLER';

  @override
  String get avatarGroupMouth => 'AĞIZ';

  @override
  String get avatarGroupSide => 'YANLAR';

  @override
  String get avatarGroupAcc => 'AKSESUARLAR';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'yuvarlatılmış',
      'square': 'kare',
      'capsule': 'kapsül',
      'round': 'yuvarlak',
      'octagon': 'sekizgen',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'yok',
      'antenna': 'anten',
      'twoAntennas': 'iki anten',
      'spring': 'yay',
      'heart': 'kalp',
      'propeller': 'pervane',
      'dome': 'kubbe',
      'crown': 'taç',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'yuvarlak',
      'lashes': 'kirpikli',
      'hearts': 'kalpler',
      'wink': 'göz kırpan',
      'sleepy': 'uykulu',
      'glasses': 'gözlük',
      'visor': 'vizör',
      'cyclops': 'tepegöz',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'gülümseme',
      'teeth': 'dişler',
      'open': 'açık',
      'wave': 'dalgalı',
      'grille': 'ızgara',
      'line': 'düz',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'yok',
      'bolts': 'cıvatalar',
      'headphones': 'kulaklık',
      'gears': 'dişliler',
      'rods': 'çubuklar',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'yok',
      'cheeks': 'yanaklar',
      'bowTie': 'papyon',
      'tie': 'kravat',
      'medal': 'madalya',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Nasıl oynanır';

  @override
  String get helpTabPlay => 'OYNA';

  @override
  String get helpTabOperators => 'OPERATÖRLER';

  @override
  String get helpTabScoring => 'PUANLAR';

  @override
  String get helpExample => 'ÖRNEK';

  @override
  String get helpExampleCaption => '1236 plakasıyla 1 × 2 × 3 = 6 yapılabilir.';

  @override
  String get helpKeys => 'KLAVYE';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter kontrol et · Esc atla · ← → imleci taşı · Ctrl+Z geri al · ⌫ sil · H ipucu\n+ − * / ^ = işaretler · ( ) parantez · | mutlak değer · [ ] aşağı yuvarla · $lb $rb yukarı yuvarla · ! faktöriyel · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ iki sayının arasına gelir. √, ∛ ve −x bir sayının ya da açılan parantezin önüne, ! ise arkasına gelir.';

  @override
  String get opAdd => 'Toplama';

  @override
  String get opSub => 'Çıkarma';

  @override
  String get opMul => 'Çarpma';

  @override
  String get opDiv => 'Bölme';

  @override
  String get opPow => 'Üs';

  @override
  String get opNeg => 'Ters işaret (işareti çevirir)';

  @override
  String get opSqrt => 'Karekök';

  @override
  String get opCbrt => 'Küpkök';

  @override
  String get opFact => 'Faktöriyel';

  @override
  String get opAbs => 'Mutlak değer';

  @override
  String get opFloor => 'Taban (aşağı yuvarlar)';

  @override
  String get opCeil => 'Tavan (yukarı yuvarlar)';

  @override
  String get lessonsTitle => 'Operatörleri öğren';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done / $total DERS';
  }

  @override
  String get lessonsIntro =>
      'Her ders, bir operatörle adım adım çözülen bir plaka gösterir. Sonra sıra sende, süre olmadan.';

  @override
  String get lessonDone => 'ders tamamlandı';

  @override
  String get lessonPrev => 'Önceki adım';

  @override
  String get lessonNext => 'Sonraki adım';

  @override
  String get lessonPlay => 'Oynat';

  @override
  String get lessonNowYou => 'ŞİMDİ SEN';

  @override
  String lessonStepStart(String number) {
    return '$number plakası: dört rakam, sırasıyla.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a ile $b arasına $op ($name) koyuyoruz.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op ($name) ekliyoruz.';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Son olarak $a ile $b arasına =: iki taraf da aynı değerde.';
  }

  @override
  String get help1 => 'Plakadaki dört rakamı göründükleri sırayla kullan.';

  @override
  String get help2 =>
      '= iki sayının arasına, yalnızca bir kez gelir ve iki tarafı ayırır.';

  @override
  String get help3 =>
      'Bir işareti iki sayı arasındaki boşluğa sürükle ya da önce boşluğa, sonra işarete dokun. Parantezler ve diğer çiftler iki parçadır: biri açar, biri kapatır. Bir işareti taşımak için sürükle; kaldırmak için işlemin dışına sürükle ya da ona dokunup ✕\'e bas.';

  @override
  String get help4 =>
      'İşlem hemen altında LaTeX olarak görünür, Kopyala kodu alır. Kontrol et iki tarafın eşit olup olmadığına bakar. Atla, bir çözüm görmek isteyip istemediğini sorar; istemezsen sayı başka bir gün geri gelir.';

  @override
  String get helpFraction =>
      'Tam sayı vermeyen bölme (5 ÷ 2 gibi) yalnızca Kolay\'da geçerlidir.';

  @override
  String get helpScoringTitle => 'PUANLAMA';

  @override
  String get helpScoringTime => 'SÜRE';

  @override
  String get helpScoringBaseCol => 'TABAN';

  @override
  String get helpScoringBase =>
      'Çözülen her sayı seviyenin taban puanını kazandırır.';

  @override
  String get helpScoringBonus =>
      'Süre bonusu: kontrol ettiğinde saatte kalan her 5 saniye için +1 puan.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Örnek: Orta\'da ($base taban), $seconds sn kalmışken kontrol etmek $total puan getirir.';
  }

  @override
  String get helpScoringLate =>
      'Süre dolsa da bitirebilirsin ve sayı çözülmüş sayılır, ama 0 puan getirir.';

  @override
  String get helpScoringReplay =>
      'Aynı seviyede zaten çözdüğün bir sayıyı tekrar oynamak yeniden puan getirmez.';

  @override
  String get helpScoringHints =>
      'İpuçları: 1. ipucu = işaretinin yerini gösterir (puanın 2/3\'ü kalır), 2. ipucu bir işareti ve yerini gösterir (1/3), 3. ipucu çözümü açar (0 puan; sayı tekrar çekilişe girer).';

  @override
  String get helpScoringBlind =>
      'Körlemesine: tüm sayıyı canlı değerler kapalıyken oynarsan puanlar 1,25 ile çarpılır.';

  @override
  String get helpScoringCombo =>
      'Kombo: süresi içinde ve ipucusuz art arda her doğru cevap +%10 ekler (en fazla +%50). Atlamak komboyu sıfırlar.';

  @override
  String get helpDayStreak =>
      'Art arda günler: serinin büyümesi için her gün, herhangi bir modda, en az bir plaka çöz. Çözümü görmek sayılmaz.';

  @override
  String get helpScoringPractice => 'Alıştırma ve dersler puan getirmez.';

  @override
  String helpScoringPause(int seconds) {
    return 'Her sayı için $seconds sn\'lik bir duraklatma hakkın var; duraklatıldığında saat durur ve işlem gizlenir.';
  }

  @override
  String get helpGotIt => 'ANLADIM';

  @override
  String get homePage => 'Ana sayfa';

  @override
  String get adventureCurrent => 'şu anki';

  @override
  String adventureCollapse(String level) {
    return '$level daralt';
  }

  @override
  String adventureExpand(String level) {
    return '$level göster';
  }

  @override
  String adventureStage(int number) {
    return 'Etap $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Önceki seviyede $count etap bitince açılır.';
  }

  @override
  String get adventureLockedStage => 'Bu etap öncekileri bitirince açılır.';

  @override
  String get adventureStarsRule =>
      'çözersen ★, süresi içinde ve ipucusuz ★★, sürenin en az yarısı kalmışken ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'Maceranın ilk $count etabında süre sınırı yok: süre ölçülür ama hiç bitmez.';
  }

  @override
  String adventureContinue(int number) {
    return 'ETAP $number İLE DEVAM ET';
  }

  @override
  String get adventureAllDone => 'Bütün yolu bitirdin!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıldız',
      one: '1 yıldız',
      zero: 'Yıldız yok',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'SONRAKİ ETAP';

  @override
  String get adventureTrail => 'YOL';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Etap $number, plaka $plate, $state';
  }

  @override
  String get adventureStateDone => 'tamamlandı';

  @override
  String get adventureStateOpen => 'açık';

  @override
  String get adventureStateLocked => 'kilitli';

  @override
  String get adventureOps => 'operatörler';

  @override
  String get challengeClockTitle => 'Zamana karşı';

  @override
  String get challengeClockTag => '3 DK';

  @override
  String get challengeClockDesc =>
      '3 dakikada olabildiğince çok plaka çöz. Atlamak 10 saniyeye mal olur. Her yeni basamak +10 sn verir.';

  @override
  String get challengeRestrictedTitle => 'Kısıtlamalı';

  @override
  String get challengeRestrictedTag => 'EK KURAL';

  @override
  String get challengeRestrictedDesc =>
      'Her plaka bir kuralla gelir: + yok, = sabit, zorunlu bir operatör… 3 canın var.';

  @override
  String get challengeLadder =>
      'İki meydan okuma da Kolay\'da başlar ve her 3 doğru cevapta bir basamak çıkarak Zor\'a kadar gider. İpucu ve duraklatma yok.';

  @override
  String get challengeRecord => 'REKOR';

  @override
  String get challengePlays => 'OYUN';

  @override
  String get challengePlay => 'OYNA';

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
    return 'basamak $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count can',
      one: '1 can',
      zero: 'can yok',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'ATLA −$seconds sn';
  }

  @override
  String get runSkipLife => 'ATLA −♥';

  @override
  String get ruleTitle => 'PLAKA KURALI';

  @override
  String ruleForbid(String op) {
    return 'Bu plakada $op kullanamazsın.';
  }

  @override
  String ruleRequire(String op) {
    return 'Bu plakada işlem $op içermeli.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Bu plakada = işareti $a ile $b arasında olmalı.';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op yok';
  }

  @override
  String get ruleBroken => 'Doğru ama kuralı bozuyor';

  @override
  String get runRight => 'DOĞRU!';

  @override
  String get runRightDetail => 'Sonraki plaka birazdan geliyor.';

  @override
  String runStepUp(int step, int seconds) {
    return '$step. basamağa çıktın ve saate $seconds sn eklendi.';
  }

  @override
  String get runPlateLost => 'PLAKA KAYBEDİLDİ';

  @override
  String get runPlateLostDetail =>
      'Bir can kaybettin. İşte kurala uyan bir çözüm.';

  @override
  String get runOverClock => 'SÜRE DOLDU';

  @override
  String get runOverLives => 'CANLAR BİTTİ';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka çözüldü',
      one: '1 plaka çözüldü',
      zero: 'Hiç plaka çözülmedi',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'YENİ REKOR!';

  @override
  String runBest(int count) {
    return 'Rekor: $count';
  }

  @override
  String get runPlayAgain => 'TEKRAR OYNA';

  @override
  String get runNextPlate => 'SONRAKİ PLAKA';

  @override
  String get runLastSolution => 'Son plakanın bir çözümü:';

  @override
  String get coverHaveAccount => 'Hesabın var mı?';

  @override
  String get coverSignIn => 'Giriş yap';

  @override
  String get loginGuest => 'Misafir olarak devam et';

  @override
  String get guestError => 'Misafir olarak başlanamadı. Lütfen tekrar dene.';

  @override
  String get guest => 'Misafir';

  @override
  String get guestSubtitle => 'İlerleme yalnızca bu cihazda kayıtlı';

  @override
  String get guestCreateAccount => 'Hesap oluştur';

  @override
  String get guestSignOutTitle => 'Misafir modundan çıkılsın mı?';

  @override
  String get guestSignOutBody =>
      'Misafir ilerlemen kaybolacak. Korumak için önce bir hesap oluştur.';

  @override
  String get guestSignOutConfirm => 'Çık ve ilerlemeyi kaybet';

  @override
  String get remindTitle => 'İlerlemeni kaydet';

  @override
  String get remindFirstGame =>
      'Hoşuna gitti mi? Çözdüğün sayıları saklamak ve her cihazda oynamak için bir hesap oluştur.';

  @override
  String get remindFirstAchievement =>
      'İlk başarım! Misafirken yalnızca bu cihazda duruyor. Kaybetmemek için bir hesap oluştur.';

  @override
  String remindSolved(int n) {
    return 'Şimdiden $n plaka çözdün! Bu ilerlemeyi kaybetmemek için bir hesap oluştur.';
  }

  @override
  String get remindLater => 'Şimdi değil';

  @override
  String get linkTitle => 'Hesap oluştur';

  @override
  String get linkBody => 'Misafirken yaptığın her şey yeni hesaba aktarılır.';

  @override
  String get linkGoogle => 'Google ile devam et';

  @override
  String get linkEmail => 'E-posta';

  @override
  String get linkPassword => 'Şifre';

  @override
  String get linkSubmit => 'E-postayla hesap oluştur';

  @override
  String get linkDone => 'Hesap oluşturuldu! İlerlemen kaydedildi.';

  @override
  String get linkExistsTitle => 'Bu hesap zaten var';

  @override
  String get linkExistsBody =>
      'Bu hesaba giriş yapmak bu cihazdaki misafir ilerlemesini siler.';

  @override
  String get linkExistsConfirm => 'Yine de giriş yap';

  @override
  String get linkWeakPassword => 'Şifre en az 6 karakter olmalı.';

  @override
  String get linkInvalidEmail => 'Geçersiz e-posta.';

  @override
  String get linkWrongPassword => 'Bu hesabın şifresi yanlış.';

  @override
  String get linkError => 'Hesap oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get save => 'Kaydet';

  @override
  String get accountEditName => 'Adı değiştir';

  @override
  String get accountNameLabel => 'Ad';

  @override
  String get accountNameEmpty => 'Bir ad yaz.';

  @override
  String get accountNameSaved => 'Ad güncellendi.';

  @override
  String get accountChangePassword => 'Şifreyi değiştir';

  @override
  String get accountCurrentPassword => 'Mevcut şifre';

  @override
  String get accountNewPassword => 'Yeni şifre';

  @override
  String get accountPasswordSaved => 'Şifre değiştirildi.';

  @override
  String get accountWrongPassword => 'Mevcut şifren yanlış.';

  @override
  String get accountTooManyAttempts =>
      'Art arda çok fazla deneme yapıldı. Biraz bekle ve tekrar dene.';

  @override
  String get accountPasswordError =>
      'Şifre değiştirilemedi. Lütfen tekrar dene.';

  @override
  String get accountForgotPassword => 'Şifremi unuttum';

  @override
  String accountResetSent(String email) {
    return 'Yeni şifre belirlemen için $email adresine bir bağlantı gönderdik.';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a ile $b arasındaki boşluk';
  }

  @override
  String slotStart(int a) {
    return '$a öncesindeki boşluk';
  }

  @override
  String slotEnd(int a) {
    return '$a sonrasındaki boşluk';
  }

  @override
  String get verifyMissingSign => 'BİR İŞARET EKSİK';

  @override
  String verifyUnclosed(String sign) {
    return '$sign KAPANMADI';
  }

  @override
  String verifyStray(String sign) {
    return 'FAZLADAN $sign';
  }

  @override
  String get verifyMissingEquals => '= EKSİK';

  @override
  String get paletteOps => 'İŞLEMLER';

  @override
  String get paletteFunctions => 'FONKSİYONLAR';

  @override
  String get paletteBrackets => 'AÇ VE KAPAT';

  @override
  String get tipOpenParen => 'Açılan parantez';

  @override
  String get tipCloseParen => 'Kapanan parantez';

  @override
  String tipOpen(String name) {
    return 'Açar · $name';
  }

  @override
  String tipClose(String name) {
    return 'Kapatır · $name';
  }

  @override
  String get paletteCarryHint => 'işlemdeki bir boşluğa dokun';

  @override
  String get paletteSlotHint => 'bir işaret seç';

  @override
  String get paletteSignHint => 'değiştirmek için başka bir işaret seç';

  @override
  String get treeTitle => 'AĞAÇ';

  @override
  String get showTree => 'Ağacı göster';

  @override
  String get dropNowhere => 'Bu işaret oraya uymuyor.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Şimdi $a ile $b arasındaki boşluğa dokun.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first ve $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a ile $b arasına $op gelir ve o kısım parantez içindedir.';
  }

  @override
  String get settingsAbout => 'HAKKINDA';

  @override
  String get helpPrecedence =>
      'İşlem bilinen sırayı izler: önce xʸ, sonra × ve ÷, en son + ve −. Bir kısmı önce yapmak için onu paranteze al.';
}
