// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => '声音已开';

  @override
  String get soundOff => '声音已关';

  @override
  String get navHome => '首页';

  @override
  String get navHistory => '已解出';

  @override
  String get navGame => '游戏';

  @override
  String get navHelp => '帮助';

  @override
  String get navSettings => '设置';

  @override
  String get notFound => '找不到页面。';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get ok => '确定';

  @override
  String get retry => '重试';

  @override
  String get coverTagline => '按顺序使用车牌上的四个数字，组成一个成立的等式。';

  @override
  String get coverTap => '点击开始';

  @override
  String get loginSubtitle => '登录后可以保存你解出的数字。';

  @override
  String get loginTeam => '团队';

  @override
  String loginMember(int n) {
    return '成员 $n';
  }

  @override
  String get loginCredit => '游戏由 Walter A. Carnielli 教授构思';

  @override
  String get loginOr => '或';

  @override
  String get loginGoogle => '使用 Google 登录';

  @override
  String get loginGoogleError => '无法使用 Google 登录，请重试。';

  @override
  String greeting(String name, int points) {
    return '你好，$name · $points 分';
  }

  @override
  String stepOf(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get modeQuestion => '想怎么玩？';

  @override
  String get modeEducational => '学习';

  @override
  String get modeEducationalDesc => '一步步解好的例子，带你认识各个运算符。';

  @override
  String get modeRandom => '随机';

  @override
  String get modeRandomDesc => '从你还没解出的数字中抽取。';

  @override
  String get modeSpecific => '指定数字';

  @override
  String get modeSpecificDesc => '自己输入想解的四位数。';

  @override
  String get modeChallenges => '挑战';

  @override
  String get modeChallengesDesc => '限时作答，或者每块车牌附加一条规则，试着打破自己的纪录。';

  @override
  String get modeAdventure => '冒险';

  @override
  String get modeAdventureDesc => '游戏中所有车牌排成一条路线，从简单到困难。每一关最多得 3 颗星。';

  @override
  String get modeDaily => '每日车牌';

  @override
  String get modeDailyDesc => '每天一个新数字，所有人都一样，时间随你用。';

  @override
  String get dailyAlreadyPlayed => '今天的车牌你已经玩过了。明天再来玩新的吧！';

  @override
  String get dailyCopy => '复制结果';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今天已有 $countString 人玩过',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => '今天还没有人玩';

  @override
  String dailyDoneIn(String time) {
    return '用时 $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return '超过了 $percent% 的玩家';
  }

  @override
  String get dailyFirstToday => '你是今天第一个玩的人';

  @override
  String get dailyMissedTitle => '这次没成功';

  @override
  String get dailyComeBack => '明天有新车牌';

  @override
  String get dailyShare => '分享';

  @override
  String get dailyTimer => '这块车牌不限时';

  @override
  String get dailyShareMissed => '未解出';

  @override
  String get dailyYourSolution => '你的解法';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续 $count 天',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => '盲解';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次提示',
      zero: '未用提示',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => '即将推出';

  @override
  String get continueLabel => '继续';

  @override
  String modeLabel(String mode) {
    return '模式：$mode';
  }

  @override
  String get chooseLevel => '选择难度';

  @override
  String get levelEasy => '简单';

  @override
  String get levelIntermediate => '中等';

  @override
  String get levelAdvanced => '进阶';

  @override
  String get levelHard => '困难';

  @override
  String get levelEasyShort => '简单';

  @override
  String get levelIntermediateShort => '中等';

  @override
  String get levelAdvancedShort => '进阶';

  @override
  String get levelHardShort => '困难';

  @override
  String get levelEasyNote => '唯一允许除不尽（5 ÷ 2）的难度。';

  @override
  String get levelIntermediateNote => '除法的结果必须是整数。';

  @override
  String get levelAdvancedNote => '没有立方根，也没有乘方。';

  @override
  String get levelHardNote => '只有四则运算和绝对值。';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个运算符',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '每个数字 $seconds 秒';
  }

  @override
  String levelBasePoints(int points) {
    return '基础分 $points';
  }

  @override
  String get fourDigitNumber => '四位数';

  @override
  String get typeFourDigits => '输入 4 个数字。';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number 在$level难度下无解。试试：$others。';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number 在任何难度下都无解。换一个数字吧。';
  }

  @override
  String get start => '开始';

  @override
  String levelProgress(int done, int total) {
    return '已解出 $done / $total';
  }

  @override
  String get practiceMode => '练习（不计时）';

  @override
  String get practiceModeHint => '按自己的节奏玩。不计分，也不记入历史。';

  @override
  String get practiceShort => '练习';

  @override
  String get practiceTimer => '不计时';

  @override
  String pointsShort(int points) {
    return '$points 分';
  }

  @override
  String get hintStart => '把符号拖到两个数字之间的空位，或者先点空位再选符号。要去掉符号，把它拖出算式即可。';

  @override
  String gapLabel(int n) {
    return '空位 $n';
  }

  @override
  String get removeOperator => '去掉符号';

  @override
  String hintTitle(int n) {
    return '提示 $n/3';
  }

  @override
  String hintEquals(int a, int b) {
    return '等号在 $a 和 $b 之间。';
  }

  @override
  String hintLink(int a, int b, String op) {
    return '$a 和 $b 之间是 $op。';
  }

  @override
  String hintTooltip(int n) {
    return '提示 $n（扣除 1/3 的分数）';
  }

  @override
  String get hintTooltipReveal => '显示答案（不得分）';

  @override
  String get hintRevealTitle => '显示答案？';

  @override
  String get hintRevealBody => '这个数字将以 0 分结束，并回到抽取池里，改天可以再试。';

  @override
  String secondsLeftA11y(int seconds) {
    return '还剩 $seconds 秒';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return '把 × 拖到 $a 和 $b 之间的空位。';
  }

  @override
  String get tutorialLinkThree => '再在 2 和 3 之间放一个 ×。';

  @override
  String get tutorialEqualsGap => '1 × 2 × 3 等于 6。把 = 放到 3 和 6 之间的空位。';

  @override
  String get tutorialVerify => '6 = 6！点“检查”确认。';

  @override
  String get tutorialOffScript => '随便试试也可以！想继续教程，就用 ↶ 撤销退回一步。';

  @override
  String get tutorialSkip => '跳过教程';

  @override
  String get liveValuesShow => '显示实时数值';

  @override
  String get liveValuesHide => '隐藏实时数值';

  @override
  String get toggleParens => '括号';

  @override
  String get undo => '撤销';

  @override
  String get skip => '跳过';

  @override
  String get skipTitle => '跳过这个数字？';

  @override
  String get skipBody => '要看一个解法吗？如果不想看，我们什么都不透露：这个数字会回到抽取池，改天可以再试。';

  @override
  String get skipBodyAdventure => '要看一个解法吗？如果不想看，我们什么都不透露：这一关会在路线上保持开放，之后可以再试。';

  @override
  String get skipBodyDaily => '要看一个解法吗？跳过会结束今天的尝试；明天有新车牌。';

  @override
  String get skipBodyRetry => '要看一个解法吗？如果不想看，我们什么都不透露，你随时可以再试。';

  @override
  String get close => '关闭';

  @override
  String get skipYes => '要，给我看';

  @override
  String get skipNo => '不，直接跳过';

  @override
  String get seeSolutionShort => '答案';

  @override
  String get verify => '检查';

  @override
  String get fixError => '请修正错误';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制！';

  @override
  String get pause => '暂停';

  @override
  String get pausedTitle => '已暂停';

  @override
  String get pausedBody => '暂停期间算式会被隐藏。';

  @override
  String get resume => '继续';

  @override
  String get timeUp => '时间到';

  @override
  String get loadingNumber => '正在抽取数字…';

  @override
  String get allSolvedCatalog => '这个难度的数字你暂时全部解出了！换个难度，或者在“指定数字”模式里输入一个数字。';

  @override
  String get alreadySolved => '你已经在这个难度解出过这个数字。可以再玩，但不得分。';

  @override
  String get noGame => '没有进行中的游戏。';

  @override
  String get newGame => '新游戏';

  @override
  String get infoNumber => '数字';

  @override
  String get infoDigits => '各位数';

  @override
  String get infoMode => '模式';

  @override
  String get infoLevel => '难度';

  @override
  String get wrongTitle => '等式不成立';

  @override
  String wrongBody(String left, String right) {
    return '左边等于 $left，右边等于 $right。调整后再试。';
  }

  @override
  String get errDivisionByZero => '除以零';

  @override
  String get errDivisionByZeroBody => '不能除以零。请换掉高亮的符号。';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return '除不尽：$a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return '在$level难度下，每个除法都必须得到整数。请换掉高亮的符号或调整括号。';
  }

  @override
  String get errFactorialDomain => '阶乘无效';

  @override
  String get errFactorialDomainBody => '阶乘只适用于 0 及以上的整数。';

  @override
  String get errFactorialTooLarge => '阶乘太大';

  @override
  String get errFactorialTooLargeBody => '阶乘最多只到 20!。';

  @override
  String get errEvenRoot => '负数开平方';

  @override
  String get errEvenRootBody => '负数的平方根不是实数。';

  @override
  String get errZeroNegPower => '零的负数次方';

  @override
  String get errZeroNegPowerBody => '0 的负数次方没有定义。';

  @override
  String get errComplexPower => '非实数的幂';

  @override
  String get errComplexPowerBody => '底数为负、指数不是整数时，结果不是实数。';

  @override
  String get errTooLarge => '数字太大';

  @override
  String get errTooLargeBody => '结果超出了上限。换一个算式试试。';

  @override
  String get errNotAllowed => '该难度没有这个运算符';

  @override
  String get errNotAllowedBody => '这个运算符在当前难度不可用。';

  @override
  String get resultTrue => '等式成立';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · 用时 $seconds 秒';
  }

  @override
  String get resultLate => '正确，但超时了';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · 检查前时间已到';
  }

  @override
  String get revealedTitle => '一种可能的解法';

  @override
  String revealedDetail(String number) {
    return '这次不得分。$number 会留在抽取池里，你可以再试。';
  }

  @override
  String get revealedDetailAdventure => '这次没有星。这一关会在路线上保持开放，你可以再试。';

  @override
  String get revealedDetailDaily => '这次不得分。明天有新车牌。';

  @override
  String get revealedDetailRetry => '这次不得分。你随时可以再试。';

  @override
  String get points => '得分';

  @override
  String get total => '总计';

  @override
  String achievementUnlocked(String title) {
    return '成就：$title';
  }

  @override
  String get achievementBanner => '解锁成就';

  @override
  String savedReplay(String number) {
    return '$number 已经在你的已解出列表里';
  }

  @override
  String get saving => '正在保存…';

  @override
  String get saveError => '保存失败。请检查网络连接。';

  @override
  String get menu => '菜单';

  @override
  String get nextNumber => '下一个数字';

  @override
  String get historyEyebrow => '你的记录';

  @override
  String get historyTitle => '已解出';

  @override
  String get historyLoading => '正在加载记录…';

  @override
  String get solvedCount => '已解出';

  @override
  String get skippedCount => '已跳过';

  @override
  String get filterAll => '全部';

  @override
  String get historyEmpty => '这里还没有解出的数字。开始吧？';

  @override
  String get historyError => '无法加载你的记录。';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get latexCopied => '已复制 LaTeX';

  @override
  String get lateTag => '超时';

  @override
  String get skippedEmpty => '没有跳过的数字。跳过的数字会出现在这里，方便你再试。';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '跳过 $count 次',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => '已看过答案';

  @override
  String get tryAgain => '再试';

  @override
  String achievementsTitle(int count, int total) {
    return '成就 · $count/$total';
  }

  @override
  String get achievementUnlockedShort => '已解锁';

  @override
  String get achievementLocked => '未解锁';

  @override
  String get achFirstSolve => '第一块车牌';

  @override
  String get achFirstSolveDesc => '解出你的第一个数字。';

  @override
  String get achTenInTime => '快过时钟';

  @override
  String get achTenInTimeDesc => '在时限内解出 10 个数字。';

  @override
  String get achBlind => '蒙眼高手';

  @override
  String get achBlindDesc => '不看实时数值解出一个数字。';

  @override
  String get achThreeStars => '硬骨头';

  @override
  String get achThreeStarsDesc => '解出一个 ★3 的数字。';

  @override
  String get achAllLevels => '步步登高';

  @override
  String get achAllLevelsDesc => '在每个难度各解出一个数字。';

  @override
  String get achStreak5 => '势如破竹';

  @override
  String get achStreak5Desc => '连续答对 5 个，不超时也不用提示。';

  @override
  String get achDaily7 => '整整一周';

  @override
  String get achDaily7Desc => '连续 7 天每天解出一块车牌。';

  @override
  String get achHundred => '百题斩';

  @override
  String get achHundredDesc => '解出 100 个数字。';

  @override
  String get settingsEyebrow => '偏好';

  @override
  String get settingsTitle => '设置';

  @override
  String get theme => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeHint => '在你另选之前，跟随设备的主题。';

  @override
  String get settingsGame => '游戏';

  @override
  String get settingsLiveValues => '实时数值';

  @override
  String get settingsLiveValuesHint => '搭建算式时显示等号两边各等于多少。';

  @override
  String get settingsHaptics => '振动';

  @override
  String get settingsReduceMotion => '减少动画';

  @override
  String get settingsReduceMotionHint => '关闭符号、庆祝和提示的动画。';

  @override
  String get settingsHints => '首局教程';

  @override
  String get settingsHintsHint => '打开后，下一局会重新演示引导（1 × 2 × 3 = 6）。';

  @override
  String get seedColor => '主色';

  @override
  String get pickColor => '选择颜色';

  @override
  String get fontFamily => '字体';

  @override
  String get fontSize => '字号';

  @override
  String get fontSample => '按顺序使用这四个数字。';

  @override
  String get sound => '声音';

  @override
  String get soundEffects => '音效';

  @override
  String get music => '音乐';

  @override
  String get languageSection => '语言';

  @override
  String get signOut => '退出登录';

  @override
  String get accountTooltip => '你的账号';

  @override
  String get accountProfile => '查看个人资料';

  @override
  String get settingsReset => '恢复默认';

  @override
  String get settingsResetTitle => '恢复默认设置？';

  @override
  String get settingsResetBody => '主题、颜色、字号、游戏选项、声音和语言都会恢复默认。你的进度、分数和纪录会保留。';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => '邮箱';

  @override
  String get player => '玩家';

  @override
  String get settingsGroupPlayer => '玩家';

  @override
  String get settingsGroupAppearance => '外观';

  @override
  String get settingsGroupGame => '游戏';

  @override
  String get statDayStreak => '连续天数';

  @override
  String get avatarCreate => '创建我的头像';

  @override
  String get avatarYours => '你的头像';

  @override
  String get openProfile => '打开你的个人资料';

  @override
  String get avatarTitle => '你的机器人';

  @override
  String get avatarPreview => '机器人预览';

  @override
  String get avatarShuffle => '随机';

  @override
  String get avatarSave => '保存头像';

  @override
  String get avatarSaved => '已保存';

  @override
  String get avatarSaveError => '现在无法保存你的头像，请稍后再试。';

  @override
  String get avatarGroupHead => '头部';

  @override
  String get avatarGroupTop => '头顶';

  @override
  String get avatarGroupEyes => '眼睛';

  @override
  String get avatarGroupMouth => '嘴巴';

  @override
  String get avatarGroupSide => '两侧';

  @override
  String get avatarGroupAcc => '配饰';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': '圆角',
      'square': '方形',
      'capsule': '胶囊',
      'round': '圆形',
      'octagon': '八边形',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': '无',
      'antenna': '天线',
      'twoAntennas': '双天线',
      'spring': '弹簧',
      'heart': '爱心',
      'propeller': '螺旋桨',
      'dome': '圆顶',
      'crown': '王冠',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': '圆眼',
      'lashes': '睫毛',
      'hearts': '爱心眼',
      'wink': '眨眼',
      'sleepy': '困倦',
      'glasses': '眼镜',
      'visor': '护目镜',
      'cyclops': '独眼',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': '微笑',
      'teeth': '小牙',
      'open': '张嘴',
      'wave': '波浪',
      'grille': '格栅',
      'line': '一字',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': '无',
      'bolts': '螺栓',
      'headphones': '耳机',
      'gears': '齿轮',
      'rods': '连杆',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': '无',
      'cheeks': '腮红',
      'bowTie': '领结',
      'tie': '领带',
      'medal': '奖牌',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => '玩法';

  @override
  String get helpTabPlay => '玩法';

  @override
  String get helpTabOperators => '运算符';

  @override
  String get helpTabScoring => '计分';

  @override
  String get helpExample => '示例';

  @override
  String get helpExampleCaption => '车牌 1236 可以组成 1 × 2 × 3 = 6。';

  @override
  String get helpKeys => '键盘';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter 检查 · Esc 跳过 · ← → 移动光标 · Ctrl+Z 撤销 · ⌫ 删除 · H 提示\n+ − * / ^ = 符号 · ( ) 括号 · | 绝对值 · [ ] 向下取整 · $lb $rb 向上取整 · ! 阶乘 · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ 放在两个数字之间。√、∛ 和 −x 放在数字或左括号前面，! 放在后面。';

  @override
  String get opAdd => '加法';

  @override
  String get opSub => '减法';

  @override
  String get opMul => '乘法';

  @override
  String get opDiv => '除法';

  @override
  String get opPow => '乘方';

  @override
  String get opNeg => '取相反数（改变正负号）';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFact => '阶乘';

  @override
  String get opAbs => '绝对值';

  @override
  String get opFloor => '向下取整';

  @override
  String get opCeil => '向上取整';

  @override
  String get lessonsTitle => '学习运算符';

  @override
  String lessonsEyebrow(int done, int total) {
    return '已学 $done/$total 课';
  }

  @override
  String get lessonsIntro => '每一课都用一个运算符，一步步解出一块车牌。然后轮到你，不计时。';

  @override
  String get lessonDone => '已学完';

  @override
  String get lessonPrev => '上一步';

  @override
  String get lessonNext => '下一步';

  @override
  String get lessonPlay => '播放';

  @override
  String get lessonNowYou => '轮到你了';

  @override
  String lessonStepStart(String number) {
    return '车牌 $number：四个数字，按顺序排列。';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return '在 $a 和 $b 之间放上 $op（$name）。';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return '加上 $op（$name）。';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return '最后，在 $a 和 $b 之间放上 =：两边相等。';
  }

  @override
  String get help1 => '按出现的顺序使用车牌上的四个数字。';

  @override
  String get help2 => '等号放在两个数字之间，只能用一次，把算式分成两边。';

  @override
  String get help3 =>
      '把符号拖到两个数字之间的空位，或者先点空位再点符号。括号和其他成对的符号分为两块，一块开、一块关。拖动符号可以挪位置；要去掉它，就拖出算式，或者点它再点 ✕。';

  @override
  String get help4 =>
      '算式会以 LaTeX 显示在正下方，点“复制”即可拿走代码。“检查”看两边是否相等。“跳过”会问你要不要看解法；不看的话，这个数字改天会再出现。';

  @override
  String get helpFraction => '除不尽的除法（比如 5 ÷ 2）只在简单难度允许。';

  @override
  String get helpScoringTitle => '计分';

  @override
  String get helpScoringTime => '时间';

  @override
  String get helpScoringBaseCol => '基础';

  @override
  String get helpScoringBase => '每解出一个数字，得到该难度的基础分。';

  @override
  String get helpScoringBonus => '时间奖励：检查时计时器上每剩 5 秒加 1 分。';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return '例如：中等难度（基础 $base 分），剩 $seconds 秒时检查，可得 $total 分。';
  }

  @override
  String get helpScoringLate => '时间到了也能做完，这个数字算作已解出，但得 0 分。';

  @override
  String get helpScoringReplay => '在同一难度重玩已解出的数字，不会再得分。';

  @override
  String get helpScoringHints =>
      '提示：第 1 个显示等号的位置（保留 2/3 的分数），第 2 个显示一个符号及其位置（1/3），第 3 个直接给出答案（0 分；数字回到抽取池）。';

  @override
  String get helpScoringBlind => '盲解：整个数字都在关闭实时数值的情况下完成，得分 ×1.25。';

  @override
  String get helpScoringCombo => '连击：每次连续答对、不超时也不用提示，加 10%（最多加 50%）。跳过会清零连击。';

  @override
  String get helpDayStreak => '连续天数：每天在任意模式下至少解出一块车牌，连续天数就会增长。看答案不算。';

  @override
  String get helpScoringPractice => '练习和课程不计分。';

  @override
  String helpScoringPause(int seconds) {
    return '每个数字可以暂停一次，时长 $seconds 秒；暂停时计时器停下，算式也会隐藏。';
  }

  @override
  String get helpGotIt => '知道了';

  @override
  String get homePage => '首页';

  @override
  String get adventureCurrent => '当前';

  @override
  String adventureCollapse(String level) {
    return '收起$level';
  }

  @override
  String adventureExpand(String level) {
    return '展开$level';
  }

  @override
  String adventureStage(int number) {
    return '第 $number 关';
  }

  @override
  String adventureLockedColumn(int count) {
    return '在上一难度完成 $count 关后开放。';
  }

  @override
  String get adventureLockedStage => '完成前面的关卡后，这一关就会开放。';

  @override
  String get adventureStarsRule => '解出得 ★，不超时且不用提示得 ★★，剩余时间不少于一半得 ★★★';

  @override
  String helpAdventureUntimed(int count) {
    return '冒险的前 $count 关不限时：会记录用时，但不会超时。';
  }

  @override
  String adventureContinue(int number) {
    return '继续第 $number 关';
  }

  @override
  String get adventureAllDone => '你走完了整条路线！';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 颗星',
      zero: '没有星',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => '下一关';

  @override
  String get adventureTrail => '路线';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return '第 $number 关，车牌 $plate，$state';
  }

  @override
  String get adventureStateDone => '已完成';

  @override
  String get adventureStateOpen => '已开放';

  @override
  String get adventureStateLocked => '未开放';

  @override
  String get adventureOps => '运算符';

  @override
  String get challengeClockTitle => '计时赛';

  @override
  String get challengeClockTag => '3 分钟';

  @override
  String get challengeClockDesc => '在 3 分钟内尽可能多地解出车牌。跳过扣 10 秒。每升一级加 10 秒。';

  @override
  String get challengeRestrictedTitle => '限制赛';

  @override
  String get challengeRestrictedTag => '附加规则';

  @override
  String get challengeRestrictedDesc =>
      '每块车牌都带一条规则：不能用 +、等号位置固定、必须用某个运算符…… 你有 3 条命。';

  @override
  String get challengeLadder => '两种挑战都从简单开始，每答对 3 题升一级，一直到困难。没有提示，也不能暂停。';

  @override
  String get challengeRecord => '纪录';

  @override
  String get challengePlays => '局数';

  @override
  String get challengePlay => '开始';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 块车牌',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return '第 $step 级';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条命',
      zero: '没有命了',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return '跳过 −$seconds 秒';
  }

  @override
  String get runSkipLife => '跳过 −♥';

  @override
  String get ruleTitle => '本车牌规则';

  @override
  String ruleForbid(String op) {
    return '这块车牌不能使用 $op。';
  }

  @override
  String ruleRequire(String op) {
    return '这块车牌的算式必须用到 $op。';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return '这块车牌的等号必须在 $a 和 $b 之间。';
  }

  @override
  String ruleShortForbid(String op) {
    return '不用 $op';
  }

  @override
  String get ruleBroken => '成立，但违反了规则';

  @override
  String get runRight => '答对了！';

  @override
  String get runRightDetail => '下一块车牌马上就来。';

  @override
  String runStepUp(int step, int seconds) {
    return '你升到了第 $step 级，加 $seconds 秒。';
  }

  @override
  String get runPlateLost => '失去这块车牌';

  @override
  String get runPlateLostDetail => '你失去了一条命。这是一个符合规则的解法。';

  @override
  String get runOverClock => '时间到';

  @override
  String get runOverLives => '命用完了';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '解出 $count 块车牌',
      zero: '没有解出车牌',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => '新纪录！';

  @override
  String runBest(int count) {
    return '纪录：$count';
  }

  @override
  String get runPlayAgain => '再玩一次';

  @override
  String get runNextPlate => '下一块车牌';

  @override
  String get runLastSolution => '上一块车牌的一种解法：';

  @override
  String get coverHaveAccount => '已有账号？';

  @override
  String get coverSignIn => '登录';

  @override
  String get loginGuest => '以游客身份继续';

  @override
  String get guestError => '无法以游客身份开始，请重试。';

  @override
  String get guest => '游客';

  @override
  String get guestSubtitle => '进度只保存在这台设备上';

  @override
  String get guestCreateAccount => '创建账号';

  @override
  String get guestSignOutTitle => '退出游客模式？';

  @override
  String get guestSignOutBody => '你的游客进度会丢失。想保留的话，请先创建账号。';

  @override
  String get guestSignOutConfirm => '退出并放弃进度';

  @override
  String get remindTitle => '保存你的进度';

  @override
  String get remindFirstGame => '玩得开心吗？创建账号，就能保留解出的数字，在任何设备上玩。';

  @override
  String get remindFirstAchievement => '第一个成就！游客的成就只保存在这台设备上。创建账号就不会丢失。';

  @override
  String remindSolved(int n) {
    return '你已经解出了 $n 块车牌！创建账号，别让这些进度丢失。';
  }

  @override
  String get remindLater => '以后再说';

  @override
  String get linkTitle => '创建账号';

  @override
  String get linkBody => '你以游客身份完成的一切都会转到新账号。';

  @override
  String get linkGoogle => '使用 Google 继续';

  @override
  String get linkEmail => '邮箱';

  @override
  String get linkPassword => '密码';

  @override
  String get linkSubmit => '用邮箱创建账号';

  @override
  String get linkDone => '账号已创建！你的进度已保存。';

  @override
  String get linkExistsTitle => '这个账号已存在';

  @override
  String get linkExistsBody => '登录这个账号会清除本设备上的游客进度。';

  @override
  String get linkExistsConfirm => '仍然登录';

  @override
  String get linkWeakPassword => '密码至少需要 6 个字符。';

  @override
  String get linkInvalidEmail => '邮箱无效。';

  @override
  String get linkWrongPassword => '这个账号的密码不对。';

  @override
  String get linkError => '无法创建账号，请重试。';

  @override
  String get save => '保存';

  @override
  String get accountEditName => '修改名字';

  @override
  String get accountNameLabel => '名字';

  @override
  String get accountNameEmpty => '请输入名字。';

  @override
  String get accountNameSaved => '名字已更新。';

  @override
  String get accountChangePassword => '修改密码';

  @override
  String get accountCurrentPassword => '当前密码';

  @override
  String get accountNewPassword => '新密码';

  @override
  String get accountPasswordSaved => '密码已修改。';

  @override
  String get accountWrongPassword => '当前密码不正确。';

  @override
  String get accountTooManyAttempts => '连续尝试次数太多。请稍等一会儿再试。';

  @override
  String get accountPasswordError => '无法修改密码，请重试。';

  @override
  String get accountForgotPassword => '我忘记密码了';

  @override
  String accountResetSent(String email) {
    return '我们已向 $email 发送了一个链接，用来设置新密码。';
  }

  @override
  String slotBetween(int a, int b) {
    return '$a 和 $b 之间的空位';
  }

  @override
  String slotStart(int a) {
    return '$a 前面的空位';
  }

  @override
  String slotEnd(int a) {
    return '$a 后面的空位';
  }

  @override
  String get verifyMissingSign => '缺少一个符号';

  @override
  String verifyUnclosed(String sign) {
    return '$sign 还没闭合';
  }

  @override
  String verifyStray(String sign) {
    return '多了一个 $sign';
  }

  @override
  String get verifyMissingEquals => '缺少等号';

  @override
  String get paletteOps => '运算';

  @override
  String get paletteFunctions => '函数';

  @override
  String get paletteBrackets => '开与关';

  @override
  String get tipOpenParen => '左括号';

  @override
  String get tipCloseParen => '右括号';

  @override
  String tipOpen(String name) {
    return '开 · $name';
  }

  @override
  String tipClose(String name) {
    return '关 · $name';
  }

  @override
  String get paletteCarryHint => '点算式中的一个空位';

  @override
  String get paletteSlotHint => '选一个符号';

  @override
  String get paletteSignHint => '选另一个符号来替换';

  @override
  String get treeTitle => '树';

  @override
  String get showTree => '查看树';

  @override
  String get dropNowhere => '这个符号放不到那里。';

  @override
  String tutorialTapSlot(int a, int b) {
    return '现在点 $a 和 $b 之间的空位。';
  }

  @override
  String teamNames(String first, String second) {
    return '$first 和 $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return '$a 和 $b 之间是 $op，并且这部分在括号里。';
  }

  @override
  String get settingsAbout => '关于';

  @override
  String get helpPrecedence =>
      '算式按通常的顺序计算：先 xʸ，再 × 和 ÷，最后 + 和 −。想先算某一部分，就把它放进括号。';
}
