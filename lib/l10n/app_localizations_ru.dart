// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Звук включён';

  @override
  String get soundOff => 'Звук выключен';

  @override
  String get navHome => 'Главная';

  @override
  String get navHistory => 'Решённые';

  @override
  String get navGame => 'Игра';

  @override
  String get navHelp => 'Помощь';

  @override
  String get navSettings => 'Настройки';

  @override
  String get notFound => 'Страница не найдена.';

  @override
  String get back => 'Назад';

  @override
  String get cancel => 'Отмена';

  @override
  String get ok => 'ОК';

  @override
  String get retry => 'Попробовать снова';

  @override
  String get coverTagline =>
      'Используй четыре цифры номера по порядку, чтобы составить верное равенство.';

  @override
  String get coverTap => 'НАЖМИ, ЧТОБЫ НАЧАТЬ';

  @override
  String get loginSubtitle => 'Войди, чтобы сохранять решённые числа.';

  @override
  String get loginTeam => 'КОМАНДА';

  @override
  String loginMember(int n) {
    return 'УЧАСТНИК $n';
  }

  @override
  String get loginCredit => 'Игру придумал проф. Вальтер А. Карниэлли';

  @override
  String get loginOr => 'ИЛИ';

  @override
  String get loginGoogle => 'Войти через Google';

  @override
  String get loginGoogleError =>
      'Не удалось войти через Google. Попробуй ещё раз.';

  @override
  String greeting(String name, int points) {
    return 'ПРИВЕТ, $name · $points ОЧК.';
  }

  @override
  String stepOf(int step, int total) {
    return 'ШАГ $step ИЗ $total';
  }

  @override
  String get modeQuestion => 'Как будешь играть?';

  @override
  String get modeEducational => 'Обучение';

  @override
  String get modeEducationalDesc =>
      'Пошаговые решённые примеры, чтобы освоить операторы.';

  @override
  String get modeRandom => 'Случайный';

  @override
  String get modeRandomDesc => 'Числа выпадают из тех, что ты ещё не решил.';

  @override
  String get modeSpecific => 'Своё число';

  @override
  String get modeSpecificDesc =>
      'Ты сам вводишь четырёхзначное число, которое хочешь решить.';

  @override
  String get modeChallenges => 'Испытания';

  @override
  String get modeChallengesDesc =>
      'Играй на время или с дополнительным правилом для каждого номера и бей свои рекорды.';

  @override
  String get modeAdventure => 'Приключение';

  @override
  String get modeAdventureDesc =>
      'Все номера игры на одной тропе, от Лёгкого до Сложного. Каждый этап — до 3 звёзд.';

  @override
  String get modeDaily => 'Номер дня';

  @override
  String get modeDailyDesc =>
      'Каждый день новое число, одно для всех, и времени сколько угодно.';

  @override
  String get dailyAlreadyPlayed =>
      'Сегодняшний номер ты уже сыграл. Возвращайся завтра за новым!';

  @override
  String get dailyCopy => 'СКОПИРОВАТЬ РЕЗУЛЬТАТ';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сегодня сыграли $countString человека',
      many: 'Сегодня сыграли $countString человек',
      few: 'Сегодня сыграли $countString человека',
      one: 'Сегодня сыграл $countString человек',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Сегодня ещё никто не играл';

  @override
  String dailyDoneIn(String time) {
    return 'Готово за $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Лучше, чем $percent% игроков';
  }

  @override
  String get dailyFirstToday => 'Сегодня ты сыграл первым';

  @override
  String get dailyMissedTitle => 'Не в этот раз';

  @override
  String get dailyComeBack => 'Завтра будет новый номер';

  @override
  String get dailyShare => 'ПОДЕЛИТЬСЯ';

  @override
  String get dailyTimer => 'у этого номера нет ограничения по времени';

  @override
  String get dailyShareMissed => 'не решён';

  @override
  String get dailyYourSolution => 'ТВОЁ РЕШЕНИЕ';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня подряд',
      many: '$count дней подряд',
      few: '$count дня подряд',
      one: '$count день подряд',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'вслепую';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подсказки',
      many: '$count подсказок',
      few: '$count подсказки',
      one: '$count подсказка',
      zero: 'без подсказок',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'СКОРО';

  @override
  String get continueLabel => 'ДАЛЕЕ';

  @override
  String modeLabel(String mode) {
    return 'РЕЖИМ: $mode';
  }

  @override
  String get chooseLevel => 'Выбери уровень';

  @override
  String get levelEasy => 'Лёгкий';

  @override
  String get levelIntermediate => 'Средний';

  @override
  String get levelAdvanced => 'Продвинутый';

  @override
  String get levelHard => 'Сложный';

  @override
  String get levelEasyShort => 'Лёгк.';

  @override
  String get levelIntermediateShort => 'Средн.';

  @override
  String get levelAdvancedShort => 'Продв.';

  @override
  String get levelHardShort => 'Сложн.';

  @override
  String get levelEasyNote =>
      'Единственный уровень, где деление может давать нецелый результат (5 ÷ 2).';

  @override
  String get levelIntermediateNote => 'Деление должно давать целый результат.';

  @override
  String get levelAdvancedNote => 'Без кубического корня и без степени.';

  @override
  String get levelHardNote => 'Только четыре действия и модуль.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оператора',
      many: '$count операторов',
      few: '$count оператора',
      one: '$count оператор',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds с на число';
  }

  @override
  String levelBasePoints(int points) {
    return '$points базовых очков';
  }

  @override
  String get fourDigitNumber => 'ЧЕТЫРЁХЗНАЧНОЕ ЧИСЛО';

  @override
  String get typeFourDigits => 'Введи 4 цифры.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return 'У $number нет решения на уровне «$level». Попробуй: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return 'У $number нет решения ни на одном уровне. Выбери другое число.';
  }

  @override
  String get start => 'СТАРТ';

  @override
  String levelProgress(int done, int total) {
    return 'решено $done / $total';
  }

  @override
  String get practiceMode => 'Тренировка (без таймера)';

  @override
  String get practiceModeHint =>
      'Играй в своём темпе. Очков нет, в историю ничего не попадает.';

  @override
  String get practiceShort => 'тренировка';

  @override
  String get practiceTimer => 'без таймера';

  @override
  String pointsShort(int points) {
    return '$points очк.';
  }

  @override
  String get hintStart =>
      'Перетащи знак в промежуток между двумя числами или нажми на промежуток и выбери знак. Чтобы убрать знак, вытащи его за пределы выражения.';

  @override
  String gapLabel(int n) {
    return 'промежуток $n';
  }

  @override
  String get removeOperator => 'Убрать знак';

  @override
  String hintTitle(int n) {
    return 'ПОДСКАЗКА $n ИЗ 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Знак = стоит между $a и $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Между $a и $b стоит $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Подсказка $n (стоит 1/3 очков)';
  }

  @override
  String get hintTooltipReveal => 'Показать решение (без очков)';

  @override
  String get hintRevealTitle => 'ПОКАЗАТЬ РЕШЕНИЕ?';

  @override
  String get hintRevealBody =>
      'Это число закончится без очков и вернётся в розыгрыш, чтобы ты попробовал в другой день.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'осталось $seconds с';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Перетащи × в промежуток между $a и $b.';
  }

  @override
  String get tutorialLinkThree => 'Теперь ещё один × между 2 и 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 даёт 6. Перенеси = в промежуток между 3 и 6.';

  @override
  String get tutorialVerify => '6 = 6! Нажми «Проверить», чтобы подтвердить.';

  @override
  String get tutorialOffScript =>
      'Экспериментировать можно! Чтобы вернуться к обучению, отмени шаг кнопкой ↶.';

  @override
  String get tutorialSkip => 'ПРОПУСТИТЬ ОБУЧЕНИЕ';

  @override
  String get liveValuesShow => 'Показывать значения';

  @override
  String get liveValuesHide => 'Скрыть значения';

  @override
  String get toggleParens => 'Скобки';

  @override
  String get undo => 'Отменить';

  @override
  String get skip => 'ПРОПУСТИТЬ';

  @override
  String get skipTitle => 'ПРОПУСТИТЬ ЭТО ЧИСЛО?';

  @override
  String get skipBody =>
      'Хочешь увидеть решение? Если нет, мы ничего не раскроем: число вернётся в розыгрыш, и ты попробуешь в другой день.';

  @override
  String get skipBodyAdventure =>
      'Хочешь увидеть решение? Если нет, мы ничего не раскроем: этап останется открытым на тропе, и ты попробуешь позже.';

  @override
  String get skipBodyDaily =>
      'Хочешь увидеть решение? Пропуск завершает сегодняшнюю попытку; завтра будет новый номер.';

  @override
  String get skipBodyRetry =>
      'Хочешь увидеть решение? Если нет, мы ничего не раскроем, и ты сможешь попробовать снова когда угодно.';

  @override
  String get close => 'Закрыть';

  @override
  String get skipYes => 'ДА, ПОКАЖИ';

  @override
  String get skipNo => 'НЕТ, ПРОСТО ПРОПУСТИТЬ';

  @override
  String get seeSolutionShort => 'РЕШЕНИЕ';

  @override
  String get verify => 'ПРОВЕРИТЬ';

  @override
  String get fixError => 'ИСПРАВЬ ОШИБКУ';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Копировать';

  @override
  String get copied => 'Скопировано!';

  @override
  String get pause => 'Пауза';

  @override
  String get pausedTitle => 'ПАУЗА';

  @override
  String get pausedBody => 'Во время паузы выражение скрыто.';

  @override
  String get resume => 'Продолжить';

  @override
  String get timeUp => 'время вышло';

  @override
  String get loadingNumber => 'ВЫБИРАЕМ ЧИСЛО…';

  @override
  String get allSolvedCatalog =>
      'Пока ты решил все числа этого уровня! Попробуй другой уровень или введи число в режиме «Своё число».';

  @override
  String get alreadySolved =>
      'Ты уже решил это число на этом уровне. Можно сыграть снова, но без очков.';

  @override
  String get noGame => 'Нет начатой игры.';

  @override
  String get newGame => 'НОВАЯ ИГРА';

  @override
  String get infoNumber => 'ЧИСЛО';

  @override
  String get infoDigits => 'ЦИФРЫ';

  @override
  String get infoMode => 'РЕЖИМ';

  @override
  String get infoLevel => 'УРОВЕНЬ';

  @override
  String get wrongTitle => 'НЕВЕРНОЕ РАВЕНСТВО';

  @override
  String wrongBody(String left, String right) {
    return 'Слева получается $left, справа $right. Исправь и попробуй ещё раз.';
  }

  @override
  String get errDivisionByZero => 'ДЕЛЕНИЕ НА НОЛЬ';

  @override
  String get errDivisionByZeroBody =>
      'На ноль делить нельзя. Замени выделенный знак.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'НЕЦЕЛОЕ ДЕЛЕНИЕ: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'На уровне «$level» любое деление должно давать целое число. Замени выделенный знак или скобки.';
  }

  @override
  String get errFactorialDomain => 'НЕВЕРНЫЙ ФАКТОРИАЛ';

  @override
  String get errFactorialDomainBody =>
      'Факториал есть только у целых чисел от 0 и больше.';

  @override
  String get errFactorialTooLarge => 'СЛИШКОМ БОЛЬШОЙ ФАКТОРИАЛ';

  @override
  String get errFactorialTooLargeBody => 'Используй факториал только до 20!.';

  @override
  String get errEvenRoot => 'КОРЕНЬ ИЗ ОТРИЦАТЕЛЬНОГО ЧИСЛА';

  @override
  String get errEvenRootBody =>
      'Квадратный корень из отрицательного числа не является действительным числом.';

  @override
  String get errZeroNegPower => 'НОЛЬ В ОТРИЦАТЕЛЬНОЙ СТЕПЕНИ';

  @override
  String get errZeroNegPowerBody => '0 в отрицательной степени не определён.';

  @override
  String get errComplexPower => 'НЕДЕЙСТВИТЕЛЬНАЯ СТЕПЕНЬ';

  @override
  String get errComplexPowerBody =>
      'Отрицательное основание с нецелым показателем не даёт действительного числа.';

  @override
  String get errTooLarge => 'СЛИШКОМ БОЛЬШОЕ ЧИСЛО';

  @override
  String get errTooLargeBody =>
      'Результат вышел за предел. Попробуй другое выражение.';

  @override
  String get errNotAllowed => 'ОПЕРАТОРА НЕТ НА ЭТОМ УРОВНЕ';

  @override
  String get errNotAllowedBody => 'Этот оператор недоступен на этом уровне.';

  @override
  String get resultTrue => 'ВЕРНОЕ РАВЕНСТВО';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · решено за $seconds с';
  }

  @override
  String get resultLate => 'ВЕРНО, НО ВРЕМЯ ВЫШЛО';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · время закончилось до проверки';
  }

  @override
  String get revealedTitle => 'ОДНО ИЗ РЕШЕНИЙ';

  @override
  String revealedDetail(String number) {
    return 'В этот раз без очков. $number остаётся в розыгрыше, чтобы ты попробовал снова.';
  }

  @override
  String get revealedDetailAdventure =>
      'В этот раз без звёзд. Этап остаётся открытым на тропе, чтобы ты попробовал снова.';

  @override
  String get revealedDetailDaily =>
      'В этот раз без очков. Завтра будет новый номер.';

  @override
  String get revealedDetailRetry =>
      'В этот раз без очков. Можно попробовать снова когда угодно.';

  @override
  String get points => 'ОЧКИ';

  @override
  String get total => 'ИТОГО';

  @override
  String achievementUnlocked(String title) {
    return 'Достижение: $title';
  }

  @override
  String get achievementBanner => 'ДОСТИЖЕНИЕ ОТКРЫТО';

  @override
  String savedReplay(String number) {
    return '$number уже было среди твоих решённых';
  }

  @override
  String get saving => 'Сохраняем…';

  @override
  String get saveError => 'Не удалось сохранить. Проверь подключение.';

  @override
  String get menu => 'МЕНЮ';

  @override
  String get nextNumber => 'СЛЕДУЮЩЕЕ ЧИСЛО';

  @override
  String get historyEyebrow => 'ТВОЯ ИСТОРИЯ';

  @override
  String get historyTitle => 'Решённые';

  @override
  String get historyLoading => 'ЗАГРУЖАЕМ ИСТОРИЮ…';

  @override
  String get solvedCount => 'РЕШЕНО';

  @override
  String get skippedCount => 'ПРОПУЩЕНО';

  @override
  String get filterAll => 'Все';

  @override
  String get historyEmpty => 'Здесь пока нет решённых чисел. Начнём?';

  @override
  String get historyError => 'Не удалось загрузить историю.';

  @override
  String get today => 'СЕГОДНЯ';

  @override
  String get yesterday => 'ВЧЕРА';

  @override
  String get latexCopied => 'LaTeX скопирован';

  @override
  String get lateTag => 'ВНЕ ВРЕМЕНИ';

  @override
  String get skippedEmpty =>
      'Пропущенных чисел нет. Когда ты пропустишь число, оно появится здесь, чтобы можно было попробовать снова.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пропущено $count раза',
      many: 'пропущено $count раз',
      few: 'пропущено $count раза',
      one: 'пропущено $count раз',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'решение просмотрено';

  @override
  String get tryAgain => 'ПОПРОБОВАТЬ';

  @override
  String achievementsTitle(int count, int total) {
    return 'ДОСТИЖЕНИЯ · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'открыто';

  @override
  String get achievementLocked => 'закрыто';

  @override
  String get achFirstSolve => 'Первый номер';

  @override
  String get achFirstSolveDesc => 'Реши первое число.';

  @override
  String get achTenInTime => 'Быстрее часов';

  @override
  String get achTenInTimeDesc => 'Реши 10 чисел вовремя.';

  @override
  String get achBlind => 'С завязанными глазами';

  @override
  String get achBlindDesc => 'Реши число без значений в реальном времени.';

  @override
  String get achThreeStars => 'Крепкий орешек';

  @override
  String get achThreeStarsDesc => 'Реши число ★3.';

  @override
  String get achAllLevels => 'Вся лестница';

  @override
  String get achAllLevelsDesc => 'Реши число на каждом уровне.';

  @override
  String get achStreak5 => 'Серия';

  @override
  String get achStreak5Desc => 'Реши 5 подряд, вовремя и без подсказок.';

  @override
  String get achDaily7 => 'Целая неделя';

  @override
  String get achDaily7Desc => 'Решай по номеру в день 7 дней подряд.';

  @override
  String get achHundred => 'Сотня';

  @override
  String get achHundredDesc => 'Реши 100 чисел.';

  @override
  String get settingsEyebrow => 'ПАРАМЕТРЫ';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get theme => 'ТЕМА';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeHint =>
      'Повторяет тему устройства, пока ты не выберешь другую.';

  @override
  String get settingsGame => 'ИГРА';

  @override
  String get settingsLiveValues => 'Значения в реальном времени';

  @override
  String get settingsLiveValuesHint =>
      'Показывает, чему равна каждая сторона =, пока ты собираешь выражение.';

  @override
  String get settingsHaptics => 'Вибрация';

  @override
  String get settingsReduceMotion => 'Меньше анимации';

  @override
  String get settingsReduceMotionHint =>
      'Отключает анимацию знаков, празднования и подсказок.';

  @override
  String get settingsHints => 'Обучение в первой игре';

  @override
  String get settingsHintsHint =>
      'Включи, чтобы пройти вводный пример (1 × 2 × 3 = 6) в следующей игре.';

  @override
  String get seedColor => 'ОСНОВНОЙ ЦВЕТ';

  @override
  String get pickColor => 'Выбрать цвет';

  @override
  String get fontFamily => 'ШРИФТ';

  @override
  String get fontSize => 'РАЗМЕР ТЕКСТА';

  @override
  String get fontSample => 'Используй четыре цифры по порядку.';

  @override
  String get sound => 'ЗВУК';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get music => 'Музыка';

  @override
  String get languageSection => 'ЯЗЫК';

  @override
  String get signOut => 'Выйти';

  @override
  String get accountTooltip => 'Твой аккаунт';

  @override
  String get accountProfile => 'Открыть профиль';

  @override
  String get settingsReset => 'СБРОСИТЬ НАСТРОЙКИ';

  @override
  String get settingsResetTitle => 'Вернуть настройки по умолчанию?';

  @override
  String get settingsResetBody =>
      'Тема, цвет, размер текста, параметры игры, звук и язык вернутся к исходным. Прогресс, очки и рекорды сохранятся.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'Эл. почта';

  @override
  String get player => 'Игрок';

  @override
  String get settingsGroupPlayer => 'Игрок';

  @override
  String get settingsGroupAppearance => 'Внешний вид';

  @override
  String get settingsGroupGame => 'Игра';

  @override
  String get statDayStreak => 'ДНЕЙ ПОДРЯД';

  @override
  String get avatarCreate => 'Создать аватар';

  @override
  String get avatarYours => 'Твой аватар';

  @override
  String get openProfile => 'Открыть свой профиль';

  @override
  String get avatarTitle => 'Твой робот';

  @override
  String get avatarPreview => 'Предпросмотр твоего робота';

  @override
  String get avatarShuffle => 'ПЕРЕМЕШАТЬ';

  @override
  String get avatarSave => 'СОХРАНИТЬ АВАТАР';

  @override
  String get avatarSaved => 'СОХРАНЕНО';

  @override
  String get avatarSaveError =>
      'Сейчас не получилось сохранить аватар. Попробуй чуть позже.';

  @override
  String get avatarGroupHead => 'ГОЛОВА';

  @override
  String get avatarGroupTop => 'МАКУШКА';

  @override
  String get avatarGroupEyes => 'ГЛАЗА';

  @override
  String get avatarGroupMouth => 'РОТ';

  @override
  String get avatarGroupSide => 'БОКА';

  @override
  String get avatarGroupAcc => 'АКСЕССУАРЫ';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'скруглённая',
      'square': 'квадратная',
      'capsule': 'капсула',
      'round': 'круглая',
      'octagon': 'восьмиугольник',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ничего',
      'antenna': 'антенна',
      'twoAntennas': 'две антенны',
      'spring': 'пружинка',
      'heart': 'сердце',
      'propeller': 'пропеллер',
      'dome': 'купол',
      'crown': 'корона',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'круглые',
      'lashes': 'с ресницами',
      'hearts': 'сердечки',
      'wink': 'подмигивает',
      'sleepy': 'сонные',
      'glasses': 'очки',
      'visor': 'визор',
      'cyclops': 'циклоп',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'улыбка',
      'teeth': 'зубки',
      'open': 'открытый',
      'wave': 'волнистый',
      'grille': 'решётка',
      'line': 'прямой',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ничего',
      'bolts': 'болты',
      'headphones': 'наушники',
      'gears': 'шестерёнки',
      'rods': 'стержни',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'ничего',
      'cheeks': 'щёчки',
      'bowTie': 'бабочка',
      'tie': 'галстук',
      'medal': 'медаль',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Как играть';

  @override
  String get helpTabPlay => 'ИГРА';

  @override
  String get helpTabOperators => 'ОПЕРАТОРЫ';

  @override
  String get helpTabScoring => 'ОЧКИ';

  @override
  String get helpExample => 'ПРИМЕР';

  @override
  String get helpExampleCaption =>
      'С номером 1236 можно составить 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'КЛАВИАТУРА';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter проверить · Esc пропустить · ← → двигать курсор · Ctrl+Z отменить · ⌫ удалить · H подсказка\n+ − * / ^ = знаки · ( ) скобки · | модуль · [ ] округление вниз · $lb $rb округление вверх · ! факториал · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ стоят между двумя числами. √, ∛ и −x ставятся перед числом или открывающей скобкой, а ! — после.';

  @override
  String get opAdd => 'Сложение';

  @override
  String get opSub => 'Вычитание';

  @override
  String get opMul => 'Умножение';

  @override
  String get opDiv => 'Деление';

  @override
  String get opPow => 'Степень';

  @override
  String get opNeg => 'Противоположное число (меняет знак)';

  @override
  String get opSqrt => 'Квадратный корень';

  @override
  String get opCbrt => 'Кубический корень';

  @override
  String get opFact => 'Факториал';

  @override
  String get opAbs => 'Модуль';

  @override
  String get opFloor => 'Округление вниз';

  @override
  String get opCeil => 'Округление вверх';

  @override
  String get lessonsTitle => 'Изучить операторы';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done ИЗ $total УРОКОВ';
  }

  @override
  String get lessonsIntro =>
      'Каждый урок показывает номер, решённый шаг за шагом с одним оператором. Потом твоя очередь, без таймера.';

  @override
  String get lessonDone => 'урок пройден';

  @override
  String get lessonPrev => 'Предыдущий шаг';

  @override
  String get lessonNext => 'Следующий шаг';

  @override
  String get lessonPlay => 'Воспроизвести';

  @override
  String get lessonNowYou => 'ТЕПЕРЬ ТЫ';

  @override
  String lessonStepStart(String number) {
    return 'Номер $number: четыре цифры по порядку.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Ставим $op ($name) между $a и $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Добавляем $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'И наконец = между $a и $b: обе стороны равны.';
  }

  @override
  String get help1 =>
      'Используй четыре цифры номера в том порядке, в котором они идут.';

  @override
  String get help2 =>
      'Знак = ставится между двумя числами, только один раз, и делит выражение на две стороны.';

  @override
  String get help3 =>
      'Перетащи знак в промежуток между двумя числами или нажми на промежуток, а потом на знак. Скобки и другие пары состоят из двух частей: одна открывает, другая закрывает. Чтобы переставить знак, перетащи его; чтобы убрать, вытащи его за пределы выражения или нажми на него, а потом на ✕.';

  @override
  String get help4 =>
      'Сразу ниже выражение показано в LaTeX, а кнопка «Копировать» забирает код. «Проверить» сравнивает обе стороны. «Пропустить» спрашивает, показать ли решение; если нет, число вернётся в другой день.';

  @override
  String get helpFraction =>
      'Деление с нецелым результатом (например, 5 ÷ 2) разрешено только на Лёгком уровне.';

  @override
  String get helpScoringTitle => 'ОЧКИ';

  @override
  String get helpScoringTime => 'ВРЕМЯ';

  @override
  String get helpScoringBaseCol => 'БАЗА';

  @override
  String get helpScoringBase =>
      'Каждое решённое число приносит базовые очки уровня.';

  @override
  String get helpScoringBonus =>
      'Бонус за время: +1 очко за каждые 5 секунд, оставшихся на часах в момент проверки.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Пример: на Среднем ($base базовых) проверка, когда осталось $seconds с, даёт $total очков.';
  }

  @override
  String get helpScoringLate =>
      'Если время вышло, можно всё равно закончить, и число засчитается как решённое, но принесёт 0 очков.';

  @override
  String get helpScoringReplay =>
      'Повторное решение числа на том же уровне очков не приносит.';

  @override
  String get helpScoringHints =>
      'Подсказки: 1-я показывает, где стоит = (остаётся 2/3 очков), 2-я показывает один знак и его место (1/3), 3-я открывает решение (0 очков; число возвращается в розыгрыш).';

  @override
  String get helpScoringBlind =>
      'Вслепую: если сыграть всё число без значений в реальном времени, очки умножаются на 1,25.';

  @override
  String get helpScoringCombo =>
      'Комбо: каждый верный ответ подряд, вовремя и без подсказок, добавляет +10% (до +50%). Пропуск обнуляет комбо.';

  @override
  String get helpDayStreak =>
      'Дни подряд: решай хотя бы один номер в день, в любом режиме, чтобы серия росла. Просмотр решения не считается.';

  @override
  String get helpScoringPractice => 'Тренировка и уроки очков не дают.';

  @override
  String helpScoringPause(int seconds) {
    return 'На каждое число есть одна пауза на $seconds с; во время паузы часы стоят, а выражение скрыто.';
  }

  @override
  String get helpGotIt => 'ПОНЯТНО';

  @override
  String get homePage => 'Главная страница';

  @override
  String get adventureCurrent => 'текущий';

  @override
  String adventureCollapse(String level) {
    return 'Свернуть «$level»';
  }

  @override
  String adventureExpand(String level) {
    return 'Показать «$level»';
  }

  @override
  String adventureStage(int number) {
    return 'Этап $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Откроется после $count этапов на предыдущем уровне.';
  }

  @override
  String get adventureLockedStage =>
      'Этот этап откроется, когда ты пройдёшь предыдущие.';

  @override
  String get adventureStarsRule =>
      '★ за решение, ★★ вовремя и без подсказок, ★★★ если осталась хотя бы половина времени';

  @override
  String helpAdventureUntimed(int count) {
    return 'У первых $count этапов Приключения нет таймера: время измеряется, но не заканчивается.';
  }

  @override
  String adventureContinue(int number) {
    return 'ПРОДОЛЖИТЬ ЭТАП $number';
  }

  @override
  String get adventureAllDone => 'Ты прошёл всю тропу!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезды',
      many: '$count звёзд',
      few: '$count звезды',
      one: '$count звезда',
      zero: 'Без звёзд',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'СЛЕДУЮЩИЙ ЭТАП';

  @override
  String get adventureTrail => 'ТРОПА';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Этап $number, номер $plate, $state';
  }

  @override
  String get adventureStateDone => 'пройден';

  @override
  String get adventureStateOpen => 'открыт';

  @override
  String get adventureStateLocked => 'закрыт';

  @override
  String get adventureOps => 'операторы';

  @override
  String get challengeClockTitle => 'На время';

  @override
  String get challengeClockTag => '3 МИН';

  @override
  String get challengeClockDesc =>
      'Реши как можно больше номеров за 3 минуты. Пропуск стоит 10 секунд. Каждая новая ступень даёт +10 с.';

  @override
  String get challengeRestrictedTitle => 'С ограничением';

  @override
  String get challengeRestrictedTag => 'ДОП. ПРАВИЛО';

  @override
  String get challengeRestrictedDesc =>
      'У каждого номера своё правило: без +, = на месте, обязательный оператор… У тебя 3 жизни.';

  @override
  String get challengeLadder =>
      'Оба испытания начинаются с Лёгкого и поднимаются на ступень каждые 3 верных ответа, до Сложного. Подсказок и пауз нет.';

  @override
  String get challengeRecord => 'РЕКОРД';

  @override
  String get challengePlays => 'ЗАХОДЫ';

  @override
  String get challengePlay => 'ИГРАТЬ';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count номера',
      many: '$count номеров',
      few: '$count номера',
      one: '$count номер',
      zero: '0 номеров',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'ступень $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жизни',
      many: '$count жизней',
      few: '$count жизни',
      one: '$count жизнь',
      zero: 'жизней нет',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'ПРОПУСК −$seconds с';
  }

  @override
  String get runSkipLife => 'ПРОПУСК −♥';

  @override
  String get ruleTitle => 'ПРАВИЛО НОМЕРА';

  @override
  String ruleForbid(String op) {
    return 'В этом номере нельзя использовать $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'В этом номере выражение должно содержать $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'В этом номере = должен стоять между $a и $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'без $op';
  }

  @override
  String get ruleBroken => 'Верно, но правило нарушено';

  @override
  String get runRight => 'ВЕРНО!';

  @override
  String get runRightDetail => 'Следующий номер появится через мгновение.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Ты поднялся на ступень $step и получил $seconds с.';
  }

  @override
  String get runPlateLost => 'НОМЕР ПОТЕРЯН';

  @override
  String get runPlateLostDetail =>
      'Ты потерял жизнь. Вот решение, которое соблюдает правило.';

  @override
  String get runOverClock => 'ВРЕМЯ ВЫШЛО';

  @override
  String get runOverLives => 'ЖИЗНИ КОНЧИЛИСЬ';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено $count номера',
      many: 'Решено $count номеров',
      few: 'Решено $count номера',
      one: 'Решён $count номер',
      zero: 'Ни одного решённого номера',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'НОВЫЙ РЕКОРД!';

  @override
  String runBest(int count) {
    return 'Рекорд: $count';
  }

  @override
  String get runPlayAgain => 'ЕЩЁ РАЗ';

  @override
  String get runNextPlate => 'СЛЕДУЮЩИЙ НОМЕР';

  @override
  String get runLastSolution => 'Решение последнего номера:';

  @override
  String get coverHaveAccount => 'Уже есть аккаунт?';

  @override
  String get coverSignIn => 'Войти';

  @override
  String get loginGuest => 'Продолжить как гость';

  @override
  String get guestError => 'Не удалось начать как гость. Попробуй ещё раз.';

  @override
  String get guest => 'Гость';

  @override
  String get guestSubtitle => 'Прогресс хранится только на этом устройстве';

  @override
  String get guestCreateAccount => 'Создать аккаунт';

  @override
  String get guestSignOutTitle => 'Выйти из гостевого режима?';

  @override
  String get guestSignOutBody =>
      'Гостевой прогресс пропадёт. Сначала создай аккаунт, чтобы его сохранить.';

  @override
  String get guestSignOutConfirm => 'Выйти и потерять прогресс';

  @override
  String get remindTitle => 'Сохрани прогресс';

  @override
  String get remindFirstGame =>
      'Нравится? Создай аккаунт, чтобы сохранять решённые числа и играть на любом устройстве.';

  @override
  String get remindFirstAchievement =>
      'Первое достижение! У гостя оно есть только на этом устройстве. Создай аккаунт, чтобы его не потерять.';

  @override
  String remindSolved(int n) {
    return 'Ты уже решил $n номеров! Создай аккаунт, чтобы не потерять этот прогресс.';
  }

  @override
  String get remindLater => 'Не сейчас';

  @override
  String get linkTitle => 'Создать аккаунт';

  @override
  String get linkBody =>
      'Всё, что ты сделал как гость, перейдёт в новый аккаунт.';

  @override
  String get linkGoogle => 'Продолжить с Google';

  @override
  String get linkEmail => 'Эл. почта';

  @override
  String get linkPassword => 'Пароль';

  @override
  String get linkSubmit => 'Создать аккаунт по почте';

  @override
  String get linkDone => 'Аккаунт создан! Прогресс сохранён.';

  @override
  String get linkExistsTitle => 'Такой аккаунт уже есть';

  @override
  String get linkExistsBody =>
      'Если войти в него, гостевой прогресс на этом устройстве пропадёт.';

  @override
  String get linkExistsConfirm => 'Всё равно войти';

  @override
  String get linkWeakPassword => 'В пароле должно быть не меньше 6 символов.';

  @override
  String get linkInvalidEmail => 'Неверный адрес почты.';

  @override
  String get linkWrongPassword => 'Неверный пароль для этого аккаунта.';

  @override
  String get linkError => 'Не удалось создать аккаунт. Попробуй ещё раз.';

  @override
  String get save => 'Сохранить';

  @override
  String get accountEditName => 'Изменить имя';

  @override
  String get accountNameLabel => 'Имя';

  @override
  String get accountNameEmpty => 'Введи имя.';

  @override
  String get accountNameSaved => 'Имя изменено.';

  @override
  String get accountChangePassword => 'Сменить пароль';

  @override
  String get accountCurrentPassword => 'Текущий пароль';

  @override
  String get accountNewPassword => 'Новый пароль';

  @override
  String get accountPasswordSaved => 'Пароль изменён.';

  @override
  String get accountWrongPassword => 'Текущий пароль неверный.';

  @override
  String get accountTooManyAttempts =>
      'Слишком много попыток подряд. Подожди немного и попробуй снова.';

  @override
  String get accountPasswordError =>
      'Не удалось сменить пароль. Попробуй ещё раз.';

  @override
  String get accountForgotPassword => 'Я забыл пароль';

  @override
  String accountResetSent(String email) {
    return 'Мы отправили на $email ссылку, чтобы задать новый пароль.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'промежуток между $a и $b';
  }

  @override
  String slotStart(int a) {
    return 'промежуток перед $a';
  }

  @override
  String slotEnd(int a) {
    return 'промежуток после $a';
  }

  @override
  String get verifyMissingSign => 'НЕ ХВАТАЕТ ЗНАКА';

  @override
  String verifyUnclosed(String sign) {
    return 'ЗАКРОЙ $sign';
  }

  @override
  String verifyStray(String sign) {
    return 'ЛИШНИЙ $sign';
  }

  @override
  String get verifyMissingEquals => 'НЕТ ЗНАКА =';

  @override
  String get paletteOps => 'ДЕЙСТВИЯ';

  @override
  String get paletteFunctions => 'ФУНКЦИИ';

  @override
  String get paletteBrackets => 'ОТКРЫТЬ И ЗАКРЫТЬ';

  @override
  String get tipOpenParen => 'Открывающая скобка';

  @override
  String get tipCloseParen => 'Закрывающая скобка';

  @override
  String tipOpen(String name) {
    return 'Открывает · $name';
  }

  @override
  String tipClose(String name) {
    return 'Закрывает · $name';
  }

  @override
  String get paletteCarryHint => 'нажми на промежуток в выражении';

  @override
  String get paletteSlotHint => 'выбери знак';

  @override
  String get paletteSignHint => 'выбери другой знак для замены';

  @override
  String get treeTitle => 'ДЕРЕВО';

  @override
  String get showTree => 'Показать дерево';

  @override
  String get dropNowhere => 'Этот знак сюда не подходит.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Теперь нажми на промежуток между $a и $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first и $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Между $a и $b стоит $op, и эта часть в скобках.';
  }

  @override
  String get settingsAbout => 'О ПРИЛОЖЕНИИ';

  @override
  String get helpPrecedence =>
      'Выражение считается в обычном порядке: сначала xʸ, потом × и ÷, в конце + и −. Чтобы какая-то часть шла первой, возьми её в скобки.';
}
