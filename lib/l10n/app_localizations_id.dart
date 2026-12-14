// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Suara aktif';

  @override
  String get soundOff => 'Suara mati';

  @override
  String get navHome => 'Beranda';

  @override
  String get navHistory => 'Terpecahkan';

  @override
  String get navGame => 'Permainan';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get notFound => 'Halaman tidak ditemukan.';

  @override
  String get back => 'Kembali';

  @override
  String get cancel => 'Batal';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Coba lagi';

  @override
  String get coverTagline =>
      'Pakai empat angka pelat secara berurutan untuk menyusun persamaan yang benar.';

  @override
  String get coverTap => 'KETUK UNTUK MULAI';

  @override
  String get loginSubtitle =>
      'Masuk untuk menyimpan angka yang sudah kamu pecahkan.';

  @override
  String get loginTeam => 'TIM';

  @override
  String loginMember(int n) {
    return 'ANGGOTA $n';
  }

  @override
  String get loginCredit => 'Permainan karya Prof. Walter A. Carnielli';

  @override
  String get loginOr => 'ATAU';

  @override
  String get loginGoogle => 'Masuk dengan Google';

  @override
  String get loginGoogleError => 'Gagal masuk dengan Google. Coba lagi.';

  @override
  String greeting(String name, int points) {
    return 'HAI, $name · $points POIN';
  }

  @override
  String stepOf(int step, int total) {
    return 'LANGKAH $step DARI $total';
  }

  @override
  String get modeQuestion => 'Mau main dengan cara apa?';

  @override
  String get modeEducational => 'Belajar';

  @override
  String get modeEducationalDesc =>
      'Contoh yang diselesaikan langkah demi langkah untuk mengenal operator.';

  @override
  String get modeRandom => 'Acak';

  @override
  String get modeRandomDesc => 'Angka diambil dari yang belum kamu pecahkan.';

  @override
  String get modeSpecific => 'Angka pilihan';

  @override
  String get modeSpecificDesc =>
      'Kamu ketik sendiri angka 4 digit yang ingin dipecahkan.';

  @override
  String get modeChallenges => 'Tantangan';

  @override
  String get modeChallengesDesc =>
      'Main melawan waktu atau dengan aturan tambahan di setiap pelat, dan coba pecahkan rekormu.';

  @override
  String get modeAdventure => 'Petualangan';

  @override
  String get modeAdventureDesc =>
      'Semua pelat dalam satu jalur, dari Mudah sampai Sulit. Setiap tahap bernilai hingga 3 bintang.';

  @override
  String get modeDaily => 'Pelat hari ini';

  @override
  String get modeDailyDesc =>
      'Setiap hari ada angka baru yang sama untuk semua orang, dan kamu bebas memakai waktu.';

  @override
  String get dailyAlreadyPlayed =>
      'Kamu sudah memainkan pelat hari ini. Kembali besok untuk yang baru!';

  @override
  String get dailyCopy => 'SALIN HASIL';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString orang sudah main hari ini',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Belum ada yang main hari ini';

  @override
  String dailyDoneIn(String time) {
    return 'Selesai dalam $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Lebih baik dari $percent% pemain';
  }

  @override
  String get dailyFirstToday => 'Kamu yang pertama main hari ini';

  @override
  String get dailyMissedTitle => 'Belum kali ini';

  @override
  String get dailyComeBack => 'Besok ada pelat baru';

  @override
  String get dailyShare => 'BAGIKAN';

  @override
  String get dailyTimer => 'tanpa batas waktu untuk pelat ini';

  @override
  String get dailyShareMissed => 'belum terpecahkan';

  @override
  String get dailyYourSolution => 'SOLUSIMU';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari berturut-turut',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'tanpa lihat';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count petunjuk',
      zero: 'tanpa petunjuk',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'SEGERA HADIR';

  @override
  String get continueLabel => 'LANJUT';

  @override
  String modeLabel(String mode) {
    return 'MODE: $mode';
  }

  @override
  String get chooseLevel => 'Pilih tingkat';

  @override
  String get levelEasy => 'Mudah';

  @override
  String get levelIntermediate => 'Menengah';

  @override
  String get levelAdvanced => 'Lanjut';

  @override
  String get levelHard => 'Sulit';

  @override
  String get levelEasyShort => 'Mudah';

  @override
  String get levelIntermediateShort => 'Meneng.';

  @override
  String get levelAdvancedShort => 'Lanjut';

  @override
  String get levelHardShort => 'Sulit';

  @override
  String get levelEasyNote =>
      'Satu-satunya tingkat yang menerima pembagian tidak bulat (5 ÷ 2).';

  @override
  String get levelIntermediateNote =>
      'Pembagian harus menghasilkan bilangan bulat.';

  @override
  String get levelAdvancedNote => 'Tanpa akar pangkat tiga dan tanpa pangkat.';

  @override
  String get levelHardNote => 'Hanya empat operasi dan nilai mutlak.';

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
    return '$seconds dtk per angka';
  }

  @override
  String levelBasePoints(int points) {
    return '$points poin dasar';
  }

  @override
  String get fourDigitNumber => 'ANGKA 4 DIGIT';

  @override
  String get typeFourDigits => 'Ketik 4 digitnya.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number tidak punya solusi di $level. Coba: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number tidak punya solusi di tingkat mana pun. Pilih angka lain.';
  }

  @override
  String get start => 'MULAI';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total terpecahkan';
  }

  @override
  String get practiceMode => 'Latihan (tanpa waktu)';

  @override
  String get practiceModeHint =>
      'Main sesuai kecepatanmu. Tanpa poin dan tidak masuk riwayat.';

  @override
  String get practiceShort => 'latihan';

  @override
  String get practiceTimer => 'tanpa waktu';

  @override
  String pointsShort(int points) {
    return '$points poin';
  }

  @override
  String get hintStart =>
      'Seret tanda ke ruang di antara dua angka, atau ketuk ruangnya lalu pilih tanda. Untuk menghapus tanda, seret keluar dari hitungan.';

  @override
  String gapLabel(int n) {
    return 'ruang $n';
  }

  @override
  String get removeOperator => 'Hapus tanda';

  @override
  String hintTitle(int n) {
    return 'PETUNJUK $n DARI 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Tanda = ada di antara $a dan $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Di antara $a dan $b ada $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Petunjuk $n (memakan 1/3 poin)';
  }

  @override
  String get hintTooltipReveal => 'Tampilkan solusi (tanpa poin)';

  @override
  String get hintRevealTitle => 'TAMPILKAN SOLUSI?';

  @override
  String get hintRevealBody =>
      'Angka ini berakhir tanpa poin dan kembali ke undian supaya bisa kamu coba lagi lain hari.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'sisa $seconds detik';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Seret × ke ruang di antara $a dan $b.';
  }

  @override
  String get tutorialLinkThree => 'Sekarang satu × lagi di antara 2 dan 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 hasilnya 6. Bawa = ke ruang di antara 3 dan 6.';

  @override
  String get tutorialVerify => '6 = 6! Ketuk Periksa untuk memastikan.';

  @override
  String get tutorialOffScript =>
      'Silakan bereksperimen! Untuk mengikuti tutorial, pakai ↶ urungkan untuk mundur satu langkah.';

  @override
  String get tutorialSkip => 'LEWATI TUTORIAL';

  @override
  String get liveValuesShow => 'Tampilkan nilai langsung';

  @override
  String get liveValuesHide => 'Sembunyikan nilai langsung';

  @override
  String get toggleParens => 'Tanda kurung';

  @override
  String get undo => 'Urungkan';

  @override
  String get skip => 'LEWATI';

  @override
  String get skipTitle => 'LEWATI ANGKA INI?';

  @override
  String get skipBody =>
      'Mau lihat solusinya? Kalau tidak, kami tidak membuka apa pun: angka kembali ke undian dan bisa kamu coba lain hari.';

  @override
  String get skipBodyAdventure =>
      'Mau lihat solusinya? Kalau tidak, kami tidak membuka apa pun: tahap tetap terbuka di jalur dan bisa kamu coba nanti.';

  @override
  String get skipBodyDaily =>
      'Mau lihat solusinya? Melewati mengakhiri percobaan hari ini; besok ada pelat baru.';

  @override
  String get skipBodyRetry =>
      'Mau lihat solusinya? Kalau tidak, kami tidak membuka apa pun dan kamu bisa mencoba lagi kapan saja.';

  @override
  String get close => 'Tutup';

  @override
  String get skipYes => 'YA, TUNJUKKAN';

  @override
  String get skipNo => 'TIDAK, LEWATI SAJA';

  @override
  String get seeSolutionShort => 'SOLUSI';

  @override
  String get verify => 'PERIKSA';

  @override
  String get fixError => 'PERBAIKI KESALAHAN';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Tersalin!';

  @override
  String get pause => 'Jeda';

  @override
  String get pausedTitle => 'DIJEDA';

  @override
  String get pausedBody => 'Hitungan disembunyikan selama jeda.';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get timeUp => 'waktu habis';

  @override
  String get loadingNumber => 'MENGUNDI ANGKA…';

  @override
  String get allSolvedCatalog =>
      'Untuk sekarang semua angka di tingkat ini sudah kamu pecahkan! Coba tingkat lain atau ketik angka di mode Angka pilihan.';

  @override
  String get alreadySolved =>
      'Angka ini sudah kamu pecahkan di tingkat ini. Kamu bisa main lagi, tapi tanpa poin.';

  @override
  String get noGame => 'Tidak ada permainan yang berjalan.';

  @override
  String get newGame => 'PERMAINAN BARU';

  @override
  String get infoNumber => 'ANGKA';

  @override
  String get infoDigits => 'DIGIT';

  @override
  String get infoMode => 'MODE';

  @override
  String get infoLevel => 'TINGKAT';

  @override
  String get wrongTitle => 'PERSAMAAN SALAH';

  @override
  String wrongBody(String left, String right) {
    return 'Sisi kiri bernilai $left dan sisi kanan $right. Sesuaikan lalu coba lagi.';
  }

  @override
  String get errDivisionByZero => 'PEMBAGIAN DENGAN NOL';

  @override
  String get errDivisionByZeroBody =>
      'Tidak bisa membagi dengan nol. Ganti tanda yang disorot.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'PEMBAGIAN TIDAK BULAT: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Di tingkat $level, setiap pembagian harus menghasilkan bilangan bulat. Ganti tanda yang disorot atau tanda kurungnya.';
  }

  @override
  String get errFactorialDomain => 'FAKTORIAL TIDAK VALID';

  @override
  String get errFactorialDomainBody =>
      'Faktorial hanya berlaku untuk bilangan bulat mulai dari 0.';

  @override
  String get errFactorialTooLarge => 'FAKTORIAL TERLALU BESAR';

  @override
  String get errFactorialTooLargeBody =>
      'Pakai faktorial paling besar sampai 20!.';

  @override
  String get errEvenRoot => 'AKAR BILANGAN NEGATIF';

  @override
  String get errEvenRootBody =>
      'Akar kuadrat bilangan negatif bukan bilangan real.';

  @override
  String get errZeroNegPower => 'NOL PANGKAT NEGATIF';

  @override
  String get errZeroNegPowerBody => '0 pangkat negatif tidak terdefinisi.';

  @override
  String get errComplexPower => 'PANGKAT TIDAK REAL';

  @override
  String get errComplexPowerBody =>
      'Basis negatif dengan pangkat tidak bulat tidak menghasilkan bilangan real.';

  @override
  String get errTooLarge => 'ANGKA TERLALU BESAR';

  @override
  String get errTooLargeBody => 'Hasilnya melewati batas. Coba hitungan lain.';

  @override
  String get errNotAllowed => 'OPERATOR TIDAK ADA DI TINGKAT INI';

  @override
  String get errNotAllowedBody => 'Operator ini tidak tersedia di tingkat ini.';

  @override
  String get resultTrue => 'PERSAMAAN BENAR';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · selesai dalam $seconds dtk';
  }

  @override
  String get resultLate => 'BENAR, TAPI WAKTU HABIS';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · waktu habis sebelum diperiksa';
  }

  @override
  String get revealedTitle => 'SALAH SATU SOLUSI';

  @override
  String revealedDetail(String number) {
    return 'Kali ini tanpa poin. $number tetap di undian supaya bisa kamu coba lagi.';
  }

  @override
  String get revealedDetailAdventure =>
      'Kali ini tanpa bintang. Tahap tetap terbuka di jalur supaya bisa kamu coba lagi.';

  @override
  String get revealedDetailDaily =>
      'Kali ini tanpa poin. Besok ada pelat baru.';

  @override
  String get revealedDetailRetry =>
      'Kali ini tanpa poin. Kamu bisa mencoba lagi kapan saja.';

  @override
  String get points => 'POIN';

  @override
  String get total => 'TOTAL';

  @override
  String achievementUnlocked(String title) {
    return 'Pencapaian: $title';
  }

  @override
  String get achievementBanner => 'PENCAPAIAN TERBUKA';

  @override
  String savedReplay(String number) {
    return '$number sudah ada di daftar angka terpecahkanmu';
  }

  @override
  String get saving => 'Menyimpan…';

  @override
  String get saveError => 'Gagal menyimpan. Periksa koneksimu.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'ANGKA BERIKUTNYA';

  @override
  String get historyEyebrow => 'RIWAYATMU';

  @override
  String get historyTitle => 'Terpecahkan';

  @override
  String get historyLoading => 'MEMUAT RIWAYATMU…';

  @override
  String get solvedCount => 'TERPECAHKAN';

  @override
  String get skippedCount => 'DILEWATI';

  @override
  String get filterAll => 'Semua';

  @override
  String get historyEmpty =>
      'Belum ada angka terpecahkan di sini. Mulai sekarang?';

  @override
  String get historyError => 'Riwayatmu gagal dimuat.';

  @override
  String get today => 'HARI INI';

  @override
  String get yesterday => 'KEMARIN';

  @override
  String get latexCopied => 'LaTeX tersalin';

  @override
  String get lateTag => 'LEWAT WAKTU';

  @override
  String get skippedEmpty =>
      'Tidak ada angka yang dilewati. Kalau kamu melewati satu, angkanya muncul di sini supaya bisa dicoba lagi.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dilewati $count kali',
      one: 'dilewati sekali',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'solusi sudah dilihat';

  @override
  String get tryAgain => 'COBA';

  @override
  String achievementsTitle(int count, int total) {
    return 'PENCAPAIAN · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'terbuka';

  @override
  String get achievementLocked => 'terkunci';

  @override
  String get achFirstSolve => 'Pelat pertama';

  @override
  String get achFirstSolveDesc => 'Pecahkan angka pertamamu.';

  @override
  String get achTenInTime => 'Mengalahkan waktu';

  @override
  String get achTenInTimeDesc => 'Pecahkan 10 angka tepat waktu.';

  @override
  String get achBlind => 'Mata tertutup';

  @override
  String get achBlindDesc => 'Pecahkan angka tanpa nilai langsung.';

  @override
  String get achThreeStars => 'Tulang keras';

  @override
  String get achThreeStarsDesc => 'Pecahkan angka ★3.';

  @override
  String get achAllLevels => 'Semua anak tangga';

  @override
  String get achAllLevelsDesc => 'Pecahkan satu angka di setiap tingkat.';

  @override
  String get achStreak5 => 'Beruntun';

  @override
  String get achStreak5Desc =>
      'Jawab 5 berturut-turut, tepat waktu dan tanpa petunjuk.';

  @override
  String get achDaily7 => 'Seminggu penuh';

  @override
  String get achDaily7Desc =>
      'Pecahkan satu pelat setiap hari selama 7 hari berturut-turut.';

  @override
  String get achHundred => 'Seratus';

  @override
  String get achHundredDesc => 'Pecahkan 100 angka.';

  @override
  String get settingsEyebrow => 'PREFERENSI';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get theme => 'TEMA';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeHint =>
      'Mengikuti tema perangkatmu sampai kamu memilih yang lain.';

  @override
  String get settingsGame => 'PERMAINAN';

  @override
  String get settingsLiveValues => 'Nilai langsung';

  @override
  String get settingsLiveValuesHint =>
      'Menunjukkan nilai tiap sisi = selagi kamu menyusun.';

  @override
  String get settingsHaptics => 'Getaran';

  @override
  String get settingsReduceMotion => 'Kurangi gerakan';

  @override
  String get settingsReduceMotionHint =>
      'Mematikan animasi tanda, perayaan, dan petunjuk.';

  @override
  String get settingsHints => 'Tutorial permainan pertama';

  @override
  String get settingsHintsHint =>
      'Nyalakan untuk mengulang panduan (1 × 2 × 3 = 6) di permainan berikutnya.';

  @override
  String get seedColor => 'WARNA DASAR';

  @override
  String get pickColor => 'Pilih warna';

  @override
  String get fontFamily => 'JENIS HURUF';

  @override
  String get fontSize => 'UKURAN TEKS';

  @override
  String get fontSample => 'Pakai empat angka secara berurutan.';

  @override
  String get sound => 'SUARA';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get music => 'Musik';

  @override
  String get languageSection => 'BAHASA';

  @override
  String get signOut => 'Keluar';

  @override
  String get accountTooltip => 'Akunmu';

  @override
  String get accountProfile => 'Lihat profil';

  @override
  String get settingsReset => 'KEMBALIKAN BAWAAN';

  @override
  String get settingsResetTitle => 'Kembalikan pengaturan bawaan?';

  @override
  String get settingsResetBody =>
      'Tema, warna, ukuran teks, opsi permainan, suara, dan bahasa kembali ke bawaan. Kemajuan, poin, dan rekormu tetap ada.';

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
  String get settingsGroupGame => 'Permainan';

  @override
  String get statDayStreak => 'HARI BERTURUT-TURUT';

  @override
  String get avatarCreate => 'Buat avatarku';

  @override
  String get avatarYours => 'Avatarmu';

  @override
  String get openProfile => 'Buka profilmu';

  @override
  String get avatarTitle => 'Robotmu';

  @override
  String get avatarPreview => 'Pratinjau robotmu';

  @override
  String get avatarShuffle => 'ACAK';

  @override
  String get avatarSave => 'SIMPAN AVATAR';

  @override
  String get avatarSaved => 'TERSIMPAN';

  @override
  String get avatarSaveError =>
      'Avatarmu belum bisa disimpan sekarang. Coba lagi sebentar lagi.';

  @override
  String get avatarGroupHead => 'KEPALA';

  @override
  String get avatarGroupTop => 'ATAS';

  @override
  String get avatarGroupEyes => 'MATA';

  @override
  String get avatarGroupMouth => 'MULUT';

  @override
  String get avatarGroupSide => 'SAMPING';

  @override
  String get avatarGroupAcc => 'AKSESORI';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'membulat',
      'square': 'kotak',
      'capsule': 'kapsul',
      'round': 'bulat',
      'octagon': 'segi delapan',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'tidak ada',
      'antenna': 'antena',
      'twoAntennas': 'dua antena',
      'spring': 'pegas',
      'heart': 'hati',
      'propeller': 'baling-baling',
      'dome': 'kubah',
      'crown': 'mahkota',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'bulat',
      'lashes': 'bulu mata',
      'hearts': 'hati',
      'wink': 'mengedip',
      'sleepy': 'mengantuk',
      'glasses': 'kacamata',
      'visor': 'visor',
      'cyclops': 'kiklop',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'senyum',
      'teeth': 'gigi kecil',
      'open': 'terbuka',
      'wave': 'bergelombang',
      'grille': 'kisi',
      'line': 'lurus',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'tidak ada',
      'bolts': 'baut',
      'headphones': 'headphone',
      'gears': 'roda gigi',
      'rods': 'batang',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'tidak ada',
      'cheeks': 'pipi',
      'bowTie': 'dasi kupu-kupu',
      'tie': 'dasi',
      'medal': 'medali',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Cara bermain';

  @override
  String get helpTabPlay => 'BERMAIN';

  @override
  String get helpTabOperators => 'OPERATOR';

  @override
  String get helpTabScoring => 'POIN';

  @override
  String get helpExample => 'CONTOH';

  @override
  String get helpExampleCaption =>
      'Dengan pelat 1236 kamu bisa membuat 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'KEYBOARD';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter periksa · Esc lewati · ← → geser kursor · Ctrl+Z urungkan · ⌫ hapus · H petunjuk\n+ − * / ^ = tanda · ( ) kurung · | nilai mutlak · [ ] bulatkan ke bawah · $lb $rb bulatkan ke atas · ! faktorial · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ ada di antara dua angka. √, ∛, dan −x ada sebelum angka atau kurung buka, dan ! ada sesudahnya.';

  @override
  String get opAdd => 'Penjumlahan';

  @override
  String get opSub => 'Pengurangan';

  @override
  String get opMul => 'Perkalian';

  @override
  String get opDiv => 'Pembagian';

  @override
  String get opPow => 'Pangkat';

  @override
  String get opNeg => 'Lawan (membalik tanda)';

  @override
  String get opSqrt => 'Akar kuadrat';

  @override
  String get opCbrt => 'Akar pangkat tiga';

  @override
  String get opFact => 'Faktorial';

  @override
  String get opAbs => 'Nilai mutlak';

  @override
  String get opFloor => 'Pembulatan ke bawah';

  @override
  String get opCeil => 'Pembulatan ke atas';

  @override
  String get lessonsTitle => 'Pelajari operatornya';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done DARI $total PELAJARAN';
  }

  @override
  String get lessonsIntro =>
      'Setiap pelajaran menunjukkan pelat yang diselesaikan langkah demi langkah dengan satu operator. Lalu giliranmu, tanpa waktu.';

  @override
  String get lessonDone => 'pelajaran selesai';

  @override
  String get lessonPrev => 'Langkah sebelumnya';

  @override
  String get lessonNext => 'Langkah berikutnya';

  @override
  String get lessonPlay => 'Putar';

  @override
  String get lessonNowYou => 'GILIRANMU';

  @override
  String lessonStepStart(String number) {
    return 'Pelat $number: empat angka, berurutan.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Kita taruh $op ($name) di antara $a dan $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Kita tambahkan $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Terakhir, = di antara $a dan $b: kedua sisi bernilai sama.';
  }

  @override
  String get help1 => 'Pakai empat angka pelat sesuai urutan munculnya.';

  @override
  String get help2 =>
      'Tanda = ada di antara dua angka, hanya sekali, dan memisahkan dua sisi.';

  @override
  String get help3 =>
      'Seret tanda ke ruang di antara dua angka, atau ketuk ruangnya lalu tandanya. Tanda kurung dan pasangan lain terdiri dari dua bagian, satu untuk membuka dan satu untuk menutup. Seret tanda untuk memindahkannya; untuk menghapusnya, seret keluar dari hitungan atau ketuk tandanya lalu ✕.';

  @override
  String get help4 =>
      'Hitungan muncul dalam LaTeX tepat di bawahnya, dan Salin mengambil kodenya. Periksa mengecek apakah kedua sisi sama. Lewati menanyakan apakah kamu mau melihat solusi; kalau tidak, angka kembali lain hari.';

  @override
  String get helpFraction =>
      'Pembagian dengan hasil tidak bulat (seperti 5 ÷ 2) hanya boleh di tingkat Mudah.';

  @override
  String get helpScoringTitle => 'PENILAIAN';

  @override
  String get helpScoringTime => 'WAKTU';

  @override
  String get helpScoringBaseCol => 'DASAR';

  @override
  String get helpScoringBase =>
      'Setiap angka yang terpecahkan bernilai poin dasar tingkatnya.';

  @override
  String get helpScoringBonus =>
      'Bonus waktu: +1 poin untuk setiap 5 detik yang tersisa saat kamu memeriksa.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Contoh: di Menengah ($base dasar), memeriksa dengan sisa $seconds dtk memberi $total poin.';
  }

  @override
  String get helpScoringLate =>
      'Kalau waktu habis, kamu tetap bisa menyelesaikan dan angkanya dihitung terpecahkan, tapi bernilai 0 poin.';

  @override
  String get helpScoringReplay =>
      'Mengulang angka yang sudah kamu pecahkan di tingkat yang sama tidak memberi poin lagi.';

  @override
  String get helpScoringHints =>
      'Petunjuk: ke-1 menunjukkan letak = (kamu tetap dapat 2/3 poin), ke-2 menunjukkan satu tanda dan letaknya (1/3), ke-3 membuka solusi (0 poin; angka kembali ke undian).';

  @override
  String get helpScoringBlind =>
      'Tanpa lihat: memainkan seluruh angka dengan nilai langsung mati mengalikan poin dengan 1,25.';

  @override
  String get helpScoringCombo =>
      'Kombo: setiap jawaban benar beruntun, tepat waktu dan tanpa petunjuk, menambah +10% (hingga +50%). Melewati mengulang kombo dari nol.';

  @override
  String get helpDayStreak =>
      'Hari berturut-turut: pecahkan setidaknya satu pelat sehari, di mode apa pun, supaya rangkaianmu bertambah. Melihat solusi tidak dihitung.';

  @override
  String get helpScoringPractice => 'Latihan dan pelajaran tidak memberi poin.';

  @override
  String helpScoringPause(int seconds) {
    return 'Kamu punya satu jeda $seconds dtk per angka; selama jeda waktu berhenti dan hitungan disembunyikan.';
  }

  @override
  String get helpGotIt => 'MENGERTI';

  @override
  String get homePage => 'Halaman utama';

  @override
  String get adventureCurrent => 'saat ini';

  @override
  String adventureCollapse(String level) {
    return 'Ciutkan $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Tampilkan $level';
  }

  @override
  String adventureStage(int number) {
    return 'Tahap $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Terbuka setelah $count tahap selesai di tingkat sebelumnya.';
  }

  @override
  String get adventureLockedStage =>
      'Tahap ini terbuka setelah kamu menyelesaikan yang sebelumnya.';

  @override
  String get adventureStarsRule =>
      '★ kalau terpecahkan, ★★ tepat waktu dan tanpa petunjuk, ★★★ dengan sisa waktu paling sedikit setengah';

  @override
  String helpAdventureUntimed(int count) {
    return '$count tahap pertama Petualangan tidak punya batas waktu: waktunya diukur, tapi tidak pernah habis.';
  }

  @override
  String adventureContinue(int number) {
    return 'LANJUTKAN TAHAP $number';
  }

  @override
  String get adventureAllDone => 'Kamu menyelesaikan seluruh jalur!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bintang',
      zero: 'Tanpa bintang',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'TAHAP BERIKUTNYA';

  @override
  String get adventureTrail => 'JALUR';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Tahap $number, pelat $plate, $state';
  }

  @override
  String get adventureStateDone => 'selesai';

  @override
  String get adventureStateOpen => 'terbuka';

  @override
  String get adventureStateLocked => 'terkunci';

  @override
  String get adventureOps => 'operator';

  @override
  String get challengeClockTitle => 'Melawan waktu';

  @override
  String get challengeClockTag => '3 MNT';

  @override
  String get challengeClockDesc =>
      'Pecahkan sebanyak mungkin pelat dalam 3 menit. Melewati memakan 10 detik. Naik satu anak tangga memberi +10 dtk.';

  @override
  String get challengeRestrictedTitle => 'Dengan batasan';

  @override
  String get challengeRestrictedTag => 'ATURAN TAMBAHAN';

  @override
  String get challengeRestrictedDesc =>
      'Setiap pelat punya aturan: tanpa +, = tetap, operator wajib… Kamu punya 3 nyawa.';

  @override
  String get challengeLadder =>
      'Kedua tantangan mulai dari Mudah dan naik satu anak tangga setiap 3 jawaban benar, sampai Sulit. Tidak ada petunjuk dan tidak ada jeda.';

  @override
  String get challengeRecord => 'REKOR';

  @override
  String get challengePlays => 'PERCOBAAN';

  @override
  String get challengePlay => 'MAIN';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelat',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'anak tangga $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nyawa',
      zero: 'tanpa nyawa',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'LEWATI −$seconds dtk';
  }

  @override
  String get runSkipLife => 'LEWATI −♥';

  @override
  String get ruleTitle => 'ATURAN PELAT';

  @override
  String ruleForbid(String op) {
    return 'Di pelat ini kamu tidak boleh memakai $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'Di pelat ini hitungannya harus memakai $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Di pelat ini tanda = harus ada di antara $a dan $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'tanpa $op';
  }

  @override
  String get ruleBroken => 'Benar, tapi melanggar aturan';

  @override
  String get runRight => 'BENAR!';

  @override
  String get runRightDetail => 'Pelat berikutnya segera muncul.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Kamu naik ke anak tangga $step dan dapat tambahan $seconds dtk.';
  }

  @override
  String get runPlateLost => 'PELAT HILANG';

  @override
  String get runPlateLostDetail =>
      'Kamu kehilangan satu nyawa. Ini solusi yang mengikuti aturan.';

  @override
  String get runOverClock => 'WAKTU HABIS';

  @override
  String get runOverLives => 'NYAWA HABIS';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelat terpecahkan',
      zero: 'Belum ada pelat terpecahkan',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'REKOR BARU!';

  @override
  String runBest(int count) {
    return 'Rekor: $count';
  }

  @override
  String get runPlayAgain => 'MAIN LAGI';

  @override
  String get runNextPlate => 'PELAT BERIKUTNYA';

  @override
  String get runLastSolution => 'Solusi untuk pelat terakhir:';

  @override
  String get coverHaveAccount => 'Sudah punya akun?';

  @override
  String get coverSignIn => 'Masuk';

  @override
  String get loginGuest => 'Lanjut sebagai tamu';

  @override
  String get guestError => 'Gagal mulai sebagai tamu. Coba lagi.';

  @override
  String get guest => 'Tamu';

  @override
  String get guestSubtitle => 'Kemajuan hanya tersimpan di perangkat ini';

  @override
  String get guestCreateAccount => 'Buat akun';

  @override
  String get guestSignOutTitle => 'Keluar dari mode tamu?';

  @override
  String get guestSignOutBody =>
      'Kemajuanmu sebagai tamu akan hilang. Buat akun dulu untuk menyimpannya.';

  @override
  String get guestSignOutConfirm => 'Keluar dan hapus kemajuan';

  @override
  String get remindTitle => 'Simpan kemajuanmu';

  @override
  String get remindFirstGame =>
      'Suka? Buat akun untuk menyimpan angka yang kamu pecahkan dan bermain di perangkat mana pun.';

  @override
  String get remindFirstAchievement =>
      'Pencapaian pertama! Sebagai tamu, ini hanya ada di perangkat ini. Buat akun supaya tidak hilang.';

  @override
  String remindSolved(int n) {
    return 'Kamu sudah memecahkan $n pelat! Buat akun supaya kemajuan ini tidak hilang.';
  }

  @override
  String get remindLater => 'Nanti saja';

  @override
  String get linkTitle => 'Buat akun';

  @override
  String get linkBody =>
      'Semua yang kamu lakukan sebagai tamu pindah ke akun baru.';

  @override
  String get linkGoogle => 'Lanjut dengan Google';

  @override
  String get linkEmail => 'Email';

  @override
  String get linkPassword => 'Kata sandi';

  @override
  String get linkSubmit => 'Buat akun dengan email';

  @override
  String get linkDone => 'Akun dibuat! Kemajuanmu tersimpan.';

  @override
  String get linkExistsTitle => 'Akun ini sudah ada';

  @override
  String get linkExistsBody =>
      'Masuk ke akun ini akan menghapus kemajuan tamu di perangkat ini.';

  @override
  String get linkExistsConfirm => 'Tetap masuk';

  @override
  String get linkWeakPassword => 'Kata sandi minimal 6 karakter.';

  @override
  String get linkInvalidEmail => 'Email tidak valid.';

  @override
  String get linkWrongPassword => 'Kata sandi salah untuk akun ini.';

  @override
  String get linkError => 'Gagal membuat akun. Coba lagi.';

  @override
  String get save => 'Simpan';

  @override
  String get accountEditName => 'Ganti nama';

  @override
  String get accountNameLabel => 'Nama';

  @override
  String get accountNameEmpty => 'Ketik nama.';

  @override
  String get accountNameSaved => 'Nama diperbarui.';

  @override
  String get accountChangePassword => 'Ganti kata sandi';

  @override
  String get accountCurrentPassword => 'Kata sandi saat ini';

  @override
  String get accountNewPassword => 'Kata sandi baru';

  @override
  String get accountPasswordSaved => 'Kata sandi diganti.';

  @override
  String get accountWrongPassword => 'Kata sandi saat ini salah.';

  @override
  String get accountTooManyAttempts =>
      'Terlalu banyak percobaan berturut-turut. Tunggu sebentar lalu coba lagi.';

  @override
  String get accountPasswordError => 'Gagal mengganti kata sandi. Coba lagi.';

  @override
  String get accountForgotPassword => 'Saya lupa kata sandi';

  @override
  String accountResetSent(String email) {
    return 'Kami mengirim tautan ke $email untuk membuat kata sandi baru.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'ruang di antara $a dan $b';
  }

  @override
  String slotStart(int a) {
    return 'ruang sebelum $a';
  }

  @override
  String slotEnd(int a) {
    return 'ruang sesudah $a';
  }

  @override
  String get verifyMissingSign => 'KURANG SATU TANDA';

  @override
  String verifyUnclosed(String sign) {
    return 'TUTUP $sign';
  }

  @override
  String verifyStray(String sign) {
    return '$sign BERLEBIH';
  }

  @override
  String get verifyMissingEquals => 'TANDA = BELUM ADA';

  @override
  String get paletteOps => 'OPERASI';

  @override
  String get paletteFunctions => 'FUNGSI';

  @override
  String get paletteBrackets => 'BUKA DAN TUTUP';

  @override
  String get tipOpenParen => 'Kurung buka';

  @override
  String get tipCloseParen => 'Kurung tutup';

  @override
  String tipOpen(String name) {
    return 'Membuka · $name';
  }

  @override
  String tipClose(String name) {
    return 'Menutup · $name';
  }

  @override
  String get paletteCarryHint => 'ketuk ruang di hitungan';

  @override
  String get paletteSlotHint => 'pilih tanda';

  @override
  String get paletteSignHint => 'pilih tanda lain untuk menggantinya';

  @override
  String get treeTitle => 'POHON';

  @override
  String get showTree => 'Lihat pohon';

  @override
  String get dropNowhere => 'Tanda itu tidak cocok di situ.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Sekarang ketuk ruang di antara $a dan $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first dan $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Di antara $a dan $b ada $op, dan bagian itu ada di dalam kurung.';
  }

  @override
  String get settingsAbout => 'TENTANG';

  @override
  String get helpPrecedence =>
      'Hitungan mengikuti urutan biasa: xʸ dulu, lalu × dan ÷, terakhir + dan −. Untuk mengerjakan satu bagian lebih dulu, taruh bagian itu di dalam kurung.';
}
