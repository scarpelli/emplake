// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => '소리 켜짐';

  @override
  String get soundOff => '소리 꺼짐';

  @override
  String get navHome => '홈';

  @override
  String get navHistory => '푼 문제';

  @override
  String get navGame => '게임';

  @override
  String get navHelp => '도움말';

  @override
  String get navSettings => '설정';

  @override
  String get notFound => '페이지를 찾을 수 없어요.';

  @override
  String get back => '뒤로';

  @override
  String get cancel => '취소';

  @override
  String get ok => '확인';

  @override
  String get retry => '다시 시도';

  @override
  String get coverTagline => '번호판의 네 숫자를 순서대로 써서 참인 등식을 만들어 보세요.';

  @override
  String get coverTap => '탭해서 시작';

  @override
  String get loginSubtitle => '로그인하면 푼 숫자가 저장돼요.';

  @override
  String get loginTeam => '팀';

  @override
  String loginMember(int n) {
    return '팀원 $n';
  }

  @override
  String get loginCredit => '게임 고안: Walter A. Carnielli 교수';

  @override
  String get loginOr => '또는';

  @override
  String get loginGoogle => 'Google로 로그인';

  @override
  String get loginGoogleError => 'Google로 로그인하지 못했어요. 다시 시도해 주세요.';

  @override
  String greeting(String name, int points) {
    return '안녕, $name · $points점';
  }

  @override
  String stepOf(int step, int total) {
    return '$total단계 중 $step단계';
  }

  @override
  String get modeQuestion => '어떻게 플레이할까요?';

  @override
  String get modeEducational => '배우기';

  @override
  String get modeEducationalDesc => '단계별로 풀어 둔 예제로 연산자를 익혀요.';

  @override
  String get modeRandom => '무작위';

  @override
  String get modeRandomDesc => '아직 풀지 않은 숫자 중에서 뽑아요.';

  @override
  String get modeSpecific => '숫자 지정';

  @override
  String get modeSpecificDesc => '풀고 싶은 네 자리 숫자를 직접 입력해요.';

  @override
  String get modeChallenges => '도전';

  @override
  String get modeChallengesDesc => '시간과 싸우거나 번호판마다 붙는 추가 규칙으로 플레이하며 기록을 깨 보세요.';

  @override
  String get modeAdventure => '모험';

  @override
  String get modeAdventureDesc =>
      '게임의 모든 번호판이 쉬움부터 어려움까지 한 길에 놓여 있어요. 스테이지마다 최대 별 3개.';

  @override
  String get modeDaily => '오늘의 번호판';

  @override
  String get modeDailyDesc => '매일 모두에게 같은 새 숫자가 나오고, 시간은 원하는 만큼 써도 돼요.';

  @override
  String get dailyAlreadyPlayed => '오늘의 번호판은 이미 플레이했어요. 내일 새 번호판으로 다시 만나요!';

  @override
  String get dailyCopy => '결과 복사';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오늘 $countString명이 플레이했어요',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => '오늘은 아직 아무도 플레이하지 않았어요';

  @override
  String dailyDoneIn(String time) {
    return '$time 만에 완료';
  }

  @override
  String dailyBetterThan(int percent) {
    return '플레이어의 $percent%보다 빨라요';
  }

  @override
  String get dailyFirstToday => '오늘 가장 먼저 플레이했어요';

  @override
  String get dailyMissedTitle => '이번에는 아쉽게도';

  @override
  String get dailyComeBack => '내일 새 번호판이 나와요';

  @override
  String get dailyShare => '공유';

  @override
  String get dailyTimer => '이 번호판은 시간 제한이 없어요';

  @override
  String get dailyShareMissed => '못 풂';

  @override
  String get dailyYourSolution => '나의 풀이';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연속',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => '블라인드';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '힌트 $count개',
      zero: '힌트 없음',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => '곧 출시';

  @override
  String get continueLabel => '계속';

  @override
  String modeLabel(String mode) {
    return '모드: $mode';
  }

  @override
  String get chooseLevel => '난이도 선택';

  @override
  String get levelEasy => '쉬움';

  @override
  String get levelIntermediate => '보통';

  @override
  String get levelAdvanced => '고급';

  @override
  String get levelHard => '어려움';

  @override
  String get levelEasyShort => '쉬움';

  @override
  String get levelIntermediateShort => '보통';

  @override
  String get levelAdvancedShort => '고급';

  @override
  String get levelHardShort => '어려움';

  @override
  String get levelEasyNote => '나누어떨어지지 않는 나눗셈(5 ÷ 2)을 허용하는 유일한 난이도예요.';

  @override
  String get levelIntermediateNote => '나눗셈은 나누어떨어져야 해요.';

  @override
  String get levelAdvancedNote => '세제곱근과 거듭제곱이 없어요.';

  @override
  String get levelHardNote => '사칙연산과 절댓값만 있어요.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연산자 $count개',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '숫자당 $seconds초';
  }

  @override
  String levelBasePoints(int points) {
    return '기본 $points점';
  }

  @override
  String get fourDigitNumber => '네 자리 숫자';

  @override
  String get typeFourDigits => '숫자 4개를 입력하세요.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number은(는) $level 난이도에서 풀 수 없어요. 이 난이도로 해 보세요: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number은(는) 어떤 난이도에서도 풀 수 없어요. 다른 숫자를 골라 주세요.';
  }

  @override
  String get start => '시작';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total 풀었음';
  }

  @override
  String get practiceMode => '연습 (시간 제한 없음)';

  @override
  String get practiceModeHint => '내 속도로 플레이해요. 점수가 없고 기록에도 남지 않아요.';

  @override
  String get practiceShort => '연습';

  @override
  String get practiceTimer => '시간 제한 없음';

  @override
  String pointsShort(int points) {
    return '$points점';
  }

  @override
  String get hintStart =>
      '기호를 두 숫자 사이 빈칸으로 끌어오거나, 빈칸을 탭한 뒤 기호를 고르세요. 기호를 빼려면 식 밖으로 끌어내면 돼요.';

  @override
  String gapLabel(int n) {
    return '빈칸 $n';
  }

  @override
  String get removeOperator => '기호 빼기';

  @override
  String hintTitle(int n) {
    return '힌트 $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '=는 $a와(과) $b 사이에 와요.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a와(과) $b 사이에는 $op이(가) 와요.';
  }

  @override
  String hintTooltip(int n) {
    return '힌트 $n (점수의 1/3 차감)';
  }

  @override
  String get hintTooltipReveal => '정답 보기 (점수 없음)';

  @override
  String get hintRevealTitle => '정답을 볼까요?';

  @override
  String get hintRevealBody =>
      '이 숫자는 점수 없이 끝나고, 다른 날 다시 도전할 수 있도록 추첨 목록으로 돌아가요.';

  @override
  String secondsLeftA11y(int seconds) {
    return '$seconds초 남음';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '×를 $a와(과) $b 사이 빈칸으로 끌어오세요.';
  }

  @override
  String get tutorialLinkThree => '이번엔 2와 3 사이에 ×를 하나 더.';

  @override
  String get tutorialEqualsGap => '1 × 2 × 3은 6이에요. =를 3과 6 사이 빈칸으로 옮기세요.';

  @override
  String get tutorialVerify => '6 = 6! \'확인\'을 탭해서 맞는지 보세요.';

  @override
  String get tutorialOffScript =>
      '마음껏 실험해도 돼요! 튜토리얼로 돌아가려면 ↶ 되돌리기로 한 단계 뒤로 가세요.';

  @override
  String get tutorialSkip => '튜토리얼 건너뛰기';

  @override
  String get liveValuesShow => '실시간 값 보기';

  @override
  String get liveValuesHide => '실시간 값 숨기기';

  @override
  String get toggleParens => '괄호';

  @override
  String get undo => '되돌리기';

  @override
  String get skip => '건너뛰기';

  @override
  String get skipTitle => '이 숫자를 건너뛸까요?';

  @override
  String get skipBody =>
      '풀이를 볼까요? 원하지 않으면 아무것도 알려 주지 않아요. 숫자는 추첨 목록으로 돌아가고 다른 날 다시 도전할 수 있어요.';

  @override
  String get skipBodyAdventure =>
      '풀이를 볼까요? 원하지 않으면 아무것도 알려 주지 않아요. 스테이지는 길 위에 열린 채로 남아 나중에 다시 도전할 수 있어요.';

  @override
  String get skipBodyDaily => '풀이를 볼까요? 건너뛰면 오늘의 도전이 끝나요. 내일 새 번호판이 나와요.';

  @override
  String get skipBodyRetry =>
      '풀이를 볼까요? 원하지 않으면 아무것도 알려 주지 않고, 언제든 다시 도전할 수 있어요.';

  @override
  String get close => '닫기';

  @override
  String get skipYes => '네, 보여 주세요';

  @override
  String get skipNo => '아니요, 건너뛰기만';

  @override
  String get seeSolutionShort => '정답';

  @override
  String get verify => '확인';

  @override
  String get fixError => '오류를 고쳐 주세요';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => '복사';

  @override
  String get copied => '복사했어요!';

  @override
  String get pause => '일시정지';

  @override
  String get pausedTitle => '일시정지';

  @override
  String get pausedBody => '일시정지 중에는 식이 가려져요.';

  @override
  String get resume => '계속하기';

  @override
  String get timeUp => '시간 종료';

  @override
  String get loadingNumber => '숫자를 뽑는 중…';

  @override
  String get allSolvedCatalog =>
      '지금은 이 난이도의 숫자를 모두 풀었어요! 다른 난이도에 도전하거나 \'숫자 지정\' 모드에서 숫자를 입력해 보세요.';

  @override
  String get alreadySolved => '이 숫자는 이 난이도에서 이미 풀었어요. 다시 플레이할 수 있지만 점수는 없어요.';

  @override
  String get noGame => '진행 중인 게임이 없어요.';

  @override
  String get newGame => '새 게임';

  @override
  String get infoNumber => '숫자';

  @override
  String get infoDigits => '자릿수';

  @override
  String get infoMode => '모드';

  @override
  String get infoLevel => '난이도';

  @override
  String get wrongTitle => '틀린 등식';

  @override
  String wrongBody(String left, String right) {
    return '왼쪽은 $left, 오른쪽은 $right이에요. 고쳐서 다시 해 보세요.';
  }

  @override
  String get errDivisionByZero => '0으로 나누기';

  @override
  String get errDivisionByZeroBody => '0으로는 나눌 수 없어요. 강조된 기호를 바꿔 주세요.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return '나누어떨어지지 않음: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '$level 난이도에서는 모든 나눗셈이 정수여야 해요. 강조된 기호나 괄호를 바꿔 주세요.';
  }

  @override
  String get errFactorialDomain => '잘못된 팩토리얼';

  @override
  String get errFactorialDomainBody => '팩토리얼은 0 이상의 정수에만 쓸 수 있어요.';

  @override
  String get errFactorialTooLarge => '팩토리얼이 너무 커요';

  @override
  String get errFactorialTooLargeBody => '팩토리얼은 20!까지만 쓰세요.';

  @override
  String get errEvenRoot => '음수의 제곱근';

  @override
  String get errEvenRootBody => '음수의 제곱근은 실수가 아니에요.';

  @override
  String get errZeroNegPower => '0의 음수 거듭제곱';

  @override
  String get errZeroNegPowerBody => '0의 음수 거듭제곱은 정의되지 않아요.';

  @override
  String get errComplexPower => '실수가 아닌 거듭제곱';

  @override
  String get errComplexPowerBody => '밑이 음수이고 지수가 정수가 아니면 실수가 나오지 않아요.';

  @override
  String get errTooLarge => '숫자가 너무 커요';

  @override
  String get errTooLargeBody => '결과가 한도를 넘었어요. 다른 식을 써 보세요.';

  @override
  String get errNotAllowed => '이 난이도에 없는 연산자';

  @override
  String get errNotAllowedBody => '이 연산자는 이 난이도에서 쓸 수 없어요.';

  @override
  String get resultTrue => '참인 등식';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds초 만에 풀었어요';
  }

  @override
  String get resultLate => '정답이지만 시간 초과';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · 확인하기 전에 시간이 끝났어요';
  }

  @override
  String get revealedTitle => '가능한 풀이 하나';

  @override
  String revealedDetail(String number) {
    return '이번엔 점수가 없어요. $number은(는) 다시 도전할 수 있도록 추첨 목록에 남아요.';
  }

  @override
  String get revealedDetailAdventure =>
      '이번엔 별이 없어요. 스테이지는 다시 도전할 수 있도록 길 위에 열린 채로 남아요.';

  @override
  String get revealedDetailDaily => '이번엔 점수가 없어요. 내일 새 번호판이 나와요.';

  @override
  String get revealedDetailRetry => '이번엔 점수가 없어요. 언제든 다시 도전할 수 있어요.';

  @override
  String get points => '점수';

  @override
  String get total => '합계';

  @override
  String achievementUnlocked(String title) {
    return '업적: $title';
  }

  @override
  String get achievementBanner => '업적 달성';

  @override
  String savedReplay(String number) {
    return '$number은(는) 이미 푼 숫자에 있어요';
  }

  @override
  String get saving => '저장 중…';

  @override
  String get saveError => '저장하지 못했어요. 연결을 확인해 주세요.';

  @override
  String get menu => '메뉴';

  @override
  String get nextNumber => '다음 숫자';

  @override
  String get historyEyebrow => '나의 기록';

  @override
  String get historyTitle => '푼 문제';

  @override
  String get historyLoading => '기록을 불러오는 중…';

  @override
  String get solvedCount => '푼 숫자';

  @override
  String get skippedCount => '건너뛴 숫자';

  @override
  String get filterAll => '전체';

  @override
  String get historyEmpty => '아직 푼 숫자가 없어요. 시작해 볼까요?';

  @override
  String get historyError => '기록을 불러오지 못했어요.';

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get latexCopied => 'LaTeX를 복사했어요';

  @override
  String get lateTag => '시간 초과';

  @override
  String get skippedEmpty => '건너뛴 숫자가 없어요. 건너뛴 숫자는 여기에 나타나서 다시 도전할 수 있어요.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 건너뜀',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => '정답 확인함';

  @override
  String get tryAgain => '도전';

  @override
  String achievementsTitle(int count, int total) {
    return '업적 · $count/$total';
  }

  @override
  String get achievementUnlockedShort => '달성';

  @override
  String get achievementLocked => '잠김';

  @override
  String get achFirstSolve => '첫 번호판';

  @override
  String get achFirstSolveDesc => '첫 숫자를 풀어요.';

  @override
  String get achTenInTime => '시계보다 빠르게';

  @override
  String get achTenInTimeDesc => '시간 안에 숫자 10개를 풀어요.';

  @override
  String get achBlind => '눈 가리고';

  @override
  String get achBlindDesc => '실시간 값 없이 숫자를 풀어요.';

  @override
  String get achThreeStars => '만만치 않은 상대';

  @override
  String get achThreeStarsDesc => '★3 숫자를 풀어요.';

  @override
  String get achAllLevels => '모든 계단';

  @override
  String get achAllLevelsDesc => '모든 난이도에서 숫자를 하나씩 풀어요.';

  @override
  String get achStreak5 => '연승 행진';

  @override
  String get achStreak5Desc => '시간 안에, 힌트 없이 5개 연속으로 맞혀요.';

  @override
  String get achDaily7 => '꽉 찬 일주일';

  @override
  String get achDaily7Desc => '7일 연속으로 매일 번호판을 풀어요.';

  @override
  String get achHundred => '백 개 달성';

  @override
  String get achHundredDesc => '숫자 100개를 풀어요.';

  @override
  String get settingsEyebrow => '환경설정';

  @override
  String get settingsTitle => '설정';

  @override
  String get theme => '테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '밝게';

  @override
  String get themeDark => '어둡게';

  @override
  String get themeHint => '다른 테마를 고르기 전까지 기기의 테마를 따라가요.';

  @override
  String get settingsGame => '게임';

  @override
  String get settingsLiveValues => '실시간 값';

  @override
  String get settingsLiveValuesHint => '식을 만드는 동안 = 양쪽의 값을 보여 줘요.';

  @override
  String get settingsHaptics => '진동';

  @override
  String get settingsReduceMotion => '움직임 줄이기';

  @override
  String get settingsReduceMotionHint => '기호, 축하, 힌트 애니메이션을 꺼요.';

  @override
  String get settingsHints => '첫 게임 튜토리얼';

  @override
  String get settingsHintsHint => '켜면 다음 게임에서 안내(1 × 2 × 3 = 6)를 다시 해요.';

  @override
  String get seedColor => '기본 색상';

  @override
  String get pickColor => '색상 고르기';

  @override
  String get fontFamily => '글꼴';

  @override
  String get fontSize => '글자 크기';

  @override
  String get fontSample => '네 숫자를 순서대로 쓰세요.';

  @override
  String get sound => '소리';

  @override
  String get soundEffects => '효과음';

  @override
  String get music => '음악';

  @override
  String get languageSection => '언어';

  @override
  String get signOut => '로그아웃';

  @override
  String get accountTooltip => '내 계정';

  @override
  String get accountProfile => '프로필 보기';

  @override
  String get settingsReset => '기본값으로 되돌리기';

  @override
  String get settingsResetTitle => '기본 설정으로 되돌릴까요?';

  @override
  String get settingsResetBody =>
      '테마, 색상, 글자 크기, 게임 옵션, 소리, 언어가 기본값으로 돌아가요. 진행 상황, 점수, 기록은 그대로예요.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => '이메일';

  @override
  String get player => '플레이어';

  @override
  String get settingsGroupPlayer => '플레이어';

  @override
  String get settingsGroupAppearance => '모양';

  @override
  String get settingsGroupGame => '게임';

  @override
  String get statDayStreak => '연속 일수';

  @override
  String get avatarCreate => '내 아바타 만들기';

  @override
  String get avatarYours => '내 아바타';

  @override
  String get openProfile => '내 프로필 열기';

  @override
  String get avatarTitle => '내 로봇';

  @override
  String get avatarPreview => '로봇 미리보기';

  @override
  String get avatarShuffle => '섞기';

  @override
  String get avatarSave => '아바타 저장';

  @override
  String get avatarSaved => '저장됨';

  @override
  String get avatarSaveError => '지금은 아바타를 저장하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get avatarGroupHead => '머리';

  @override
  String get avatarGroupTop => '정수리';

  @override
  String get avatarGroupEyes => '눈';

  @override
  String get avatarGroupMouth => '입';

  @override
  String get avatarGroupSide => '옆면';

  @override
  String get avatarGroupAcc => '액세서리';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': '둥근 모서리',
      'square': '네모',
      'capsule': '캡슐',
      'round': '동그라미',
      'octagon': '팔각형',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': '없음',
      'antenna': '안테나',
      'twoAntennas': '안테나 두 개',
      'spring': '스프링',
      'heart': '하트',
      'propeller': '프로펠러',
      'dome': '돔',
      'crown': '왕관',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': '동그란 눈',
      'lashes': '속눈썹',
      'hearts': '하트 눈',
      'wink': '윙크',
      'sleepy': '졸린 눈',
      'glasses': '안경',
      'visor': '바이저',
      'cyclops': '외눈',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': '미소',
      'teeth': '작은 이',
      'open': '벌린 입',
      'wave': '물결',
      'grille': '그릴',
      'line': '일자',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': '없음',
      'bolts': '볼트',
      'headphones': '헤드폰',
      'gears': '톱니바퀴',
      'rods': '막대',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': '없음',
      'cheeks': '볼터치',
      'bowTie': '나비넥타이',
      'tie': '넥타이',
      'medal': '메달',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => '게임 방법';

  @override
  String get helpTabPlay => '플레이';

  @override
  String get helpTabOperators => '연산자';

  @override
  String get helpTabScoring => '점수';

  @override
  String get helpExample => '예시';

  @override
  String get helpExampleCaption => '번호판 1236으로 1 × 2 × 3 = 6을 만들 수 있어요.';

  @override
  String get helpKeys => '키보드';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter 확인 · Esc 건너뛰기 · ← → 커서 이동 · Ctrl+Z 되돌리기 · ⌫ 지우기 · H 힌트\n+ − * / ^ = 기호 · ( ) 괄호 · | 절댓값 · [ ] 내림 · $lb $rb 올림 · ! 팩토리얼 · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ는 두 숫자 사이에 들어가요. √, ∛, −x는 숫자나 여는 괄호 앞에, !는 뒤에 붙여요.';

  @override
  String get opAdd => '덧셈';

  @override
  String get opSub => '뺄셈';

  @override
  String get opMul => '곱셈';

  @override
  String get opDiv => '나눗셈';

  @override
  String get opPow => '거듭제곱';

  @override
  String get opNeg => '부호 바꾸기';

  @override
  String get opSqrt => '제곱근';

  @override
  String get opCbrt => '세제곱근';

  @override
  String get opFact => '팩토리얼';

  @override
  String get opAbs => '절댓값';

  @override
  String get opFloor => '내림';

  @override
  String get opCeil => '올림';

  @override
  String get lessonsTitle => '연산자 배우기';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total개 중 $done개 완료';
  }

  @override
  String get lessonsIntro =>
      '레슨마다 연산자 하나로 번호판을 단계별로 풀어 보여 줘요. 그다음은 시간 제한 없이 내 차례예요.';

  @override
  String get lessonDone => '레슨 완료';

  @override
  String get lessonPrev => '이전 단계';

  @override
  String get lessonNext => '다음 단계';

  @override
  String get lessonPlay => '재생';

  @override
  String get lessonNowYou => '이제 내 차례';

  @override
  String lessonStepStart(String number) {
    return '번호판 $number: 네 숫자를 순서대로.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a와(과) $b 사이에 $op($name)을(를) 넣어요.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op($name)을(를) 붙여요.';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return '마지막으로 $a와(과) $b 사이에 =: 양쪽 값이 같아요.';
  }

  @override
  String get help1 => '번호판의 네 숫자를 나온 순서대로 쓰세요.';

  @override
  String get help2 => '=는 두 숫자 사이에 한 번만 들어가고, 식을 양쪽으로 나눠요.';

  @override
  String get help3 =>
      '기호를 두 숫자 사이 빈칸으로 끌어오거나, 빈칸을 탭한 뒤 기호를 탭하세요. 괄호와 다른 짝 기호는 여는 것과 닫는 것 두 조각으로 나뉘어 있어요. 기호를 옮기려면 끌고, 빼려면 식 밖으로 끌어내거나 기호를 탭한 뒤 ✕를 누르세요.';

  @override
  String get help4 =>
      '식은 바로 아래에 LaTeX로 나오고, \'복사\'로 코드를 가져갈 수 있어요. \'확인\'은 양쪽이 같은지 봐요. \'건너뛰기\'는 풀이를 볼지 물어보고, 보지 않으면 그 숫자는 다른 날 다시 나와요.';

  @override
  String get helpFraction => '나누어떨어지지 않는 나눗셈(예: 5 ÷ 2)은 쉬움에서만 쓸 수 있어요.';

  @override
  String get helpScoringTitle => '점수 계산';

  @override
  String get helpScoringTime => '시간';

  @override
  String get helpScoringBaseCol => '기본';

  @override
  String get helpScoringBase => '푼 숫자마다 그 난이도의 기본 점수를 받아요.';

  @override
  String get helpScoringBonus => '시간 보너스: 확인할 때 남은 5초마다 +1점.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return '예: 보통(기본 $base점)에서 $seconds초 남기고 확인하면 $total점이에요.';
  }

  @override
  String get helpScoringLate => '시간이 끝나도 끝까지 풀면 푼 것으로 치지만, 점수는 0점이에요.';

  @override
  String get helpScoringReplay => '같은 난이도에서 이미 푼 숫자를 다시 풀어도 점수는 없어요.';

  @override
  String get helpScoringHints =>
      '힌트: 첫 번째는 =의 자리를 보여 주고(점수 2/3 유지), 두 번째는 기호 하나와 그 자리를 보여 주고(1/3), 세 번째는 정답을 보여 줘요(0점, 숫자는 추첨 목록으로 돌아가요).';

  @override
  String get helpScoringBlind => '블라인드: 실시간 값을 끈 채로 숫자 하나를 끝까지 풀면 점수가 1.25배.';

  @override
  String get helpScoringCombo =>
      '콤보: 시간 안에 힌트 없이 연속으로 맞힐 때마다 +10%(최대 +50%). 건너뛰면 콤보가 초기화돼요.';

  @override
  String get helpDayStreak =>
      '연속 일수: 어떤 모드든 매일 번호판을 하나 이상 풀면 연속 기록이 늘어요. 정답을 본 것은 세지 않아요.';

  @override
  String get helpScoringPractice => '연습과 레슨에는 점수가 없어요.';

  @override
  String helpScoringPause(int seconds) {
    return '숫자마다 $seconds초짜리 일시정지를 한 번 쓸 수 있어요. 일시정지 중에는 시계가 멈추고 식이 가려져요.';
  }

  @override
  String get helpGotIt => '알겠어요';

  @override
  String get homePage => '홈 화면';

  @override
  String get adventureCurrent => '현재';

  @override
  String adventureCollapse(String level) {
    return '$level 접기';
  }

  @override
  String adventureExpand(String level) {
    return '$level 펼치기';
  }

  @override
  String adventureStage(int number) {
    return '스테이지 $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return '이전 난이도에서 스테이지 $count개를 깨면 열려요.';
  }

  @override
  String get adventureLockedStage => '앞의 스테이지를 깨면 이 스테이지가 열려요.';

  @override
  String get adventureStarsRule => '풀면 ★, 시간 안에 힌트 없이 풀면 ★★, 시간을 절반 이상 남기면 ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return '모험의 처음 $count개 스테이지는 시간 제한이 없어요. 시간은 재지만 끝나지 않아요.';
  }

  @override
  String adventureContinue(int number) {
    return '스테이지 $number 이어 하기';
  }

  @override
  String get adventureAllDone => '길을 끝까지 다 걸었어요!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '별 $count개',
      zero: '별 없음',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => '다음 스테이지';

  @override
  String get adventureTrail => '길';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return '스테이지 $number, 번호판 $plate, $state';
  }

  @override
  String get adventureStateDone => '완료';

  @override
  String get adventureStateOpen => '열림';

  @override
  String get adventureStateLocked => '잠김';

  @override
  String get adventureOps => '연산자';

  @override
  String get challengeClockTitle => '타임 어택';

  @override
  String get challengeClockTag => '3분';

  @override
  String get challengeClockDesc =>
      '3분 동안 번호판을 최대한 많이 풀어요. 건너뛰면 10초가 줄어요. 한 단계 오를 때마다 +10초.';

  @override
  String get challengeRestrictedTitle => '제한 모드';

  @override
  String get challengeRestrictedTag => '추가 규칙';

  @override
  String get challengeRestrictedDesc =>
      '번호판마다 규칙이 붙어요: + 금지, = 위치 고정, 필수 연산자… 목숨은 3개예요.';

  @override
  String get challengeLadder =>
      '두 도전 모두 쉬움에서 시작해 3문제 맞힐 때마다 한 단계씩 올라 어려움까지 가요. 힌트와 일시정지는 없어요.';

  @override
  String get challengeRecord => '기록';

  @override
  String get challengePlays => '플레이 횟수';

  @override
  String get challengePlay => '플레이';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '번호판 $count개',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return '$step단계';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '목숨 $count개',
      zero: '목숨 없음',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return '건너뛰기 −$seconds초';
  }

  @override
  String get runSkipLife => '건너뛰기 −♥';

  @override
  String get ruleTitle => '번호판 규칙';

  @override
  String ruleForbid(String op) {
    return '이 번호판에서는 $op을(를) 쓸 수 없어요.';
  }

  @override
  String ruleRequire(String op) {
    return '이 번호판에서는 식에 $op이(가) 꼭 있어야 해요.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return '이 번호판에서는 =가 $a와(과) $b 사이에 있어야 해요.';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op 금지';
  }

  @override
  String get ruleBroken => '참이지만 규칙 위반';

  @override
  String get runRight => '정답!';

  @override
  String get runRightDetail => '곧 다음 번호판이 나와요.';

  @override
  String runStepUp(int step, int seconds) {
    return '$step단계로 올라가서 $seconds초를 더 받았어요.';
  }

  @override
  String get runPlateLost => '번호판을 놓쳤어요';

  @override
  String get runPlateLostDetail => '목숨 하나를 잃었어요. 규칙을 지키는 풀이를 보여 드릴게요.';

  @override
  String get runOverClock => '시간 종료';

  @override
  String get runOverLives => '목숨이 다 떨어졌어요';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '번호판 $count개를 풀었어요',
      zero: '푼 번호판이 없어요',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => '신기록!';

  @override
  String runBest(int count) {
    return '기록: $count';
  }

  @override
  String get runPlayAgain => '다시 하기';

  @override
  String get runNextPlate => '다음 번호판';

  @override
  String get runLastSolution => '마지막 번호판의 풀이:';

  @override
  String get coverHaveAccount => '계정이 있나요?';

  @override
  String get coverSignIn => '로그인';

  @override
  String get loginGuest => '게스트로 계속하기';

  @override
  String get guestError => '게스트로 시작하지 못했어요. 다시 시도해 주세요.';

  @override
  String get guest => '게스트';

  @override
  String get guestSubtitle => '진행 상황이 이 기기에만 저장돼요';

  @override
  String get guestCreateAccount => '계정 만들기';

  @override
  String get guestSignOutTitle => '게스트 모드를 끝낼까요?';

  @override
  String get guestSignOutBody => '게스트 진행 상황이 사라져요. 남기고 싶다면 먼저 계정을 만드세요.';

  @override
  String get guestSignOutConfirm => '나가고 진행 상황 지우기';

  @override
  String get remindTitle => '진행 상황을 저장하세요';

  @override
  String get remindFirstGame => '재미있나요? 계정을 만들면 푼 숫자가 남고 어느 기기에서든 플레이할 수 있어요.';

  @override
  String get remindFirstAchievement =>
      '첫 업적! 게스트로는 이 기기에만 남아요. 잃어버리지 않도록 계정을 만드세요.';

  @override
  String remindSolved(int n) {
    return '벌써 번호판 $n개를 풀었어요! 이 진행 상황을 잃지 않도록 계정을 만드세요.';
  }

  @override
  String get remindLater => '나중에';

  @override
  String get linkTitle => '계정 만들기';

  @override
  String get linkBody => '게스트로 한 모든 것이 새 계정으로 옮겨져요.';

  @override
  String get linkGoogle => 'Google로 계속하기';

  @override
  String get linkEmail => '이메일';

  @override
  String get linkPassword => '비밀번호';

  @override
  String get linkSubmit => '이메일로 계정 만들기';

  @override
  String get linkDone => '계정을 만들었어요! 진행 상황이 저장됐어요.';

  @override
  String get linkExistsTitle => '이미 있는 계정이에요';

  @override
  String get linkExistsBody => '이 계정으로 로그인하면 이 기기의 게스트 진행 상황이 지워져요.';

  @override
  String get linkExistsConfirm => '그래도 로그인';

  @override
  String get linkWeakPassword => '비밀번호는 6자 이상이어야 해요.';

  @override
  String get linkInvalidEmail => '이메일이 올바르지 않아요.';

  @override
  String get linkWrongPassword => '이 계정의 비밀번호가 틀렸어요.';

  @override
  String get linkError => '계정을 만들지 못했어요. 다시 시도해 주세요.';

  @override
  String get save => '저장';

  @override
  String get accountEditName => '이름 바꾸기';

  @override
  String get accountNameLabel => '이름';

  @override
  String get accountNameEmpty => '이름을 입력하세요.';

  @override
  String get accountNameSaved => '이름을 바꿨어요.';

  @override
  String get accountChangePassword => '비밀번호 바꾸기';

  @override
  String get accountCurrentPassword => '현재 비밀번호';

  @override
  String get accountNewPassword => '새 비밀번호';

  @override
  String get accountPasswordSaved => '비밀번호를 바꿨어요.';

  @override
  String get accountWrongPassword => '현재 비밀번호가 틀렸어요.';

  @override
  String get accountTooManyAttempts => '연속으로 너무 많이 시도했어요. 잠시 기다렸다가 다시 시도해 주세요.';

  @override
  String get accountPasswordError => '비밀번호를 바꾸지 못했어요. 다시 시도해 주세요.';

  @override
  String get accountForgotPassword => '비밀번호를 잊어버렸어요';

  @override
  String accountResetSent(String email) {
    return '$email(으)로 새 비밀번호를 만들 수 있는 링크를 보냈어요.';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a와(과) $b 사이 빈칸';
  }

  @override
  String slotStart(int a) {
    return '$a 앞 빈칸';
  }

  @override
  String slotEnd(int a) {
    return '$a 뒤 빈칸';
  }

  @override
  String get verifyMissingSign => '기호가 하나 빠졌어요';

  @override
  String verifyUnclosed(String sign) {
    return '$sign을(를) 닫아 주세요';
  }

  @override
  String verifyStray(String sign) {
    return '$sign이(가) 남아요';
  }

  @override
  String get verifyMissingEquals => '=가 없어요';

  @override
  String get paletteOps => '연산';

  @override
  String get paletteFunctions => '함수';

  @override
  String get paletteBrackets => '열고 닫기';

  @override
  String get tipOpenParen => '여는 괄호';

  @override
  String get tipCloseParen => '닫는 괄호';

  @override
  String tipOpen(String name) {
    return '열기 · $name';
  }

  @override
  String tipClose(String name) {
    return '닫기 · $name';
  }

  @override
  String get paletteCarryHint => '식의 빈칸을 탭하세요';

  @override
  String get paletteSlotHint => '기호를 고르세요';

  @override
  String get paletteSignHint => '바꿀 다른 기호를 고르세요';

  @override
  String get treeTitle => '트리';

  @override
  String get showTree => '트리 보기';

  @override
  String get dropNowhere => '그 기호는 거기에 들어갈 수 없어요.';

  @override
  String tutorialTapSlot(int a, int b) {
    return '이제 $a와(과) $b 사이 빈칸을 탭하세요.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first, $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a와(과) $b 사이에는 $op이(가) 오고, 그 부분은 괄호 안에 있어요.';
  }

  @override
  String get settingsAbout => '정보';

  @override
  String get helpPrecedence =>
      '계산은 보통 순서대로 해요: 먼저 xʸ, 다음에 ×와 ÷, 마지막에 +와 −. 어떤 부분을 먼저 계산하려면 괄호로 묶으세요.';
}
