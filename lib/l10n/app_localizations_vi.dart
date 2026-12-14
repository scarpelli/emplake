// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Bật âm thanh';

  @override
  String get soundOff => 'Tắt âm thanh';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navHistory => 'Đã giải';

  @override
  String get navGame => 'Trò chơi';

  @override
  String get navHelp => 'Trợ giúp';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get notFound => 'Không tìm thấy trang.';

  @override
  String get back => 'Quay lại';

  @override
  String get cancel => 'Hủy';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Thử lại';

  @override
  String get coverTagline =>
      'Dùng bốn chữ số trên biển số, đúng thứ tự, để lập một đẳng thức đúng.';

  @override
  String get coverTap => 'CHẠM ĐỂ BẮT ĐẦU';

  @override
  String get loginSubtitle => 'Đăng nhập để lưu những số bạn đã giải.';

  @override
  String get loginTeam => 'NHÓM';

  @override
  String loginMember(int n) {
    return 'THÀNH VIÊN $n';
  }

  @override
  String get loginCredit => 'Trò chơi do GS. Walter A. Carnielli nghĩ ra';

  @override
  String get loginOr => 'HOẶC';

  @override
  String get loginGoogle => 'Đăng nhập bằng Google';

  @override
  String get loginGoogleError =>
      'Không đăng nhập được bằng Google. Hãy thử lại.';

  @override
  String greeting(String name, int points) {
    return 'CHÀO, $name · $points ĐIỂM';
  }

  @override
  String stepOf(int step, int total) {
    return 'BƯỚC $step/$total';
  }

  @override
  String get modeQuestion => 'Bạn muốn chơi thế nào?';

  @override
  String get modeEducational => 'Học';

  @override
  String get modeEducationalDesc =>
      'Các ví dụ giải từng bước để làm quen với phép toán.';

  @override
  String get modeRandom => 'Ngẫu nhiên';

  @override
  String get modeRandomDesc => 'Số được rút từ những số bạn chưa giải.';

  @override
  String get modeSpecific => 'Số tự chọn';

  @override
  String get modeSpecificDesc => 'Bạn tự nhập số có 4 chữ số muốn giải.';

  @override
  String get modeChallenges => 'Thử thách';

  @override
  String get modeChallengesDesc =>
      'Chơi đua với thời gian hoặc với một luật thêm cho mỗi biển số, và thử phá kỷ lục của bạn.';

  @override
  String get modeAdventure => 'Phiêu lưu';

  @override
  String get modeAdventureDesc =>
      'Toàn bộ biển số của trò chơi trên một con đường, từ Dễ đến Khó. Mỗi chặng được tối đa 3 sao.';

  @override
  String get modeDaily => 'Biển số trong ngày';

  @override
  String get modeDailyDesc =>
      'Mỗi ngày một số mới, giống nhau cho mọi người, và bạn có bao nhiêu thời gian cũng được.';

  @override
  String get dailyAlreadyPlayed =>
      'Bạn đã chơi biển số hôm nay rồi. Mai quay lại để chơi biển số mới nhé!';

  @override
  String get dailyCopy => 'SAO CHÉP KẾT QUẢ';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hôm nay có $countString người đã chơi',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Hôm nay chưa có ai chơi';

  @override
  String dailyDoneIn(String time) {
    return 'Xong trong $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Hơn $percent% người chơi';
  }

  @override
  String get dailyFirstToday => 'Bạn là người chơi đầu tiên hôm nay';

  @override
  String get dailyMissedTitle => 'Lần này chưa được';

  @override
  String get dailyComeBack => 'Ngày mai có biển số mới';

  @override
  String get dailyShare => 'CHIA SẺ';

  @override
  String get dailyTimer => 'biển số này không giới hạn thời gian';

  @override
  String get dailyShareMissed => 'chưa giải';

  @override
  String get dailyYourSolution => 'LỜI GIẢI CỦA BẠN';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày liên tiếp',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'chơi mù';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gợi ý',
      zero: 'không gợi ý',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'SẮP CÓ';

  @override
  String get continueLabel => 'TIẾP TỤC';

  @override
  String modeLabel(String mode) {
    return 'CHẾ ĐỘ: $mode';
  }

  @override
  String get chooseLevel => 'Chọn cấp độ';

  @override
  String get levelEasy => 'Dễ';

  @override
  String get levelIntermediate => 'Trung bình';

  @override
  String get levelAdvanced => 'Nâng cao';

  @override
  String get levelHard => 'Khó';

  @override
  String get levelEasyShort => 'Dễ';

  @override
  String get levelIntermediateShort => 'TB';

  @override
  String get levelAdvancedShort => 'N.cao';

  @override
  String get levelHardShort => 'Khó';

  @override
  String get levelEasyNote =>
      'Cấp độ duy nhất chấp nhận phép chia không ra số nguyên (5 ÷ 2).';

  @override
  String get levelIntermediateNote => 'Phép chia phải ra số nguyên.';

  @override
  String get levelAdvancedNote => 'Không có căn bậc ba và lũy thừa.';

  @override
  String get levelHardNote => 'Chỉ có bốn phép tính và giá trị tuyệt đối.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phép toán',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds giây mỗi số';
  }

  @override
  String levelBasePoints(int points) {
    return '$points điểm cơ bản';
  }

  @override
  String get fourDigitNumber => 'SỐ CÓ 4 CHỮ SỐ';

  @override
  String get typeFourDigits => 'Nhập 4 chữ số.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number không có lời giải ở cấp $level. Thử: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number không có lời giải ở cấp nào. Hãy chọn số khác.';
  }

  @override
  String get start => 'BẮT ĐẦU';

  @override
  String levelProgress(int done, int total) {
    return 'Đã giải $done/$total';
  }

  @override
  String get practiceMode => 'Luyện tập (không tính giờ)';

  @override
  String get practiceModeHint =>
      'Chơi theo nhịp của bạn. Không có điểm và không lưu vào lịch sử.';

  @override
  String get practiceShort => 'luyện tập';

  @override
  String get practiceTimer => 'không tính giờ';

  @override
  String pointsShort(int points) {
    return '$points điểm';
  }

  @override
  String get hintStart =>
      'Kéo một dấu vào khoảng trống giữa hai số, hoặc chạm vào khoảng trống rồi chọn dấu. Muốn bỏ một dấu, hãy kéo nó ra khỏi phép tính.';

  @override
  String gapLabel(int n) {
    return 'khoảng trống $n';
  }

  @override
  String get removeOperator => 'Bỏ dấu';

  @override
  String hintTitle(int n) {
    return 'GỢI Ý $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Dấu = nằm giữa $a và $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Giữa $a và $b là $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Gợi ý $n (mất 1/3 số điểm)';
  }

  @override
  String get hintTooltipReveal => 'Xem lời giải (không có điểm)';

  @override
  String get hintRevealTitle => 'XEM LỜI GIẢI?';

  @override
  String get hintRevealBody =>
      'Số này kết thúc không có điểm và quay lại vòng rút để bạn thử vào hôm khác.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'còn $seconds giây';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Kéo dấu × vào khoảng trống giữa $a và $b.';
  }

  @override
  String get tutorialLinkThree => 'Giờ thêm một dấu × giữa 2 và 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 bằng 6. Đưa dấu = vào khoảng trống giữa 3 và 6.';

  @override
  String get tutorialVerify => '6 = 6! Chạm Kiểm tra để xác nhận.';

  @override
  String get tutorialOffScript =>
      'Cứ thử thoải mái! Muốn theo hướng dẫn, hãy dùng ↶ hoàn tác để lùi một bước.';

  @override
  String get tutorialSkip => 'BỎ QUA HƯỚNG DẪN';

  @override
  String get liveValuesShow => 'Hiện giá trị trực tiếp';

  @override
  String get liveValuesHide => 'Ẩn giá trị trực tiếp';

  @override
  String get toggleParens => 'Dấu ngoặc';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get skip => 'BỎ QUA';

  @override
  String get skipTitle => 'BỎ QUA SỐ NÀY?';

  @override
  String get skipBody =>
      'Bạn có muốn xem một lời giải không? Nếu không, chúng tôi sẽ không tiết lộ gì: số này quay lại vòng rút và bạn có thể thử vào hôm khác.';

  @override
  String get skipBodyAdventure =>
      'Bạn có muốn xem một lời giải không? Nếu không, chúng tôi sẽ không tiết lộ gì: chặng vẫn mở trên đường đi và bạn có thể thử sau.';

  @override
  String get skipBodyDaily =>
      'Bạn có muốn xem một lời giải không? Bỏ qua sẽ kết thúc lượt chơi hôm nay; ngày mai có biển số mới.';

  @override
  String get skipBodyRetry =>
      'Bạn có muốn xem một lời giải không? Nếu không, chúng tôi sẽ không tiết lộ gì và bạn có thể thử lại bất cứ lúc nào.';

  @override
  String get close => 'Đóng';

  @override
  String get skipYes => 'CÓ, CHO TÔI XEM';

  @override
  String get skipNo => 'KHÔNG, CHỈ BỎ QUA';

  @override
  String get seeSolutionShort => 'LỜI GIẢI';

  @override
  String get verify => 'KIỂM TRA';

  @override
  String get fixError => 'SỬA LỖI';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Sao chép';

  @override
  String get copied => 'Đã sao chép!';

  @override
  String get pause => 'Tạm dừng';

  @override
  String get pausedTitle => 'TẠM DỪNG';

  @override
  String get pausedBody => 'Phép tính được ẩn trong lúc tạm dừng.';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get timeUp => 'hết giờ';

  @override
  String get loadingNumber => 'ĐANG RÚT SỐ…';

  @override
  String get allSolvedCatalog =>
      'Hiện bạn đã giải hết các số của cấp này! Hãy thử cấp khác hoặc nhập một số ở chế độ Số tự chọn.';

  @override
  String get alreadySolved =>
      'Bạn đã giải số này ở cấp này rồi. Bạn có thể chơi lại nhưng không có điểm.';

  @override
  String get noGame => 'Không có ván nào đang chơi.';

  @override
  String get newGame => 'VÁN MỚI';

  @override
  String get infoNumber => 'SỐ';

  @override
  String get infoDigits => 'CHỮ SỐ';

  @override
  String get infoMode => 'CHẾ ĐỘ';

  @override
  String get infoLevel => 'CẤP ĐỘ';

  @override
  String get wrongTitle => 'ĐẲNG THỨC SAI';

  @override
  String wrongBody(String left, String right) {
    return 'Vế trái bằng $left còn vế phải bằng $right. Chỉnh lại rồi thử lần nữa.';
  }

  @override
  String get errDivisionByZero => 'CHIA CHO 0';

  @override
  String get errDivisionByZeroBody =>
      'Không thể chia cho 0. Hãy đổi dấu đang được tô sáng.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'CHIA KHÔNG RA SỐ NGUYÊN: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Ở cấp $level, mọi phép chia phải ra số nguyên. Hãy đổi dấu đang được tô sáng hoặc dấu ngoặc.';
  }

  @override
  String get errFactorialDomain => 'GIAI THỪA KHÔNG HỢP LỆ';

  @override
  String get errFactorialDomainBody =>
      'Giai thừa chỉ dùng cho số nguyên từ 0 trở lên.';

  @override
  String get errFactorialTooLarge => 'GIAI THỪA QUÁ LỚN';

  @override
  String get errFactorialTooLargeBody => 'Chỉ dùng giai thừa đến 20!.';

  @override
  String get errEvenRoot => 'CĂN CỦA SỐ ÂM';

  @override
  String get errEvenRootBody =>
      'Căn bậc hai của một số âm không phải là số thực.';

  @override
  String get errZeroNegPower => '0 MŨ ÂM';

  @override
  String get errZeroNegPowerBody => '0 mũ số âm không xác định.';

  @override
  String get errComplexPower => 'LŨY THỪA KHÔNG THỰC';

  @override
  String get errComplexPowerBody =>
      'Cơ số âm với số mũ không nguyên không cho ra số thực.';

  @override
  String get errTooLarge => 'SỐ QUÁ LỚN';

  @override
  String get errTooLargeBody =>
      'Kết quả vượt quá giới hạn. Hãy thử phép tính khác.';

  @override
  String get errNotAllowed => 'PHÉP TOÁN KHÔNG CÓ Ở CẤP NÀY';

  @override
  String get errNotAllowedBody => 'Phép toán này không dùng được ở cấp này.';

  @override
  String get resultTrue => 'ĐẲNG THỨC ĐÚNG';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · giải trong $seconds giây';
  }

  @override
  String get resultLate => 'ĐÚNG, NHƯNG HẾT GIỜ';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · hết giờ trước khi kiểm tra';
  }

  @override
  String get revealedTitle => 'MỘT LỜI GIẢI CÓ THỂ';

  @override
  String revealedDetail(String number) {
    return 'Lần này không có điểm. $number vẫn nằm trong vòng rút để bạn thử lại.';
  }

  @override
  String get revealedDetailAdventure =>
      'Lần này không có sao. Chặng vẫn mở trên đường đi để bạn thử lại.';

  @override
  String get revealedDetailDaily =>
      'Lần này không có điểm. Ngày mai có biển số mới.';

  @override
  String get revealedDetailRetry =>
      'Lần này không có điểm. Bạn có thể thử lại bất cứ lúc nào.';

  @override
  String get points => 'ĐIỂM';

  @override
  String get total => 'TỔNG';

  @override
  String achievementUnlocked(String title) {
    return 'Thành tích: $title';
  }

  @override
  String get achievementBanner => 'ĐÃ MỞ THÀNH TÍCH';

  @override
  String savedReplay(String number) {
    return '$number đã có trong các số bạn giải';
  }

  @override
  String get saving => 'Đang lưu…';

  @override
  String get saveError => 'Không lưu được. Hãy kiểm tra kết nối.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'SỐ TIẾP THEO';

  @override
  String get historyEyebrow => 'LỊCH SỬ CỦA BẠN';

  @override
  String get historyTitle => 'Đã giải';

  @override
  String get historyLoading => 'ĐANG TẢI LỊCH SỬ…';

  @override
  String get solvedCount => 'ĐÃ GIẢI';

  @override
  String get skippedCount => 'ĐÃ BỎ QUA';

  @override
  String get filterAll => 'Tất cả';

  @override
  String get historyEmpty => 'Chưa có số nào được giải ở đây. Bắt đầu nhé?';

  @override
  String get historyError => 'Không tải được lịch sử của bạn.';

  @override
  String get today => 'HÔM NAY';

  @override
  String get yesterday => 'HÔM QUA';

  @override
  String get latexCopied => 'Đã sao chép LaTeX';

  @override
  String get lateTag => 'HẾT GIỜ';

  @override
  String get skippedEmpty =>
      'Không có số nào bị bỏ qua. Khi bạn bỏ qua một số, nó sẽ hiện ở đây để bạn thử lại.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bỏ qua $count lần',
      one: 'bỏ qua một lần',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'đã xem lời giải';

  @override
  String get tryAgain => 'THỬ';

  @override
  String achievementsTitle(int count, int total) {
    return 'THÀNH TÍCH · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'đã mở';

  @override
  String get achievementLocked => 'chưa mở';

  @override
  String get achFirstSolve => 'Biển số đầu tiên';

  @override
  String get achFirstSolveDesc => 'Giải số đầu tiên của bạn.';

  @override
  String get achTenInTime => 'Nhanh hơn đồng hồ';

  @override
  String get achTenInTimeDesc => 'Giải 10 số trong thời gian.';

  @override
  String get achBlind => 'Bịt mắt';

  @override
  String get achBlindDesc => 'Giải một số mà không có giá trị trực tiếp.';

  @override
  String get achThreeStars => 'Khó nhằn';

  @override
  String get achThreeStarsDesc => 'Giải một số ★3.';

  @override
  String get achAllLevels => 'Đủ mọi bậc';

  @override
  String get achAllLevelsDesc => 'Giải một số ở mỗi cấp.';

  @override
  String get achStreak5 => 'Chuỗi thắng';

  @override
  String get achStreak5Desc =>
      'Đúng 5 lần liên tiếp, trong thời gian và không gợi ý.';

  @override
  String get achDaily7 => 'Trọn tuần';

  @override
  String get achDaily7Desc => 'Giải một biển số mỗi ngày, 7 ngày liên tiếp.';

  @override
  String get achHundred => 'Trăm số';

  @override
  String get achHundredDesc => 'Giải 100 số.';

  @override
  String get settingsEyebrow => 'TÙY CHỌN';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get theme => 'GIAO DIỆN';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeHint =>
      'Theo giao diện của thiết bị cho đến khi bạn chọn cái khác.';

  @override
  String get settingsGame => 'TRÒ CHƠI';

  @override
  String get settingsLiveValues => 'Giá trị trực tiếp';

  @override
  String get settingsLiveValuesHint =>
      'Hiện giá trị mỗi vế của dấu = trong lúc bạn lập phép tính.';

  @override
  String get settingsHaptics => 'Rung';

  @override
  String get settingsReduceMotion => 'Giảm chuyển động';

  @override
  String get settingsReduceMotionHint =>
      'Tắt hiệu ứng của các dấu, phần ăn mừng và gợi ý.';

  @override
  String get settingsHints => 'Hướng dẫn ván đầu tiên';

  @override
  String get settingsHintsHint =>
      'Bật để chơi lại phần hướng dẫn (1 × 2 × 3 = 6) ở ván sau.';

  @override
  String get seedColor => 'MÀU GỐC';

  @override
  String get pickColor => 'Chọn màu';

  @override
  String get fontFamily => 'KIỂU CHỮ';

  @override
  String get fontSize => 'CỠ CHỮ';

  @override
  String get fontSample => 'Dùng bốn chữ số theo đúng thứ tự.';

  @override
  String get sound => 'ÂM THANH';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get music => 'Nhạc';

  @override
  String get languageSection => 'NGÔN NGỮ';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get accountTooltip => 'Tài khoản của bạn';

  @override
  String get accountProfile => 'Xem hồ sơ';

  @override
  String get settingsReset => 'KHÔI PHỤC MẶC ĐỊNH';

  @override
  String get settingsResetTitle => 'Khôi phục cài đặt mặc định?';

  @override
  String get settingsResetBody =>
      'Giao diện, màu, cỡ chữ, tùy chọn trò chơi, âm thanh và ngôn ngữ trở về mặc định. Tiến độ, điểm và kỷ lục vẫn giữ nguyên.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'Email';

  @override
  String get player => 'Người chơi';

  @override
  String get settingsGroupPlayer => 'Người chơi';

  @override
  String get settingsGroupAppearance => 'Giao diện';

  @override
  String get settingsGroupGame => 'Trò chơi';

  @override
  String get statDayStreak => 'NGÀY LIÊN TIẾP';

  @override
  String get avatarCreate => 'Tạo ảnh đại diện';

  @override
  String get avatarYours => 'Ảnh đại diện của bạn';

  @override
  String get openProfile => 'Mở hồ sơ của bạn';

  @override
  String get avatarTitle => 'Robot của bạn';

  @override
  String get avatarPreview => 'Xem trước robot của bạn';

  @override
  String get avatarShuffle => 'XÁO TRỘN';

  @override
  String get avatarSave => 'LƯU ẢNH ĐẠI DIỆN';

  @override
  String get avatarSaved => 'ĐÃ LƯU';

  @override
  String get avatarSaveError =>
      'Chưa lưu được ảnh đại diện lúc này. Hãy thử lại sau ít phút.';

  @override
  String get avatarGroupHead => 'ĐẦU';

  @override
  String get avatarGroupTop => 'ĐỈNH';

  @override
  String get avatarGroupEyes => 'MẮT';

  @override
  String get avatarGroupMouth => 'MIỆNG';

  @override
  String get avatarGroupSide => 'HAI BÊN';

  @override
  String get avatarGroupAcc => 'PHỤ KIỆN';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'bo góc',
      'square': 'vuông',
      'capsule': 'viên nang',
      'round': 'tròn',
      'octagon': 'bát giác',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'không có',
      'antenna': 'ăng-ten',
      'twoAntennas': 'hai ăng-ten',
      'spring': 'lò xo',
      'heart': 'trái tim',
      'propeller': 'cánh quạt',
      'dome': 'mái vòm',
      'crown': 'vương miện',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'tròn',
      'lashes': 'lông mi',
      'hearts': 'trái tim',
      'wink': 'nháy mắt',
      'sleepy': 'buồn ngủ',
      'glasses': 'kính',
      'visor': 'kính chắn',
      'cyclops': 'một mắt',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'cười',
      'teeth': 'răng nhỏ',
      'open': 'há miệng',
      'wave': 'gợn sóng',
      'grille': 'lưới',
      'line': 'thẳng',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'không có',
      'bolts': 'bu lông',
      'headphones': 'tai nghe',
      'gears': 'bánh răng',
      'rods': 'thanh',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'không có',
      'cheeks': 'má hồng',
      'bowTie': 'nơ',
      'tie': 'cà vạt',
      'medal': 'huy chương',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Cách chơi';

  @override
  String get helpTabPlay => 'CHƠI';

  @override
  String get helpTabOperators => 'PHÉP TOÁN';

  @override
  String get helpTabScoring => 'ĐIỂM';

  @override
  String get helpExample => 'VÍ DỤ';

  @override
  String get helpExampleCaption => 'Với biển số 1236 có thể lập 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'BÀN PHÍM';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter kiểm tra · Esc bỏ qua · ← → di chuyển con trỏ · Ctrl+Z hoàn tác · ⌫ xóa · H gợi ý\n+ − * / ^ = dấu · ( ) ngoặc · | giá trị tuyệt đối · [ ] làm tròn xuống · $lb $rb làm tròn lên · ! giai thừa · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ nằm giữa hai số. √, ∛ và −x đứng trước một số hoặc dấu mở ngoặc, còn ! đứng sau.';

  @override
  String get opAdd => 'Cộng';

  @override
  String get opSub => 'Trừ';

  @override
  String get opMul => 'Nhân';

  @override
  String get opDiv => 'Chia';

  @override
  String get opPow => 'Lũy thừa';

  @override
  String get opNeg => 'Số đối (đổi dấu)';

  @override
  String get opSqrt => 'Căn bậc hai';

  @override
  String get opCbrt => 'Căn bậc ba';

  @override
  String get opFact => 'Giai thừa';

  @override
  String get opAbs => 'Giá trị tuyệt đối';

  @override
  String get opFloor => 'Làm tròn xuống';

  @override
  String get opCeil => 'Làm tròn lên';

  @override
  String get lessonsTitle => 'Học các phép toán';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done/$total BÀI HỌC';
  }

  @override
  String get lessonsIntro =>
      'Mỗi bài cho thấy một biển số được giải từng bước với một phép toán. Sau đó đến lượt bạn, không tính giờ.';

  @override
  String get lessonDone => 'đã học xong';

  @override
  String get lessonPrev => 'Bước trước';

  @override
  String get lessonNext => 'Bước sau';

  @override
  String get lessonPlay => 'Phát';

  @override
  String get lessonNowYou => 'ĐẾN LƯỢT BẠN';

  @override
  String lessonStepStart(String number) {
    return 'Biển số $number: bốn chữ số, theo thứ tự.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Đặt $op ($name) giữa $a và $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Thêm $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Cuối cùng, dấu = giữa $a và $b: hai vế bằng nhau.';
  }

  @override
  String get help1 => 'Dùng bốn chữ số trên biển số theo thứ tự xuất hiện.';

  @override
  String get help2 =>
      'Dấu = nằm giữa hai số, chỉ một lần, và chia phép tính thành hai vế.';

  @override
  String get help3 =>
      'Kéo một dấu vào khoảng trống giữa hai số, hoặc chạm vào khoảng trống rồi chạm vào dấu. Dấu ngoặc và các cặp khác có hai mảnh, một để mở và một để đóng. Kéo một dấu để di chuyển; muốn bỏ nó, kéo ra khỏi phép tính hoặc chạm vào nó rồi chạm ✕.';

  @override
  String get help4 =>
      'Phép tính hiện bằng LaTeX ngay bên dưới, và nút Sao chép lấy mã. Kiểm tra xem hai vế có bằng nhau không. Bỏ qua sẽ hỏi bạn có muốn xem lời giải không; nếu không, số này sẽ quay lại vào hôm khác.';

  @override
  String get helpFraction =>
      'Phép chia không ra số nguyên (như 5 ÷ 2) chỉ được dùng ở cấp Dễ.';

  @override
  String get helpScoringTitle => 'CÁCH TÍNH ĐIỂM';

  @override
  String get helpScoringTime => 'THỜI GIAN';

  @override
  String get helpScoringBaseCol => 'CƠ BẢN';

  @override
  String get helpScoringBase =>
      'Mỗi số giải được có giá trị bằng điểm cơ bản của cấp.';

  @override
  String get helpScoringBonus =>
      'Thưởng thời gian: +1 điểm cho mỗi 5 giây còn lại khi bạn kiểm tra.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Ví dụ: ở cấp Trung bình ($base cơ bản), kiểm tra khi còn $seconds giây được $total điểm.';
  }

  @override
  String get helpScoringLate =>
      'Nếu hết giờ, bạn vẫn có thể làm xong và số đó vẫn tính là đã giải, nhưng được 0 điểm.';

  @override
  String get helpScoringReplay =>
      'Chơi lại một số đã giải ở cùng cấp sẽ không được thêm điểm.';

  @override
  String get helpScoringHints =>
      'Gợi ý: gợi ý 1 cho biết dấu = nằm ở đâu (bạn giữ 2/3 số điểm), gợi ý 2 cho biết một dấu và vị trí của nó (1/3), gợi ý 3 hiện lời giải (0 điểm; số quay lại vòng rút).';

  @override
  String get helpScoringBlind =>
      'Chơi mù: giải trọn một số khi tắt giá trị trực tiếp sẽ nhân điểm với 1,25.';

  @override
  String get helpScoringCombo =>
      'Combo: mỗi câu đúng liên tiếp, trong thời gian và không gợi ý, cộng thêm 10% (tối đa 50%). Bỏ qua sẽ đặt lại combo.';

  @override
  String get helpDayStreak =>
      'Ngày liên tiếp: giải ít nhất một biển số mỗi ngày, ở chế độ nào cũng được, để chuỗi ngày tăng lên. Xem lời giải không được tính.';

  @override
  String get helpScoringPractice => 'Luyện tập và bài học không có điểm.';

  @override
  String helpScoringPause(int seconds) {
    return 'Mỗi số bạn được tạm dừng một lần $seconds giây; khi tạm dừng, đồng hồ dừng lại và phép tính được ẩn.';
  }

  @override
  String get helpGotIt => 'ĐÃ HIỂU';

  @override
  String get homePage => 'Trang chủ';

  @override
  String get adventureCurrent => 'hiện tại';

  @override
  String adventureCollapse(String level) {
    return 'Thu gọn $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Hiện $level';
  }

  @override
  String adventureStage(int number) {
    return 'Chặng $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Mở sau khi xong $count chặng ở cấp trước.';
  }

  @override
  String get adventureLockedStage =>
      'Chặng này mở khi bạn xong các chặng trước.';

  @override
  String get adventureStarsRule =>
      '★ khi giải được, ★★ trong thời gian và không gợi ý, ★★★ khi còn ít nhất một nửa thời gian';

  @override
  String helpAdventureUntimed(int count) {
    return '$count chặng đầu của Phiêu lưu không giới hạn thời gian: thời gian vẫn được đo nhưng không bao giờ hết.';
  }

  @override
  String adventureContinue(int number) {
    return 'TIẾP TỤC CHẶNG $number';
  }

  @override
  String get adventureAllDone => 'Bạn đã đi hết con đường!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sao',
      zero: 'Không có sao',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'CHẶNG TIẾP THEO';

  @override
  String get adventureTrail => 'ĐƯỜNG ĐI';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Chặng $number, biển số $plate, $state';
  }

  @override
  String get adventureStateDone => 'đã xong';

  @override
  String get adventureStateOpen => 'đang mở';

  @override
  String get adventureStateLocked => 'đã khóa';

  @override
  String get adventureOps => 'phép toán';

  @override
  String get challengeClockTitle => 'Đua với thời gian';

  @override
  String get challengeClockTag => '3 PHÚT';

  @override
  String get challengeClockDesc =>
      'Giải càng nhiều biển số càng tốt trong 3 phút. Bỏ qua mất 10 giây. Lên một bậc được cộng 10 giây.';

  @override
  String get challengeRestrictedTitle => 'Có ràng buộc';

  @override
  String get challengeRestrictedTag => 'LUẬT THÊM';

  @override
  String get challengeRestrictedDesc =>
      'Mỗi biển số kèm một luật: không dùng +, dấu = cố định, bắt buộc một phép toán… Bạn có 3 mạng.';

  @override
  String get challengeLadder =>
      'Cả hai thử thách bắt đầu ở cấp Dễ và lên một bậc sau mỗi 3 câu đúng, đến tận cấp Khó. Không có gợi ý và không có tạm dừng.';

  @override
  String get challengeRecord => 'KỶ LỤC';

  @override
  String get challengePlays => 'LƯỢT CHƠI';

  @override
  String get challengePlay => 'CHƠI';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biển số',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'bậc $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mạng',
      zero: 'hết mạng',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'BỎ QUA −$seconds giây';
  }

  @override
  String get runSkipLife => 'BỎ QUA −♥';

  @override
  String get ruleTitle => 'LUẬT CỦA BIỂN SỐ';

  @override
  String ruleForbid(String op) {
    return 'Ở biển số này, bạn không được dùng $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'Ở biển số này, phép tính phải có $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Ở biển số này, dấu = phải nằm giữa $a và $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'không $op';
  }

  @override
  String get ruleBroken => 'Đúng, nhưng phạm luật';

  @override
  String get runRight => 'ĐÚNG RỒI!';

  @override
  String get runRightDetail => 'Biển số tiếp theo sắp xuất hiện.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Bạn đã lên bậc $step và được cộng $seconds giây.';
  }

  @override
  String get runPlateLost => 'MẤT BIỂN SỐ';

  @override
  String get runPlateLostDetail =>
      'Bạn mất một mạng. Đây là một lời giải theo đúng luật.';

  @override
  String get runOverClock => 'HẾT GIỜ';

  @override
  String get runOverLives => 'HẾT MẠNG';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã giải $count biển số',
      zero: 'Chưa giải được biển số nào',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'KỶ LỤC MỚI!';

  @override
  String runBest(int count) {
    return 'Kỷ lục: $count';
  }

  @override
  String get runPlayAgain => 'CHƠI LẠI';

  @override
  String get runNextPlate => 'BIỂN SỐ TIẾP THEO';

  @override
  String get runLastSolution => 'Một lời giải cho biển số cuối:';

  @override
  String get coverHaveAccount => 'Đã có tài khoản?';

  @override
  String get coverSignIn => 'Đăng nhập';

  @override
  String get loginGuest => 'Tiếp tục với tư cách khách';

  @override
  String get guestError => 'Không thể bắt đầu với tư cách khách. Hãy thử lại.';

  @override
  String get guest => 'Khách';

  @override
  String get guestSubtitle => 'Tiến độ chỉ lưu trên thiết bị này';

  @override
  String get guestCreateAccount => 'Tạo tài khoản';

  @override
  String get guestSignOutTitle => 'Thoát chế độ khách?';

  @override
  String get guestSignOutBody =>
      'Tiến độ khi chơi với tư cách khách sẽ mất. Hãy tạo tài khoản trước để giữ lại.';

  @override
  String get guestSignOutConfirm => 'Thoát và mất tiến độ';

  @override
  String get remindTitle => 'Lưu tiến độ của bạn';

  @override
  String get remindFirstGame =>
      'Thích không? Tạo tài khoản để giữ các số bạn đã giải và chơi trên mọi thiết bị.';

  @override
  String get remindFirstAchievement =>
      'Thành tích đầu tiên! Với tư cách khách, nó chỉ có trên thiết bị này. Tạo tài khoản để không mất nó.';

  @override
  String remindSolved(int n) {
    return 'Bạn đã giải $n biển số rồi! Tạo tài khoản để không mất tiến độ này.';
  }

  @override
  String get remindLater => 'Để sau';

  @override
  String get linkTitle => 'Tạo tài khoản';

  @override
  String get linkBody =>
      'Mọi thứ bạn làm khi là khách sẽ chuyển sang tài khoản mới.';

  @override
  String get linkGoogle => 'Tiếp tục với Google';

  @override
  String get linkEmail => 'Email';

  @override
  String get linkPassword => 'Mật khẩu';

  @override
  String get linkSubmit => 'Tạo tài khoản bằng email';

  @override
  String get linkDone => 'Đã tạo tài khoản! Tiến độ của bạn đã được lưu.';

  @override
  String get linkExistsTitle => 'Tài khoản này đã tồn tại';

  @override
  String get linkExistsBody =>
      'Đăng nhập vào tài khoản này sẽ xóa tiến độ khách trên thiết bị này.';

  @override
  String get linkExistsConfirm => 'Vẫn đăng nhập';

  @override
  String get linkWeakPassword => 'Mật khẩu cần ít nhất 6 ký tự.';

  @override
  String get linkInvalidEmail => 'Email không hợp lệ.';

  @override
  String get linkWrongPassword => 'Sai mật khẩu cho tài khoản này.';

  @override
  String get linkError => 'Không tạo được tài khoản. Hãy thử lại.';

  @override
  String get save => 'Lưu';

  @override
  String get accountEditName => 'Đổi tên';

  @override
  String get accountNameLabel => 'Tên';

  @override
  String get accountNameEmpty => 'Hãy nhập tên.';

  @override
  String get accountNameSaved => 'Đã cập nhật tên.';

  @override
  String get accountChangePassword => 'Đổi mật khẩu';

  @override
  String get accountCurrentPassword => 'Mật khẩu hiện tại';

  @override
  String get accountNewPassword => 'Mật khẩu mới';

  @override
  String get accountPasswordSaved => 'Đã đổi mật khẩu.';

  @override
  String get accountWrongPassword => 'Mật khẩu hiện tại không đúng.';

  @override
  String get accountTooManyAttempts =>
      'Bạn đã thử quá nhiều lần liên tiếp. Chờ một chút rồi thử lại.';

  @override
  String get accountPasswordError => 'Không đổi được mật khẩu. Hãy thử lại.';

  @override
  String get accountForgotPassword => 'Tôi quên mật khẩu';

  @override
  String accountResetSent(String email) {
    return 'Chúng tôi đã gửi tới $email một liên kết để bạn đặt mật khẩu mới.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'khoảng trống giữa $a và $b';
  }

  @override
  String slotStart(int a) {
    return 'khoảng trống trước $a';
  }

  @override
  String slotEnd(int a) {
    return 'khoảng trống sau $a';
  }

  @override
  String get verifyMissingSign => 'THIẾU MỘT DẤU';

  @override
  String verifyUnclosed(String sign) {
    return 'CHƯA ĐÓNG $sign';
  }

  @override
  String verifyStray(String sign) {
    return 'THỪA $sign';
  }

  @override
  String get verifyMissingEquals => 'THIẾU DẤU =';

  @override
  String get paletteOps => 'PHÉP TÍNH';

  @override
  String get paletteFunctions => 'HÀM';

  @override
  String get paletteBrackets => 'MỞ VÀ ĐÓNG';

  @override
  String get tipOpenParen => 'Mở ngoặc';

  @override
  String get tipCloseParen => 'Đóng ngoặc';

  @override
  String tipOpen(String name) {
    return 'Mở · $name';
  }

  @override
  String tipClose(String name) {
    return 'Đóng · $name';
  }

  @override
  String get paletteCarryHint => 'chạm vào một khoảng trống trong phép tính';

  @override
  String get paletteSlotHint => 'chọn một dấu';

  @override
  String get paletteSignHint => 'chọn dấu khác để thay';

  @override
  String get treeTitle => 'CÂY';

  @override
  String get showTree => 'Xem cây';

  @override
  String get dropNowhere => 'Dấu này không đặt được ở đó.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Giờ chạm vào khoảng trống giữa $a và $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first và $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Giữa $a và $b là $op, và phần đó nằm trong ngoặc.';
  }

  @override
  String get settingsAbout => 'GIỚI THIỆU';

  @override
  String get helpPrecedence =>
      'Phép tính theo thứ tự thông thường: xʸ trước, rồi × và ÷, cuối cùng là + và −. Muốn tính một phần trước, hãy đặt nó trong ngoặc.';
}
