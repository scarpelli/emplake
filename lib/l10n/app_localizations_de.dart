// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Ton an';

  @override
  String get soundOff => 'Ton aus';

  @override
  String get navHome => 'Start';

  @override
  String get navHistory => 'Gelöst';

  @override
  String get navGame => 'Spiel';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get notFound => 'Seite nicht gefunden.';

  @override
  String get back => 'Zurück';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get coverTagline =>
      'Nutze die vier Ziffern des Kennzeichens in ihrer Reihenfolge, um eine wahre Gleichung zu bilden.';

  @override
  String get coverTap => 'TIPPEN ZUM STARTEN';

  @override
  String get loginSubtitle =>
      'Melde dich an, um deine gelösten Zahlen zu speichern.';

  @override
  String get loginTeam => 'TEAM';

  @override
  String loginMember(int n) {
    return 'MITGLIED $n';
  }

  @override
  String get loginCredit => 'Spielidee von Prof. Walter A. Carnielli';

  @override
  String get loginOr => 'ODER';

  @override
  String get loginGoogle => 'Mit Google anmelden';

  @override
  String get loginGoogleError =>
      'Anmeldung mit Google fehlgeschlagen. Bitte versuche es noch einmal.';

  @override
  String greeting(String name, int points) {
    return 'HALLO, $name · $points PKT';
  }

  @override
  String stepOf(int step, int total) {
    return 'SCHRITT $step VON $total';
  }

  @override
  String get modeQuestion => 'Wie möchtest du spielen?';

  @override
  String get modeEducational => 'Lernen';

  @override
  String get modeEducationalDesc =>
      'Schritt für Schritt gelöste Beispiele, um die Operatoren kennenzulernen.';

  @override
  String get modeRandom => 'Zufällig';

  @override
  String get modeRandomDesc =>
      'Die Zahlen kommen aus denen, die du noch nicht gelöst hast.';

  @override
  String get modeSpecific => 'Bestimmte Zahl';

  @override
  String get modeSpecificDesc =>
      'Du gibst die vierstellige Zahl ein, die du lösen möchtest.';

  @override
  String get modeChallenges => 'Herausforderungen';

  @override
  String get modeChallengesDesc =>
      'Spiel gegen die Uhr oder mit einer Zusatzregel pro Kennzeichen und versuche, deine Rekorde zu schlagen.';

  @override
  String get modeAdventure => 'Abenteuer';

  @override
  String get modeAdventureDesc =>
      'Alle Kennzeichen des Spiels auf einem Pfad, von Leicht bis Schwer. Jede Etappe bringt bis zu 3 Sterne.';

  @override
  String get modeDaily => 'Kennzeichen des Tages';

  @override
  String get modeDailyDesc =>
      'Jeden Tag gibt es eine neue Zahl, für alle dieselbe, und du hast so viel Zeit, wie du willst.';

  @override
  String get dailyAlreadyPlayed =>
      'Du hast das heutige Kennzeichen schon gespielt. Morgen gibt es ein neues!';

  @override
  String get dailyCopy => 'ERGEBNIS KOPIEREN';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen haben heute gespielt',
      one: '1 Person hat heute gespielt',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Heute hat noch niemand gespielt';

  @override
  String dailyDoneIn(String time) {
    return 'Geschafft in $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Besser als $percent % der Spieler';
  }

  @override
  String get dailyFirstToday => 'Du hast heute als Erste oder Erster gespielt';

  @override
  String get dailyMissedTitle => 'Diesmal nicht';

  @override
  String get dailyComeBack => 'Morgen gibt es ein neues Kennzeichen';

  @override
  String get dailyShare => 'TEILEN';

  @override
  String get dailyTimer => 'ohne Zeitlimit bei diesem Kennzeichen';

  @override
  String get dailyShareMissed => 'nicht gelöst';

  @override
  String get dailyYourSolution => 'DEINE LÖSUNG';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage in Folge',
      one: '1 Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'blind';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tipps',
      one: '1 Tipp',
      zero: 'keine Tipps',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'BALD VERFÜGBAR';

  @override
  String get continueLabel => 'WEITER';

  @override
  String modeLabel(String mode) {
    return 'MODUS: $mode';
  }

  @override
  String get chooseLevel => 'Wähle das Level';

  @override
  String get levelEasy => 'Leicht';

  @override
  String get levelIntermediate => 'Mittel';

  @override
  String get levelAdvanced => 'Fortgeschritten';

  @override
  String get levelHard => 'Schwer';

  @override
  String get levelEasyShort => 'Leicht';

  @override
  String get levelIntermediateShort => 'Mittel';

  @override
  String get levelAdvancedShort => 'Fortg.';

  @override
  String get levelHardShort => 'Schwer';

  @override
  String get levelEasyNote =>
      'Das einzige Level, das Divisionen ohne ganzzahliges Ergebnis erlaubt (5 ÷ 2).';

  @override
  String get levelIntermediateNote =>
      'Divisionen müssen ein ganzzahliges Ergebnis haben.';

  @override
  String get levelAdvancedNote => 'Ohne Kubikwurzel und ohne Potenz.';

  @override
  String get levelHardNote => 'Nur die vier Grundrechenarten und der Betrag.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Operatoren',
      one: '1 Operator',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds s pro Zahl';
  }

  @override
  String levelBasePoints(int points) {
    return '$points Basispunkte';
  }

  @override
  String get fourDigitNumber => 'VIERSTELLIGE ZAHL';

  @override
  String get typeFourDigits => 'Gib die 4 Ziffern ein.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number hat auf $level keine Lösung. Versuch es mit: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number hat auf keinem Level eine Lösung. Wähle eine andere Zahl.';
  }

  @override
  String get start => 'LOS';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total gelöst';
  }

  @override
  String get practiceMode => 'Training (ohne Uhr)';

  @override
  String get practiceModeHint =>
      'Spiel in deinem Tempo. Es gibt keine Punkte und nichts landet im Verlauf.';

  @override
  String get practiceShort => 'Training';

  @override
  String get practiceTimer => 'ohne Uhr';

  @override
  String pointsShort(int points) {
    return '$points Pkt';
  }

  @override
  String get hintStart =>
      'Zieh ein Zeichen in den Platz zwischen zwei Zahlen oder tippe auf den Platz und wähle das Zeichen. Zum Entfernen ziehst du das Zeichen aus der Rechnung heraus.';

  @override
  String gapLabel(int n) {
    return 'Platz $n';
  }

  @override
  String get removeOperator => 'Zeichen entfernen';

  @override
  String hintTitle(int n) {
    return 'TIPP $n VON 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Das = steht zwischen $a und $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Zwischen $a und $b gehört $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Tipp $n (kostet 1/3 der Punkte)';
  }

  @override
  String get hintTooltipReveal => 'Lösung zeigen (ohne Punkte)';

  @override
  String get hintRevealTitle => 'LÖSUNG ZEIGEN?';

  @override
  String get hintRevealBody =>
      'Diese Zahl endet ohne Punkte und kommt wieder in die Auslosung, damit du es an einem anderen Tag versuchen kannst.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'noch $seconds Sekunden';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Zieh das × in den Platz zwischen $a und $b.';
  }

  @override
  String get tutorialLinkThree => 'Jetzt noch ein × zwischen 2 und 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 ergibt 6. Bring das = in den Platz zwischen 3 und 6.';

  @override
  String get tutorialVerify => '6 = 6! Tippe auf Prüfen, um es zu bestätigen.';

  @override
  String get tutorialOffScript =>
      'Ausprobieren ist erlaubt! Um dem Tutorial zu folgen, geh mit ↶ Rückgängig einen Schritt zurück.';

  @override
  String get tutorialSkip => 'TUTORIAL ÜBERSPRINGEN';

  @override
  String get liveValuesShow => 'Live-Werte zeigen';

  @override
  String get liveValuesHide => 'Live-Werte ausblenden';

  @override
  String get toggleParens => 'Klammern';

  @override
  String get undo => 'Rückgängig';

  @override
  String get skip => 'ÜBERSPRINGEN';

  @override
  String get skipTitle => 'DIESE ZAHL ÜBERSPRINGEN?';

  @override
  String get skipBody =>
      'Möchtest du eine Lösung sehen? Wenn nicht, verraten wir nichts: Die Zahl kommt wieder in die Auslosung und du kannst es an einem anderen Tag versuchen.';

  @override
  String get skipBodyAdventure =>
      'Möchtest du eine Lösung sehen? Wenn nicht, verraten wir nichts: Die Etappe bleibt auf dem Pfad offen und du kannst es später versuchen.';

  @override
  String get skipBodyDaily =>
      'Möchtest du eine Lösung sehen? Überspringen beendet den heutigen Versuch; morgen gibt es ein neues Kennzeichen.';

  @override
  String get skipBodyRetry =>
      'Möchtest du eine Lösung sehen? Wenn nicht, verraten wir nichts und du kannst es jederzeit wieder versuchen.';

  @override
  String get close => 'Schließen';

  @override
  String get skipYes => 'JA, ZEIG SIE MIR';

  @override
  String get skipNo => 'NEIN, NUR ÜBERSPRINGEN';

  @override
  String get seeSolutionShort => 'LÖSUNG';

  @override
  String get verify => 'PRÜFEN';

  @override
  String get fixError => 'FEHLER BEHEBEN';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert!';

  @override
  String get pause => 'Pause';

  @override
  String get pausedTitle => 'PAUSIERT';

  @override
  String get pausedBody => 'Während der Pause ist die Rechnung verdeckt.';

  @override
  String get resume => 'Weiter';

  @override
  String get timeUp => 'die Zeit ist um';

  @override
  String get loadingNumber => 'ZAHL WIRD GEZOGEN…';

  @override
  String get allSolvedCatalog =>
      'Du hast vorerst alle Zahlen dieses Levels gelöst! Versuch ein anderes Level oder gib im Modus „Bestimmte Zahl“ eine Zahl ein.';

  @override
  String get alreadySolved =>
      'Du hast diese Zahl auf diesem Level schon gelöst. Du kannst sie noch einmal spielen, aber ohne Punkte.';

  @override
  String get noGame => 'Kein laufendes Spiel.';

  @override
  String get newGame => 'NEUES SPIEL';

  @override
  String get infoNumber => 'ZAHL';

  @override
  String get infoDigits => 'ZIFFERN';

  @override
  String get infoMode => 'MODUS';

  @override
  String get infoLevel => 'LEVEL';

  @override
  String get wrongTitle => 'FALSCHE GLEICHUNG';

  @override
  String wrongBody(String left, String right) {
    return 'Die linke Seite ergibt $left, die rechte $right. Pass sie an und versuch es noch einmal.';
  }

  @override
  String get errDivisionByZero => 'DIVISION DURCH NULL';

  @override
  String get errDivisionByZeroBody =>
      'Durch null kann man nicht teilen. Ändere das markierte Zeichen.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'NICHT GANZZAHLIGE DIVISION: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Auf dem Level $level muss jede Division eine ganze Zahl ergeben. Ändere das markierte Zeichen oder die Klammern.';
  }

  @override
  String get errFactorialDomain => 'UNGÜLTIGE FAKULTÄT';

  @override
  String get errFactorialDomainBody =>
      'Die Fakultät gibt es nur für ganze Zahlen ab 0.';

  @override
  String get errFactorialTooLarge => 'FAKULTÄT ZU GROSS';

  @override
  String get errFactorialTooLargeBody => 'Nutze die Fakultät nur bis 20!.';

  @override
  String get errEvenRoot => 'WURZEL AUS EINER NEGATIVEN ZAHL';

  @override
  String get errEvenRootBody =>
      'Die Quadratwurzel einer negativen Zahl ist keine reelle Zahl.';

  @override
  String get errZeroNegPower => 'NULL HOCH NEGATIVEM EXPONENTEN';

  @override
  String get errZeroNegPowerBody =>
      '0 hoch einen negativen Exponenten ist nicht definiert.';

  @override
  String get errComplexPower => 'NICHT REELLE POTENZ';

  @override
  String get errComplexPowerBody =>
      'Eine negative Basis mit nicht ganzzahligem Exponenten ergibt keine reelle Zahl.';

  @override
  String get errTooLarge => 'ZAHL ZU GROSS';

  @override
  String get errTooLargeBody =>
      'Das Ergebnis hat die Grenze überschritten. Versuch eine andere Rechnung.';

  @override
  String get errNotAllowed => 'OPERATOR NICHT IN DIESEM LEVEL';

  @override
  String get errNotAllowedBody =>
      'Dieser Operator ist auf diesem Level nicht verfügbar.';

  @override
  String get resultTrue => 'WAHRE GLEICHUNG';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · gelöst in $seconds s';
  }

  @override
  String get resultLate => 'RICHTIG, ABER ZU SPÄT';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · die Zeit lief vor dem Prüfen ab';
  }

  @override
  String get revealedTitle => 'EINE MÖGLICHE LÖSUNG';

  @override
  String revealedDetail(String number) {
    return 'Diesmal keine Punkte. $number bleibt in der Auslosung, damit du es noch einmal versuchen kannst.';
  }

  @override
  String get revealedDetailAdventure =>
      'Diesmal keine Sterne. Die Etappe bleibt auf dem Pfad offen, damit du es noch einmal versuchen kannst.';

  @override
  String get revealedDetailDaily =>
      'Diesmal keine Punkte. Morgen gibt es ein neues Kennzeichen.';

  @override
  String get revealedDetailRetry =>
      'Diesmal keine Punkte. Du kannst es jederzeit wieder versuchen.';

  @override
  String get points => 'PUNKTE';

  @override
  String get total => 'GESAMT';

  @override
  String achievementUnlocked(String title) {
    return 'Erfolg: $title';
  }

  @override
  String get achievementBanner => 'ERFOLG FREIGESCHALTET';

  @override
  String savedReplay(String number) {
    return '$number war schon bei deinen gelösten Zahlen';
  }

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get saveError => 'Speichern fehlgeschlagen. Prüfe deine Verbindung.';

  @override
  String get menu => 'MENÜ';

  @override
  String get nextNumber => 'NÄCHSTE ZAHL';

  @override
  String get historyEyebrow => 'DEIN VERLAUF';

  @override
  String get historyTitle => 'Gelöst';

  @override
  String get historyLoading => 'VERLAUF WIRD GELADEN…';

  @override
  String get solvedCount => 'GELÖST';

  @override
  String get skippedCount => 'ÜBERSPRUNGEN';

  @override
  String get filterAll => 'Alle';

  @override
  String get historyEmpty =>
      'Hier gibt es noch keine gelösten Zahlen. Wollen wir anfangen?';

  @override
  String get historyError => 'Dein Verlauf konnte nicht geladen werden.';

  @override
  String get today => 'HEUTE';

  @override
  String get yesterday => 'GESTERN';

  @override
  String get latexCopied => 'LaTeX kopiert';

  @override
  String get lateTag => 'ZU SPÄT';

  @override
  String get skippedEmpty =>
      'Keine übersprungenen Zahlen. Wenn du eine überspringst, erscheint sie hier, damit du es noch einmal versuchen kannst.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal übersprungen',
      one: 'einmal übersprungen',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'Lösung gesehen';

  @override
  String get tryAgain => 'VERSUCHEN';

  @override
  String achievementsTitle(int count, int total) {
    return 'ERFOLGE · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'freigeschaltet';

  @override
  String get achievementLocked => 'gesperrt';

  @override
  String get achFirstSolve => 'Erstes Kennzeichen';

  @override
  String get achFirstSolveDesc => 'Löse deine erste Zahl.';

  @override
  String get achTenInTime => 'Schneller als die Uhr';

  @override
  String get achTenInTimeDesc => 'Löse 10 Zahlen in der Zeit.';

  @override
  String get achBlind => 'Mit verbundenen Augen';

  @override
  String get achBlindDesc => 'Löse eine Zahl ohne Live-Werte.';

  @override
  String get achThreeStars => 'Harte Nuss';

  @override
  String get achThreeStarsDesc => 'Löse eine ★3-Zahl.';

  @override
  String get achAllLevels => 'Ganze Leiter';

  @override
  String get achAllLevelsDesc => 'Löse auf jedem Level eine Zahl.';

  @override
  String get achStreak5 => 'Lauf';

  @override
  String get achStreak5Desc =>
      'Schaff 5 hintereinander, in der Zeit und ohne Tipps.';

  @override
  String get achDaily7 => 'Volle Woche';

  @override
  String get achDaily7Desc =>
      'Löse 7 Tage hintereinander jeden Tag ein Kennzeichen.';

  @override
  String get achHundred => 'Hundert';

  @override
  String get achHundredDesc => 'Löse 100 Zahlen.';

  @override
  String get settingsEyebrow => 'EINSTELLUNGEN';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get theme => 'DESIGN';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeHint =>
      'Folgt dem Design deines Geräts, bis du ein anderes wählst.';

  @override
  String get settingsGame => 'SPIEL';

  @override
  String get settingsLiveValues => 'Live-Werte';

  @override
  String get settingsLiveValuesHint =>
      'Zeigt beim Bauen, wie viel jede Seite des = ergibt.';

  @override
  String get settingsHaptics => 'Vibration';

  @override
  String get settingsReduceMotion => 'Bewegung reduzieren';

  @override
  String get settingsReduceMotionHint =>
      'Schaltet die Animationen der Zeichen, der Feier und der Tipps aus.';

  @override
  String get settingsHints => 'Tutorial im ersten Spiel';

  @override
  String get settingsHintsHint =>
      'Einschalten, um die Einführung (1 × 2 × 3 = 6) im nächsten Spiel zu wiederholen.';

  @override
  String get seedColor => 'GRUNDFARBE';

  @override
  String get pickColor => 'Farbe wählen';

  @override
  String get fontFamily => 'SCHRIFTART';

  @override
  String get fontSize => 'SCHRIFTGRÖSSE';

  @override
  String get fontSample => 'Nutze die vier Ziffern in ihrer Reihenfolge.';

  @override
  String get sound => 'TON';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get music => 'Musik';

  @override
  String get languageSection => 'SPRACHE';

  @override
  String get signOut => 'Abmelden';

  @override
  String get accountTooltip => 'Dein Konto';

  @override
  String get accountProfile => 'Profil ansehen';

  @override
  String get settingsReset => 'STANDARD WIEDERHERSTELLEN';

  @override
  String get settingsResetTitle => 'Standardeinstellungen wiederherstellen?';

  @override
  String get settingsResetBody =>
      'Design, Farbe, Textgröße, Spieloptionen, Ton und Sprache werden zurückgesetzt. Dein Fortschritt, deine Punkte und Rekorde bleiben.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'E-Mail';

  @override
  String get player => 'Spieler';

  @override
  String get settingsGroupPlayer => 'Spieler';

  @override
  String get settingsGroupAppearance => 'Aussehen';

  @override
  String get settingsGroupGame => 'Spiel';

  @override
  String get statDayStreak => 'TAGE IN FOLGE';

  @override
  String get avatarCreate => 'Meinen Avatar erstellen';

  @override
  String get avatarYours => 'Dein Avatar';

  @override
  String get openProfile => 'Dein Profil öffnen';

  @override
  String get avatarTitle => 'Dein Roboter';

  @override
  String get avatarPreview => 'Vorschau deines Roboters';

  @override
  String get avatarShuffle => 'MISCHEN';

  @override
  String get avatarSave => 'AVATAR SPEICHERN';

  @override
  String get avatarSaved => 'GESPEICHERT';

  @override
  String get avatarSaveError =>
      'Dein Avatar konnte gerade nicht gespeichert werden. Versuch es gleich noch einmal.';

  @override
  String get avatarGroupHead => 'KOPF';

  @override
  String get avatarGroupTop => 'OBEN';

  @override
  String get avatarGroupEyes => 'AUGEN';

  @override
  String get avatarGroupMouth => 'MUND';

  @override
  String get avatarGroupSide => 'SEITEN';

  @override
  String get avatarGroupAcc => 'ZUBEHÖR';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'abgerundet',
      'square': 'eckig',
      'capsule': 'Kapsel',
      'round': 'rund',
      'octagon': 'Achteck',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'nichts',
      'antenna': 'Antenne',
      'twoAntennas': 'zwei Antennen',
      'spring': 'Feder',
      'heart': 'Herz',
      'propeller': 'Propeller',
      'dome': 'Kuppel',
      'crown': 'Krone',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'rund',
      'lashes': 'Wimpern',
      'hearts': 'Herzen',
      'wink': 'zwinkernd',
      'sleepy': 'müde',
      'glasses': 'Brille',
      'visor': 'Visier',
      'cyclops': 'Zyklop',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'Lächeln',
      'teeth': 'Zähnchen',
      'open': 'offen',
      'wave': 'wellig',
      'grille': 'Gitter',
      'line': 'gerade',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'nichts',
      'bolts': 'Schrauben',
      'headphones': 'Kopfhörer',
      'gears': 'Zahnräder',
      'rods': 'Stäbe',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'nichts',
      'cheeks': 'Bäckchen',
      'bowTie': 'Fliege',
      'tie': 'Krawatte',
      'medal': 'Medaille',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'So wird gespielt';

  @override
  String get helpTabPlay => 'SPIELEN';

  @override
  String get helpTabOperators => 'OPERATOREN';

  @override
  String get helpTabScoring => 'PUNKTE';

  @override
  String get helpExample => 'BEISPIEL';

  @override
  String get helpExampleCaption =>
      'Mit dem Kennzeichen 1236 geht 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'TASTATUR';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Enter prüfen · Esc überspringen · ← → Cursor bewegen · Strg+Z rückgängig · ⌫ löschen · H Tipp\n+ − * / ^ = Zeichen · ( ) Klammern · | Betrag · [ ] abrunden · $lb $rb aufrunden · ! Fakultät · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ stehen zwischen zwei Zahlen. √, ∛ und −x stehen vor einer Zahl oder einer öffnenden Klammer, das ! steht dahinter.';

  @override
  String get opAdd => 'Addition';

  @override
  String get opSub => 'Subtraktion';

  @override
  String get opMul => 'Multiplikation';

  @override
  String get opDiv => 'Division';

  @override
  String get opPow => 'Potenz';

  @override
  String get opNeg => 'Negation (kehrt das Vorzeichen um)';

  @override
  String get opSqrt => 'Quadratwurzel';

  @override
  String get opCbrt => 'Kubikwurzel';

  @override
  String get opFact => 'Fakultät';

  @override
  String get opAbs => 'Betrag';

  @override
  String get opFloor => 'Abrunden';

  @override
  String get opCeil => 'Aufrunden';

  @override
  String get lessonsTitle => 'Die Operatoren lernen';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done VON $total LEKTIONEN';
  }

  @override
  String get lessonsIntro =>
      'Jede Lektion zeigt ein Kennzeichen, das Schritt für Schritt mit einem Operator gelöst wird. Danach bist du dran, ohne Uhr.';

  @override
  String get lessonDone => 'Lektion abgeschlossen';

  @override
  String get lessonPrev => 'Vorheriger Schritt';

  @override
  String get lessonNext => 'Nächster Schritt';

  @override
  String get lessonPlay => 'Abspielen';

  @override
  String get lessonNowYou => 'JETZT DU';

  @override
  String lessonStepStart(String number) {
    return 'Das Kennzeichen $number: vier Ziffern, in ihrer Reihenfolge.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Wir setzen $op ($name) zwischen $a und $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Wir fügen $op ($name) hinzu.';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Zum Schluss das = zwischen $a und $b: Beide Seiten sind gleich viel wert.';
  }

  @override
  String get help1 =>
      'Nutze die vier Ziffern des Kennzeichens in der Reihenfolge, in der sie stehen.';

  @override
  String get help2 =>
      'Das = steht zwischen zwei Zahlen, nur einmal, und trennt die beiden Seiten.';

  @override
  String get help3 =>
      'Zieh ein Zeichen in den Platz zwischen zwei Zahlen oder tippe auf den Platz und dann auf das Zeichen. Klammern und die anderen Paare bestehen aus zwei Teilen, einem zum Öffnen und einem zum Schließen. Zieh ein Zeichen, um es zu verschieben; zum Entfernen ziehst du es aus der Rechnung oder tippst darauf und dann auf ✕.';

  @override
  String get help4 =>
      'Direkt darunter erscheint die Rechnung in LaTeX, und mit Kopieren nimmst du den Code mit. Prüfen schaut, ob beide Seiten gleich sind. Überspringen fragt, ob du eine Lösung sehen willst; wenn nicht, kommt die Zahl an einem anderen Tag wieder.';

  @override
  String get helpFraction =>
      'Divisionen ohne ganzzahliges Ergebnis (wie 5 ÷ 2) sind nur auf Leicht erlaubt.';

  @override
  String get helpScoringTitle => 'PUNKTE';

  @override
  String get helpScoringTime => 'ZEIT';

  @override
  String get helpScoringBaseCol => 'BASIS';

  @override
  String get helpScoringBase =>
      'Jede gelöste Zahl bringt die Basispunkte des Levels.';

  @override
  String get helpScoringBonus =>
      'Zeitbonus: +1 Punkt für alle 5 Sekunden, die beim Prüfen noch auf der Uhr sind.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Beispiel: Auf Mittel ($base Basis) bringt Prüfen mit $seconds s Restzeit $total Punkte.';
  }

  @override
  String get helpScoringLate =>
      'Wenn die Zeit abläuft, kannst du trotzdem fertig machen und die Zahl zählt als gelöst, bringt aber 0 Punkte.';

  @override
  String get helpScoringReplay =>
      'Eine Zahl, die du auf demselben Level schon gelöst hast, bringt beim Wiederholen keine Punkte mehr.';

  @override
  String get helpScoringHints =>
      'Tipps: Der 1. zeigt, wo das = hinkommt (du behältst 2/3 der Punkte), der 2. zeigt ein Zeichen und seinen Platz (1/3), der 3. zeigt die Lösung (0 Punkte; die Zahl kommt wieder in die Auslosung).';

  @override
  String get helpScoringBlind =>
      'Blind: Wer die ganze Zahl ohne Live-Werte spielt, bekommt die Punkte mal 1,25.';

  @override
  String get helpScoringCombo =>
      'Combo: Jeder Treffer in Folge, in der Zeit und ohne Tipps, gibt +10 % (bis +50 %). Überspringen setzt die Combo zurück.';

  @override
  String get helpDayStreak =>
      'Tage in Folge: Löse jeden Tag mindestens ein Kennzeichen, in einem beliebigen Modus, damit deine Serie wächst. Lösung ansehen zählt nicht.';

  @override
  String get helpScoringPractice =>
      'Training und Lektionen bringen keine Punkte.';

  @override
  String helpScoringPause(int seconds) {
    return 'Du hast pro Zahl eine Pause von $seconds s; während der Pause steht die Uhr still und die Rechnung ist verdeckt.';
  }

  @override
  String get helpGotIt => 'VERSTANDEN';

  @override
  String get homePage => 'Startseite';

  @override
  String get adventureCurrent => 'aktuell';

  @override
  String adventureCollapse(String level) {
    return '$level einklappen';
  }

  @override
  String adventureExpand(String level) {
    return '$level zeigen';
  }

  @override
  String adventureStage(int number) {
    return 'Etappe $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Öffnet sich, wenn $count Etappen auf dem vorherigen Level geschafft sind.';
  }

  @override
  String get adventureLockedStage =>
      'Diese Etappe öffnet sich, wenn du die vorherigen geschafft hast.';

  @override
  String get adventureStarsRule =>
      '★ wenn du sie löst, ★★ in der Zeit und ohne Tipps, ★★★ mit mindestens der halben Zeit übrig';

  @override
  String helpAdventureUntimed(int count) {
    return 'Die ersten $count Etappen des Abenteuers haben keine Uhr: Die Zeit wird gemessen, läuft aber nie ab.';
  }

  @override
  String adventureContinue(int number) {
    return 'ETAPPE $number FORTSETZEN';
  }

  @override
  String get adventureAllDone => 'Du hast den ganzen Pfad geschafft!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sterne',
      one: '1 Stern',
      zero: 'Keine Sterne',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'NÄCHSTE ETAPPE';

  @override
  String get adventureTrail => 'PFAD';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Etappe $number, Kennzeichen $plate, $state';
  }

  @override
  String get adventureStateDone => 'geschafft';

  @override
  String get adventureStateOpen => 'offen';

  @override
  String get adventureStateLocked => 'gesperrt';

  @override
  String get adventureOps => 'Operatoren';

  @override
  String get challengeClockTitle => 'Gegen die Uhr';

  @override
  String get challengeClockTag => '3 MIN';

  @override
  String get challengeClockDesc =>
      'Löse in 3 Minuten so viele Kennzeichen wie möglich. Überspringen kostet 10 Sekunden. Jede neue Stufe gibt +10 s.';

  @override
  String get challengeRestrictedTitle => 'Mit Einschränkung';

  @override
  String get challengeRestrictedTag => 'ZUSATZREGEL';

  @override
  String get challengeRestrictedDesc =>
      'Jedes Kennzeichen hat eine Regel: kein +, festes =, ein Pflichtoperator… Du hast 3 Leben.';

  @override
  String get challengeLadder =>
      'Beide Herausforderungen beginnen auf Leicht und steigen alle 3 Treffer eine Stufe auf, bis Schwer. Es gibt keine Tipps und keine Pause.';

  @override
  String get challengeRecord => 'REKORD';

  @override
  String get challengePlays => 'RUNDEN';

  @override
  String get challengePlay => 'SPIELEN';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kennzeichen',
      one: '1 Kennzeichen',
      zero: '0 Kennzeichen',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'Stufe $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Leben',
      one: '1 Leben',
      zero: 'keine Leben',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'ÜBERSPRINGEN −$seconds s';
  }

  @override
  String get runSkipLife => 'ÜBERSPRINGEN −♥';

  @override
  String get ruleTitle => 'REGEL DES KENNZEICHENS';

  @override
  String ruleForbid(String op) {
    return 'Bei diesem Kennzeichen darfst du $op nicht benutzen.';
  }

  @override
  String ruleRequire(String op) {
    return 'Bei diesem Kennzeichen muss die Rechnung $op enthalten.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Bei diesem Kennzeichen muss das = zwischen $a und $b stehen.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'ohne $op';
  }

  @override
  String get ruleBroken => 'Wahr, aber gegen die Regel';

  @override
  String get runRight => 'RICHTIG!';

  @override
  String get runRightDetail => 'Gleich kommt das nächste Kennzeichen.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Du bist auf Stufe $step aufgestiegen und hast $seconds s dazubekommen.';
  }

  @override
  String get runPlateLost => 'KENNZEICHEN VERLOREN';

  @override
  String get runPlateLostDetail =>
      'Du hast ein Leben verloren. Hier ist eine Lösung, die die Regel einhält.';

  @override
  String get runOverClock => 'DIE ZEIT IST UM';

  @override
  String get runOverLives => 'KEINE LEBEN MEHR';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kennzeichen gelöst',
      one: '1 Kennzeichen gelöst',
      zero: 'Kein Kennzeichen gelöst',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'NEUER REKORD!';

  @override
  String runBest(int count) {
    return 'Rekord: $count';
  }

  @override
  String get runPlayAgain => 'NOCH EINMAL';

  @override
  String get runNextPlate => 'NÄCHSTES KENNZEICHEN';

  @override
  String get runLastSolution => 'Eine Lösung für das letzte Kennzeichen:';

  @override
  String get coverHaveAccount => 'Schon ein Konto?';

  @override
  String get coverSignIn => 'Anmelden';

  @override
  String get loginGuest => 'Als Gast weiter';

  @override
  String get guestError =>
      'Start als Gast fehlgeschlagen. Bitte versuche es noch einmal.';

  @override
  String get guest => 'Gast';

  @override
  String get guestSubtitle => 'Fortschritt nur auf diesem Gerät gespeichert';

  @override
  String get guestCreateAccount => 'Konto erstellen';

  @override
  String get guestSignOutTitle => 'Gastmodus verlassen?';

  @override
  String get guestSignOutBody =>
      'Dein Fortschritt als Gast geht verloren. Erstelle zuerst ein Konto, um ihn zu behalten.';

  @override
  String get guestSignOutConfirm => 'Verlassen und Fortschritt verlieren';

  @override
  String get remindTitle => 'Fortschritt sichern';

  @override
  String get remindFirstGame =>
      'Gefällt es dir? Erstelle ein Konto, um deine gelösten Zahlen zu behalten und auf jedem Gerät zu spielen.';

  @override
  String get remindFirstAchievement =>
      'Erster Erfolg! Als Gast gibt es ihn nur auf diesem Gerät. Erstelle ein Konto, damit er nicht verloren geht.';

  @override
  String remindSolved(int n) {
    return 'Du hast schon $n Kennzeichen gelöst! Erstelle ein Konto, damit dieser Fortschritt nicht verloren geht.';
  }

  @override
  String get remindLater => 'Jetzt nicht';

  @override
  String get linkTitle => 'Konto erstellen';

  @override
  String get linkBody =>
      'Alles, was du als Gast gemacht hast, geht in das neue Konto über.';

  @override
  String get linkGoogle => 'Mit Google weiter';

  @override
  String get linkEmail => 'E-Mail';

  @override
  String get linkPassword => 'Passwort';

  @override
  String get linkSubmit => 'Konto mit E-Mail erstellen';

  @override
  String get linkDone => 'Konto erstellt! Dein Fortschritt ist gesichert.';

  @override
  String get linkExistsTitle => 'Dieses Konto gibt es schon';

  @override
  String get linkExistsBody =>
      'Wenn du dich dort anmeldest, geht der Gastfortschritt auf diesem Gerät verloren.';

  @override
  String get linkExistsConfirm => 'Trotzdem anmelden';

  @override
  String get linkWeakPassword => 'Das Passwort braucht mindestens 6 Zeichen.';

  @override
  String get linkInvalidEmail => 'Ungültige E-Mail.';

  @override
  String get linkWrongPassword => 'Falsches Passwort für dieses Konto.';

  @override
  String get linkError =>
      'Das Konto konnte nicht erstellt werden. Bitte versuche es noch einmal.';

  @override
  String get save => 'Speichern';

  @override
  String get accountEditName => 'Namen ändern';

  @override
  String get accountNameLabel => 'Name';

  @override
  String get accountNameEmpty => 'Gib einen Namen ein.';

  @override
  String get accountNameSaved => 'Name geändert.';

  @override
  String get accountChangePassword => 'Passwort ändern';

  @override
  String get accountCurrentPassword => 'Aktuelles Passwort';

  @override
  String get accountNewPassword => 'Neues Passwort';

  @override
  String get accountPasswordSaved => 'Passwort geändert.';

  @override
  String get accountWrongPassword => 'Dein aktuelles Passwort ist falsch.';

  @override
  String get accountTooManyAttempts =>
      'Zu viele Versuche hintereinander. Warte kurz und versuch es noch einmal.';

  @override
  String get accountPasswordError =>
      'Das Passwort konnte nicht geändert werden. Bitte versuche es noch einmal.';

  @override
  String get accountForgotPassword => 'Ich habe mein Passwort vergessen';

  @override
  String accountResetSent(String email) {
    return 'Wir haben an $email einen Link geschickt, mit dem du ein neues Passwort festlegen kannst.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'Platz zwischen $a und $b';
  }

  @override
  String slotStart(int a) {
    return 'Platz vor $a';
  }

  @override
  String slotEnd(int a) {
    return 'Platz nach $a';
  }

  @override
  String get verifyMissingSign => 'EIN ZEICHEN FEHLT';

  @override
  String verifyUnclosed(String sign) {
    return '$sign SCHLIESSEN';
  }

  @override
  String verifyStray(String sign) {
    return 'EIN $sign ZU VIEL';
  }

  @override
  String get verifyMissingEquals => 'DAS = FEHLT';

  @override
  String get paletteOps => 'RECHENARTEN';

  @override
  String get paletteFunctions => 'FUNKTIONEN';

  @override
  String get paletteBrackets => 'ÖFFNEN UND SCHLIESSEN';

  @override
  String get tipOpenParen => 'Öffnende Klammer';

  @override
  String get tipCloseParen => 'Schließende Klammer';

  @override
  String tipOpen(String name) {
    return 'Öffnet · $name';
  }

  @override
  String tipClose(String name) {
    return 'Schließt · $name';
  }

  @override
  String get paletteCarryHint => 'tippe auf einen Platz in der Rechnung';

  @override
  String get paletteSlotHint => 'wähle ein Zeichen';

  @override
  String get paletteSignHint => 'wähle ein anderes Zeichen zum Tauschen';

  @override
  String get treeTitle => 'BAUM';

  @override
  String get showTree => 'Baum zeigen';

  @override
  String get dropNowhere => 'Dieses Zeichen passt dort nicht hin.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Tippe jetzt auf den Platz zwischen $a und $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first und $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Zwischen $a und $b gehört $op, und dieser Teil steht in Klammern.';
  }

  @override
  String get settingsAbout => 'ÜBER';

  @override
  String get helpPrecedence =>
      'Gerechnet wird in der üblichen Reihenfolge: zuerst xʸ, dann × und ÷, zuletzt + und −. Wenn ein Teil zuerst kommen soll, setz ihn in Klammern.';
}
