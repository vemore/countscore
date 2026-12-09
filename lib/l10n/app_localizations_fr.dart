// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'CountScore';

  @override
  String get homeTitle => 'Accueil';

  @override
  String get playersListTitle => 'Liste des joueurs';

  @override
  String get gameTypesTitle => 'Types de jeux';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get aboutTitle => 'À propos';

  @override
  String get newGame => 'Nouvelle partie';

  @override
  String get noGames => 'Aucune partie';

  @override
  String get noGamesOfThisType => 'Aucune partie de ce type';

  @override
  String get createFirstGame => 'Créez votre première partie';

  @override
  String get newWithSamePlayers => 'Nouvelle avec mêmes joueurs';

  @override
  String get playAgain => 'Rejouer';

  @override
  String get rename => 'Renommer';

  @override
  String get delete => 'Supprimer';

  @override
  String get confirmDeletion => 'Confirmer la suppression';

  @override
  String confirmDeleteGame(String name) {
    return 'Voulez-vous vraiment supprimer la partie \"$name\" ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get renameGame => 'Renommer la partie';

  @override
  String get gameName => 'Nom de la partie';

  @override
  String get save => 'Enregistrer';

  @override
  String get allGames => 'Tous les jeux';

  @override
  String get filterGames => 'Filtrer les parties';

  @override
  String get applyFilter => 'Appliquer';

  @override
  String get resetFilter => 'Réinitialiser';

  @override
  String get selectGameType => 'Sélectionnez un type de jeu';

  @override
  String get gameType => 'Type de jeu';

  @override
  String get loadingGameTypes => 'Chargement des types de jeux...';

  @override
  String get lowestScoreWins => 'Plus petit score gagne';

  @override
  String get highestScoreWins => 'Plus grand score gagne';

  @override
  String get players => 'Joueurs';

  @override
  String get add => 'Ajouter';

  @override
  String get pleaseEnterName => 'Veuillez entrer un nom';

  @override
  String get clear => 'Effacer';

  @override
  String get remove => 'Retirer';

  @override
  String get game => 'Partie';

  @override
  String get editGame => 'Modifier la partie';

  @override
  String get editGameDialogTitle => 'Modifier la partie';

  @override
  String get removePlayer => 'Retirer le joueur';

  @override
  String get addPlayerToGame => 'Ajouter un joueur';

  @override
  String get warningRemovePlayer =>
      'Attention ! Retirer ce joueur supprimera tous ses scores de cette partie. Cette action est irréversible.';

  @override
  String confirmRemovePlayer(String playerName) {
    return 'Voulez-vous vraiment retirer $playerName de cette partie ?';
  }

  @override
  String get playerRemoved => 'Joueur retiré de la partie';

  @override
  String get deleteLastRound => 'Supprimer dernier tour';

  @override
  String get confirm => 'Confirmer';

  @override
  String get confirmDeleteLastRound => 'Supprimer le dernier tour ?';

  @override
  String get noPlayersInGame => 'Aucun joueur dans cette partie';

  @override
  String get round => 'Tour';

  @override
  String boardRoundButton(int round) {
    return 'Tour $round';
  }

  @override
  String keypadCaption(String player, int round) {
    return '$player · tour $round';
  }

  @override
  String keypadCaptionWithPosition(
    String player,
    int round,
    int position,
    int count,
  ) {
    return '$player · tour $round · $position/$count';
  }

  @override
  String keypadTotalAfter(String total) {
    return 'total après : $total';
  }

  @override
  String keypadNext(String player) {
    return 'Suivant\n$player';
  }

  @override
  String get keypadValidateRound => 'Valider le tour';

  @override
  String get keypadToggleSign => 'Changer le signe';

  @override
  String get keypadBackspace => 'Effacer un chiffre';

  @override
  String get keypadShortcutTitle => 'Raccourci du pavé';

  @override
  String get keypadShortcutKind => 'Type de touche';

  @override
  String get keypadShortcutKindValue => 'Saisir une valeur';

  @override
  String get keypadShortcutKindMultiply =>
      'Multiplier le score (positif seulement)';

  @override
  String get keypadShortcutKindAdd => 'Ajouter au score';

  @override
  String get keypadShortcutAmount => 'Nombre';

  @override
  String get keypadShortcutLabel => 'Libellé de la touche (facultatif)';

  @override
  String keypadShortcutAddRange(int min, int max) {
    return 'Un nombre entier entre $min et $max, autre que 0';
  }

  @override
  String keypadShortcutAmountRange(int min, int max) {
    return 'Un nombre entier entre $min et $max';
  }

  @override
  String get appearance => 'Apparence';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get system => 'Système';

  @override
  String get screen => 'Écran';

  @override
  String get keepScreenAwake => 'Garder l\'écran allumé';

  @override
  String get keepScreenAwakeDescription =>
      'Empêche l\'écran de se mettre en veille pendant une partie';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get exportDatabase => 'Exporter la base de données';

  @override
  String get exportDatabaseDescription =>
      'Sauvegarder toutes vos parties dans un fichier';

  @override
  String get databaseExportedTo => 'Base de données exportée vers:';

  @override
  String get errorDuringExport => 'Erreur lors de l\'export:';

  @override
  String get importDatabase => 'Importer une base de données';

  @override
  String get importDatabaseDescription =>
      'Restaurer vos parties depuis un fichier de sauvegarde';

  @override
  String get confirmation => 'Confirmation';

  @override
  String get importWarning =>
      'L\'importation remplacera toutes vos données actuelles. Une sauvegarde automatique sera créée avant l\'import.\n\nVoulez-vous continuer ?';

  @override
  String get import => 'Importer';

  @override
  String get databaseImportedSuccessfully =>
      'Base de données importée avec succès';

  @override
  String get importSuccessful => 'Import réussi';

  @override
  String get importSuccessMessage =>
      'La base de données a été importée avec succès.\n\nL\'application va maintenant se fermer. Veuillez la rouvrir pour voir les nouvelles données.';

  @override
  String get ok => 'OK';

  @override
  String get errorDuringImport => 'Erreur lors de l\'import:';

  @override
  String get noPlayers => 'Aucun joueur';

  @override
  String get playersAppearMessage =>
      'Les joueurs apparaîtront ici une fois\nque vous aurez créé des parties';

  @override
  String gamesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties',
      one: '1 partie',
      zero: '0 partie',
    );
    return '$_temp0';
  }

  @override
  String winsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count victoires',
      one: '1 victoire',
      zero: '0 victoire',
    );
    return '$_temp0';
  }

  @override
  String get changeColor => 'Changer la couleur';

  @override
  String get renamePlayer => 'Renommer le joueur';

  @override
  String get newName => 'Nouveau nom';

  @override
  String playerRenamedTo(String name) {
    return 'Joueur renommé en \"$name\"';
  }

  @override
  String get deletePlayer => 'Supprimer le joueur';

  @override
  String confirmDeletePlayer(String name, int count) {
    return 'Voulez-vous vraiment supprimer \"$name\" ?\n\nCe joueur sera supprimé de toutes les $count partie(s).';
  }

  @override
  String playerDeleted(String name) {
    return 'Joueur \"$name\" supprimé';
  }

  @override
  String get chooseColor => 'Choisir une couleur';

  @override
  String get noGameTypes => 'Aucun type de jeu';

  @override
  String get edit => 'Modifier';

  @override
  String get newType => 'Nouveau type';

  @override
  String get editType => 'Modifier le type';

  @override
  String get newGameType => 'Nouveau type de jeu';

  @override
  String get gameTypeName => 'Nom du type de jeu';

  @override
  String get icon => 'Icône:';

  @override
  String get color => 'Couleur:';

  @override
  String get chooseIcon => 'Choisir une icône';

  @override
  String get nameIsRequired => 'Le nom est requis';

  @override
  String get create => 'Créer';

  @override
  String get ranking => 'Classement';

  @override
  String get noCurrentGame => 'Aucune partie en cours';

  @override
  String get noScoresRecorded => 'Aucun score enregistré';

  @override
  String get playerStatistics => 'Statistiques des joueurs';

  @override
  String get noStatisticsAvailable => 'Aucune statistique disponible';

  @override
  String get gamesPlayed => 'Parties jouées';

  @override
  String get wins => 'Victoires';

  @override
  String get winRate => 'Taux de victoire';

  @override
  String get byGameType => 'Par type de jeu';

  @override
  String get rate => 'Taux';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get appDescription =>
      'Application de gestion de scores pour vos parties de jeux par Vincent Moreau';

  @override
  String get features => 'Fonctionnalités';

  @override
  String get featureDifferentGameTypes => 'Différents types de jeux';

  @override
  String get featurePlayerManagement => 'Gestion des joueurs';

  @override
  String get featureDetailedStatistics => 'Statistiques détaillées';

  @override
  String get featureCustomization => 'Personnalisation';

  @override
  String get featureDarkLightTheme => 'Thème sombre/clair';

  @override
  String get featureGroupSharing => 'Partage en groupe';

  @override
  String get featureGameAnalysis => 'Analyse des parties par IA';

  @override
  String get rateApp => 'Noter CountScore';

  @override
  String get search => 'Rechercher';

  @override
  String get newPlayerName => 'Nom du nouveau joueur';

  @override
  String get noPlayersFound => 'Aucun joueur trouvé';

  @override
  String get close => 'Fermer';

  @override
  String get playerEliminationCondition => 'Condition d\'élimination du joueur';

  @override
  String get gameOverCondition => 'Condition de fin de partie';

  @override
  String get none => 'Aucune';

  @override
  String get overThreshold => 'Au-dessus du seuil';

  @override
  String get underThreshold => 'En dessous du seuil';

  @override
  String get firstPlayerOver => 'Premier joueur à atteindre';

  @override
  String get firstPlayerUnder => 'Premier joueur en dessous';

  @override
  String get lastPlayerOver => 'Dernier joueur en jeu (les autres au-dessus)';

  @override
  String get lastPlayerUnder => 'Dernier joueur en jeu (les autres en dessous)';

  @override
  String get threshold => 'Seuil';

  @override
  String get conditionType => 'Type de condition';

  @override
  String get continuePlay => 'Continuer à jouer';

  @override
  String gameEndWinner(String name) {
    return '$name gagne';
  }

  @override
  String gameEndTie(String names) {
    return 'Égalité : $names';
  }

  @override
  String gameEndRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tours',
      one: '$count tour',
    );
    return '$_temp0';
  }

  @override
  String get gameEndLowestWins => 'le score le plus bas gagne';

  @override
  String get gameEndHighestWins => 'le score le plus haut gagne';

  @override
  String get gameEndAnalysis => 'Analyse';

  @override
  String get gameEndResults => 'Résultats';

  @override
  String get rankingEliminationNote =>
      'Classement à l\'ordre d\'élimination : qui sort le plus tard passe devant, quels que soient les totaux.';

  @override
  String get endGame => 'Terminer la partie';

  @override
  String get reopenGame => 'Rouvrir la partie';

  @override
  String get gameFinished => 'Terminée';

  @override
  String get undo => 'Annuler';

  @override
  String get gameReopened => 'Partie rouverte';

  @override
  String get comment => 'Commentaire';

  @override
  String get enterComment => 'Saisir un commentaire';

  @override
  String get analyzeGame => 'Analyser la partie';

  @override
  String get analysisTitle => 'Analyse de la partie';

  @override
  String get analysisStyle => 'Style d\'analyse';

  @override
  String get analysisStyleProfessor => 'Le professeur';

  @override
  String get analysisStyleCommentator => 'Le commentateur sportif';

  @override
  String get analysisStyleDocumentary => 'Le documentaire animalier';

  @override
  String get analysisStyleNoir => 'Le détective';

  @override
  String get analysisStyleBard => 'Le barde';

  @override
  String get analysisStyleCoach => 'Le coach';

  @override
  String get analysisStyleConsultant => 'Le consultant';

  @override
  String get analysisStyleAstrologer => 'L\'astrologue';

  @override
  String get analysisStyleRealityTv => 'La téléréalité';

  @override
  String get generatingAnalysis => 'Génération de l\'analyse en cours…';

  @override
  String get generateAnalysis => 'Générer l\'analyse';

  @override
  String get regenerateAnalysis => 'Régénérer l\'analyse';

  @override
  String get deleteAnalysis => 'Supprimer l\'analyse';

  @override
  String get confirmRegenerateAnalysis =>
      'Régénérer ? L\'analyse actuelle sera remplacée.';

  @override
  String get confirmDeleteAnalysis => 'Supprimer l\'analyse de cette partie ?';

  @override
  String get analysisError => 'Échec de la génération de l\'analyse';

  @override
  String get analysisErrorUnavailable =>
      'Le serveur d\'analyse est momentanément indisponible. Réessayez plus tard.';

  @override
  String get analysisErrorGroupBudget =>
      'Votre groupe a épuisé son budget d\'analyses pour ce mois-ci. Il se renouvelle au début du mois prochain.';

  @override
  String analysisErrorWeeklyLimit(String date) {
    return 'Votre groupe a atteint sa limite d\'analyses de la semaine. De nouveau disponible le $date.';
  }

  @override
  String get analysisStyleGroupDefault =>
      'Aucun style choisi : cette partie partagée sera analysée dans le style et la langue du groupe.';

  @override
  String analysisErrorStatus(int status) {
    return 'Échec de la génération de l\'analyse (HTTP $status)';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String analysisGeneratedAt(String date) {
    return 'Généré le $date';
  }

  @override
  String get serverSection => 'Serveur';

  @override
  String get backendUrlLabel => 'URL du serveur';

  @override
  String get backendUrlHint => 'https://countscore.example.com';

  @override
  String get backendUrlDescription =>
      'Les fonctions connectées nécessitent un serveur CountScore : utilisez le serveur public, ou saisissez ici l\'adresse d\'un serveur que vous hébergez (dossier backend/). Sans serveur, aucune donnée ne quitte cet appareil.';

  @override
  String get backendNotConfigured => 'Aucun serveur configuré';

  @override
  String get serverConsentTitle => 'Utiliser le serveur public de CountScore ?';

  @override
  String serverConsentBody(String server) {
    return 'Les groupes, la synchronisation et l\'analyse IA passent par un serveur. CountScore en propose un, public : $server, géré par le développeur de CountScore et joint via Cloudflare. Si vous acceptez, cet appareil lui envoie les parties que vous partagez ou faites analyser — noms de partie et de joueurs, scores, commentaires de manche, et pour une analyse jusqu\'à 10 parties précédentes de chaque joueur — et votre pseudo de groupe. Une analyse IA est rédigée par le fournisseur d\'IA qu\'il appelle. Rien n\'a encore été envoyé.';
  }

  @override
  String get serverConsentLimits =>
      'Gratuit, dans certaines limites : chaque groupe a droit à quelques analyses IA par semaine. Vous pouvez passer à votre propre serveur, ou le désactiver, à tout moment dans les Paramètres.';

  @override
  String get serverConsentAccept => 'Accepter et continuer';

  @override
  String get serverConsentDecline => 'Pas maintenant';

  @override
  String get useDefaultServer => 'Utiliser le serveur public';

  @override
  String get backendUrlInvalid =>
      'Adresse invalide. Saisissez une URL complète, par exemple https://countscore.example.com';

  @override
  String get backendUrlInsecure =>
      'http:// n\'est accepté que sur un réseau local. Utilisez https:// pour un serveur public.';

  @override
  String get testConnection => 'Tester la connexion';

  @override
  String get connectionOk => 'Le serveur répond';

  @override
  String get connectionFailed => 'Le serveur ne répond pas';

  @override
  String get serverUrlSaved => 'Serveur enregistré';

  @override
  String get analysisRequiresBackend =>
      'Cette analyse nécessite un serveur. Configurez-en un dans les paramètres.';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get serverUrlCleared => 'Serveur effacé';

  @override
  String get groupSection => 'Groupe';

  @override
  String get groupDescription =>
      'Partagez des parties avec les autres appareils du groupe. Les parties partagées, leurs joueurs, scores, commentaires et analyses sont envoyés à votre serveur ; les autres parties restent sur cet appareil.';

  @override
  String get groupNeedsServer => 'Configurez d\'abord un serveur ci-dessus.';

  @override
  String get groupCreate => 'Créer un groupe';

  @override
  String get groupJoin => 'Rejoindre un groupe';

  @override
  String get groupNameLabel => 'Nom du groupe';

  @override
  String get groupNicknameLabel => 'Votre pseudo';

  @override
  String get groupNicknameHint => 'Les autres membres du groupe le verront';

  @override
  String groupNicknameCurrent(String nickname) {
    return 'Votre pseudo : $nickname';
  }

  @override
  String get groupNicknameEdit => 'Modifier votre pseudo';

  @override
  String get shareTokenLabel => 'Code d\'invitation';

  @override
  String get shareTokenHint => 'Collez le code reçu d\'un membre du groupe';

  @override
  String get shareTokenExplain =>
      'Envoyez ce code aux appareils qui doivent rejoindre le groupe. Toute personne qui l\'a peut le rejoindre.';

  @override
  String get shareTokenCopy => 'Copier le code';

  @override
  String get shareTokenCopied => 'Code copié';

  @override
  String get shareTokenRotate => 'Nouveau code';

  @override
  String get shareTokenRotateConfirm =>
      'L\'ancien code ne permettra plus de rejoindre le groupe. Les appareils déjà membres ne sont pas concernés.';

  @override
  String get groupLeave => 'Quitter le groupe';

  @override
  String get groupLeft => 'Groupe quitté';

  @override
  String get groupJoined => 'Groupe rejoint';

  @override
  String get syncNow => 'Synchroniser';

  @override
  String syncStatusIdle(String time) {
    return 'Synchronisé à $time';
  }

  @override
  String get syncStatusSyncing => 'Synchronisation…';

  @override
  String get syncStatusOffline =>
      'Serveur injoignable — les modifications seront envoyées plus tard';

  @override
  String get syncStatusUnauthorized =>
      'Le serveur n\'accepte plus cet appareil. Quittez le groupe puis rejoignez-le à nouveau.';

  @override
  String get syncStatusError => 'Erreur du serveur pendant la synchronisation';

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente',
      one: '1 modification en attente',
    );
    return '$_temp0';
  }

  @override
  String syncRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications refusées par le serveur',
      one: '1 modification refusée par le serveur',
    );
    return '$_temp0';
  }

  @override
  String get groupErrorUnknownToken => 'Code d\'invitation inconnu ou remplacé';

  @override
  String get groupErrorRateLimited =>
      'Trop de tentatives. Réessayez dans une minute.';

  @override
  String get groupErrorUnreachable => 'Serveur injoignable';

  @override
  String get groupErrorServer => 'Erreur du serveur';

  @override
  String get shareWithGroup => 'Partager avec le groupe';

  @override
  String shareWithGroupSubtitle(String name) {
    return 'Les appareils du groupe $name verront et modifieront cette partie';
  }

  @override
  String shareGameConfirm(String name) {
    return 'La partie, ses joueurs, scores et commentaires seront envoyés au groupe $name. Le partage ne peut pas être annulé.';
  }

  @override
  String get gameSharedDone => 'Partie partagée avec le groupe';

  @override
  String get gameSharedBadge => 'Partie partagée';

  @override
  String invalidPlayerNamesForSync(String names) {
    return 'Ces noms ne peuvent pas être partagés : $names. Utilisez des lettres, chiffres, espaces, tirets, apostrophes ou points (32 caractères au plus).';
  }

  @override
  String roundRenumbered(int number) {
    return 'Cette manche avait déjà été saisie sur un autre appareil : elle devient la manche $number.';
  }

  @override
  String gameDeletedElsewhere(String name) {
    return 'La partie « $name » a été supprimée sur un autre appareil';
  }

  @override
  String get groupDevices => 'Appareils';

  @override
  String get groupDevicesExplain =>
      'Un téléphone perdu ou vendu peut être exclu du groupe ici.';

  @override
  String get groupDeviceThisOne => 'Cet appareil';

  @override
  String groupDeviceLastSeen(String date) {
    return 'Vu pour la dernière fois : $date';
  }

  @override
  String get groupDeviceRevoke => 'Exclure';

  @override
  String groupDeviceRevokeConfirm(String label) {
    return 'Exclure « $label » du groupe ? Il ne pourra plus synchroniser. Le code d\'invitation change aussi : les membres gardent leur accès, mais il faudra partager le nouveau code pour inviter quelqu\'un.';
  }

  @override
  String groupDeviceRevoked(String label) {
    return '« $label » a été exclu. Le code d\'invitation a changé.';
  }

  @override
  String get reportCommentary => 'Signaler ce commentaire';

  @override
  String get reportCommentarySubject =>
      'CountScore — signalement d\'un commentaire IA';

  @override
  String reportCommentaryBody(String reference, String commentary) {
    return 'Qu\'est-ce qui pose problème dans ce commentaire généré par IA ?\n\n\n---\nRéférence : $reference\nCommentaire :\n$commentary';
  }

  @override
  String reportCommentaryNoMailApp(String email) {
    return 'Aucune application e-mail trouvée. Écrivez à $email pour signaler ce commentaire.';
  }

  @override
  String get gameRulesTitle => 'Règles du jeu';

  @override
  String get gameRulesInApp => 'Dans CountScore';

  @override
  String get gameRulesSection => 'Les règles';

  @override
  String get gameRulesNoElimination => 'Pas d\'élimination en cours de partie';

  @override
  String gameRulesEliminationOver(int threshold) {
    return 'Un joueur est éliminé au-dessus de $threshold points';
  }

  @override
  String gameRulesEliminationUnder(int threshold) {
    return 'Un joueur est éliminé en dessous de $threshold points';
  }

  @override
  String gameRulesEndFirstOver(int threshold) {
    return 'La partie s\'arrête dès qu\'un joueur atteint $threshold points';
  }

  @override
  String gameRulesEndFirstUnder(int threshold) {
    return 'La partie s\'arrête dès qu\'un joueur descend sous $threshold points';
  }

  @override
  String gameRulesEndLastOver(int threshold) {
    return 'La partie s\'arrête quand tous les joueurs sauf un dépassent $threshold points';
  }

  @override
  String gameRulesEndLastUnder(int threshold) {
    return 'La partie s\'arrête quand tous les joueurs sauf un descendent sous $threshold points';
  }

  @override
  String get gameRulesNoEnd =>
      'Pas de fin automatique : vous décidez quand la partie s\'arrête';

  @override
  String get gameRulesEmptyTitle => 'Pas encore de règles';

  @override
  String get gameRulesEmptyHint =>
      'Notez comment votre table compte les points : tout le monde aura la même version.';

  @override
  String get gameRulesWrite => 'Écrire les règles';

  @override
  String get gameRulesEditTitle => 'Modifier les règles';

  @override
  String get gameRulesEditorHint =>
      'Les règles de votre table. Le Markdown est accepté.';

  @override
  String get gameRulesFromGroup => 'Règles de votre groupe';

  @override
  String get gameRulesRestoreDefault => 'Rétablir les règles d\'origine';

  @override
  String get gameRulesSaved => 'Règles enregistrées';

  @override
  String get gameRulesRestored => 'Règles d\'origine rétablies';

  @override
  String get gameRulesDisclaimer =>
      'Résumé rédigé pour CountScore à partir des règles couramment jouées. Les noms de jeux appartiennent à leurs propriétaires et ne sont cités qu\'à titre descriptif.';

  @override
  String get gameTypeNameZapzap => 'ZapZap';

  @override
  String get gameTypeNameZapzapSortKey => 'ZapZap';

  @override
  String get gameTypeNameUno => 'Uno';

  @override
  String get gameTypeNameUnoSortKey => 'Uno';

  @override
  String get gameTypeNameScrabble => 'Scrabble';

  @override
  String get gameTypeNameScrabbleSortKey => 'Scrabble';

  @override
  String get gameTypeNameOther => 'Autre';

  @override
  String get gameTypeNameOtherSortKey => 'Autre';

  @override
  String get gameTypeNameSkyjo => 'Skyjo';

  @override
  String get gameTypeNameSkyjoSortKey => 'Skyjo';

  @override
  String get gameTypeNamePresident => 'Président';

  @override
  String get gameTypeNamePresidentSortKey => 'Président';

  @override
  String get gameTypeNameBelote => 'Belote';

  @override
  String get gameTypeNameBeloteSortKey => 'Belote';

  @override
  String get gameTypeNameTarot => 'Tarot';

  @override
  String get gameTypeNameTarotSortKey => 'Tarot';

  @override
  String get gameTypeNameBridge => 'Bridge';

  @override
  String get gameTypeNameBridgeSortKey => 'Bridge';

  @override
  String get gameTypeNameRami => 'Rami';

  @override
  String get gameTypeNameRamiSortKey => 'Rami';

  @override
  String get gameTypeNameCoinche => 'Coinche';

  @override
  String get gameTypeNameCoincheSortKey => 'Coinche';

  @override
  String get gameTypeNameYahtzee => 'Yahtzee';

  @override
  String get gameTypeNameYahtzeeSortKey => 'Yahtzee';

  @override
  String get gameTypeNamePhase10 => 'Phase 10';

  @override
  String get gameTypeNamePhase10SortKey => 'Phase 10';

  @override
  String get gameTypeNameFlip7 => 'Flip 7';

  @override
  String get gameTypeNameFlip7SortKey => 'Flip 7';

  @override
  String get gameTypeNameMilleBornes => 'Mille Bornes';

  @override
  String get gameTypeNameMilleBornesSortKey => 'Mille Bornes';

  @override
  String get gameTypeNameRummikub => 'Rummikub';

  @override
  String get gameTypeNameRummikubSortKey => 'Rummikub';

  @override
  String get gameTypeNameSixNimmt => '6 qui prend';

  @override
  String get gameTypeNameSixNimmtSortKey => '6 qui prend';

  @override
  String get gameTypeNameQwirkle => 'Qwirkle';

  @override
  String get gameTypeNameQwirkleSortKey => 'Qwirkle';

  @override
  String get gameTypeNameFarkle => 'Farkle';

  @override
  String get gameTypeNameFarkleSortKey => 'Farkle';

  @override
  String get gameTypeNameCanasta => 'Canasta';

  @override
  String get gameTypeNameCanastaSortKey => 'Canasta';

  @override
  String get gameTypeNameWizard => 'Wizard';

  @override
  String get gameTypeNameWizardSortKey => 'Wizard';

  @override
  String get gameTypeNameTriomino => 'Triomino';

  @override
  String get gameTypeNameTriominoSortKey => 'Triomino';

  @override
  String get groupDeviceOwner => 'Propriétaire';

  @override
  String get groupDeviceMakeOwner => 'Nommer propriétaire';

  @override
  String groupDeviceMakeOwnerConfirm(String label) {
    return 'Confier le groupe à « $label » ? Cet appareil ne pourra plus exclure d\'appareil ni changer le code d\'invitation.';
  }

  @override
  String groupDeviceOwnerChanged(String label) {
    return '« $label » est maintenant propriétaire du groupe.';
  }

  @override
  String get groupDevicesExplainMember =>
      'Seul le propriétaire du groupe peut exclure un appareil ou changer le code d\'invitation.';

  @override
  String get groupErrorNotOwner => 'Réservé au propriétaire du groupe';

  @override
  String get whoStarts => 'Qui commence ?';

  @override
  String get whoStartsAgain => 'Tirer à nouveau';

  @override
  String get diceRoller => 'Lancer les dés';

  @override
  String get diceCount => 'Nombre de dés';

  @override
  String get diceRollAgain => 'Relancer';

  @override
  String diceTotal(int total) {
    return 'Total : $total';
  }

  @override
  String get resumeGame => 'Reprendre';

  @override
  String get recentGames => 'Récentes';

  @override
  String get gameInProgress => 'En cours';

  @override
  String roundNumber(int number) {
    return 'tour $number';
  }

  @override
  String gameLeader(String name, String score) {
    return '$name mène · $score';
  }

  @override
  String gameWonBy(String name) {
    return 'Gagnée par $name';
  }

  @override
  String boardRank(int rank) {
    String _temp0 = intl.Intl.pluralLogic(
      rank,
      locale: localeName,
      other: '${rank}e',
      one: '1er',
    );
    return '$_temp0';
  }

  @override
  String get boardViewRows => 'Une ligne par joueur';

  @override
  String get boardViewLanes => 'Une colonne par joueur';

  @override
  String get boardSeatOrder => 'Ordre de jeu';

  @override
  String boardRoundShort(int number) {
    return 'T$number';
  }

  @override
  String get boardPlayer => 'Joueur';

  @override
  String get boardTotal => 'Points';

  @override
  String get boardLeader => 'En tête';

  @override
  String get groupSettingsTitle => 'Commentaires et usage';

  @override
  String get groupSettingsDescription =>
      'Le style et la langue des commentaires que le serveur rédige pour les parties du groupe. Tous les membres peuvent les changer.';

  @override
  String get groupCommentStyle => 'Style des commentaires';

  @override
  String get groupCommentStyleNarrative => 'Narratif';

  @override
  String get groupCommentStyleHumorous => 'Humoristique';

  @override
  String get groupCommentStyleAnalytical => 'Analytique';

  @override
  String get groupCommentLanguage => 'Langue des commentaires';

  @override
  String get groupSettingsSaved => 'Réglages du groupe enregistrés';

  @override
  String get groupUsageTitle => 'Usage du LLM ce mois-ci';

  @override
  String groupUsageAmount(String used, String budget) {
    return '$used dépensés sur $budget';
  }

  @override
  String groupUsageResets(String date) {
    return 'Remise à zéro le $date';
  }

  @override
  String get statsBestWinRate => 'Meilleur taux de victoire';

  @override
  String statsWinsOutOfGames(int wins, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      wins,
      locale: localeName,
      other: '$wins victoires sur $games',
      one: '$wins victoire sur $games',
      zero: 'Aucune victoire sur $games',
    );
    return '$_temp0';
  }

  @override
  String get statsColumnPlayer => 'Joueur';

  @override
  String get statsColumnGames => 'Parties';

  @override
  String statsUnranked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties · hors classement',
      one: '$count partie · hors classement',
    );
    return '$_temp0';
  }

  @override
  String statsLeaderboardFooter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Classement à partir de $count parties terminées. Touchez un joueur pour voir sa fiche.',
      one:
          'Classement à partir de $count partie terminée. Touchez un joueur pour voir sa fiche.',
    );
    return '$_temp0';
  }

  @override
  String statsGamesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'parties',
      one: 'partie',
    );
    return '$_temp0';
  }

  @override
  String statsWinsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'victoires',
      one: 'victoire',
    );
    return '$_temp0';
  }

  @override
  String get statsAverageRank => 'rang moyen';

  @override
  String statsRankChartTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rang, $count dernières parties',
      one: 'Rang, dernière partie',
    );
    return '$_temp0';
  }

  @override
  String get statsTrendImproving => 'en progrès';

  @override
  String get statsTrendDeclining => 'en recul';

  @override
  String get statsTrendSteady => 'régulier';

  @override
  String statsRankOrdinal(String rank) {
    String _temp0 = intl.Intl.selectLogic(rank, {
      '1': '1er',
      'other': '${rank}e',
    });
    return '$_temp0';
  }

  @override
  String statsWinStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série : $count victoires',
      one: 'Série : $count victoire',
      zero: 'Pas de série en cours',
    );
    return '$_temp0';
  }

  @override
  String statsRecord(String total) {
    return 'Record : $total';
  }

  @override
  String statsOnGameType(String gameType) {
    return 'Sur $gameType';
  }

  @override
  String get statsAverageTotal => 'Total final moyen';

  @override
  String get statsBestTotal => 'Meilleur total final';

  @override
  String get statsMostBeaten => 'Adversaire le plus battu';

  @override
  String get statsOpenPlayerCard => 'voir la fiche';

  @override
  String get shareResult => 'Partager le résultat';

  @override
  String get shareAnalysis => 'Partager l\'analyse';

  @override
  String shareResultSubject(String gameName) {
    return 'Résultat : $gameName';
  }

  @override
  String shareResultTitle(String date) {
    return 'Partie du $date';
  }

  @override
  String shareResultStanding(int rank, String name, int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points',
      one: '$points point',
    );
    return '$rank. $name : $_temp0';
  }

  @override
  String shareResultFooter(String appName, String url) {
    return 'Scores comptés avec $appName : $url';
  }

  @override
  String get shareFailed => 'Le partage n\'a pas pu s\'ouvrir';

  @override
  String get newGameNameLabel => 'Nom';

  @override
  String get newGameGameLabel => 'Jeu';

  @override
  String newGameAllGames(int count) {
    return 'Tous les jeux ($count)';
  }

  @override
  String get newGamePlayersLabel => 'Joueurs · ordre de jeu';

  @override
  String get newGameDragToReorder => 'glisser pour réordonner';

  @override
  String get newGameDealer => 'donne';

  @override
  String get newGameAddPlayer => 'Ajouter un joueur';

  @override
  String newGameStart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Commencer · $count joueurs',
      one: 'Commencer · 1 joueur',
      zero: 'Commencer',
    );
    return '$_temp0';
  }

  @override
  String get whoIsPlayingTitle => 'Qui joue ?';

  @override
  String get whoIsPlayingSearchHint => 'Nom, ou nouveau joueur';

  @override
  String get whoIsPlayingFrequent => 'Joue souvent avec vous';

  @override
  String whoIsPlayingSameAs(String gameName) {
    return 'Mêmes joueurs que « $gameName »';
  }

  @override
  String whoIsPlayingCreate(String name) {
    return 'Créer « $name »';
  }

  @override
  String whoIsPlayingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count joueurs',
      one: 'Ajouter 1 joueur',
      zero: 'Valider',
    );
    return '$_temp0';
  }

  @override
  String defaultGameName(int number) {
    return 'Partie $number';
  }

  @override
  String get pwaUpdateReady => 'Une nouvelle version de CountScore est prête';

  @override
  String get pwaUpdateReload => 'Recharger';

  @override
  String get appUpdateAvailable =>
      'Une nouvelle version de CountScore est disponible';

  @override
  String get appUpdateDownload => 'Mettre à jour';

  @override
  String get appUpdateDownloaded =>
      'La nouvelle version de CountScore est téléchargée';

  @override
  String get appUpdateRestart => 'Redémarrer';

  @override
  String get thresholdIsRequired =>
      'Un seuil est obligatoire pour cette condition';

  @override
  String thresholdTooLarge(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Le seuil ne peut pas dépasser $maxString';
  }

  @override
  String get deletionImpossible => 'Suppression impossible';

  @override
  String gameTypeInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties utilisent ce type : il ne peut pas être supprimé.',
      one: '1 partie utilise ce type : il ne peut pas être supprimé.',
    );
    return '$_temp0';
  }

  @override
  String confirmDeleteGameType(String name) {
    return 'Voulez-vous vraiment supprimer le type de jeu « $name » ?';
  }

  @override
  String get winDirectionChangeTitle => 'Inverser le sens de la victoire ?';

  @override
  String winDirectionChangeWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count parties terminées de ce type verront leur classement inversé : leurs gagnants deviendront les derniers.',
      one: '1 partie terminée de ce type verra son classement inversé : son gagnant deviendra le dernier.',
    );
    return '$_temp0';
  }

  @override
  String get winDirectionContradiction =>
      'La condition de fin de partie récompense le sens inverse du vainqueur choisi. Une règle maison peut le vouloir.';

  @override
  String get rulesOutOfDateTitle => 'Mettre à jour les règles ?';

  @override
  String get rulesOutOfDateMessage =>
      'Les règles de ce type décrivent encore l\'ancienne condition.';

  @override
  String get later => 'Plus tard';

  @override
  String get currentIcon => 'Icône actuelle';

  @override
  String get currentColor => 'Couleur actuelle';

  @override
  String get groupDeviceClaimOwner => 'Reprendre la propriété';

  @override
  String groupDeviceClaimOwnerConfirm(String label) {
    return '« $label » possède le groupe mais ne s\'est pas manifesté depuis longtemps. Reprendre la propriété du groupe sur cet appareil ?';
  }

  @override
  String get groupDeviceOwnerClaimed =>
      'Cet appareil est maintenant propriétaire du groupe.';

  @override
  String get groupErrorOwnerActive =>
      'Le propriétaire du groupe s\'est manifesté récemment : la propriété ne peut pas être reprise.';

  @override
  String groupErrorTooManyGroups(int max) {
    return 'Cet appareil est déjà dans le nombre maximal de groupes ($max). Quittez-en un d\'abord.';
  }

  @override
  String get groupCreatedOwnerExplain =>
      'Groupe créé. Cet appareil en est propriétaire ; ce rôle peut être confié à un autre dans Appareils.';

  @override
  String get boardEliminated => 'Éliminé';

  @override
  String get soundsSection => 'Sons';

  @override
  String get gameSounds => 'Sons de jeu';

  @override
  String get gameSoundsDescription =>
      'Un son quand un joueur est éliminé, quand la partie est gagnée et à la fin du minuteur';

  @override
  String get turnTimer => 'Minuteur';

  @override
  String get turnTimerLess => 'Moins de temps';

  @override
  String get turnTimerMore => 'Plus de temps';

  @override
  String get turnTimerStart => 'Démarrer';

  @override
  String get turnTimerPause => 'Mettre en pause';

  @override
  String get turnTimerReset => 'Réinitialiser';

  @override
  String get turnTimerTimeUp => 'Temps écoulé !';

  @override
  String get configShareOpen => 'Partager par QR code';

  @override
  String get configShareTitle => 'Partager cette configuration';

  @override
  String get configShareExplainServer =>
      'Scannez ce code avec un autre téléphone pour le configurer avec le même serveur.';

  @override
  String configShareExplainGroup(String name) {
    return 'Scannez ce code avec un autre téléphone pour le configurer avec le même serveur et rejoindre le groupe $name. Il contient le code d\'invitation du groupe : ne le montrez qu\'aux personnes que vous voulez dans le groupe.';
  }

  @override
  String get configShareWebAppLabel => 'Adresse de l\'application web';

  @override
  String get configShareWebAppHelper =>
      'L\'adresse où votre serveur sert l\'application web CountScore, par exemple https://countscore.example.com/countscore. Le code ouvre cette page.';

  @override
  String get configShareWebAppNeeded =>
      'Saisissez l\'adresse de l\'application web pour afficher le code.';

  @override
  String get configShareQrLabel => 'QR code du lien de configuration';

  @override
  String get configShareCopyLink => 'Copier le lien';

  @override
  String get configShareLinkCopied => 'Lien copié';

  @override
  String get configShareTooLong =>
      'Ce lien est trop long pour tenir dans un QR code. Utilisez « Copier le lien ».';

  @override
  String get replaceConfigTitle => 'Remplacer la configuration ?';

  @override
  String replaceConfigCurrent(String value) {
    return 'Actuel : $value';
  }

  @override
  String replaceConfigNew(String value) {
    return 'Nouveau : $value';
  }

  @override
  String replaceConfigInvite(String code) {
    return 'code d\'invitation $code';
  }

  @override
  String get replaceConfigConfirm => 'Remplacer';

  @override
  String replaceConfigUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count modifications de cet appareil n\'ont pas encore atteint le groupe. Si vous partez maintenant, le groupe ne les recevra jamais.',
      one: '1 modification de cet appareil n\'a pas encore atteint le groupe. Si vous partez maintenant, le groupe ne la recevra jamais.',
    );
    return '$_temp0';
  }

  @override
  String get replaceConfigLeaveAnyway => 'Quitter quand même';

  @override
  String get replaceConfigDone => 'Configuration remplacée';

  @override
  String get replaceConfigUnchanged =>
      'Cet appareil utilise déjà cette configuration';

  @override
  String get joinLinkHandOverMessage =>
      'Ce lien peut s\'ouvrir dans l\'application Android CountScore. Si elle n\'est pas installée, le Play Store s\'ouvre à sa place.';

  @override
  String get joinLinkOpenInApp => 'Ouvrir dans l\'application';

  @override
  String get joinLinkContinueHere => 'Continuer dans le navigateur';

  @override
  String get gameTypeMaxRounds => 'Nombre maximum de tours';

  @override
  String get gameTypeMaxRoundsHelper => 'Laisser vide pour ne pas limiter';

  @override
  String gameTypeMaxRoundsRange(int min, int max) {
    return 'Entre $min et $max tours';
  }

  @override
  String gameRulesEndMaxRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La partie s\'arrête après $count tours',
      one: 'La partie s\'arrête après $count tour',
    );
    return '$_temp0';
  }

  @override
  String gameRulesEndOrMaxRounds(String condition, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$condition, ou après $count tours',
      one: '$condition, ou après $count tour',
    );
    return '$_temp0';
  }

  @override
  String boardRoundProgress(int current, int total) {
    return 'Tour $current/$total';
  }

  @override
  String get gameTypeNameChouineurs => 'Chouineurs';

  @override
  String get gameTypeNameChouineursSortKey => 'Chouineurs';

  @override
  String get groupsSection => 'Groupes';

  @override
  String groupsMaxReached(int max) {
    return 'Nombre maximal de groupes atteint ($max) : quittez-en un pour en créer ou en rejoindre un autre.';
  }

  @override
  String groupLeaveConfirmNamed(String name) {
    return 'Cet appareil quitte le groupe $name. Ses parties partagées restent sur cet appareil mais ne seront plus synchronisées. Vos autres groupes ne changent pas.';
  }

  @override
  String clearServerLeavesGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Effacer le serveur fait quitter les $count groupes. Les parties partagées restent sur cet appareil.',
      one: 'Effacer le serveur fait quitter le groupe. Les parties partagées restent sur cet appareil.',
    );
    return '$_temp0';
  }

  @override
  String replaceConfigLeavesGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cet appareil va quitter ces $count groupes (leurs parties restent sur cet appareil) :',
      one: 'Cet appareil va quitter ce groupe (ses parties restent sur cet appareil) :',
    );
    return '$_temp0';
  }

  @override
  String get joinGroupTooTitle => 'Rejoindre aussi ce groupe ?';

  @override
  String joinGroupTooBody(String code) {
    return 'Cet appareil va rejoindre le groupe du code d\'invitation $code, sur le même serveur. Il reste dans vos groupes actuels :';
  }

  @override
  String get joinGroupTooConfirm => 'Rejoindre';

  @override
  String joinLinkAlreadyMember(String name) {
    return 'Cet appareil est déjà dans le groupe $name : rien ne change.';
  }

  @override
  String get newGameShareWith => 'Partager avec';

  @override
  String get newGameLocalOnly => 'Cet appareil seulement';

  @override
  String get newGameLocalSubtitle => 'La partie reste sur cet appareil.';

  @override
  String get shareGameChooseGroup =>
      'Avec quel groupe partager cette partie ? La partie, ses joueurs, scores et commentaires y seront envoyés. Le partage ne peut pas être annulé.';

  @override
  String gameSharedWith(String name) {
    return 'Partagée avec $name';
  }
}
