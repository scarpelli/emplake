// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Dźwięk włączony';

  @override
  String get soundOff => 'Dźwięk wyłączony';

  @override
  String get navHome => 'Start';

  @override
  String get navHistory => 'Rozwiązane';

  @override
  String get navGame => 'Gra';

  @override
  String get navHelp => 'Pomoc';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get notFound => 'Nie znaleziono strony.';

  @override
  String get back => 'Wstecz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get coverTagline =>
      'Użyj czterech cyfr z tablicy, po kolei, aby ułożyć prawdziwą równość.';

  @override
  String get coverTap => 'DOTKNIJ, ABY ZACZĄĆ';

  @override
  String get loginSubtitle => 'Zaloguj się, aby zapisywać rozwiązane liczby.';

  @override
  String get loginTeam => 'ZESPÓŁ';

  @override
  String loginMember(int n) {
    return 'CZŁONEK $n';
  }

  @override
  String get loginCredit => 'Grę wymyślił prof. Walter A. Carnielli';

  @override
  String get loginOr => 'LUB';

  @override
  String get loginGoogle => 'Zaloguj się przez Google';

  @override
  String get loginGoogleError =>
      'Nie udało się zalogować przez Google. Spróbuj ponownie.';

  @override
  String greeting(String name, int points) {
    return 'CZEŚĆ, $name · $points PKT';
  }

  @override
  String stepOf(int step, int total) {
    return 'KROK $step Z $total';
  }

  @override
  String get modeQuestion => 'Jak chcesz grać?';

  @override
  String get modeEducational => 'Nauka';

  @override
  String get modeEducationalDesc =>
      'Przykłady rozwiązane krok po kroku, żeby poznać operatory.';

  @override
  String get modeRandom => 'Losowo';

  @override
  String get modeRandomDesc =>
      'Liczby są losowane spośród tych, których jeszcze nie rozwiązałeś.';

  @override
  String get modeSpecific => 'Wybrana liczba';

  @override
  String get modeSpecificDesc =>
      'Wpisujesz czterocyfrową liczbę, którą chcesz rozwiązać.';

  @override
  String get modeChallenges => 'Wyzwania';

  @override
  String get modeChallengesDesc =>
      'Graj na czas albo z dodatkową zasadą na każdej tablicy i próbuj pobić swoje rekordy.';

  @override
  String get modeAdventure => 'Przygoda';

  @override
  String get modeAdventureDesc =>
      'Wszystkie tablice z gry na jednym szlaku, od Łatwego do Trudnego. Każdy etap daje do 3 gwiazdek.';

  @override
  String get modeDaily => 'Tablica dnia';

  @override
  String get modeDailyDesc =>
      'Codziennie nowa liczba, ta sama dla wszystkich, i masz tyle czasu, ile chcesz.';

  @override
  String get dailyAlreadyPlayed =>
      'Dzisiejszą tablicę masz już za sobą. Wróć jutro po nową!';

  @override
  String get dailyCopy => 'KOPIUJ WYNIK';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dziś zagrało $countString osoby',
      many: 'Dziś zagrało $countString osób',
      few: 'Dziś zagrały $countString osoby',
      one: 'Dziś zagrała 1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Dziś nikt jeszcze nie grał';

  @override
  String dailyDoneIn(String time) {
    return 'Ukończono w $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Lepiej niż $percent% graczy';
  }

  @override
  String get dailyFirstToday => 'Zagrałeś dziś jako pierwszy';

  @override
  String get dailyMissedTitle => 'Tym razem nie';

  @override
  String get dailyComeBack => 'Jutro będzie nowa tablica';

  @override
  String get dailyShare => 'UDOSTĘPNIJ';

  @override
  String get dailyTimer => 'bez limitu czasu na tej tablicy';

  @override
  String get dailyShareMissed => 'nierozwiązana';

  @override
  String get dailyYourSolution => 'TWOJE ROZWIĄZANIE';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia z rzędu',
      many: '$count dni z rzędu',
      few: '$count dni z rzędu',
      one: '1 dzień z rzędu',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'na ślepo';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podpowiedzi',
      many: '$count podpowiedzi',
      few: '$count podpowiedzi',
      one: '1 podpowiedź',
      zero: 'bez podpowiedzi',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'WKRÓTCE';

  @override
  String get continueLabel => 'DALEJ';

  @override
  String modeLabel(String mode) {
    return 'TRYB: $mode';
  }

  @override
  String get chooseLevel => 'Wybierz poziom';

  @override
  String get levelEasy => 'Łatwy';

  @override
  String get levelIntermediate => 'Średni';

  @override
  String get levelAdvanced => 'Zaawansowany';

  @override
  String get levelHard => 'Trudny';

  @override
  String get levelEasyShort => 'Łatwy';

  @override
  String get levelIntermediateShort => 'Średni';

  @override
  String get levelAdvancedShort => 'Zaaw.';

  @override
  String get levelHardShort => 'Trudny';

  @override
  String get levelEasyNote =>
      'Jedyny poziom, który przyjmuje dzielenie z wynikiem niecałkowitym (5 ÷ 2).';

  @override
  String get levelIntermediateNote => 'Dzielenie musi dawać wynik całkowity.';

  @override
  String get levelAdvancedNote => 'Bez pierwiastka sześciennego i bez potęgi.';

  @override
  String get levelHardNote => 'Tylko cztery działania i wartość bezwzględna.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operatora',
      many: '$count operatorów',
      few: '$count operatory',
      one: '1 operator',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds s na liczbę';
  }

  @override
  String levelBasePoints(int points) {
    return '$points pkt bazowych';
  }

  @override
  String get fourDigitNumber => 'LICZBA CZTEROCYFROWA';

  @override
  String get typeFourDigits => 'Wpisz 4 cyfry.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number nie ma rozwiązania na poziomie $level. Spróbuj: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number nie ma rozwiązania na żadnym poziomie. Wybierz inną liczbę.';
  }

  @override
  String get start => 'START';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total rozwiązanych';
  }

  @override
  String get practiceMode => 'Trening (bez zegara)';

  @override
  String get practiceModeHint =>
      'Graj we własnym tempie. Bez punktów i bez zapisu w historii.';

  @override
  String get practiceShort => 'trening';

  @override
  String get practiceTimer => 'bez zegara';

  @override
  String pointsShort(int points) {
    return '$points pkt';
  }

  @override
  String get hintStart =>
      'Przeciągnij znak w miejsce między dwiema liczbami albo dotknij miejsca i wybierz znak. Aby usunąć znak, wyciągnij go poza działanie.';

  @override
  String gapLabel(int n) {
    return 'miejsce $n';
  }

  @override
  String get removeOperator => 'Usuń znak';

  @override
  String hintTitle(int n) {
    return 'PODPOWIEDŹ $n Z 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Znak = stoi między $a a $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Między $a a $b jest $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Podpowiedź $n (kosztuje 1/3 punktów)';
  }

  @override
  String get hintTooltipReveal => 'Pokaż rozwiązanie (bez punktów)';

  @override
  String get hintRevealTitle => 'POKAZAĆ ROZWIĄZANIE?';

  @override
  String get hintRevealBody =>
      'Ta liczba kończy się bez punktów i wraca do losowania, żebyś mógł spróbować innego dnia.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'zostało $seconds s';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Przeciągnij × w miejsce między $a a $b.';
  }

  @override
  String get tutorialLinkThree => 'Teraz jeszcze jeden × między 2 a 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 daje 6. Przenieś = w miejsce między 3 a 6.';

  @override
  String get tutorialVerify => '6 = 6! Dotknij Sprawdź, aby potwierdzić.';

  @override
  String get tutorialOffScript =>
      'Eksperymentuj śmiało! Żeby wrócić do samouczka, cofnij krok przyciskiem ↶.';

  @override
  String get tutorialSkip => 'POMIŃ SAMOUCZEK';

  @override
  String get liveValuesShow => 'Pokaż wartości na żywo';

  @override
  String get liveValuesHide => 'Ukryj wartości na żywo';

  @override
  String get toggleParens => 'Nawiasy';

  @override
  String get undo => 'Cofnij';

  @override
  String get skip => 'POMIŃ';

  @override
  String get skipTitle => 'POMINĄĆ TĘ LICZBĘ?';

  @override
  String get skipBody =>
      'Chcesz zobaczyć rozwiązanie? Jeśli wolisz, niczego nie zdradzimy: liczba wróci do losowania i spróbujesz innego dnia.';

  @override
  String get skipBodyAdventure =>
      'Chcesz zobaczyć rozwiązanie? Jeśli wolisz, niczego nie zdradzimy: etap zostanie otwarty na szlaku i spróbujesz później.';

  @override
  String get skipBodyDaily =>
      'Chcesz zobaczyć rozwiązanie? Pominięcie kończy dzisiejszą próbę; jutro będzie nowa tablica.';

  @override
  String get skipBodyRetry =>
      'Chcesz zobaczyć rozwiązanie? Jeśli wolisz, niczego nie zdradzimy i spróbujesz ponownie, kiedy zechcesz.';

  @override
  String get close => 'Zamknij';

  @override
  String get skipYes => 'TAK, POKAŻ';

  @override
  String get skipNo => 'NIE, TYLKO POMIŃ';

  @override
  String get seeSolutionShort => 'ROZWIĄZANIE';

  @override
  String get verify => 'SPRAWDŹ';

  @override
  String get fixError => 'POPRAW BŁĄD';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Kopiuj';

  @override
  String get copied => 'Skopiowano!';

  @override
  String get pause => 'Pauza';

  @override
  String get pausedTitle => 'PAUZA';

  @override
  String get pausedBody => 'Podczas pauzy działanie jest ukryte.';

  @override
  String get resume => 'Wznów';

  @override
  String get timeUp => 'czas minął';

  @override
  String get loadingNumber => 'LOSUJĘ LICZBĘ…';

  @override
  String get allSolvedCatalog =>
      'Na razie rozwiązałeś wszystkie liczby na tym poziomie! Spróbuj innego poziomu albo wpisz liczbę w trybie Wybrana liczba.';

  @override
  String get alreadySolved =>
      'Ta liczba jest już rozwiązana na tym poziomie. Możesz zagrać jeszcze raz, ale bez punktów.';

  @override
  String get noGame => 'Brak rozpoczętej gry.';

  @override
  String get newGame => 'NOWA GRA';

  @override
  String get infoNumber => 'LICZBA';

  @override
  String get infoDigits => 'CYFRY';

  @override
  String get infoMode => 'TRYB';

  @override
  String get infoLevel => 'POZIOM';

  @override
  String get wrongTitle => 'FAŁSZYWA RÓWNOŚĆ';

  @override
  String wrongBody(String left, String right) {
    return 'Lewa strona to $left, a prawa $right. Popraw i spróbuj jeszcze raz.';
  }

  @override
  String get errDivisionByZero => 'DZIELENIE PRZEZ ZERO';

  @override
  String get errDivisionByZeroBody =>
      'Nie można dzielić przez zero. Zmień podświetlony znak.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'DZIELENIE NIECAŁKOWITE: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Na poziomie $level każde dzielenie musi dawać liczbę całkowitą. Zmień podświetlony znak albo nawiasy.';
  }

  @override
  String get errFactorialDomain => 'NIEPOPRAWNA SILNIA';

  @override
  String get errFactorialDomainBody =>
      'Silnia działa tylko dla liczb całkowitych od 0 w górę.';

  @override
  String get errFactorialTooLarge => 'ZA DUŻA SILNIA';

  @override
  String get errFactorialTooLargeBody => 'Używaj silni najwyżej do 20!.';

  @override
  String get errEvenRoot => 'PIERWIASTEK Z LICZBY UJEMNEJ';

  @override
  String get errEvenRootBody =>
      'Pierwiastek kwadratowy z liczby ujemnej nie jest liczbą rzeczywistą.';

  @override
  String get errZeroNegPower => 'ZERO DO POTĘGI UJEMNEJ';

  @override
  String get errZeroNegPowerBody => '0 do potęgi ujemnej nie jest określone.';

  @override
  String get errComplexPower => 'POTĘGA NIERZECZYWISTA';

  @override
  String get errComplexPowerBody =>
      'Ujemna podstawa z wykładnikiem niecałkowitym nie daje liczby rzeczywistej.';

  @override
  String get errTooLarge => 'ZA DUŻA LICZBA';

  @override
  String get errTooLargeBody =>
      'Wynik przekroczył limit. Spróbuj innego działania.';

  @override
  String get errNotAllowed => 'OPERATORA NIE MA NA TYM POZIOMIE';

  @override
  String get errNotAllowedBody =>
      'Ten operator nie jest dostępny na tym poziomie.';

  @override
  String get resultTrue => 'PRAWDZIWA RÓWNOŚĆ';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · rozwiązano w $seconds s';
  }

  @override
  String get resultLate => 'DOBRZE, ALE PO CZASIE';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · czas minął przed sprawdzeniem';
  }

  @override
  String get revealedTitle => 'JEDNO Z ROZWIĄZAŃ';

  @override
  String revealedDetail(String number) {
    return 'Tym razem bez punktów. $number zostaje w losowaniu, żebyś mógł spróbować ponownie.';
  }

  @override
  String get revealedDetailAdventure =>
      'Tym razem bez gwiazdek. Etap zostaje otwarty na szlaku, żebyś mógł spróbować ponownie.';

  @override
  String get revealedDetailDaily =>
      'Tym razem bez punktów. Jutro będzie nowa tablica.';

  @override
  String get revealedDetailRetry =>
      'Tym razem bez punktów. Możesz spróbować ponownie, kiedy zechcesz.';

  @override
  String get points => 'PUNKTY';

  @override
  String get total => 'RAZEM';

  @override
  String achievementUnlocked(String title) {
    return 'Osiągnięcie: $title';
  }

  @override
  String get achievementBanner => 'ODBLOKOWANO OSIĄGNIĘCIE';

  @override
  String savedReplay(String number) {
    return '$number była już wśród twoich rozwiązanych liczb';
  }

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get saveError => 'Nie udało się zapisać. Sprawdź połączenie.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'NASTĘPNA LICZBA';

  @override
  String get historyEyebrow => 'TWOJA HISTORIA';

  @override
  String get historyTitle => 'Rozwiązane';

  @override
  String get historyLoading => 'WCZYTUJĘ HISTORIĘ…';

  @override
  String get solvedCount => 'ROZWIĄZANE';

  @override
  String get skippedCount => 'POMINIĘTE';

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get historyEmpty => 'Nie ma tu jeszcze rozwiązanych liczb. Zaczynamy?';

  @override
  String get historyError => 'Nie udało się wczytać historii.';

  @override
  String get today => 'DZIŚ';

  @override
  String get yesterday => 'WCZORAJ';

  @override
  String get latexCopied => 'Skopiowano LaTeX';

  @override
  String get lateTag => 'PO CZASIE';

  @override
  String get skippedEmpty =>
      'Brak pominiętych liczb. Gdy jakąś pominiesz, pojawi się tutaj, żebyś mógł spróbować ponownie.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pominięta $count razy',
      many: 'pominięta $count razy',
      few: 'pominięta $count razy',
      one: 'pominięta raz',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'rozwiązanie obejrzane';

  @override
  String get tryAgain => 'SPRÓBUJ';

  @override
  String achievementsTitle(int count, int total) {
    return 'OSIĄGNIĘCIA · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'odblokowane';

  @override
  String get achievementLocked => 'zablokowane';

  @override
  String get achFirstSolve => 'Pierwsza tablica';

  @override
  String get achFirstSolveDesc => 'Rozwiąż pierwszą liczbę.';

  @override
  String get achTenInTime => 'Szybszy od zegara';

  @override
  String get achTenInTimeDesc => 'Rozwiąż 10 liczb w czasie.';

  @override
  String get achBlind => 'Z zawiązanymi oczami';

  @override
  String get achBlindDesc => 'Rozwiąż liczbę bez wartości na żywo.';

  @override
  String get achThreeStars => 'Twardy orzech';

  @override
  String get achThreeStarsDesc => 'Rozwiąż liczbę ★3.';

  @override
  String get achAllLevels => 'Cała drabina';

  @override
  String get achAllLevelsDesc => 'Rozwiąż liczbę na każdym poziomie.';

  @override
  String get achStreak5 => 'Seria';

  @override
  String get achStreak5Desc => 'Zalicz 5 z rzędu, w czasie i bez podpowiedzi.';

  @override
  String get achDaily7 => 'Pełny tydzień';

  @override
  String get achDaily7Desc =>
      'Rozwiązuj jedną tablicę dziennie przez 7 dni z rzędu.';

  @override
  String get achHundred => 'Setka';

  @override
  String get achHundredDesc => 'Rozwiąż 100 liczb.';

  @override
  String get settingsEyebrow => 'PREFERENCJE';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get theme => 'MOTYW';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeHint =>
      'Podąża za motywem urządzenia, dopóki nie wybierzesz innego.';

  @override
  String get settingsGame => 'GRA';

  @override
  String get settingsLiveValues => 'Wartości na żywo';

  @override
  String get settingsLiveValuesHint =>
      'Pokazuje wartość każdej strony znaku = w trakcie układania.';

  @override
  String get settingsHaptics => 'Wibracje';

  @override
  String get settingsReduceMotion => 'Ogranicz animacje';

  @override
  String get settingsReduceMotionHint =>
      'Wyłącza animacje znaków, świętowania i podpowiedzi.';

  @override
  String get settingsHints => 'Samouczek w pierwszej grze';

  @override
  String get settingsHintsHint =>
      'Włącz, aby powtórzyć wprowadzenie (1 × 2 × 3 = 6) w następnej grze.';

  @override
  String get seedColor => 'KOLOR BAZOWY';

  @override
  String get pickColor => 'Wybierz kolor';

  @override
  String get fontFamily => 'KRÓJ PISMA';

  @override
  String get fontSize => 'ROZMIAR TEKSTU';

  @override
  String get fontSample => 'Użyj czterech cyfr po kolei.';

  @override
  String get sound => 'DŹWIĘK';

  @override
  String get soundEffects => 'Efekty dźwiękowe';

  @override
  String get music => 'Muzyka';

  @override
  String get languageSection => 'JĘZYK';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get accountTooltip => 'Twoje konto';

  @override
  String get accountProfile => 'Zobacz profil';

  @override
  String get settingsReset => 'PRZYWRÓĆ DOMYŚLNE';

  @override
  String get settingsResetTitle => 'Przywrócić ustawienia domyślne?';

  @override
  String get settingsResetBody =>
      'Motyw, kolor, rozmiar tekstu, opcje gry, dźwięk i język wrócą do domyślnych. Postępy, punkty i rekordy zostają.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'E-mail';

  @override
  String get player => 'Gracz';

  @override
  String get settingsGroupPlayer => 'Gracz';

  @override
  String get settingsGroupAppearance => 'Wygląd';

  @override
  String get settingsGroupGame => 'Gra';

  @override
  String get statDayStreak => 'DNI Z RZĘDU';

  @override
  String get avatarCreate => 'Stwórz mój awatar';

  @override
  String get avatarYours => 'Twój awatar';

  @override
  String get openProfile => 'Otwórz swój profil';

  @override
  String get avatarTitle => 'Twój robot';

  @override
  String get avatarPreview => 'Podgląd twojego robota';

  @override
  String get avatarShuffle => 'LOSUJ';

  @override
  String get avatarSave => 'ZAPISZ AWATAR';

  @override
  String get avatarSaved => 'ZAPISANO';

  @override
  String get avatarSaveError =>
      'Nie udało się teraz zapisać awatara. Spróbuj za chwilę.';

  @override
  String get avatarGroupHead => 'GŁOWA';

  @override
  String get avatarGroupTop => 'GÓRA';

  @override
  String get avatarGroupEyes => 'OCZY';

  @override
  String get avatarGroupMouth => 'USTA';

  @override
  String get avatarGroupSide => 'BOKI';

  @override
  String get avatarGroupAcc => 'DODATKI';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'zaokrąglona',
      'square': 'kwadratowa',
      'capsule': 'kapsuła',
      'round': 'okrągła',
      'octagon': 'ośmiokąt',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'nic',
      'antenna': 'antena',
      'twoAntennas': 'dwie anteny',
      'spring': 'sprężyna',
      'heart': 'serce',
      'propeller': 'śmigło',
      'dome': 'kopuła',
      'crown': 'korona',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'okrągłe',
      'lashes': 'rzęsy',
      'hearts': 'serduszka',
      'wink': 'mrugnięcie',
      'sleepy': 'senne',
      'glasses': 'okulary',
      'visor': 'wizjer',
      'cyclops': 'cyklop',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'uśmiech',
      'teeth': 'ząbki',
      'open': 'otwarte',
      'wave': 'falista',
      'grille': 'kratka',
      'line': 'prosta',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'nic',
      'bolts': 'śruby',
      'headphones': 'słuchawki',
      'gears': 'zębatki',
      'rods': 'pręty',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'nic',
      'cheeks': 'policzki',
      'bowTie': 'muszka',
      'tie': 'krawat',
      'medal': 'medal',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Jak grać';

  @override
  String get helpTabPlay => 'GRA';

  @override
  String get helpTabOperators => 'OPERATORY';

  @override
  String get helpTabScoring => 'PUNKTY';

  @override
  String get helpExample => 'PRZYKŁAD';

  @override
  String get helpExampleCaption => 'Z tablicy 1236 można ułożyć 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'KLAWIATURA';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter sprawdź · Esc pomiń · ← → przesuń kursor · Ctrl+Z cofnij · ⌫ usuń · H podpowiedź\n+ − * / ^ = znaki · ( ) nawiasy · | wartość bezwzględna · [ ] podłoga · $lb $rb sufit · ! silnia · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ stoją między dwiema liczbami. √, ∛ i −x stoją przed liczbą albo nawiasem otwierającym, a ! za nią.';

  @override
  String get opAdd => 'Dodawanie';

  @override
  String get opSub => 'Odejmowanie';

  @override
  String get opMul => 'Mnożenie';

  @override
  String get opDiv => 'Dzielenie';

  @override
  String get opPow => 'Potęga';

  @override
  String get opNeg => 'Liczba przeciwna (zmienia znak)';

  @override
  String get opSqrt => 'Pierwiastek kwadratowy';

  @override
  String get opCbrt => 'Pierwiastek sześcienny';

  @override
  String get opFact => 'Silnia';

  @override
  String get opAbs => 'Wartość bezwzględna';

  @override
  String get opFloor => 'Podłoga (zaokrągla w dół)';

  @override
  String get opCeil => 'Sufit (zaokrągla w górę)';

  @override
  String get lessonsTitle => 'Poznaj operatory';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done Z $total LEKCJI';
  }

  @override
  String get lessonsIntro =>
      'Każda lekcja pokazuje tablicę rozwiązaną krok po kroku jednym operatorem. Potem twoja kolej, bez zegara.';

  @override
  String get lessonDone => 'lekcja ukończona';

  @override
  String get lessonPrev => 'Poprzedni krok';

  @override
  String get lessonNext => 'Następny krok';

  @override
  String get lessonPlay => 'Odtwórz';

  @override
  String get lessonNowYou => 'TERAZ TY';

  @override
  String lessonStepStart(String number) {
    return 'Tablica $number: cztery cyfry, po kolei.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Wstawiamy $op ($name) między $a a $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Dodajemy $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Na koniec = między $a a $b: obie strony są równe.';
  }

  @override
  String get help1 =>
      'Użyj czterech cyfr z tablicy w kolejności, w jakiej się pojawiają.';

  @override
  String get help2 =>
      'Znak = stoi między dwiema liczbami, tylko raz, i dzieli działanie na dwie strony.';

  @override
  String get help3 =>
      'Przeciągnij znak w miejsce między dwiema liczbami albo dotknij miejsca, a potem znaku. Nawiasy i inne pary mają dwie części: jedną do otwarcia i jedną do zamknięcia. Przeciągnij znak, żeby go przenieść; żeby go usunąć, wyciągnij go poza działanie albo dotknij go i potem ✕.';

  @override
  String get help4 =>
      'Tuż pod spodem działanie pojawia się w LaTeX-u, a przycisk Kopiuj zabiera kod. Sprawdź porównuje obie strony. Pomiń pyta, czy chcesz zobaczyć rozwiązanie; jeśli nie, liczba wróci innego dnia.';

  @override
  String get helpFraction =>
      'Dzielenie z wynikiem niecałkowitym (np. 5 ÷ 2) jest dozwolone tylko na poziomie Łatwym.';

  @override
  String get helpScoringTitle => 'PUNKTACJA';

  @override
  String get helpScoringTime => 'CZAS';

  @override
  String get helpScoringBaseCol => 'BAZA';

  @override
  String get helpScoringBase =>
      'Każda rozwiązana liczba daje punkty bazowe poziomu.';

  @override
  String get helpScoringBonus =>
      'Premia za czas: +1 punkt za każde 5 sekund, które zostały na zegarze w chwili sprawdzenia.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Przykład: na poziomie Średnim ($base bazowo) sprawdzenie z $seconds s zapasu daje $total punktów.';
  }

  @override
  String get helpScoringLate =>
      'Gdy czas się skończy, nadal możesz dokończyć i liczba liczy się jako rozwiązana, ale daje 0 punktów.';

  @override
  String get helpScoringReplay =>
      'Ponowne rozwiązanie liczby na tym samym poziomie nie daje już punktów.';

  @override
  String get helpScoringHints =>
      'Podpowiedzi: 1. pokazuje, gdzie stoi = (zostaje ci 2/3 punktów), 2. pokazuje jeden znak i jego miejsce (1/3), 3. odsłania rozwiązanie (0 punktów; liczba wraca do losowania).';

  @override
  String get helpScoringBlind =>
      'Na ślepo: cała liczba rozegrana bez wartości na żywo mnoży punkty przez 1,25.';

  @override
  String get helpScoringCombo =>
      'Combo: każda dobra odpowiedź z rzędu, w czasie i bez podpowiedzi, dodaje +10% (do +50%). Pominięcie zeruje combo.';

  @override
  String get helpDayStreak =>
      'Dni z rzędu: rozwiązuj co najmniej jedną tablicę dziennie, w dowolnym trybie, żeby seria rosła. Obejrzenie rozwiązania się nie liczy.';

  @override
  String get helpScoringPractice => 'Trening i lekcje nie dają punktów.';

  @override
  String helpScoringPause(int seconds) {
    return 'Na każdą liczbę masz jedną pauzę na $seconds s; w trakcie pauzy zegar stoi, a działanie jest ukryte.';
  }

  @override
  String get helpGotIt => 'JASNE';

  @override
  String get homePage => 'Strona główna';

  @override
  String get adventureCurrent => 'bieżący';

  @override
  String adventureCollapse(String level) {
    return 'Zwiń $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Pokaż $level';
  }

  @override
  String adventureStage(int number) {
    return 'Etap $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Otworzy się po ukończeniu $count etapów na poprzednim poziomie.';
  }

  @override
  String get adventureLockedStage =>
      'Ten etap otworzy się, gdy ukończysz poprzednie.';

  @override
  String get adventureStarsRule =>
      '★ za rozwiązanie, ★★ w czasie i bez podpowiedzi, ★★★ z co najmniej połową czasu w zapasie';

  @override
  String helpAdventureUntimed(int count) {
    return 'Pierwsze $count etapów Przygody nie ma zegara: czas jest mierzony, ale nigdy się nie kończy.';
  }

  @override
  String adventureContinue(int number) {
    return 'KONTYNUUJ ETAP $number';
  }

  @override
  String get adventureAllDone => 'Ukończyłeś cały szlak!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gwiazdki',
      many: '$count gwiazdek',
      few: '$count gwiazdki',
      one: '1 gwiazdka',
      zero: 'Bez gwiazdek',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'NASTĘPNY ETAP';

  @override
  String get adventureTrail => 'SZLAK';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Etap $number, tablica $plate, $state';
  }

  @override
  String get adventureStateDone => 'ukończony';

  @override
  String get adventureStateOpen => 'otwarty';

  @override
  String get adventureStateLocked => 'zablokowany';

  @override
  String get adventureOps => 'operatory';

  @override
  String get challengeClockTitle => 'Na czas';

  @override
  String get challengeClockTag => '3 MIN';

  @override
  String get challengeClockDesc =>
      'Rozwiąż jak najwięcej tablic w 3 minuty. Pominięcie kosztuje 10 sekund. Wejście na wyższy stopień daje +10 s.';

  @override
  String get challengeRestrictedTitle => 'Z ograniczeniem';

  @override
  String get challengeRestrictedTag => 'DODATKOWA ZASADA';

  @override
  String get challengeRestrictedDesc =>
      'Każda tablica ma swoją zasadę: bez +, stałe =, obowiązkowy operator… Masz 3 życia.';

  @override
  String get challengeLadder =>
      'Oba wyzwania zaczynają się na poziomie Łatwym i co 3 dobre odpowiedzi wchodzą o stopień wyżej, aż do Trudnego. Nie ma podpowiedzi ani pauzy.';

  @override
  String get challengeRecord => 'REKORD';

  @override
  String get challengePlays => 'PODEJŚCIA';

  @override
  String get challengePlay => 'GRAJ';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tablicy',
      many: '$count tablic',
      few: '$count tablice',
      one: '1 tablica',
      zero: '0 tablic',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'stopień $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count życia',
      many: '$count żyć',
      few: '$count życia',
      one: '1 życie',
      zero: 'brak żyć',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'POMIŃ −$seconds s';
  }

  @override
  String get runSkipLife => 'POMIŃ −♥';

  @override
  String get ruleTitle => 'ZASADA TABLICY';

  @override
  String ruleForbid(String op) {
    return 'Na tej tablicy nie możesz użyć $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'Na tej tablicy działanie musi zawierać $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Na tej tablicy = musi stać między $a a $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'bez $op';
  }

  @override
  String get ruleBroken => 'Prawda, ale łamie zasadę';

  @override
  String get runRight => 'DOBRZE!';

  @override
  String get runRightDetail => 'Za chwilę następna tablica.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Wszedłeś na stopień $step i dostajesz $seconds s.';
  }

  @override
  String get runPlateLost => 'TABLICA STRACONA';

  @override
  String get runPlateLostDetail =>
      'Tracisz życie. Oto rozwiązanie zgodne z zasadą.';

  @override
  String get runOverClock => 'KONIEC CZASU';

  @override
  String get runOverLives => 'KONIEC ŻYĆ';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiązano $count tablicy',
      many: 'Rozwiązano $count tablic',
      few: 'Rozwiązano $count tablice',
      one: 'Rozwiązano 1 tablicę',
      zero: 'Żadna tablica nie została rozwiązana',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'NOWY REKORD!';

  @override
  String runBest(int count) {
    return 'Rekord: $count';
  }

  @override
  String get runPlayAgain => 'ZAGRAJ JESZCZE RAZ';

  @override
  String get runNextPlate => 'NASTĘPNA TABLICA';

  @override
  String get runLastSolution => 'Rozwiązanie ostatniej tablicy:';

  @override
  String get coverHaveAccount => 'Masz już konto?';

  @override
  String get coverSignIn => 'Zaloguj się';

  @override
  String get loginGuest => 'Kontynuuj jako gość';

  @override
  String get guestError => 'Nie udało się zacząć jako gość. Spróbuj ponownie.';

  @override
  String get guest => 'Gość';

  @override
  String get guestSubtitle => 'Postępy zapisane tylko na tym urządzeniu';

  @override
  String get guestCreateAccount => 'Załóż konto';

  @override
  String get guestSignOutTitle => 'Wyjść z trybu gościa?';

  @override
  String get guestSignOutBody =>
      'Postępy gościa przepadną. Najpierw załóż konto, żeby je zachować.';

  @override
  String get guestSignOutConfirm => 'Wyjdź i strać postępy';

  @override
  String get remindTitle => 'Zachowaj postępy';

  @override
  String get remindFirstGame =>
      'Podoba ci się? Załóż konto, żeby zachować rozwiązane liczby i grać na każdym urządzeniu.';

  @override
  String get remindFirstAchievement =>
      'Pierwsze osiągnięcie! Jako gość masz je tylko na tym urządzeniu. Załóż konto, żeby go nie stracić.';

  @override
  String remindSolved(int n) {
    return 'Masz już $n rozwiązanych tablic! Załóż konto, żeby nie stracić tych postępów.';
  }

  @override
  String get remindLater => 'Nie teraz';

  @override
  String get linkTitle => 'Załóż konto';

  @override
  String get linkBody =>
      'Wszystko, co zrobiłeś jako gość, przejdzie na nowe konto.';

  @override
  String get linkGoogle => 'Kontynuuj z Google';

  @override
  String get linkEmail => 'E-mail';

  @override
  String get linkPassword => 'Hasło';

  @override
  String get linkSubmit => 'Załóż konto przez e-mail';

  @override
  String get linkDone => 'Konto założone! Postępy są zapisane.';

  @override
  String get linkExistsTitle => 'To konto już istnieje';

  @override
  String get linkExistsBody =>
      'Zalogowanie się na nie usuwa postępy gościa na tym urządzeniu.';

  @override
  String get linkExistsConfirm => 'Zaloguj się mimo to';

  @override
  String get linkWeakPassword => 'Hasło musi mieć co najmniej 6 znaków.';

  @override
  String get linkInvalidEmail => 'Nieprawidłowy e-mail.';

  @override
  String get linkWrongPassword => 'Złe hasło do tego konta.';

  @override
  String get linkError => 'Nie udało się założyć konta. Spróbuj ponownie.';

  @override
  String get save => 'Zapisz';

  @override
  String get accountEditName => 'Zmień nazwę';

  @override
  String get accountNameLabel => 'Nazwa';

  @override
  String get accountNameEmpty => 'Wpisz nazwę.';

  @override
  String get accountNameSaved => 'Nazwa zmieniona.';

  @override
  String get accountChangePassword => 'Zmień hasło';

  @override
  String get accountCurrentPassword => 'Obecne hasło';

  @override
  String get accountNewPassword => 'Nowe hasło';

  @override
  String get accountPasswordSaved => 'Hasło zmienione.';

  @override
  String get accountWrongPassword => 'Obecne hasło jest nieprawidłowe.';

  @override
  String get accountTooManyAttempts =>
      'Za dużo prób z rzędu. Odczekaj chwilę i spróbuj ponownie.';

  @override
  String get accountPasswordError =>
      'Nie udało się zmienić hasła. Spróbuj ponownie.';

  @override
  String get accountForgotPassword => 'Nie pamiętam hasła';

  @override
  String accountResetSent(String email) {
    return 'Wysłaliśmy na $email link do ustawienia nowego hasła.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'miejsce między $a a $b';
  }

  @override
  String slotStart(int a) {
    return 'miejsce przed $a';
  }

  @override
  String slotEnd(int a) {
    return 'miejsce po $a';
  }

  @override
  String get verifyMissingSign => 'BRAKUJE ZNAKU';

  @override
  String verifyUnclosed(String sign) {
    return 'ZAMKNIJ $sign';
  }

  @override
  String verifyStray(String sign) {
    return 'NADMIAROWY $sign';
  }

  @override
  String get verifyMissingEquals => 'BRAKUJE =';

  @override
  String get paletteOps => 'DZIAŁANIA';

  @override
  String get paletteFunctions => 'FUNKCJE';

  @override
  String get paletteBrackets => 'OTWÓRZ I ZAMKNIJ';

  @override
  String get tipOpenParen => 'Nawias otwierający';

  @override
  String get tipCloseParen => 'Nawias zamykający';

  @override
  String tipOpen(String name) {
    return 'Otwiera · $name';
  }

  @override
  String tipClose(String name) {
    return 'Zamyka · $name';
  }

  @override
  String get paletteCarryHint => 'dotknij miejsca w działaniu';

  @override
  String get paletteSlotHint => 'wybierz znak';

  @override
  String get paletteSignHint => 'wybierz inny znak, żeby go zamienić';

  @override
  String get treeTitle => 'DRZEWO';

  @override
  String get showTree => 'Pokaż drzewo';

  @override
  String get dropNowhere => 'Ten znak tu nie pasuje.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Teraz dotknij miejsca między $a a $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first i $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Między $a a $b jest $op, a ta część stoi w nawiasie.';
  }

  @override
  String get settingsAbout => 'O APLIKACJI';

  @override
  String get helpPrecedence =>
      'Działanie ma zwykłą kolejność: najpierw xʸ, potem × i ÷, na końcu + i −. Żeby jakaś część była pierwsza, weź ją w nawias.';
}
