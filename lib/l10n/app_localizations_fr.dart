// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get soundOn => 'Son activé';

  @override
  String get soundOff => 'Son coupé';

  @override
  String get navHome => 'Accueil';

  @override
  String get navHistory => 'Résolus';

  @override
  String get navGame => 'Jeu';

  @override
  String get navHelp => 'Aide';

  @override
  String get navSettings => 'Réglages';

  @override
  String get notFound => 'Page introuvable.';

  @override
  String get back => 'Retour';

  @override
  String get cancel => 'Annuler';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Réessayer';

  @override
  String get coverTagline =>
      'Utilise les quatre chiffres de la plaque, dans l’ordre, pour former une égalité vraie.';

  @override
  String get coverTap => 'TOUCHE POUR COMMENCER';

  @override
  String get loginSubtitle =>
      'Connecte-toi pour garder les nombres que tu résous.';

  @override
  String get loginTeam => 'ÉQUIPE';

  @override
  String loginMember(int n) {
    return 'MEMBRE $n';
  }

  @override
  String get loginCredit => 'Jeu imaginé par le Prof. Walter A. Carnielli';

  @override
  String get loginOr => 'OU';

  @override
  String get loginGoogle => 'Se connecter avec Google';

  @override
  String get loginGoogleError =>
      'Impossible de se connecter avec Google. Réessaie.';

  @override
  String greeting(String name, int points) {
    return 'SALUT, $name · $points PTS';
  }

  @override
  String stepOf(int step, int total) {
    return 'ÉTAPE $step SUR $total';
  }

  @override
  String get modeQuestion => 'Comment veux-tu jouer ?';

  @override
  String get modeEducational => 'Apprendre';

  @override
  String get modeEducationalDesc =>
      'Des exemples résolus pas à pas pour découvrir les opérateurs.';

  @override
  String get modeRandom => 'Aléatoire';

  @override
  String get modeRandomDesc =>
      'Les nombres sont tirés parmi ceux que tu n’as pas encore résolus.';

  @override
  String get modeSpecific => 'Au choix';

  @override
  String get modeSpecificDesc =>
      'Tu tapes le nombre à 4 chiffres que tu veux résoudre.';

  @override
  String get modeChallenges => 'Défis';

  @override
  String get modeChallengesDesc =>
      'Joue contre la montre ou avec une règle en plus sur chaque plaque, et essaie de battre tes records.';

  @override
  String get modeAdventure => 'Aventure';

  @override
  String get modeAdventureDesc =>
      'Toutes les plaques du jeu sur un même parcours, de Facile à Difficile. Chaque étape vaut jusqu’à 3 étoiles.';

  @override
  String get modeDaily => 'Plaque du jour';

  @override
  String get modeDailyDesc =>
      'Chaque jour un nouveau nombre, le même pour tout le monde, et tu prends tout ton temps.';

  @override
  String get dailyAlreadyPlayed =>
      'Tu as déjà joué la plaque du jour. Reviens demain pour la suivante !';

  @override
  String get dailyCopy => 'COPIER LE RÉSULTAT';

  @override
  String dailyPlayedToday(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personnes ont joué aujourd’hui',
      one: '1 personne a joué aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get dailyBeFirst => 'Personne n’a encore joué aujourd’hui';

  @override
  String dailyDoneIn(String time) {
    return 'Fait en $time';
  }

  @override
  String dailyBetterThan(int percent) {
    return 'Mieux que $percent % des joueurs';
  }

  @override
  String get dailyFirstToday =>
      'Tu as été la première personne à jouer aujourd’hui';

  @override
  String get dailyMissedTitle => 'Pas cette fois';

  @override
  String get dailyComeBack => 'Une nouvelle plaque t’attend demain';

  @override
  String get dailyShare => 'PARTAGER';

  @override
  String get dailyTimer => 'pas de limite de temps sur cette plaque';

  @override
  String get dailyShareMissed => 'non résolue';

  @override
  String get dailyYourSolution => 'TA SOLUTION';

  @override
  String dailyStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours d’affilée',
      one: '1 jour d’affilée',
    );
    return '$_temp0';
  }

  @override
  String get blindShort => 'à l’aveugle';

  @override
  String hintsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indices',
      one: '1 indice',
      zero: 'aucun indice',
    );
    return '$_temp0';
  }

  @override
  String get comingSoon => 'BIENTÔT';

  @override
  String get continueLabel => 'CONTINUER';

  @override
  String modeLabel(String mode) {
    return 'MODE : $mode';
  }

  @override
  String get chooseLevel => 'Choisis le niveau';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermédiaire';

  @override
  String get levelAdvanced => 'Avancé';

  @override
  String get levelHard => 'Difficile';

  @override
  String get levelEasyShort => 'Facile';

  @override
  String get levelIntermediateShort => 'Interm.';

  @override
  String get levelAdvancedShort => 'Avancé';

  @override
  String get levelHardShort => 'Diff.';

  @override
  String get levelEasyNote =>
      'Le seul niveau qui accepte une division non entière (5 ÷ 2).';

  @override
  String get levelIntermediateNote => 'Les divisions doivent tomber juste.';

  @override
  String get levelAdvancedNote => 'Sans racine cubique ni puissance.';

  @override
  String get levelHardNote =>
      'Seulement les quatre opérations et la valeur absolue.';

  @override
  String operatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opérateurs',
      one: '1 opérateur',
    );
    return '$_temp0';
  }

  @override
  String secondsPerNumber(int seconds) {
    return '$seconds s par nombre';
  }

  @override
  String levelBasePoints(int points) {
    return '$points pts de base';
  }

  @override
  String get fourDigitNumber => 'NOMBRE À 4 CHIFFRES';

  @override
  String get typeFourDigits => 'Tape les 4 chiffres.';

  @override
  String noSolutionOnLevel(String number, String level, String others) {
    return '$number n’a pas de solution en $level. Essaie : $others.';
  }

  @override
  String noSolutionAnyLevel(String number) {
    return '$number n’a de solution à aucun niveau. Choisis un autre nombre.';
  }

  @override
  String get start => 'C’EST PARTI';

  @override
  String levelProgress(int done, int total) {
    return '$done / $total résolus';
  }

  @override
  String get practiceMode => 'Entraînement (sans chrono)';

  @override
  String get practiceModeHint =>
      'Joue à ton rythme. Pas de points, et rien n’est ajouté à ton historique.';

  @override
  String get practiceShort => 'entraînement';

  @override
  String get practiceTimer => 'sans chrono';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String get hintStart =>
      'Fais glisser un signe dans l’espace entre deux nombres, ou touche l’espace puis choisis le signe. Pour retirer un signe, fais-le glisser hors du calcul.';

  @override
  String gapLabel(int n) {
    return 'espace $n';
  }

  @override
  String get removeOperator => 'Retirer le signe';

  @override
  String hintTitle(int n) {
    return 'INDICE $n SUR 3';
  }

  @override
  String hintEquals(int a, int b) {
    return 'Le = va entre le $a et le $b.';
  }

  @override
  String hintLink(int a, int b, String op) {
    return 'Entre le $a et le $b, il faut $op.';
  }

  @override
  String hintTooltip(int n) {
    return 'Indice $n (coûte 1/3 des points)';
  }

  @override
  String get hintTooltipReveal => 'Voir la solution (sans points)';

  @override
  String get hintRevealTitle => 'VOIR LA SOLUTION ?';

  @override
  String get hintRevealBody =>
      'Ce nombre se termine sans points et revient dans le tirage pour que tu le retentes un autre jour.';

  @override
  String secondsLeftA11y(int seconds) {
    return 'il reste $seconds secondes';
  }

  @override
  String tutorialTapGap(int a, int b) {
    return 'Fais glisser le × dans l’espace entre le $a et le $b.';
  }

  @override
  String get tutorialLinkThree => 'Encore un × entre le 2 et le 3.';

  @override
  String get tutorialEqualsGap =>
      '1 × 2 × 3 fait 6. Place le = dans l’espace entre le 3 et le 6.';

  @override
  String get tutorialVerify => '6 = 6 ! Touche Vérifier pour confirmer.';

  @override
  String get tutorialOffScript =>
      'Tu peux expérimenter ! Pour suivre le tutoriel, utilise ↶ annuler pour revenir d’un pas.';

  @override
  String get tutorialSkip => 'PASSER LE TUTORIEL';

  @override
  String get liveValuesShow => 'Afficher les valeurs en direct';

  @override
  String get liveValuesHide => 'Masquer les valeurs en direct';

  @override
  String get toggleParens => 'Parenthèses';

  @override
  String get undo => 'Annuler';

  @override
  String get skip => 'PASSER';

  @override
  String get skipTitle => 'PASSER CE NOMBRE ?';

  @override
  String get skipBody =>
      'Tu veux voir une solution ? Sinon, on ne dévoile rien : le nombre revient dans le tirage et tu pourras réessayer un autre jour.';

  @override
  String get skipBodyAdventure =>
      'Tu veux voir une solution ? Sinon, on ne dévoile rien : l’étape reste ouverte sur le parcours et tu pourras réessayer plus tard.';

  @override
  String get skipBodyDaily =>
      'Tu veux voir une solution ? Passer met fin à l’essai du jour ; une nouvelle plaque arrive demain.';

  @override
  String get skipBodyRetry =>
      'Tu veux voir une solution ? Sinon, on ne dévoile rien et tu peux réessayer quand tu veux.';

  @override
  String get close => 'Fermer';

  @override
  String get skipYes => 'OUI, MONTRE-LA';

  @override
  String get skipNo => 'NON, JUSTE PASSER';

  @override
  String get seeSolutionShort => 'SOLUTION';

  @override
  String get verify => 'VÉRIFIER';

  @override
  String get fixError => 'CORRIGE L’ERREUR';

  @override
  String get latex => 'LATEX';

  @override
  String get copy => 'Copier';

  @override
  String get copied => 'Copié !';

  @override
  String get pause => 'Pause';

  @override
  String get pausedTitle => 'EN PAUSE';

  @override
  String get pausedBody => 'Le calcul est caché pendant la pause.';

  @override
  String get resume => 'Reprendre';

  @override
  String get timeUp => 'temps écoulé';

  @override
  String get loadingNumber => 'TIRAGE DU NOMBRE…';

  @override
  String get allSolvedCatalog =>
      'Tu as résolu tous les nombres de ce niveau pour l’instant ! Essaie un autre niveau ou tape un nombre en mode Au choix.';

  @override
  String get alreadySolved =>
      'Tu as déjà résolu ce nombre à ce niveau. Tu peux le rejouer, mais sans points.';

  @override
  String get noGame => 'Aucune partie en cours.';

  @override
  String get newGame => 'NOUVELLE PARTIE';

  @override
  String get infoNumber => 'NOMBRE';

  @override
  String get infoDigits => 'CHIFFRES';

  @override
  String get infoMode => 'MODE';

  @override
  String get infoLevel => 'NIVEAU';

  @override
  String get wrongTitle => 'ÉGALITÉ FAUSSE';

  @override
  String wrongBody(String left, String right) {
    return 'Le côté gauche vaut $left et le côté droit $right. Ajuste et réessaie.';
  }

  @override
  String get errDivisionByZero => 'DIVISION PAR ZÉRO';

  @override
  String get errDivisionByZeroBody =>
      'On ne peut pas diviser par zéro. Change le signe en surbrillance.';

  @override
  String errNonIntegerDivision(String a, String b, String result) {
    return 'DIVISION NON ENTIÈRE : $a ÷ $b = $result';
  }

  @override
  String errNonIntegerDivisionBody(String level) {
    return 'Au niveau $level, chaque division doit donner un nombre entier. Change le signe en surbrillance ou les parenthèses.';
  }

  @override
  String get errFactorialDomain => 'FACTORIELLE INVALIDE';

  @override
  String get errFactorialDomainBody =>
      'La factorielle ne marche qu’avec les entiers à partir de 0.';

  @override
  String get errFactorialTooLarge => 'FACTORIELLE TROP GRANDE';

  @override
  String get errFactorialTooLargeBody =>
      'Utilise la factorielle seulement jusqu’à 20!.';

  @override
  String get errEvenRoot => 'RACINE D’UN NOMBRE NÉGATIF';

  @override
  String get errEvenRootBody =>
      'La racine carrée d’un nombre négatif n’est pas un nombre réel.';

  @override
  String get errZeroNegPower => 'ZÉRO À UNE PUISSANCE NÉGATIVE';

  @override
  String get errZeroNegPowerBody =>
      '0 élevé à un exposant négatif n’est pas défini.';

  @override
  String get errComplexPower => 'PUISSANCE NON RÉELLE';

  @override
  String get errComplexPowerBody =>
      'Une base négative avec un exposant non entier ne donne pas un nombre réel.';

  @override
  String get errTooLarge => 'NOMBRE TROP GRAND';

  @override
  String get errTooLargeBody =>
      'Le résultat a dépassé la limite. Essaie un autre calcul.';

  @override
  String get errNotAllowed => 'OPÉRATEUR ABSENT DE CE NIVEAU';

  @override
  String get errNotAllowedBody =>
      'Cet opérateur n’est pas disponible à ce niveau.';

  @override
  String get resultTrue => 'ÉGALITÉ VRAIE';

  @override
  String resultTrueDetail(String value, int seconds) {
    return '$value = $value · résolu en $seconds s';
  }

  @override
  String get resultLate => 'JUSTE, MAIS HORS DÉLAI';

  @override
  String resultLateDetail(String value) {
    return '$value = $value · le temps s’est écoulé avant la vérification';
  }

  @override
  String get revealedTitle => 'UNE SOLUTION POSSIBLE';

  @override
  String revealedDetail(String number) {
    return 'Pas de points cette fois. $number reste dans le tirage pour que tu réessaies.';
  }

  @override
  String get revealedDetailAdventure =>
      'Pas d’étoiles cette fois. L’étape reste ouverte sur le parcours pour que tu réessaies.';

  @override
  String get revealedDetailDaily =>
      'Pas de points cette fois. Une nouvelle plaque arrive demain.';

  @override
  String get revealedDetailRetry =>
      'Pas de points cette fois. Tu peux réessayer quand tu veux.';

  @override
  String get points => 'POINTS';

  @override
  String get total => 'TOTAL';

  @override
  String achievementUnlocked(String title) {
    return 'Succès : $title';
  }

  @override
  String get achievementBanner => 'SUCCÈS DÉBLOQUÉ';

  @override
  String savedReplay(String number) {
    return '$number était déjà dans tes nombres résolus';
  }

  @override
  String get saving => 'Enregistrement…';

  @override
  String get saveError => 'Impossible d’enregistrer. Vérifie ta connexion.';

  @override
  String get menu => 'MENU';

  @override
  String get nextNumber => 'NOMBRE SUIVANT';

  @override
  String get historyEyebrow => 'TON HISTORIQUE';

  @override
  String get historyTitle => 'Résolus';

  @override
  String get historyLoading => 'CHARGEMENT DE TON HISTORIQUE…';

  @override
  String get solvedCount => 'RÉSOLUS';

  @override
  String get skippedCount => 'PASSÉS';

  @override
  String get filterAll => 'Tous';

  @override
  String get historyEmpty =>
      'Aucun nombre résolu ici pour l’instant. On commence ?';

  @override
  String get historyError => 'Impossible de charger ton historique.';

  @override
  String get today => 'AUJOURD’HUI';

  @override
  String get yesterday => 'HIER';

  @override
  String get latexCopied => 'LaTeX copié';

  @override
  String get lateTag => 'HORS DÉLAI';

  @override
  String get skippedEmpty =>
      'Aucun nombre passé. Quand tu en passes un, il apparaît ici pour que tu le retentes.';

  @override
  String skippedTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passé $count fois',
      one: 'passé une fois',
    );
    return '$_temp0';
  }

  @override
  String get skippedRevealed => 'solution vue';

  @override
  String get tryAgain => 'ESSAYER';

  @override
  String achievementsTitle(int count, int total) {
    return 'SUCCÈS · $count/$total';
  }

  @override
  String get achievementUnlockedShort => 'débloqué';

  @override
  String get achievementLocked => 'verrouillé';

  @override
  String get achFirstSolve => 'Première plaque';

  @override
  String get achFirstSolveDesc => 'Résous ton premier nombre.';

  @override
  String get achTenInTime => 'Plus vite que la montre';

  @override
  String get achTenInTimeDesc => 'Résous 10 nombres dans le temps.';

  @override
  String get achBlind => 'Les yeux bandés';

  @override
  String get achBlindDesc => 'Résous un nombre sans les valeurs en direct.';

  @override
  String get achThreeStars => 'Dur à cuire';

  @override
  String get achThreeStarsDesc => 'Résous un nombre ★3.';

  @override
  String get achAllLevels => 'Toute l’échelle';

  @override
  String get achAllLevelsDesc => 'Résous un nombre à chaque niveau.';

  @override
  String get achStreak5 => 'Sur ta lancée';

  @override
  String get achStreak5Desc =>
      'Enchaîne 5 réussites, dans le temps et sans indice.';

  @override
  String get achDaily7 => 'Semaine complète';

  @override
  String get achDaily7Desc => 'Résous une plaque par jour, 7 jours d’affilée.';

  @override
  String get achHundred => 'Centenaire';

  @override
  String get achHundredDesc => 'Résous 100 nombres.';

  @override
  String get settingsEyebrow => 'PRÉFÉRENCES';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get theme => 'THÈME';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeHint =>
      'Suit le thème de ton appareil jusqu’à ce que tu en choisisses un autre.';

  @override
  String get settingsGame => 'JEU';

  @override
  String get settingsLiveValues => 'Valeurs en direct';

  @override
  String get settingsLiveValuesHint =>
      'Montre la valeur de chaque côté du = pendant que tu construis.';

  @override
  String get settingsHaptics => 'Vibration';

  @override
  String get settingsReduceMotion => 'Réduire les animations';

  @override
  String get settingsReduceMotionHint =>
      'Coupe les animations des signes, de la fête et des indices.';

  @override
  String get settingsHints => 'Tutoriel de la première partie';

  @override
  String get settingsHintsHint =>
      'Active-le pour refaire la visite guidée (1 × 2 × 3 = 6) à la prochaine partie.';

  @override
  String get seedColor => 'COULEUR DE BASE';

  @override
  String get pickColor => 'Choisir une couleur';

  @override
  String get fontFamily => 'POLICE';

  @override
  String get fontSize => 'TAILLE DU TEXTE';

  @override
  String get fontSample => 'Utilise les quatre chiffres dans l’ordre.';

  @override
  String get sound => 'SON';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get music => 'Musique';

  @override
  String get languageSection => 'LANGUE';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get accountTooltip => 'Ton compte';

  @override
  String get accountProfile => 'Voir le profil';

  @override
  String get settingsReset => 'RÉTABLIR PAR DÉFAUT';

  @override
  String get settingsResetTitle => 'Rétablir les réglages par défaut ?';

  @override
  String get settingsResetBody =>
      'Thème, couleur, taille du texte, options de jeu, son et langue reviennent par défaut. Ta progression, tes points et tes records restent.';

  @override
  String get providerGoogle => 'Google';

  @override
  String get providerEmail => 'E-mail';

  @override
  String get player => 'Joueur';

  @override
  String get settingsGroupPlayer => 'Joueur';

  @override
  String get settingsGroupAppearance => 'Apparence';

  @override
  String get settingsGroupGame => 'Jeu';

  @override
  String get statDayStreak => 'JOURS D’AFFILÉE';

  @override
  String get avatarCreate => 'Créer mon avatar';

  @override
  String get avatarYours => 'Ton avatar';

  @override
  String get openProfile => 'Ouvrir ton profil';

  @override
  String get avatarTitle => 'Ton robot';

  @override
  String get avatarPreview => 'Aperçu de ton robot';

  @override
  String get avatarShuffle => 'MÉLANGER';

  @override
  String get avatarSave => 'ENREGISTRER L’AVATAR';

  @override
  String get avatarSaved => 'ENREGISTRÉ';

  @override
  String get avatarSaveError =>
      'Impossible d’enregistrer ton avatar pour le moment. Réessaie dans un instant.';

  @override
  String get avatarGroupHead => 'TÊTE';

  @override
  String get avatarGroupTop => 'DESSUS';

  @override
  String get avatarGroupEyes => 'YEUX';

  @override
  String get avatarGroupMouth => 'BOUCHE';

  @override
  String get avatarGroupSide => 'CÔTÉS';

  @override
  String get avatarGroupAcc => 'ACCESSOIRES';

  @override
  String avatarHead(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'rounded': 'arrondie',
      'square': 'carrée',
      'capsule': 'capsule',
      'round': 'ronde',
      'octagon': 'octogone',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarTop(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'rien',
      'antenna': 'antenne',
      'twoAntennas': 'deux antennes',
      'spring': 'ressort',
      'heart': 'cœur',
      'propeller': 'hélice',
      'dome': 'dôme',
      'crown': 'couronne',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarEyes(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'round': 'ronds',
      'lashes': 'cils',
      'hearts': 'cœurs',
      'wink': 'clin d’œil',
      'sleepy': 'endormis',
      'glasses': 'lunettes',
      'visor': 'visière',
      'cyclops': 'cyclope',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarMouth(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'smile': 'sourire',
      'teeth': 'petites dents',
      'open': 'ouverte',
      'wave': 'ondulée',
      'grille': 'grille',
      'line': 'droite',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarSide(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'rien',
      'bolts': 'boulons',
      'headphones': 'casque',
      'gears': 'engrenages',
      'rods': 'tiges',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String avatarAcc(String v) {
    String _temp0 = intl.Intl.selectLogic(v, {
      'none': 'rien',
      'cheeks': 'joues',
      'bowTie': 'nœud papillon',
      'tie': 'cravate',
      'medal': 'médaille',
      'other': '–',
    });
    return '$_temp0';
  }

  @override
  String get helpPageTitle => 'Comment jouer';

  @override
  String get helpTabPlay => 'JOUER';

  @override
  String get helpTabOperators => 'OPÉRATEURS';

  @override
  String get helpTabScoring => 'POINTS';

  @override
  String get helpExample => 'EXEMPLE';

  @override
  String get helpExampleCaption =>
      'Avec la plaque 1236, on peut faire 1 × 2 × 3 = 6.';

  @override
  String get helpKeys => 'CLAVIER';

  @override
  String helpKeysList(String lb, String rb) {
    return 'Entrée vérifier · Échap passer · ← → déplacer le curseur · Ctrl+Z annuler · ⌫ effacer · H indice\n+ − * / ^ = signes · ( ) parenthèses · | valeur absolue · [ ] partie entière · $lb $rb arrondi supérieur · ! factorielle · r √ · c ∛ · n −x';
  }

  @override
  String get helpOperatorsIntro =>
      '+ − × ÷ xʸ se placent entre deux nombres. √, ∛ et −x se placent avant un nombre ou une parenthèse ouvrante, et le ! après.';

  @override
  String get opAdd => 'Addition';

  @override
  String get opSub => 'Soustraction';

  @override
  String get opMul => 'Multiplication';

  @override
  String get opDiv => 'Division';

  @override
  String get opPow => 'Puissance';

  @override
  String get opNeg => 'Opposé (change le signe)';

  @override
  String get opSqrt => 'Racine carrée';

  @override
  String get opCbrt => 'Racine cubique';

  @override
  String get opFact => 'Factorielle';

  @override
  String get opAbs => 'Valeur absolue';

  @override
  String get opFloor => 'Partie entière (arrondi inférieur)';

  @override
  String get opCeil => 'Arrondi supérieur';

  @override
  String get lessonsTitle => 'Apprendre les opérateurs';

  @override
  String lessonsEyebrow(int done, int total) {
    return '$done LEÇONS SUR $total';
  }

  @override
  String get lessonsIntro =>
      'Chaque leçon montre une plaque résolue pas à pas avec un opérateur. Ensuite, c’est ton tour, sans chrono.';

  @override
  String get lessonDone => 'leçon terminée';

  @override
  String get lessonPrev => 'Étape précédente';

  @override
  String get lessonNext => 'Étape suivante';

  @override
  String get lessonPlay => 'Lire';

  @override
  String get lessonNowYou => 'À TOI';

  @override
  String lessonStepStart(String number) {
    return 'La plaque $number : quatre chiffres, dans l’ordre.';
  }

  @override
  String lessonStepLink(int a, int b, String op, String name) {
    return 'On place $op ($name) entre le $a et le $b.';
  }

  @override
  String lessonStepUnary(String op, String name) {
    return 'On ajoute $op ($name).';
  }

  @override
  String lessonStepEquals(int a, int b) {
    return 'Pour finir, le = entre le $a et le $b : les deux côtés valent la même chose.';
  }

  @override
  String get help1 =>
      'Utilise les quatre chiffres de la plaque dans l’ordre où ils apparaissent.';

  @override
  String get help2 =>
      'Le = se place entre deux nombres, une seule fois, et sépare les deux côtés.';

  @override
  String get help3 =>
      'Fais glisser un signe dans l’espace entre deux nombres, ou touche l’espace puis le signe. Les parenthèses et les autres paires viennent en deux morceaux, un pour ouvrir et un pour fermer. Fais glisser un signe pour le déplacer ; pour le retirer, sors-le du calcul ou touche-le puis ✕.';

  @override
  String get help4 =>
      'Le calcul s’affiche en LaTeX juste en dessous, et Copier prend le code. Vérifier regarde si les deux côtés sont égaux. Passer te demande si tu veux voir une solution ; sinon, le nombre revient un autre jour.';

  @override
  String get helpFraction =>
      'Une division au résultat non entier (comme 5 ÷ 2) n’est permise qu’en Facile.';

  @override
  String get helpScoringTitle => 'SCORE';

  @override
  String get helpScoringTime => 'TEMPS';

  @override
  String get helpScoringBaseCol => 'BASE';

  @override
  String get helpScoringBase =>
      'Chaque nombre résolu rapporte les points de base du niveau.';

  @override
  String get helpScoringBonus =>
      'Bonus de temps : +1 point pour chaque tranche de 5 secondes restantes au moment de vérifier.';

  @override
  String helpScoringExample(int base, int seconds, int total) {
    return 'Exemple : en Intermédiaire ($base de base), vérifier avec $seconds s restantes rapporte $total points.';
  }

  @override
  String get helpScoringLate =>
      'Si le temps s’écoule, tu peux quand même finir et le nombre compte comme résolu, mais il vaut 0 point.';

  @override
  String get helpScoringReplay =>
      'Rejouer un nombre déjà résolu au même niveau ne rapporte plus de points.';

  @override
  String get helpScoringHints =>
      'Indices : le 1er montre où va le = (tu gardes 2/3 des points), le 2e montre un signe et sa place (1/3), le 3e dévoile la solution (0 point ; le nombre revient dans le tirage).';

  @override
  String get helpScoringBlind =>
      'À l’aveugle : jouer tout le nombre sans les valeurs en direct multiplie les points par 1,25.';

  @override
  String get helpScoringCombo =>
      'Combo : chaque réussite d’affilée, dans le temps et sans indice, ajoute +10 % (jusqu’à +50 %). Passer remet le combo à zéro.';

  @override
  String get helpDayStreak =>
      'Jours d’affilée : résous au moins une plaque par jour, dans n’importe quel mode, pour faire grandir ta série. Voir la solution ne compte pas.';

  @override
  String get helpScoringPractice =>
      'L’entraînement et les leçons ne rapportent pas de points.';

  @override
  String helpScoringPause(int seconds) {
    return 'Tu as une pause de $seconds s par nombre ; pendant la pause, le chrono s’arrête et le calcul est caché.';
  }

  @override
  String get helpGotIt => 'COMPRIS';

  @override
  String get homePage => 'Page d’accueil';

  @override
  String get adventureCurrent => 'en cours';

  @override
  String adventureCollapse(String level) {
    return 'Replier $level';
  }

  @override
  String adventureExpand(String level) {
    return 'Afficher $level';
  }

  @override
  String adventureStage(int number) {
    return 'Étape $number';
  }

  @override
  String adventureLockedColumn(int count) {
    return 'S’ouvre après $count étapes réussies au niveau précédent.';
  }

  @override
  String get adventureLockedStage =>
      'Cette étape s’ouvre quand tu as fini les précédentes.';

  @override
  String get adventureStarsRule =>
      '★ si tu la résous, ★★ dans le temps et sans indice, ★★★ avec au moins la moitié du temps restant';

  @override
  String helpAdventureUntimed(int count) {
    return 'Les $count premières étapes de l’Aventure n’ont pas de chrono : le temps est mesuré, mais il ne s’écoule jamais.';
  }

  @override
  String adventureContinue(int number) {
    return 'CONTINUER L’ÉTAPE $number';
  }

  @override
  String get adventureAllDone => 'Tu as fini tout le parcours !';

  @override
  String adventureStarsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
      zero: 'Aucune étoile',
    );
    return '$_temp0';
  }

  @override
  String get adventureNext => 'ÉTAPE SUIVANTE';

  @override
  String get adventureTrail => 'PARCOURS';

  @override
  String adventureStageA11y(int number, String plate, String state) {
    return 'Étape $number, plaque $plate, $state';
  }

  @override
  String get adventureStateDone => 'réussie';

  @override
  String get adventureStateOpen => 'ouverte';

  @override
  String get adventureStateLocked => 'verrouillée';

  @override
  String get adventureOps => 'opérateurs';

  @override
  String get challengeClockTitle => 'Contre la montre';

  @override
  String get challengeClockTag => '3 MIN';

  @override
  String get challengeClockDesc =>
      'Résous le plus de plaques possible en 3 minutes. Passer coûte 10 secondes. Monter d’une marche donne +10 s.';

  @override
  String get challengeRestrictedTitle => 'Avec contrainte';

  @override
  String get challengeRestrictedTag => 'RÈGLE EN PLUS';

  @override
  String get challengeRestrictedDesc =>
      'Chaque plaque arrive avec une règle : pas de +, = imposé, un opérateur obligatoire… Tu as 3 vies.';

  @override
  String get challengeLadder =>
      'Les deux défis commencent en Facile et montent d’une marche toutes les 3 bonnes réponses, jusqu’à Difficile. Pas d’indice et pas de pause.';

  @override
  String get challengeRecord => 'RECORD';

  @override
  String get challengePlays => 'PARTIES';

  @override
  String get challengePlay => 'JOUER';

  @override
  String runPlates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaques',
      one: '1 plaque',
      zero: '0 plaque',
    );
    return '$_temp0';
  }

  @override
  String runStep(int step) {
    return 'marche $step';
  }

  @override
  String runLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vies',
      one: '1 vie',
      zero: 'plus de vie',
    );
    return '$_temp0';
  }

  @override
  String runSkip(int seconds) {
    return 'PASSER −$seconds s';
  }

  @override
  String get runSkipLife => 'PASSER −♥';

  @override
  String get ruleTitle => 'RÈGLE DE LA PLAQUE';

  @override
  String ruleForbid(String op) {
    return 'Sur cette plaque, tu ne peux pas utiliser $op.';
  }

  @override
  String ruleRequire(String op) {
    return 'Sur cette plaque, le calcul doit utiliser $op.';
  }

  @override
  String ruleEqualsAt(int a, int b) {
    return 'Sur cette plaque, le = doit se trouver entre le $a et le $b.';
  }

  @override
  String ruleShortForbid(String op) {
    return 'sans $op';
  }

  @override
  String get ruleBroken => 'Vrai, mais ça enfreint la règle';

  @override
  String get runRight => 'BRAVO !';

  @override
  String get runRightDetail => 'La plaque suivante arrive dans un instant.';

  @override
  String runStepUp(int step, int seconds) {
    return 'Tu es monté à la marche $step et tu gagnes $seconds s.';
  }

  @override
  String get runPlateLost => 'PLAQUE PERDUE';

  @override
  String get runPlateLostDetail =>
      'Tu as perdu une vie. Voici une solution qui respecte la règle.';

  @override
  String get runOverClock => 'TEMPS ÉCOULÉ';

  @override
  String get runOverLives => 'PLUS DE VIES';

  @override
  String runScoreSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaques résolues',
      one: '1 plaque résolue',
      zero: 'Aucune plaque résolue',
    );
    return '$_temp0';
  }

  @override
  String get runNewRecord => 'NOUVEAU RECORD !';

  @override
  String runBest(int count) {
    return 'Record : $count';
  }

  @override
  String get runPlayAgain => 'REJOUER';

  @override
  String get runNextPlate => 'PLAQUE SUIVANTE';

  @override
  String get runLastSolution => 'Une solution pour la dernière plaque :';

  @override
  String get coverHaveAccount => 'Déjà un compte ?';

  @override
  String get coverSignIn => 'Se connecter';

  @override
  String get loginGuest => 'Continuer en invité';

  @override
  String get guestError => 'Impossible de commencer en invité. Réessaie.';

  @override
  String get guest => 'Invité';

  @override
  String get guestSubtitle =>
      'Progression enregistrée seulement sur cet appareil';

  @override
  String get guestCreateAccount => 'Créer un compte';

  @override
  String get guestSignOutTitle => 'Quitter le mode invité ?';

  @override
  String get guestSignOutBody =>
      'Ta progression d’invité sera perdue. Crée d’abord un compte pour la garder.';

  @override
  String get guestSignOutConfirm => 'Quitter et perdre la progression';

  @override
  String get remindTitle => 'Garde ta progression';

  @override
  String get remindFirstGame =>
      'Ça te plaît ? Crée un compte pour garder tes nombres résolus et jouer sur n’importe quel appareil.';

  @override
  String get remindFirstAchievement =>
      'Premier succès ! En invité, il n’existe que sur cet appareil. Crée un compte pour ne pas le perdre.';

  @override
  String remindSolved(int n) {
    return 'Tu as déjà résolu $n plaques ! Crée un compte pour ne pas perdre cette progression.';
  }

  @override
  String get remindLater => 'Pas maintenant';

  @override
  String get linkTitle => 'Créer un compte';

  @override
  String get linkBody =>
      'Tout ce que tu as fait en invité passe sur le nouveau compte.';

  @override
  String get linkGoogle => 'Continuer avec Google';

  @override
  String get linkEmail => 'E-mail';

  @override
  String get linkPassword => 'Mot de passe';

  @override
  String get linkSubmit => 'Créer un compte avec l’e-mail';

  @override
  String get linkDone => 'Compte créé ! Ta progression est enregistrée.';

  @override
  String get linkExistsTitle => 'Ce compte existe déjà';

  @override
  String get linkExistsBody =>
      'Te connecter à ce compte efface la progression d’invité sur cet appareil.';

  @override
  String get linkExistsConfirm => 'Me connecter quand même';

  @override
  String get linkWeakPassword =>
      'Le mot de passe doit avoir au moins 6 caractères.';

  @override
  String get linkInvalidEmail => 'E-mail invalide.';

  @override
  String get linkWrongPassword => 'Mot de passe incorrect pour ce compte.';

  @override
  String get linkError => 'Impossible de créer le compte. Réessaie.';

  @override
  String get save => 'Enregistrer';

  @override
  String get accountEditName => 'Changer le nom';

  @override
  String get accountNameLabel => 'Nom';

  @override
  String get accountNameEmpty => 'Tape un nom.';

  @override
  String get accountNameSaved => 'Nom mis à jour.';

  @override
  String get accountChangePassword => 'Changer le mot de passe';

  @override
  String get accountCurrentPassword => 'Mot de passe actuel';

  @override
  String get accountNewPassword => 'Nouveau mot de passe';

  @override
  String get accountPasswordSaved => 'Mot de passe changé.';

  @override
  String get accountWrongPassword => 'Ton mot de passe actuel est incorrect.';

  @override
  String get accountTooManyAttempts =>
      'Trop de tentatives d’affilée. Attends un peu et réessaie.';

  @override
  String get accountPasswordError =>
      'Impossible de changer le mot de passe. Réessaie.';

  @override
  String get accountForgotPassword => 'J’ai oublié mon mot de passe';

  @override
  String accountResetSent(String email) {
    return 'Nous avons envoyé à $email un lien pour créer un nouveau mot de passe.';
  }

  @override
  String slotBetween(int a, int b) {
    return 'espace entre $a et $b';
  }

  @override
  String slotStart(int a) {
    return 'espace avant le $a';
  }

  @override
  String slotEnd(int a) {
    return 'espace après le $a';
  }

  @override
  String get verifyMissingSign => 'IL MANQUE UN SIGNE';

  @override
  String verifyUnclosed(String sign) {
    return 'FERME LE $sign';
  }

  @override
  String verifyStray(String sign) {
    return 'UN $sign EN TROP';
  }

  @override
  String get verifyMissingEquals => 'IL MANQUE LE =';

  @override
  String get paletteOps => 'OPÉRATIONS';

  @override
  String get paletteFunctions => 'FONCTIONS';

  @override
  String get paletteBrackets => 'OUVRIR ET FERMER';

  @override
  String get tipOpenParen => 'Parenthèse ouvrante';

  @override
  String get tipCloseParen => 'Parenthèse fermante';

  @override
  String tipOpen(String name) {
    return 'Ouvre · $name';
  }

  @override
  String tipClose(String name) {
    return 'Ferme · $name';
  }

  @override
  String get paletteCarryHint => 'touche un espace du calcul';

  @override
  String get paletteSlotHint => 'choisis un signe';

  @override
  String get paletteSignHint => 'choisis un autre signe pour l’échanger';

  @override
  String get treeTitle => 'ARBRE';

  @override
  String get showTree => 'Voir l’arbre';

  @override
  String get dropNowhere => 'Ce signe ne va pas là.';

  @override
  String tutorialTapSlot(int a, int b) {
    return 'Touche maintenant l’espace entre le $a et le $b.';
  }

  @override
  String teamNames(String first, String second) {
    return '$first et $second';
  }

  @override
  String hintLinkGrouped(int a, int b, String op) {
    return 'Entre le $a et le $b, il faut $op, avec cette partie entre parenthèses.';
  }

  @override
  String get settingsAbout => 'À PROPOS';

  @override
  String get helpPrecedence =>
      'Le calcul suit l’ordre habituel : d’abord xʸ, puis × et ÷, et enfin + et −. Pour faire une partie avant, mets-la entre parenthèses.';
}
