// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'サウンドオン';

  @override
  String get soundOff => 'サウンドオフ';

  @override
  String get navHome => 'ホーム';

  @override
  String get navHistory => '解いた問題';

  @override
  String get navGame => 'ゲーム';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get navSettings => '設定';

  @override
  String get notFound => 'ページが見つかりません。';

  @override
  String get back => '戻る';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'もう一度';

  @override
  String get coverTagline => 'ナンバープレートの4つの数字を順番どおりに使って、正しい等式を作ろう。';

  @override
  String get coverTap => 'タップしてスタート';

  @override
  String get loginSubtitle => 'ログインすると、解いた数字が保存されます。';

  @override
  String get loginTeam => 'チーム';

  @override
  String loginMember(int n) {
    return 'メンバー $n';
  }

  @override
  String get loginCredit => 'ゲーム考案：Walter A. Carnielli 教授';

  @override
  String get loginOr => 'または';

  @override
  String get loginGoogle => 'Google でログイン';

  @override
  String get loginGoogleError => 'Google でログインできませんでした。もう一度お試しください。';

  @override
  String greeting(String name, int points) {
    return 'こんにちは、$name · $points pt';
  }

  @override
  String stepOf(int step, int total) {
    return 'ステップ $step/$total';
  }

  @override
  String get modeQuestion => 'どうやって遊ぶ？';

  @override
  String get modeEducational => '学ぶ';

  @override
  String get modeEducationalDesc => '演算子を覚えるための、ステップごとに解いた例。';

  @override
  String get modeRandom => 'ランダム';

  @override
  String get modeRandomDesc => 'まだ解いていない数字から出題されます。';

  @override
  String get modeSpecific => '数字を指定';

  @override
  String get modeSpecificDesc => '解きたい4桁の数字を自分で入力します。';

  @override
  String get modeChallenges => 'チャレンジ';

  @override
  String get modeChallengesDesc => '時間との勝負や、プレートごとの追加ルールで遊んで、自己ベストを更新しよう。';

  @override
  String get modeAdventure => 'アドベンチャー';

  @override
  String get modeAdventureDesc =>
      'ゲームのすべてのプレートが、かんたんからむずかしいまで1本の道に並びます。各ステージで最大3つ星。';

  @override
  String get modeDaily => '今日のプレート';

  @override
  String get modeDailyDesc => '毎日新しい数字がひとつ、全員共通。時間はいくらかけても大丈夫。';

  @override
  String get dailyAlreadyPlayed => '今日のプレートはもう遊びました。明日また新しいプレートで！';

  @override
  String get dailyCopy => '結果をコピー';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今日は $countString 人が遊びました',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => '今日はまだ誰も遊んでいません';

  @override
  String dailyDoneIn(String time) {
    return '$time でクリア';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'プレイヤーの $percent% より上';
  }

  @override
  String get dailyFirstToday => '今日いちばん乗りでした';

  @override
  String get dailyMissedTitle => '今回はならず';

  @override
  String get dailyComeBack => '明日は新しいプレートです';

  @override
  String get dailyShare => 'シェア';

  @override
  String get dailyTimer => 'このプレートは時間制限なし';

  @override
  String get dailyShareMissed => '未解決';

  @override
  String get dailyYourSolution => 'あなたの答え';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 日連続',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'ブラインド';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ヒント $count 回',
      zero: 'ヒントなし',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => '近日公開';

  @override
  String get continueLabel => '続ける';

  @override
  String modeLabel(String mode) {
    return 'モード：$mode';
  }

  @override
  String get chooseLevel => 'レベルを選ぶ';

  @override
  String get levelEasy => 'かんたん';

  @override
  String get levelIntermediate => 'ふつう';

  @override
  String get levelAdvanced => '上級';

  @override
  String get levelHard => 'むずかしい';

  @override
  String get levelEasyShort => 'かんたん';

  @override
  String get levelIntermediateShort => 'ふつう';

  @override
  String get levelAdvancedShort => '上級';

  @override
  String get levelHardShort => 'むずかしい';

  @override
  String get levelEasyNote => '割り切れない割り算（5 ÷ 2）が使える唯一のレベル。';

  @override
  String get levelIntermediateNote => '割り算は割り切れる必要があります。';

  @override
  String get levelAdvancedNote => '立方根とべき乗はなし。';

  @override
  String get levelHardNote => '四則演算と絶対値だけ。';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '演算子 $count 個',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '1問 $seconds 秒';
  }

  @override
  String levelBasePoints(int points) {
    return '基本 $points pt';
  }

  @override
  String get fourDigitNumber => '4桁の数字';

  @override
  String get typeFourDigits => '4つの数字を入力してください。';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number は「$level」では解けません。こちらで試して：$others。';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number はどのレベルでも解けません。別の数字を選んでください。';
  }

  @override
  String get start => 'スタート';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total 解決';
  }

  @override
  String get practiceMode => '練習（時間なし）';

  @override
  String get practiceModeHint => '自分のペースでどうぞ。ポイントはなく、履歴にも残りません。';

  @override
  String get practiceShort => '練習';

  @override
  String get practiceTimer => '時間なし';

  @override
  String pointsShort(int points) {
    return '$points pt';
  }

  @override
  String get hintStart =>
      '記号を2つの数字の間のすき間にドラッグするか、すき間をタップしてから記号を選びます。記号を外すときは、式の外へドラッグします。';

  @override
  String gapLabel(int n) {
    return 'すき間 $n';
  }

  @override
  String get removeOperator => '記号を外す';

  @override
  String hintTitle(int n) {
    return 'ヒント $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '= は $a と $b の間に入ります。';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a と $b の間は $op です。';
  }

  @override
  String hintTooltip(int n) {
    return 'ヒント $n（ポイントの1/3を消費）';
  }

  @override
  String get hintTooltipReveal => '答えを見る（ポイントなし）';

  @override
  String get hintRevealTitle => '答えを見ますか？';

  @override
  String get hintRevealBody => 'この数字はポイントなしで終わり、また出題の候補に戻ります。別の日にもう一度挑戦できます。';

  @override
  String secondsLeftA11y(int seconds) {
    return '残り $seconds 秒';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '× を $a と $b の間のすき間にドラッグしよう。';
  }

  @override
  String get tutorialLinkThree => '次は 2 と 3 の間にもうひとつ ×。';

  @override
  String get tutorialEqualsGap => '1 × 2 × 3 は 6。= を 3 と 6 の間のすき間に置こう。';

  @override
  String get tutorialVerify => '6 = 6！「チェック」をタップして確かめよう。';

  @override
  String get tutorialOffScript => 'いろいろ試してOK！チュートリアルに戻るには、↶ 元に戻すで1手前に戻ります。';

  @override
  String get tutorialSkip => 'チュートリアルをスキップ';

  @override
  String get liveValuesShow => 'ライブ値を表示';

  @override
  String get liveValuesHide => 'ライブ値を隠す';

  @override
  String get toggleParens => 'かっこ';

  @override
  String get undo => '元に戻す';

  @override
  String get skip => 'スキップ';

  @override
  String get skipTitle => 'この数字をスキップしますか？';

  @override
  String get skipBody => '答えを見ますか？見なくても大丈夫。何も明かさずに、数字はまた出題の候補に戻り、別の日に挑戦できます。';

  @override
  String get skipBodyAdventure =>
      '答えを見ますか？見なくても大丈夫。何も明かさずに、ステージは道の上で開いたままになり、あとで挑戦できます。';

  @override
  String get skipBodyDaily => '答えを見ますか？スキップすると今日の挑戦は終わります。明日は新しいプレートです。';

  @override
  String get skipBodyRetry => '答えを見ますか？見なくても大丈夫。何も明かさないので、いつでもまた挑戦できます。';

  @override
  String get close => '閉じる';

  @override
  String get skipYes => 'はい、見せて';

  @override
  String get skipNo => 'いいえ、スキップだけ';

  @override
  String get seeSolutionShort => '答え';

  @override
  String get verify => 'チェック';

  @override
  String get fixError => 'エラーを直してください';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'コピー';

  @override
  String get copied => 'コピーしました！';

  @override
  String get pause => '一時停止';

  @override
  String get pausedTitle => '一時停止中';

  @override
  String get pausedBody => '一時停止中は式が隠れます。';

  @override
  String get resume => '再開';

  @override
  String get timeUp => '時間切れ';

  @override
  String get loadingNumber => '数字を選んでいます…';

  @override
  String get allSolvedCatalog =>
      'このレベルの数字は今のところ全部解きました！別のレベルを試すか、「数字を指定」で数字を入力してください。';

  @override
  String get alreadySolved => 'この数字はこのレベルで解いたことがあります。もう一度遊べますが、ポイントは入りません。';

  @override
  String get noGame => '進行中のゲームはありません。';

  @override
  String get newGame => '新しいゲーム';

  @override
  String get infoNumber => '数字';

  @override
  String get infoDigits => '各桁';

  @override
  String get infoMode => 'モード';

  @override
  String get infoLevel => 'レベル';

  @override
  String get wrongTitle => '等式が成り立ちません';

  @override
  String wrongBody(String left, String right) {
    return '左辺は $left、右辺は $right です。直してもう一度どうぞ。';
  }

  @override
  String get errDivisionByZero => '0 で割っています';

  @override
  String get errDivisionByZeroBody => '0 では割れません。強調された記号を変えてください。';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return '割り切れない割り算：$a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '「$level」では、割り算はすべて割り切れる必要があります。強調された記号かかっこを変えてください。';
  }

  @override
  String get errFactorialDomain => '使えない階乗';

  @override
  String get errFactorialDomainBody => '階乗は 0 以上の整数にしか使えません。';

  @override
  String get errFactorialTooLarge => '階乗が大きすぎます';

  @override
  String get errFactorialTooLargeBody => '階乗は 20! までにしてください。';

  @override
  String get errEvenRoot => '負の数の平方根';

  @override
  String get errEvenRootBody => '負の数の平方根は実数になりません。';

  @override
  String get errZeroNegPower => '0 の負のべき乗';

  @override
  String get errZeroNegPowerBody => '0 の負のべき乗は定義されていません。';

  @override
  String get errComplexPower => '実数にならないべき乗';

  @override
  String get errComplexPowerBody => '底が負で指数が整数でないと、実数になりません。';

  @override
  String get errTooLarge => '数が大きすぎます';

  @override
  String get errTooLargeBody => '結果が上限を超えました。別の式を試してください。';

  @override
  String get errNotAllowed => 'このレベルにない演算子';

  @override
  String get errNotAllowedBody => 'この演算子はこのレベルでは使えません。';

  @override
  String get resultTrue => '等式が成立！';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · $seconds 秒で解決';
  }

  @override
  String get resultLate => '正解、でも時間切れ';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · チェック前に時間切れ';
  }

  @override
  String get revealedTitle => '答えの一例';

  @override
  String revealedDetail(String number) {
    return '今回はポイントなし。$number は出題の候補に残るので、また挑戦できます。';
  }

  @override
  String get revealedDetailAdventure => '今回は星なし。ステージは道の上で開いたままなので、また挑戦できます。';

  @override
  String get revealedDetailDaily => '今回はポイントなし。明日は新しいプレートです。';

  @override
  String get revealedDetailRetry => '今回はポイントなし。いつでもまた挑戦できます。';

  @override
  String get points => 'ポイント';

  @override
  String get total => '合計';

  @override
  String achievementUnlocked(String title) {
    return '実績：$title';
  }

  @override
  String get achievementBanner => '実績解除';

  @override
  String savedReplay(String number) {
    return '$number はすでに解いた数字に入っています';
  }

  @override
  String get saving => '保存中…';

  @override
  String get saveError => '保存できませんでした。接続を確認してください。';

  @override
  String get menu => 'メニュー';

  @override
  String get nextNumber => '次の数字';

  @override
  String get historyEyebrow => 'あなたの履歴';

  @override
  String get historyTitle => '解いた問題';

  @override
  String get historyLoading => '履歴を読み込んでいます…';

  @override
  String get solvedCount => '解決';

  @override
  String get skippedCount => 'スキップ';

  @override
  String get filterAll => 'すべて';

  @override
  String get historyEmpty => 'まだ解いた数字はありません。始めましょうか？';

  @override
  String get historyError => '履歴を読み込めませんでした。';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get latexCopied => 'LaTeX をコピーしました';

  @override
  String get lateTag => '時間切れ';

  @override
  String get skippedEmpty => 'スキップした数字はありません。スキップするとここに出るので、また挑戦できます。';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回スキップ',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => '答えを見た';

  @override
  String get tryAgain => '挑戦';

  @override
  String achievementsTitle(int count, int total) {
    return '実績 · $count/$total';
  }

  @override
  String get achievementUnlockedShort => '解除済み';

  @override
  String get achievementLocked => '未解除';

  @override
  String get achFirstSolve => '最初のプレート';

  @override
  String get achFirstSolveDesc => '最初の数字を解く。';

  @override
  String get achTenInTime => '時計より速く';

  @override
  String get achTenInTimeDesc => '時間内に10個の数字を解く。';

  @override
  String get achBlind => '目隠し';

  @override
  String get achBlindDesc => 'ライブ値なしで数字を解く。';

  @override
  String get achThreeStars => '手ごわい相手';

  @override
  String get achThreeStarsDesc => '★3 の数字を解く。';

  @override
  String get achAllLevels => '全段制覇';

  @override
  String get achAllLevelsDesc => 'すべてのレベルで数字を解く。';

  @override
  String get achStreak5 => '絶好調';

  @override
  String get achStreak5Desc => '時間内・ヒントなしで5連続正解。';

  @override
  String get achDaily7 => 'まる1週間';

  @override
  String get achDaily7Desc => '7日連続で毎日プレートを解く。';

  @override
  String get achHundred => '百問達成';

  @override
  String get achHundredDesc => '100個の数字を解く。';

  @override
  String get settingsEyebrow => '環境設定';

  @override
  String get settingsTitle => '設定';

  @override
  String get theme => 'テーマ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeHint => '別のテーマを選ぶまで、端末のテーマに合わせます。';

  @override
  String get settingsGame => 'ゲーム';

  @override
  String get settingsLiveValues => 'ライブ値';

  @override
  String get settingsLiveValuesHint => '式を作っている間、= の両辺の値を表示します。';

  @override
  String get settingsHaptics => 'バイブレーション';

  @override
  String get settingsReduceMotion => '動きを減らす';

  @override
  String get settingsReduceMotionHint => '記号、お祝い、ヒントのアニメーションをオフにします。';

  @override
  String get settingsHints => '初回のチュートリアル';

  @override
  String get settingsHintsHint => 'オンにすると、次のゲームで案内（1 × 2 × 3 = 6）をもう一度行います。';

  @override
  String get seedColor => 'ベースカラー';

  @override
  String get pickColor => '色を選ぶ';

  @override
  String get fontFamily => 'フォント';

  @override
  String get fontSize => '文字サイズ';

  @override
  String get fontSample => '4つの数字を順番どおりに使おう。';

  @override
  String get sound => 'サウンド';

  @override
  String get soundEffects => '効果音';

  @override
  String get music => '音楽';

  @override
  String get languageSection => '言語';

  @override
  String get signOut => 'ログアウト';

  @override
  String get accountTooltip => 'あなたのアカウント';

  @override
  String get accountProfile => 'プロフィールを見る';

  @override
  String get settingsReset => '初期設定に戻す';

  @override
  String get settingsResetTitle => '初期設定に戻しますか？';

  @override
  String get settingsResetBody =>
      'テーマ、色、文字サイズ、ゲームのオプション、サウンド、言語が初期設定に戻ります。進行状況、ポイント、記録はそのままです。';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'メール';

  @override
  String get player => 'プレイヤー';

  @override
  String get settingsGroupPlayer => 'プレイヤー';

  @override
  String get settingsGroupAppearance => '外観';

  @override
  String get settingsGroupGame => 'ゲーム';

  @override
  String get statDayStreak => '連続日数';

  @override
  String get avatarCreate => 'アバターを作る';

  @override
  String get avatarYours => 'あなたのアバター';

  @override
  String get openProfile => 'プロフィールを開く';

  @override
  String get avatarTitle => 'あなたのロボット';

  @override
  String get avatarPreview => 'ロボットのプレビュー';

  @override
  String get avatarShuffle => 'シャッフル';

  @override
  String get avatarSave => 'アバターを保存';

  @override
  String get avatarSaved => '保存しました';

  @override
  String get avatarSaveError => 'いまはアバターを保存できませんでした。少ししてからもう一度お試しください。';

  @override
  String get avatarGroupHead => '頭';

  @override
  String get avatarGroupTop => 'てっぺん';

  @override
  String get avatarGroupEyes => '目';

  @override
  String get avatarGroupMouth => '口';

  @override
  String get avatarGroupSide => '横';

  @override
  String get avatarGroupAcc => 'アクセサリー';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': '角丸',
      'square': '四角',
      'capsule': 'カプセル',
      'round': '丸',
      'octagon': '八角形',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'なし',
      'antenna': 'アンテナ',
      'twoAntennas': 'アンテナ2本',
      'spring': 'ばね',
      'heart': 'ハート',
      'propeller': 'プロペラ',
      'dome': 'ドーム',
      'crown': '王冠',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'まる目',
      'lashes': 'まつげ',
      'hearts': 'ハート',
      'wink': 'ウインク',
      'sleepy': 'ねむそう',
      'glasses': 'メガネ',
      'visor': 'バイザー',
      'cyclops': 'ひとつ目',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': '笑顔',
      'teeth': '小さな歯',
      'open': '開いた口',
      'wave': '波線',
      'grille': 'グリル',
      'line': 'まっすぐ',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'なし',
      'bolts': 'ボルト',
      'headphones': 'ヘッドホン',
      'gears': '歯車',
      'rods': 'ロッド',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'なし',
      'cheeks': 'ほっぺ',
      'bowTie': '蝶ネクタイ',
      'tie': 'ネクタイ',
      'medal': 'メダル',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => '遊び方';

  @override
  String get helpTabPlay => '遊び方';

  @override
  String get helpTabOperators => '演算子';

  @override
  String get helpTabScoring => 'ポイント';

  @override
  String get helpExample => '例';

  @override
  String get helpExampleCaption => 'プレート 1236 なら 1 × 2 × 3 = 6 が作れます。';

  @override
  String get helpKeys => 'キーボード';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter チェック · Esc スキップ · ← → カーソル移動 · Ctrl+Z 元に戻す · ⌫ 削除 · H ヒント\n+ − * / ^ = 記号 · ( ) かっこ · | 絶対値 · [ ] 切り捨て · $lb $rb 切り上げ · ! 階乗 · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ は2つの数字の間に入ります。√、∛、−x は数字か開きかっこの前に、! は後ろに付けます。';

  @override
  String get opAdd => '足し算';

  @override
  String get opSub => '引き算';

  @override
  String get opMul => '掛け算';

  @override
  String get opDiv => '割り算';

  @override
  String get opPow => 'べき乗';

  @override
  String get opNeg => '符号反転';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFact => '階乗';

  @override
  String get opAbs => '絶対値';

  @override
  String get opFloor => '切り捨て';

  @override
  String get opCeil => '切り上げ';

  @override
  String get lessonsTitle => '演算子を学ぶ';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$total レッスン中 $done 完了';
  }

  @override
  String get lessonsIntro =>
      '各レッスンでは、ひとつの演算子でプレートをステップごとに解いて見せます。そのあとは時間なしであなたの番です。';

  @override
  String get lessonDone => 'レッスン完了';

  @override
  String get lessonPrev => '前のステップ';

  @override
  String get lessonNext => '次のステップ';

  @override
  String get lessonPlay => '再生';

  @override
  String get lessonNowYou => 'あなたの番';

  @override
  String lessonStepStart(String number) {
    return 'プレート $number：4つの数字を順番どおりに。';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '$a と $b の間に $op（$name）を置きます。';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '$op（$name）を付けます。';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return '最後に $a と $b の間に =：両辺が同じ値になります。';
  }

  @override
  String get help1 => 'プレートの4つの数字を、並んでいる順番どおりに使います。';

  @override
  String get help2 => '= は2つの数字の間に1回だけ入り、式を両辺に分けます。';

  @override
  String get help3 =>
      '記号を2つの数字の間のすき間にドラッグするか、すき間をタップしてから記号をタップします。かっこなどのペアは、開くものと閉じるものの2つに分かれています。記号を動かすにはドラッグ、外すには式の外へドラッグするか、記号をタップして ✕ を押します。';

  @override
  String get help4 =>
      '式はすぐ下に LaTeX で表示され、「コピー」でコードを取れます。「チェック」は両辺が等しいかを確かめます。「スキップ」は答えを見るか聞いてきます。見ない場合、その数字は別の日にまた出ます。';

  @override
  String get helpFraction => '割り切れない割り算（5 ÷ 2 など）は「かんたん」でだけ使えます。';

  @override
  String get helpScoringTitle => 'スコア';

  @override
  String get helpScoringTime => '時間';

  @override
  String get helpScoringBaseCol => '基本';

  @override
  String get helpScoringBase => '解いた数字ごとに、そのレベルの基本ポイントが入ります。';

  @override
  String get helpScoringBonus => '時間ボーナス：チェックした時点で残っている5秒ごとに +1 ポイント。';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return '例：「ふつう」（基本 $base）で残り $seconds 秒でチェックすると $total ポイント。';
  }

  @override
  String get helpScoringLate => '時間切れでも最後まで解けば解決扱いになりますが、ポイントは 0 です。';

  @override
  String get helpScoringReplay => '同じレベルで解いた数字をもう一度解いても、ポイントは入りません。';

  @override
  String get helpScoringHints =>
      'ヒント：1つ目は = の位置（ポイントは 2/3 残る）、2つ目は記号ひとつとその位置（1/3）、3つ目は答えを表示（0 ポイント、数字は出題の候補に戻る）。';

  @override
  String get helpScoringBlind => 'ブラインド：ライブ値をオフにしたまま数字を最後まで解くと、ポイントが 1.25 倍。';

  @override
  String get helpScoringCombo =>
      'コンボ：時間内・ヒントなしで連続正解するたびに +10%（最大 +50%）。スキップするとコンボはリセット。';

  @override
  String get helpDayStreak =>
      '連続日数：どのモードでもいいので毎日1枚以上プレートを解くと、連続記録が伸びます。答えを見た場合は数えません。';

  @override
  String get helpScoringPractice => '練習とレッスンにはポイントがありません。';

  @override
  String helpScoringPause(int seconds) {
    return '1問につき $seconds 秒の一時停止が1回使えます。一時停止中は時計が止まり、式が隠れます。';
  }

  @override
  String get helpGotIt => 'わかった';

  @override
  String get homePage => 'ホームページ';

  @override
  String get adventureCurrent => '現在';

  @override
  String adventureCollapse(String level) {
    return '$levelを閉じる';
  }

  @override
  String adventureExpand(String level) {
    return '$levelを表示';
  }

  @override
  String adventureStage(int number) {
    return 'ステージ $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return '前のレベルで $count ステージクリアすると開きます。';
  }

  @override
  String get adventureLockedStage => '前のステージをクリアすると、このステージが開きます。';

  @override
  String get adventureStarsRule => '解けば ★、時間内・ヒントなしで ★★、時間を半分以上残せば ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return 'アドベンチャーの最初の $count ステージには時間制限がありません。時間は計りますが、切れることはありません。';
  }

  @override
  String adventureContinue(int number) {
    return 'ステージ $number を続ける';
  }

  @override
  String get adventureAllDone => '道を最後まで進みました！';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '星 $count 個',
      zero: '星なし',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => '次のステージ';

  @override
  String get adventureTrail => '道のり';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'ステージ $number、プレート $plate、$state';
  }

  @override
  String get adventureStateDone => 'クリア';

  @override
  String get adventureStateOpen => '挑戦可能';

  @override
  String get adventureStateLocked => '未開放';

  @override
  String get adventureOps => '演算子';

  @override
  String get challengeClockTitle => 'タイムアタック';

  @override
  String get challengeClockTag => '3分';

  @override
  String get challengeClockDesc =>
      '3分でできるだけ多くのプレートを解こう。スキップは10秒のロス。1段上がるごとに +10 秒。';

  @override
  String get challengeRestrictedTitle => 'しばりあり';

  @override
  String get challengeRestrictedTag => '追加ルール';

  @override
  String get challengeRestrictedDesc =>
      'プレートごとにルールがあります：+ 禁止、= の位置固定、必須の演算子… ライフは3つ。';

  @override
  String get challengeLadder =>
      'どちらのチャレンジも「かんたん」から始まり、3問正解ごとに1段上がって「むずかしい」まで進みます。ヒントも一時停止もありません。';

  @override
  String get challengeRecord => '記録';

  @override
  String get challengePlays => 'プレイ回数';

  @override
  String get challengePlay => 'プレイ';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return '$step 段目';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ライフ $count',
      zero: 'ライフなし',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'スキップ −$seconds 秒';
  }

  @override
  String get runSkipLife => 'スキップ −♥';

  @override
  String get ruleTitle => 'プレートのルール';

  @override
  String ruleForbid(String op) {
    return 'このプレートでは $op が使えません。';
  }

  @override
  String ruleRequire(String op) {
    return 'このプレートでは式に $op を使う必要があります。';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'このプレートでは = を $a と $b の間に置く必要があります。';
  }

  @override
  String ruleShortForbid(String op) {
    return '$op なし';
  }

  @override
  String get ruleBroken => '成り立つけれどルール違反';

  @override
  String get runRight => '正解！';

  @override
  String get runRightDetail => 'すぐに次のプレートが出ます。';

  @override
  String runStepUp(int step, int seconds) {
    return '$step 段目に上がり、$seconds 秒増えました。';
  }

  @override
  String get runPlateLost => 'プレートを落としました';

  @override
  String get runPlateLostDetail => 'ライフがひとつ減りました。ルールを守った答えの一例です。';

  @override
  String get runOverClock => '時間切れ';

  @override
  String get runOverLives => 'ライフがなくなりました';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚解決',
      zero: '解いたプレートなし',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => '新記録！';

  @override
  String runBest(int count) {
    return '記録：$count';
  }

  @override
  String get runPlayAgain => 'もう一度';

  @override
  String get runNextPlate => '次のプレート';

  @override
  String get runLastSolution => '最後のプレートの答えの一例：';

  @override
  String get coverHaveAccount => 'アカウントをお持ちですか？';

  @override
  String get coverSignIn => 'ログイン';

  @override
  String get loginGuest => 'ゲストとして続ける';

  @override
  String get guestError => 'ゲストとして始められませんでした。もう一度お試しください。';

  @override
  String get guest => 'ゲスト';

  @override
  String get guestSubtitle => '進行状況はこの端末にだけ保存されます';

  @override
  String get guestCreateAccount => 'アカウントを作成';

  @override
  String get guestSignOutTitle => 'ゲストモードを終了しますか？';

  @override
  String get guestSignOutBody => 'ゲストの進行状況は消えてしまいます。残したい場合は、先にアカウントを作成してください。';

  @override
  String get guestSignOutConfirm => '終了して進行状況を消す';

  @override
  String get remindTitle => '進行状況を保存しよう';

  @override
  String get remindFirstGame => '楽しんでいますか？アカウントを作ると、解いた数字が残り、どの端末でも遊べます。';

  @override
  String get remindFirstAchievement =>
      '初めての実績！ゲストのままだとこの端末にしか残りません。なくさないようにアカウントを作りましょう。';

  @override
  String remindSolved(int n) {
    return 'もう $n 枚のプレートを解きました！この進行状況をなくさないよう、アカウントを作りましょう。';
  }

  @override
  String get remindLater => 'あとで';

  @override
  String get linkTitle => 'アカウントを作成';

  @override
  String get linkBody => 'ゲストで遊んだ内容はすべて新しいアカウントに移ります。';

  @override
  String get linkGoogle => 'Google で続ける';

  @override
  String get linkEmail => 'メール';

  @override
  String get linkPassword => 'パスワード';

  @override
  String get linkSubmit => 'メールでアカウントを作成';

  @override
  String get linkDone => 'アカウントを作成しました！進行状況は保存されています。';

  @override
  String get linkExistsTitle => 'このアカウントはすでにあります';

  @override
  String get linkExistsBody => 'このアカウントにログインすると、この端末のゲストの進行状況は消えます。';

  @override
  String get linkExistsConfirm => 'それでもログイン';

  @override
  String get linkWeakPassword => 'パスワードは6文字以上にしてください。';

  @override
  String get linkInvalidEmail => 'メールアドレスが正しくありません。';

  @override
  String get linkWrongPassword => 'このアカウントのパスワードが違います。';

  @override
  String get linkError => 'アカウントを作成できませんでした。もう一度お試しください。';

  @override
  String get save => '保存';

  @override
  String get accountEditName => '名前を変更';

  @override
  String get accountNameLabel => '名前';

  @override
  String get accountNameEmpty => '名前を入力してください。';

  @override
  String get accountNameSaved => '名前を更新しました。';

  @override
  String get accountChangePassword => 'パスワードを変更';

  @override
  String get accountCurrentPassword => '現在のパスワード';

  @override
  String get accountNewPassword => '新しいパスワード';

  @override
  String get accountPasswordSaved => 'パスワードを変更しました。';

  @override
  String get accountWrongPassword => '現在のパスワードが違います。';

  @override
  String get accountTooManyAttempts => '続けて何度も試したため、少し待ってからもう一度お試しください。';

  @override
  String get accountPasswordError => 'パスワードを変更できませんでした。もう一度お試しください。';

  @override
  String get accountForgotPassword => 'パスワードを忘れた';

  @override
  String accountResetSent(String email) {
    return '$email に新しいパスワードを設定するためのリンクを送りました。';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a と $b の間のすき間';
  }

  @override
  String slotStart(int a) {
    return '$a の前のすき間';
  }

  @override
  String slotEnd(int a) {
    return '$a の後ろのすき間';
  }

  @override
  String get verifyMissingSign => '記号が足りません';

  @override
  String verifyUnclosed(String sign) {
    return '$sign を閉じてください';
  }

  @override
  String verifyStray(String sign) {
    return '$sign が余っています';
  }

  @override
  String get verifyMissingEquals => '= がありません';

  @override
  String get paletteOps => '演算';

  @override
  String get paletteFunctions => '関数';

  @override
  String get paletteBrackets => '開く・閉じる';

  @override
  String get tipOpenParen => '開きかっこ';

  @override
  String get tipCloseParen => '閉じかっこ';

  @override
  String tipOpen(String name) {
    return '開く · $name';
  }

  @override
  String tipClose(String name) {
    return '閉じる · $name';
  }

  @override
  String get paletteCarryHint => '式のすき間をタップ';

  @override
  String get paletteSlotHint => '記号を選ぶ';

  @override
  String get paletteSignHint => '入れ替える記号を選ぶ';

  @override
  String get treeTitle => 'ツリー';

  @override
  String get showTree => 'ツリーを見る';

  @override
  String get dropNowhere => 'その記号はそこには置けません。';

  @override
  String tutorialTapSlot(int a, int b) {
    return '次は $a と $b の間のすき間をタップしよう。';
  }

  @override
  String teamNames(String first, String second) {
    return '$first と $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a と $b の間は $op で、その部分はかっこの中です。';
  }

  @override
  String get settingsAbout => 'このアプリについて';

  @override
  String get helpPrecedence =>
      '計算はふつうの順番どおり：まず xʸ、次に × と ÷、最後に + と −。先に計算したい部分はかっこでくくります。';
}
