// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Audio attivo';

  @override
  String get soundOff => 'Audio disattivato';

  @override
  String get navHome => 'Home';

  @override
  String get navHistory => 'Risolti';

  @override
  String get navGame => 'Gioco';

  @override
  String get navHelp => 'Aiuto';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get notFound => 'Pagina non trovata.';

  @override
  String get back => 'Indietro';

  @override
  String get cancel => 'Annulla';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Riprova';

  @override
  String get coverTagline =>
      'Usa le quattro cifre della targa, in ordine, per costruire un’uguaglianza vera.';

  @override
  String get coverTap => 'TOCCA PER INIZIARE';

  @override
  String get loginSubtitle => 'Accedi per salvare i numeri che risolvi.';

  @override
  String get loginTeam => 'SQUADRA';

  @override
  String loginMember(int n) {
    return 'MEMBRO $n';
  }

  @override
  String get loginCredit => 'Gioco ideato dal Prof. Walter A. Carnielli';

  @override
  String get loginOr => 'OPPURE';

  @override
  String get loginGoogle => 'Accedi con Google';

  @override
  String get loginGoogleError =>
      'Non è stato possibile accedere con Google. Riprova.';

  @override
  String greeting(String name, int points) {
    return 'CIAO, $name · $points PT';
  }

  @override
  String stepOf(int step, int total) {
    return 'PASSO $step DI $total';
  }

  @override
  String get modeQuestion => 'Come vuoi giocare?';

  @override
  String get modeEducational => 'Impara';

  @override
  String get modeEducationalDesc =>
      'Esempi risolti passo per passo per conoscere gli operatori.';

  @override
  String get modeRandom => 'Casuale';

  @override
  String get modeRandomDesc =>
      'I numeri vengono estratti tra quelli che non hai ancora risolto.';

  @override
  String get modeSpecific => 'A scelta';

  @override
  String get modeSpecificDesc =>
      'Scrivi tu il numero di 4 cifre che vuoi risolvere.';

  @override
  String get modeChallenges => 'Sfide';

  @override
  String get modeChallengesDesc =>
      'Gioca contro il tempo o con una regola in più su ogni targa, e prova a battere i tuoi record.';

  @override
  String get modeAdventure => 'Avventura';

  @override
  String get modeAdventureDesc =>
      'Tutte le targhe del gioco in un unico percorso, da Facile a Difficile. Ogni tappa vale fino a 3 stelle.';

  @override
  String get modeDaily => 'Targa del giorno';

  @override
  String get modeDailyDesc =>
      'Ogni giorno un numero nuovo, uguale per tutti, e hai tutto il tempo che vuoi.';

  @override
  String get dailyAlreadyPlayed =>
      'Hai già giocato la targa di oggi. Torna domani per quella nuova!';

  @override
  String get dailyCopy => 'COPIA IL RISULTATO';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString persone hanno giocato oggi',
      one: '1 persona ha giocato oggi',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Oggi non ha ancora giocato nessuno';

  @override
  String dailyDoneIn(String time) {
    return 'Fatto in $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Meglio del $percent% dei giocatori';
  }

  @override
  String get dailyFirstToday => 'Sei stato il primo a giocare oggi';

  @override
  String get dailyMissedTitle => 'Non stavolta';

  @override
  String get dailyComeBack => 'Domani c’è una targa nuova';

  @override
  String get dailyShare => 'CONDIVIDI';

  @override
  String get dailyTimer => 'nessun limite di tempo su questa targa';

  @override
  String get dailyShareMissed => 'non risolta';

  @override
  String get dailyYourSolution => 'LA TUA SOLUZIONE';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni di fila',
      one: '1 giorno di fila',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'alla cieca';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aiuti',
      one: '1 aiuto',
      zero: 'nessun aiuto',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'IN ARRIVO';

  @override
  String get continueLabel => 'CONTINUA';

  @override
  String modeLabel(String mode) {
    return 'MODALITÀ: $mode';
  }

  @override
  String get chooseLevel => 'Scegli il livello';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelAdvanced => 'Avanzato';

  @override
  String get levelHard => 'Difficile';

  @override
  String get levelEasyShort => 'Facile';

  @override
  String get levelIntermediateShort => 'Interm.';

  @override
  String get levelAdvancedShort => 'Avanz.';

  @override
  String get levelHardShort => 'Diff.';

  @override
  String get levelEasyNote =>
      'L’unico livello che accetta divisioni non intere (5 ÷ 2).';

  @override
  String get levelIntermediateNote =>
      'Le divisioni devono dare un risultato intero.';

  @override
  String get levelAdvancedNote => 'Senza radice cubica e senza potenza.';

  @override
  String get levelHardNote =>
      'Solo le quattro operazioni e il valore assoluto.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operatori',
      one: '1 operatore',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds s per numero';
  }

  @override
  String levelBasePoints(int points) {
    return '$points pt di base';
  }

  @override
  String get fourDigitNumber => 'NUMERO DI 4 CIFRE';

  @override
  String get typeFourDigits => 'Scrivi le 4 cifre.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number non ha soluzione in $level. Prova: $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number non ha soluzione in nessun livello. Scegli un altro numero.';
  }

  @override
  String get start => 'INIZIA';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total risolti';
  }

  @override
  String get practiceMode => 'Allenamento (senza tempo)';

  @override
  String get practiceModeHint =>
      'Gioca con calma. Niente punti e non finisce nello storico.';

  @override
  String get practiceShort => 'allenamento';

  @override
  String get practiceTimer => 'senza tempo';

  @override
  String pointsShort(int points) {
    return '$points pt';
  }

  @override
  String get hintStart =>
      'Trascina un segno nello spazio tra due numeri, oppure tocca lo spazio e scegli il segno. Per togliere un segno, trascinalo fuori dal conto.';

  @override
  String gapLabel(int n) {
    return 'spazio $n';
  }

  @override
  String get removeOperator => 'Togli il segno';

  @override
  String hintTitle(int n) {
    return 'AIUTO $n DI 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'L’= va tra il $a e il $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Tra il $a e il $b va $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Aiuto $n (costa 1/3 dei punti)';
  }

  @override
  String get hintTooltipReveal => 'Mostra la soluzione (senza punti)';

  @override
  String get hintRevealTitle => 'MOSTRARE LA SOLUZIONE?';

  @override
  String get hintRevealBody =>
      'Questo numero finisce senza punti e torna nell’estrazione, così puoi riprovarci un altro giorno.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'mancano $seconds secondi';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Trascina il × nello spazio tra il $a e il $b.';
  }

  @override
  String get tutorialLinkThree => 'Ora un altro × tra il 2 e il 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 fa 6. Porta l’= nello spazio tra il 3 e il 6.';

  @override
  String get tutorialVerify => '6 = 6! Tocca Verifica per confermare.';

  @override
  String get tutorialOffScript =>
      'Sperimentare va benissimo! Per seguire il tutorial, usa ↶ annulla per tornare indietro di un passo.';

  @override
  String get tutorialSkip => 'SALTA IL TUTORIAL';

  @override
  String get liveValuesShow => 'Mostra i valori in tempo reale';

  @override
  String get liveValuesHide => 'Nascondi i valori in tempo reale';

  @override
  String get toggleParens => 'Parentesi';

  @override
  String get undo => 'Annulla';

  @override
  String get skip => 'SALTA';

  @override
  String get skipTitle => 'SALTARE QUESTO NUMERO?';

  @override
  String get skipBody =>
      'Vuoi vedere una soluzione? Se preferisci, non sveliamo nulla: il numero torna nell’estrazione e puoi riprovarci un altro giorno.';

  @override
  String get skipBodyAdventure =>
      'Vuoi vedere una soluzione? Se preferisci, non sveliamo nulla: la tappa resta aperta sul percorso e puoi riprovarci dopo.';

  @override
  String get skipBodyDaily =>
      'Vuoi vedere una soluzione? Saltare chiude il tentativo di oggi; domani c’è una targa nuova.';

  @override
  String get skipBodyRetry =>
      'Vuoi vedere una soluzione? Se preferisci, non sveliamo nulla e puoi riprovare quando vuoi.';

  @override
  String get close => 'Chiudi';

  @override
  String get skipYes => 'SÌ, MOSTRAMELA';

  @override
  String get skipNo => 'NO, SALTA E BASTA';

  @override
  String get seeSolutionShort => 'SOLUZIONE';

  @override
  String get verify => 'VERIFICA';

  @override
  String get fixError => 'CORREGGI L’ERRORE';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Copia';

  @override
  String get copied => 'Copiato!';

  @override
  String get pause => 'Pausa';

  @override
  String get pausedTitle => 'IN PAUSA';

  @override
  String get pausedBody => 'Durante la pausa il conto resta nascosto.';

  @override
  String get resume => 'Riprendi';

  @override
  String get timeUp => 'tempo scaduto';

  @override
  String get loadingNumber => 'ESTRAZIONE DEL NUMERO…';

  @override
  String get allSolvedCatalog =>
      'Per ora hai risolto tutti i numeri di questo livello! Prova un altro livello o scrivi un numero nella modalità A scelta.';

  @override
  String get alreadySolved =>
      'Hai già risolto questo numero a questo livello. Puoi rigiocarlo, ma senza punti.';

  @override
  String get noGame => 'Nessuna partita in corso.';

  @override
  String get newGame => 'NUOVA PARTITA';

  @override
  String get infoNumber => 'NUMERO';

  @override
  String get infoDigits => 'CIFRE';

  @override
  String get infoMode => 'MODALITÀ';

  @override
  String get infoLevel => 'LIVELLO';

  @override
  String get wrongTitle => 'UGUAGLIANZA FALSA';

  @override
  String wrongBody(String left, String right) {
    return 'Il lato sinistro vale $left e il destro $right. Sistema e riprova.';
  }

  @override
  String get errDivisionByZero => 'DIVISIONE PER ZERO';

  @override
  String get errDivisionByZeroBody =>
      'Non si può dividere per zero. Cambia il segno evidenziato.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'DIVISIONE NON INTERA: $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Al livello $level ogni divisione deve dare un numero intero. Cambia il segno evidenziato o le parentesi.';
  }

  @override
  String get errFactorialDomain => 'FATTORIALE NON VALIDO';

  @override
  String get errFactorialDomainBody =>
      'Il fattoriale vale solo per i numeri interi da 0 in su.';

  @override
  String get errFactorialTooLarge => 'FATTORIALE TROPPO GRANDE';

  @override
  String get errFactorialTooLargeBody => 'Usa il fattoriale solo fino a 20!.';

  @override
  String get errEvenRoot => 'RADICE DI UN NUMERO NEGATIVO';

  @override
  String get errEvenRootBody =>
      'La radice quadrata di un numero negativo non è un numero reale.';

  @override
  String get errZeroNegPower => 'ZERO ELEVATO A UN ESPONENTE NEGATIVO';

  @override
  String get errZeroNegPowerBody =>
      '0 elevato a un esponente negativo non è definito.';

  @override
  String get errComplexPower => 'POTENZA NON REALE';

  @override
  String get errComplexPowerBody =>
      'Una base negativa con esponente non intero non dà un numero reale.';

  @override
  String get errTooLarge => 'NUMERO TROPPO GRANDE';

  @override
  String get errTooLargeBody =>
      'Il risultato ha superato il limite. Prova un altro conto.';

  @override
  String get errNotAllowed => 'OPERATORE NON PREVISTO IN QUESTO LIVELLO';

  @override
  String get errNotAllowedBody =>
      'Questo operatore non è disponibile in questo livello.';

  @override
  String get resultTrue => 'UGUAGLIANZA VERA';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · risolto in $seconds s';
  }

  @override
  String get resultLate => 'GIUSTO, MA FUORI TEMPO';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · il tempo è scaduto prima della verifica';
  }

  @override
  String get revealedTitle => 'UNA SOLUZIONE POSSIBILE';

  @override
  String revealedDetail(String number) {
    return 'Niente punti stavolta. $number resta nell’estrazione, così puoi riprovarci.';
  }

  @override
  String get revealedDetailAdventure =>
      'Niente stelle stavolta. La tappa resta aperta sul percorso, così puoi riprovarci.';

  @override
  String get revealedDetailDaily =>
      'Niente punti stavolta. Domani c’è una targa nuova.';

  @override
  String get revealedDetailRetry =>
      'Niente punti stavolta. Puoi riprovare quando vuoi.';

  @override
  String get points => 'PUNTI';

  @override
  String get total => 'TOTALE';

  @override
  String achievementUnlocked(String title) {
    return 'Traguardo: $title';
  }

  @override
  String get achievementBanner => 'TRAGUARDO SBLOCCATO';

  @override
  String savedReplay(String number) {
    return '$number era già tra i tuoi numeri risolti';
  }

  @override
  String get saving => 'Salvataggio…';

  @override
  String get saveError =>
      'Non è stato possibile salvare. Controlla la connessione.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'PROSSIMO NUMERO';

  @override
  String get historyEyebrow => 'IL TUO STORICO';

  @override
  String get historyTitle => 'Risolti';

  @override
  String get historyLoading => 'CARICAMENTO DELLO STORICO…';

  @override
  String get solvedCount => 'RISOLTI';

  @override
  String get skippedCount => 'SALTATI';

  @override
  String get filterAll => 'Tutti';

  @override
  String get historyEmpty => 'Qui non ci sono ancora numeri risolti. Iniziamo?';

  @override
  String get historyError => 'Non è stato possibile caricare il tuo storico.';

  @override
  String get today => 'OGGI';

  @override
  String get yesterday => 'IERI';

  @override
  String get latexCopied => 'LaTeX copiato';

  @override
  String get lateTag => 'FUORI TEMPO';

  @override
  String get skippedEmpty =>
      'Nessun numero saltato. Quando ne salti uno, compare qui così puoi riprovarci.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saltato $count volte',
      one: 'saltato una volta',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'soluzione vista';

  @override
  String get tryAgain => 'PROVA';

  @override
  String achievementsTitle(int count, int total) {
    return 'TRAGUARDI · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'sbloccato';

  @override
  String get achievementLocked => 'bloccato';

  @override
  String get achFirstSolve => 'Prima targa';

  @override
  String get achFirstSolveDesc => 'Risolvi il tuo primo numero.';

  @override
  String get achTenInTime => 'Più veloce del tempo';

  @override
  String get achTenInTimeDesc => 'Risolvi 10 numeri entro il tempo.';

  @override
  String get achBlind => 'Bendato';

  @override
  String get achBlindDesc => 'Risolvi un numero senza i valori in tempo reale.';

  @override
  String get achThreeStars => 'Osso duro';

  @override
  String get achThreeStarsDesc => 'Risolvi un numero ★3.';

  @override
  String get achAllLevels => 'Scala completa';

  @override
  String get achAllLevelsDesc => 'Risolvi un numero in ogni livello.';

  @override
  String get achStreak5 => 'Serie vincente';

  @override
  String get achStreak5Desc => 'Fanne 5 di fila, entro il tempo e senza aiuti.';

  @override
  String get achDaily7 => 'Settimana piena';

  @override
  String get achDaily7Desc =>
      'Risolvi una targa al giorno per 7 giorni di fila.';

  @override
  String get achHundred => 'Cento';

  @override
  String get achHundredDesc => 'Risolvi 100 numeri.';

  @override
  String get settingsEyebrow => 'PREFERENZE';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get theme => 'TEMA';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeHint =>
      'Segue il tema del dispositivo finché non ne scegli un altro.';

  @override
  String get settingsGame => 'GIOCO';

  @override
  String get settingsLiveValues => 'Valori in tempo reale';

  @override
  String get settingsLiveValuesHint =>
      'Mostra quanto vale ogni lato dell’= mentre costruisci.';

  @override
  String get settingsHaptics => 'Vibrazione';

  @override
  String get settingsReduceMotion => 'Riduci le animazioni';

  @override
  String get settingsReduceMotionHint =>
      'Disattiva le animazioni dei segni, della festa e degli aiuti.';

  @override
  String get settingsHints => 'Tutorial della prima partita';

  @override
  String get settingsHintsHint =>
      'Attivalo per rifare la guida (1 × 2 × 3 = 6) nella prossima partita.';

  @override
  String get seedColor => 'COLORE BASE';

  @override
  String get pickColor => 'Scegli un colore';

  @override
  String get fontFamily => 'CARATTERE';

  @override
  String get fontSize => 'DIMENSIONE DEL TESTO';

  @override
  String get fontSample => 'Usa le quattro cifre in ordine.';

  @override
  String get sound => 'AUDIO';

  @override
  String get soundEffects => 'Effetti sonori';

  @override
  String get music => 'Musica';

  @override
  String get languageSection => 'LINGUA';

  @override
  String get signOut => 'Esci';

  @override
  String get accountTooltip => 'Il tuo account';

  @override
  String get accountProfile => 'Vedi profilo';

  @override
  String get settingsReset => 'RIPRISTINA PREDEFINITI';

  @override
  String get settingsResetTitle => 'Ripristinare le impostazioni predefinite?';

  @override
  String get settingsResetBody =>
      'Tema, colore, dimensione del testo, opzioni di gioco, audio e lingua tornano ai valori predefiniti. I tuoi progressi, punti e record restano.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'Email';

  @override
  String get player => 'Giocatore';

  @override
  String get settingsGroupPlayer => 'Giocatore';

  @override
  String get settingsGroupAppearance => 'Aspetto';

  @override
  String get settingsGroupGame => 'Gioco';

  @override
  String get statDayStreak => 'GIORNI DI FILA';

  @override
  String get avatarCreate => 'Crea il mio avatar';

  @override
  String get avatarYours => 'Il tuo avatar';

  @override
  String get openProfile => 'Apri il tuo profilo';

  @override
  String get avatarTitle => 'Il tuo robot';

  @override
  String get avatarPreview => 'Anteprima del tuo robot';

  @override
  String get avatarShuffle => 'MESCOLA';

  @override
  String get avatarSave => 'SALVA L’AVATAR';

  @override
  String get avatarSaved => 'SALVATO';

  @override
  String get avatarSaveError =>
      'Non riusciamo a salvare il tuo avatar adesso. Riprova tra poco.';

  @override
  String get avatarGroupHead => 'TESTA';

  @override
  String get avatarGroupTop => 'SOPRA';

  @override
  String get avatarGroupEyes => 'OCCHI';

  @override
  String get avatarGroupMouth => 'BOCCA';

  @override
  String get avatarGroupSide => 'LATI';

  @override
  String get avatarGroupAcc => 'ACCESSORI';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'arrotondata',
      'square': 'quadrata',
      'capsule': 'capsula',
      'round': 'rotonda',
      'octagon': 'ottagono',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'niente',
      'antenna': 'antenna',
      'twoAntennas': 'due antenne',
      'spring': 'molla',
      'heart': 'cuore',
      'propeller': 'elica',
      'dome': 'cupola',
      'crown': 'corona',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'rotondi',
      'lashes': 'ciglia',
      'hearts': 'cuori',
      'wink': 'occhiolino',
      'sleepy': 'assonnati',
      'glasses': 'occhiali',
      'visor': 'visiera',
      'cyclops': 'ciclope',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'sorriso',
      'teeth': 'dentini',
      'open': 'aperta',
      'wave': 'ondulata',
      'grille': 'griglia',
      'line': 'dritta',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'niente',
      'bolts': 'bulloni',
      'headphones': 'cuffie',
      'gears': 'ingranaggi',
      'rods': 'aste',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'niente',
      'cheeks': 'guance',
      'bowTie': 'papillon',
      'tie': 'cravatta',
      'medal': 'medaglia',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Come si gioca';

  @override
  String get helpTabPlay => 'GIOCARE';

  @override
  String get helpTabOperators => 'OPERATORI';

  @override
  String get helpTabScoring => 'PUNTI';

  @override
  String get helpExample => 'ESEMPIO';

  @override
  String get helpExampleCaption =>
      'Con la targa 1236 si può fare 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'TASTIERA';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Invio verifica · Esc salta · ← → sposta il cursore · Ctrl+Z annulla · ⌫ cancella · H aiuto\n+ − * / ^ = segni · ( ) parentesi · | valore assoluto · [ ] arrotonda per difetto · $lb $rb arrotonda per eccesso · ! fattoriale · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ vanno tra due numeri. √, ∛ e −x vanno prima di un numero o di una parentesi aperta, e il ! va dopo.';

  @override
  String get opAdd => 'Addizione';

  @override
  String get opSub => 'Sottrazione';

  @override
  String get opMul => 'Moltiplicazione';

  @override
  String get opDiv => 'Divisione';

  @override
  String get opPow => 'Potenza';

  @override
  String get opNeg => 'Opposto (cambia il segno)';

  @override
  String get opSqrt => 'Radice quadrata';

  @override
  String get opCbrt => 'Radice cubica';

  @override
  String get opFact => 'Fattoriale';

  @override
  String get opAbs => 'Valore assoluto';

  @override
  String get opFloor => 'Parte intera (arrotonda per difetto)';

  @override
  String get opCeil => 'Arrotonda per eccesso';

  @override
  String get lessonsTitle => 'Impara gli operatori';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done DI $total LEZIONI';
  }

  @override
  String get lessonsIntro =>
      'Ogni lezione mostra una targa risolta passo per passo con un operatore. Poi tocca a te, senza tempo.';

  @override
  String get lessonDone => 'lezione completata';

  @override
  String get lessonPrev => 'Passo precedente';

  @override
  String get lessonNext => 'Passo successivo';

  @override
  String get lessonPlay => 'Riproduci';

  @override
  String get lessonNowYou => 'ORA TU';

  @override
  String lessonStepStart(String number) {
    return 'La targa $number: quattro cifre, in ordine.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'Mettiamo $op ($name) tra il $a e il $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'Aggiungiamo $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Infine, l’= tra il $a e il $b: i due lati valgono lo stesso.';
  }

  @override
  String get help1 =>
      'Usa le quattro cifre della targa nell’ordine in cui compaiono.';

  @override
  String get help2 =>
      'L’= va tra due numeri, una sola volta, e separa i due lati.';

  @override
  String get help3 =>
      'Trascina un segno nello spazio tra due numeri, oppure tocca lo spazio e poi il segno. Le parentesi e le altre coppie arrivano in due pezzi, uno per aprire e uno per chiudere. Trascina un segno per spostarlo; per toglierlo, portalo fuori dal conto oppure toccalo e poi tocca ✕.';

  @override
  String get help4 =>
      'Il conto appare in LaTeX subito sotto, e Copia prende il codice. Verifica controlla se i due lati sono uguali. Salta ti chiede se vuoi vedere una soluzione; se no, il numero torna un altro giorno.';

  @override
  String get helpFraction =>
      'La divisione con risultato non intero (come 5 ÷ 2) è ammessa solo in Facile.';

  @override
  String get helpScoringTitle => 'PUNTEGGIO';

  @override
  String get helpScoringTime => 'TEMPO';

  @override
  String get helpScoringBaseCol => 'BASE';

  @override
  String get helpScoringBase =>
      'Ogni numero risolto vale i punti base del livello.';

  @override
  String get helpScoringBonus =>
      'Bonus tempo: +1 punto ogni 5 secondi rimasti quando verifichi.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Esempio: in Intermedio ($base di base), verificare con $seconds s rimasti dà $total punti.';
  }

  @override
  String get helpScoringLate =>
      'Se il tempo finisce puoi comunque completare e il numero conta come risolto, ma vale 0 punti.';

  @override
  String get helpScoringReplay =>
      'Rigiocare un numero già risolto allo stesso livello non dà altri punti.';

  @override
  String get helpScoringHints =>
      'Aiuti: il 1° mostra dove va l’= (tieni 2/3 dei punti), il 2° mostra un segno e dove va (1/3), il 3° svela la soluzione (0 punti; il numero torna nell’estrazione).';

  @override
  String get helpScoringBlind =>
      'Alla cieca: giocare tutto il numero senza i valori in tempo reale moltiplica i punti per 1,25.';

  @override
  String get helpScoringCombo =>
      'Combo: ogni risposta giusta di fila, entro il tempo e senza aiuti, aggiunge +10% (fino a +50%). Saltare azzera la combo.';

  @override
  String get helpDayStreak =>
      'Giorni di fila: risolvi almeno una targa al giorno, in qualsiasi modalità, per far crescere la serie. Vedere la soluzione non conta.';

  @override
  String get helpScoringPractice => 'Allenamento e lezioni non danno punti.';

  @override
  String helpScoringPause(int seconds) {
    return 'Hai una pausa di $seconds s per numero; durante la pausa il tempo si ferma e il conto resta nascosto.';
  }

  @override
  String get helpGotIt => 'HO CAPITO';

  @override
  String get homePage => 'Pagina iniziale';

  @override
  String get adventureCurrent => 'attuale';

  @override
  String adventureCollapse(String level) {
    return 'Comprimi $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Mostra $level';
  }

  @override
  String adventureStage(int number) {
    return 'Tappa $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'Si apre dopo $count tappe completate nel livello precedente.';
  }

  @override
  String get adventureLockedStage =>
      'Questa tappa si apre quando finisci quelle prima.';

  @override
  String get adventureStarsRule =>
      '★ se la risolvi, ★★ entro il tempo e senza aiuti, ★★★ con almeno metà del tempo ancora disponibile';

  @override
  String helpAdventureUntimed(int count) {
    return 'Le prime $count tappe dell’Avventura non hanno tempo limite: il tempo viene misurato, ma non scade mai.';
  }

  @override
  String adventureContinue(int number) {
    return 'CONTINUA LA TAPPA $number';
  }

  @override
  String get adventureAllDone => 'Hai finito tutto il percorso!';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stelle',
      one: '1 stella',
      zero: 'Nessuna stella',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'PROSSIMA TAPPA';

  @override
  String get adventureTrail => 'PERCORSO';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Tappa $number, targa $plate, $state';
  }

  @override
  String get adventureStateDone => 'completata';

  @override
  String get adventureStateOpen => 'aperta';

  @override
  String get adventureStateLocked => 'bloccata';

  @override
  String get adventureOps => 'operatori';

  @override
  String get challengeClockTitle => 'Contro il tempo';

  @override
  String get challengeClockTag => '3 MIN';

  @override
  String get challengeClockDesc =>
      'Risolvi più targhe che puoi in 3 minuti. Saltare costa 10 secondi. Salire di un gradino dà +10 s.';

  @override
  String get challengeRestrictedTitle => 'Con vincolo';

  @override
  String get challengeRestrictedTag => 'REGOLA IN PIÙ';

  @override
  String get challengeRestrictedDesc =>
      'Ogni targa arriva con una regola: niente +, = fisso, un operatore obbligatorio… Hai 3 vite.';

  @override
  String get challengeLadder =>
      'Entrambe le sfide partono da Facile e salgono di un gradino ogni 3 risposte giuste, fino a Difficile. Niente aiuti e niente pausa.';

  @override
  String get challengeRecord => 'RECORD';

  @override
  String get challengePlays => 'PARTITE';

  @override
  String get challengePlay => 'GIOCA';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count targhe',
      one: '1 targa',
      zero: '0 targhe',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'gradino $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vite',
      one: '1 vita',
      zero: 'nessuna vita',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'SALTA −$seconds s';
  }

  @override
  String get runSkipLife => 'SALTA −♥';

  @override
  String get ruleTitle => 'REGOLA DELLA TARGA';

  @override
  String ruleForbid(String op) {
    return 'In questa targa non puoi usare $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'In questa targa il conto deve usare $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'In questa targa l’= deve stare tra il $a e il $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'senza $op';
  }

  @override
  String get ruleBroken => 'Vero, ma non rispetta la regola';

  @override
  String get runRight => 'GIUSTO!';

  @override
  String get runRightDetail => 'La prossima targa arriva tra un attimo.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Sei salito al gradino $step e hai guadagnato $seconds s.';
  }

  @override
  String get runPlateLost => 'TARGA PERSA';

  @override
  String get runPlateLostDetail =>
      'Hai perso una vita. Ecco una soluzione che rispetta la regola.';

  @override
  String get runOverClock => 'TEMPO SCADUTO';

  @override
  String get runOverLives => 'VITE FINITE';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count targhe risolte',
      one: '1 targa risolta',
      zero: 'Nessuna targa risolta',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'NUOVO RECORD!';

  @override
  String runBest(int count) {
    return 'Record: $count';
  }

  @override
  String get runPlayAgain => 'GIOCA ANCORA';

  @override
  String get runNextPlate => 'PROSSIMA TARGA';

  @override
  String get runLastSolution => 'Una soluzione dell’ultima targa:';

  @override
  String get coverHaveAccount => 'Hai già un account?';

  @override
  String get coverSignIn => 'Accedi';

  @override
  String get loginGuest => 'Continua come ospite';

  @override
  String get guestError =>
      'Non è stato possibile iniziare come ospite. Riprova.';

  @override
  String get guest => 'Ospite';

  @override
  String get guestSubtitle => 'Progressi salvati solo su questo dispositivo';

  @override
  String get guestCreateAccount => 'Crea un account';

  @override
  String get guestSignOutTitle => 'Uscire dalla modalità ospite?';

  @override
  String get guestSignOutBody =>
      'I tuoi progressi da ospite andranno persi. Crea prima un account per tenerli.';

  @override
  String get guestSignOutConfirm => 'Esci e perdi i progressi';

  @override
  String get remindTitle => 'Salva i tuoi progressi';

  @override
  String get remindFirstGame =>
      'Ti piace? Crea un account per tenere i numeri che risolvi e giocare da qualsiasi dispositivo.';

  @override
  String get remindFirstAchievement =>
      'Primo traguardo! Da ospite esiste solo su questo dispositivo. Crea un account per non perderlo.';

  @override
  String remindSolved(int n) {
    return 'Hai già risolto $n targhe! Crea un account per non perdere questi progressi.';
  }

  @override
  String get remindLater => 'Non ora';

  @override
  String get linkTitle => 'Crea un account';

  @override
  String get linkBody =>
      'Tutto quello che hai fatto da ospite passa al nuovo account.';

  @override
  String get linkGoogle => 'Continua con Google';

  @override
  String get linkEmail => 'Email';

  @override
  String get linkPassword => 'Password';

  @override
  String get linkSubmit => 'Crea un account con l’email';

  @override
  String get linkDone => 'Account creato! I tuoi progressi sono salvi.';

  @override
  String get linkExistsTitle => 'Questo account esiste già';

  @override
  String get linkExistsBody =>
      'Accedendo a questo account si perdono i progressi da ospite su questo dispositivo.';

  @override
  String get linkExistsConfirm => 'Accedi comunque';

  @override
  String get linkWeakPassword => 'La password deve avere almeno 6 caratteri.';

  @override
  String get linkInvalidEmail => 'Email non valida.';

  @override
  String get linkWrongPassword => 'Password errata per questo account.';

  @override
  String get linkError => 'Non è stato possibile creare l’account. Riprova.';

  @override
  String get save => 'Salva';

  @override
  String get accountEditName => 'Cambia nome';

  @override
  String get accountNameLabel => 'Nome';

  @override
  String get accountNameEmpty => 'Scrivi un nome.';

  @override
  String get accountNameSaved => 'Nome aggiornato.';

  @override
  String get accountChangePassword => 'Cambia password';

  @override
  String get accountCurrentPassword => 'Password attuale';

  @override
  String get accountNewPassword => 'Nuova password';

  @override
  String get accountPasswordSaved => 'Password cambiata.';

  @override
  String get accountWrongPassword => 'La password attuale non è corretta.';

  @override
  String get accountTooManyAttempts =>
      'Troppi tentativi di fila. Aspetta un po’ e riprova.';

  @override
  String get accountPasswordError =>
      'Non è stato possibile cambiare la password. Riprova.';

  @override
  String get accountForgotPassword => 'Ho dimenticato la password';

  @override
  String accountResetSent(String email) {
    return 'Abbiamo inviato a $email un link per creare una nuova password.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'spazio tra $a e $b';
  }

  @override
  String slotStart(int a) {
    return 'spazio prima del $a';
  }

  @override
  String slotEnd(int a) {
    return 'spazio dopo il $a';
  }

  @override
  String get verifyMissingSign => 'MANCA UN SEGNO';

  @override
  String verifyUnclosed(String sign) {
    return 'CHIUDI LA $sign';
  }

  @override
  String verifyStray(String sign) {
    return 'UN $sign DI TROPPO';
  }

  @override
  String get verifyMissingEquals => 'MANCA L’=';

  @override
  String get paletteOps => 'OPERAZIONI';

  @override
  String get paletteFunctions => 'FUNZIONI';

  @override
  String get paletteBrackets => 'APRI E CHIUDI';

  @override
  String get tipOpenParen => 'Parentesi aperta';

  @override
  String get tipCloseParen => 'Parentesi chiusa';

  @override
  String tipOpen(String name) {
    return 'Apre · $name';
  }

  @override
  String tipClose(String name) {
    return 'Chiude · $name';
  }

  @override
  String get paletteCarryHint => 'tocca uno spazio del conto';

  @override
  String get paletteSlotHint => 'scegli un segno';

  @override
  String get paletteSignHint => 'scegli un altro segno per scambiarlo';

  @override
  String get treeTitle => 'ALBERO';

  @override
  String get showTree => 'Vedi l’albero';

  @override
  String get dropNowhere => 'Questo segno lì non ci sta.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Ora tocca lo spazio tra il $a e il $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first e $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Tra il $a e il $b va $op, con quella parte tra parentesi.';
  }

  @override
  String get settingsAbout => 'INFORMAZIONI';

  @override
  String get helpPrecedence =>
      'Il conto segue l’ordine solito: prima xʸ, poi × e ÷, e per ultimi + e −. Per fare prima una parte, mettila tra parentesi.';
}
