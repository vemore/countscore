// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'CountScore';

  @override
  String get homeTitle => 'Inicio';

  @override
  String get playersListTitle => 'Lista de Jugadores';

  @override
  String get gameTypesTitle => 'Tipos de Juego';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get newGame => 'Nuevo Juego';

  @override
  String get noGames => 'Sin juegos';

  @override
  String get noGamesOfThisType => 'No hay juegos de este tipo';

  @override
  String get createFirstGame => 'Crea tu primer juego';

  @override
  String get newWithSamePlayers => 'Nuevo con los mismos jugadores';

  @override
  String get playAgain => 'Volver a jugar';

  @override
  String get rename => 'Renombrar';

  @override
  String get delete => 'Eliminar';

  @override
  String get confirmDeletion => 'Confirmar eliminación';

  @override
  String confirmDeleteGame(String name) {
    return '¿Realmente deseas eliminar el juego \"$name\"?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get renameGame => 'Renombrar juego';

  @override
  String get gameName => 'Nombre del juego';

  @override
  String get save => 'Guardar';

  @override
  String get allGames => 'Todos los juegos';

  @override
  String get filterGames => 'Filtrar partidas';

  @override
  String get applyFilter => 'Aplicar';

  @override
  String get resetFilter => 'Restablecer';

  @override
  String get selectGameType => 'Seleccione un tipo de juego';

  @override
  String get gameType => 'Tipo de juego';

  @override
  String get loadingGameTypes => 'Cargando tipos de juego...';

  @override
  String get lowestScoreWins => 'Gana la puntuación más baja';

  @override
  String get highestScoreWins => 'Gana la puntuación más alta';

  @override
  String get players => 'Jugadores';

  @override
  String get add => 'Agregar';

  @override
  String get pleaseEnterName => 'Por favor ingresa un nombre';

  @override
  String get clear => 'Limpiar';

  @override
  String get remove => 'Eliminar';

  @override
  String get game => 'Juego';

  @override
  String get editGame => 'Modificar partida';

  @override
  String get editGameDialogTitle => 'Modificar partida';

  @override
  String get removePlayer => 'Quitar jugador';

  @override
  String get addPlayerToGame => 'Añadir jugador';

  @override
  String get warningRemovePlayer =>
      '¡Atención! Quitar este jugador eliminará todas sus puntuaciones de esta partida. Esta acción es irreversible.';

  @override
  String confirmRemovePlayer(String playerName) {
    return '¿Realmente deseas quitar a $playerName de esta partida?';
  }

  @override
  String get playerRemoved => 'Jugador quitado de la partida';

  @override
  String get deleteLastRound => 'Eliminar última ronda';

  @override
  String get confirm => 'Confirmar';

  @override
  String get confirmDeleteLastRound => '¿Eliminar la última ronda?';

  @override
  String get noPlayersInGame => 'No hay jugadores en este juego';

  @override
  String get round => 'Ronda';

  @override
  String boardRoundButton(int round) {
    return 'Ronda $round';
  }

  @override
  String keypadCaption(String player, int round) {
    return '$player · ronda $round';
  }

  @override
  String keypadCaptionWithPosition(
    String player,
    int round,
    int position,
    int count,
  ) {
    return '$player · ronda $round · $position/$count';
  }

  @override
  String keypadTotalAfter(String total) {
    return 'total después: $total';
  }

  @override
  String keypadNext(String player) {
    return 'Siguiente\n$player';
  }

  @override
  String get keypadValidateRound => 'Validar ronda';

  @override
  String get keypadToggleSign => 'Cambiar signo';

  @override
  String get keypadBackspace => 'Borrar un dígito';

  @override
  String get keypadShortcutTitle => 'Atajo del teclado';

  @override
  String get keypadShortcutKind => 'Tipo de tecla';

  @override
  String get keypadShortcutKindValue => 'Introducir un valor';

  @override
  String get keypadShortcutKindMultiply =>
      'Multiplicar la puntuación (solo positiva)';

  @override
  String get keypadShortcutKindAdd => 'Sumar a la puntuación';

  @override
  String get keypadShortcutAmount => 'Número';

  @override
  String get keypadShortcutLabel => 'Texto de la tecla (opcional)';

  @override
  String keypadShortcutAddRange(int min, int max) {
    return 'Un número entero entre $min y $max, distinto de 0';
  }

  @override
  String keypadShortcutAmountRange(int min, int max) {
    return 'Un número entero entre $min y $max';
  }

  @override
  String get appearance => 'Apariencia';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String get screen => 'Pantalla';

  @override
  String get keepScreenAwake => 'Mantener pantalla activa';

  @override
  String get keepScreenAwakeDescription =>
      'Evita que la pantalla se apague durante un juego';

  @override
  String get backup => 'Respaldo';

  @override
  String get exportDatabase => 'Exportar base de datos';

  @override
  String get exportDatabaseDescription =>
      'Guarda todos tus juegos en un archivo';

  @override
  String get databaseExportedTo => 'Base de datos exportada a:';

  @override
  String get errorDuringExport => 'Error durante la exportación:';

  @override
  String get importDatabase => 'Importar base de datos';

  @override
  String get importDatabaseDescription =>
      'Restaura tus juegos desde un archivo de respaldo';

  @override
  String get confirmation => 'Confirmación';

  @override
  String get importWarning =>
      'La importación reemplazará todos tus datos actuales. Se creará un respaldo automático antes de importar.\n\n¿Deseas continuar?';

  @override
  String get import => 'Importar';

  @override
  String get databaseImportedSuccessfully =>
      'Base de datos importada exitosamente';

  @override
  String get importSuccessful => 'Importación exitosa';

  @override
  String get importSuccessMessage =>
      'La base de datos se ha importado exitosamente.\n\nLa aplicación se cerrará ahora. Por favor ábrela de nuevo para ver los nuevos datos.';

  @override
  String get ok => 'Aceptar';

  @override
  String get errorDuringImport => 'Error durante la importación:';

  @override
  String get noPlayers => 'Sin jugadores';

  @override
  String get playersAppearMessage =>
      'Los jugadores aparecerán aquí una vez\nque hayas creado juegos';

  @override
  String gamesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count juegos',
      one: '1 juego',
      zero: '0 juegos',
    );
    return '$_temp0';
  }

  @override
  String winsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count victorias',
      one: '1 victoria',
      zero: '0 victorias',
    );
    return '$_temp0';
  }

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get renamePlayer => 'Renombrar jugador';

  @override
  String get newName => 'Nuevo nombre';

  @override
  String playerRenamedTo(String name) {
    return 'Jugador renombrado a \"$name\"';
  }

  @override
  String get deletePlayer => 'Eliminar jugador';

  @override
  String confirmDeletePlayer(String name, int count) {
    return '¿Realmente deseas eliminar a \"$name\"?\n\nEste jugador será eliminado de todos los $count juego(s).';
  }

  @override
  String playerDeleted(String name) {
    return 'Jugador \"$name\" eliminado';
  }

  @override
  String get chooseColor => 'Elegir un color';

  @override
  String get noGameTypes => 'Sin tipos de juego';

  @override
  String get edit => 'Editar';

  @override
  String get newType => 'Nuevo tipo';

  @override
  String get editType => 'Editar tipo';

  @override
  String get newGameType => 'Nuevo tipo de juego';

  @override
  String get gameTypeName => 'Nombre del tipo de juego';

  @override
  String get icon => 'Ícono:';

  @override
  String get color => 'Color:';

  @override
  String get chooseIcon => 'Elegir un ícono';

  @override
  String get nameIsRequired => 'El nombre es obligatorio';

  @override
  String get create => 'Crear';

  @override
  String get ranking => 'Clasificación';

  @override
  String get noCurrentGame => 'No hay juego actual';

  @override
  String get noScoresRecorded => 'No hay puntuaciones registradas';

  @override
  String get playerStatistics => 'Estadísticas del Jugador';

  @override
  String get noStatisticsAvailable => 'No hay estadísticas disponibles';

  @override
  String get gamesPlayed => 'Juegos jugados';

  @override
  String get wins => 'Victorias';

  @override
  String get winRate => 'Tasa de victorias';

  @override
  String get byGameType => 'Por tipo de juego';

  @override
  String get rate => 'Tasa';

  @override
  String version(String version) {
    return 'Versión $version';
  }

  @override
  String get appDescription =>
      'Aplicación de gestión de puntuaciones para tus sesiones de juego por Vincent Moreau';

  @override
  String get features => 'Características';

  @override
  String get featureDifferentGameTypes => 'Diferentes tipos de juego';

  @override
  String get featurePlayerManagement => 'Gestión de jugadores';

  @override
  String get featureDetailedStatistics => 'Estadísticas detalladas';

  @override
  String get featureCustomization => 'Personalización';

  @override
  String get featureDarkLightTheme => 'Tema oscuro/claro';

  @override
  String get featureGroupSharing => 'Compartir en grupo';

  @override
  String get featureGameAnalysis => 'Análisis de partidas con IA';

  @override
  String get rateApp => 'Valorar CountScore';

  @override
  String get search => 'Buscar';

  @override
  String get newPlayerName => 'Nombre del nuevo jugador';

  @override
  String get noPlayersFound => 'No se encontraron jugadores';

  @override
  String get close => 'Cerrar';

  @override
  String get playerEliminationCondition =>
      'Condición de eliminación del jugador';

  @override
  String get gameOverCondition => 'Condición de fin del juego';

  @override
  String get none => 'Ninguna';

  @override
  String get overThreshold => 'Por encima del umbral';

  @override
  String get underThreshold => 'Por debajo del umbral';

  @override
  String get firstPlayerOver => 'Primer jugador en alcanzar';

  @override
  String get firstPlayerUnder => 'Primer jugador por debajo';

  @override
  String get lastPlayerOver => 'Último jugador en juego (los demás por encima)';

  @override
  String get lastPlayerUnder =>
      'Último jugador en juego (los demás por debajo)';

  @override
  String get threshold => 'Umbral';

  @override
  String get conditionType => 'Tipo de condición';

  @override
  String get continuePlay => 'Continuar jugando';

  @override
  String gameEndWinner(String name) {
    return 'Gana $name';
  }

  @override
  String gameEndTie(String names) {
    return 'Empate: $names';
  }

  @override
  String gameEndRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rondas',
      one: '$count ronda',
    );
    return '$_temp0';
  }

  @override
  String get gameEndLowestWins => 'gana la puntuación más baja';

  @override
  String get gameEndHighestWins => 'gana la puntuación más alta';

  @override
  String get gameEndAnalysis => 'Análisis';

  @override
  String get gameEndResults => 'Resultados';

  @override
  String get rankingEliminationNote =>
      'Clasificación por orden de eliminación: quien cae más tarde queda por delante, sea cual sea el total.';

  @override
  String get endGame => 'Terminar juego';

  @override
  String get reopenGame => 'Reabrir juego';

  @override
  String get gameFinished => 'Finalizado';

  @override
  String get undo => 'Deshacer';

  @override
  String get gameReopened => 'Partida reabierta';

  @override
  String get comment => 'Comentario';

  @override
  String get enterComment => 'Escribir un comentario';

  @override
  String get analyzeGame => 'Analizar partida';

  @override
  String get analysisTitle => 'Análisis de la partida';

  @override
  String get analysisStyle => 'Estilo de análisis';

  @override
  String get analysisStyleProfessor => 'El profesor';

  @override
  String get analysisStyleCommentator => 'El comentarista deportivo';

  @override
  String get analysisStyleDocumentary => 'El documental de naturaleza';

  @override
  String get analysisStyleNoir => 'El detective';

  @override
  String get analysisStyleBard => 'El bardo';

  @override
  String get analysisStyleCoach => 'El entrenador';

  @override
  String get analysisStyleConsultant => 'El consultor';

  @override
  String get analysisStyleAstrologer => 'El astrólogo';

  @override
  String get analysisStyleRealityTv => 'El reality';

  @override
  String get generatingAnalysis => 'Generando análisis…';

  @override
  String get generateAnalysis => 'Generar análisis';

  @override
  String get regenerateAnalysis => 'Regenerar análisis';

  @override
  String get deleteAnalysis => 'Eliminar análisis';

  @override
  String get confirmRegenerateAnalysis =>
      '¿Regenerar? El análisis actual será reemplazado.';

  @override
  String get confirmDeleteAnalysis => '¿Eliminar el análisis de esta partida?';

  @override
  String get analysisError => 'Error al generar el análisis';

  @override
  String get analysisErrorUnavailable =>
      'El servidor de análisis no está disponible temporalmente. Inténtelo más tarde.';

  @override
  String get analysisErrorGroupBudget =>
      'Tu grupo ha agotado su presupuesto de análisis de este mes. Se renueva a principios del mes que viene.';

  @override
  String analysisErrorWeeklyLimit(String date) {
    return 'Tu grupo ha alcanzado su límite semanal de análisis. Disponible de nuevo el $date.';
  }

  @override
  String get analysisStyleGroupDefault =>
      'Ningún estilo elegido: esta partida compartida se analiza con el estilo y el idioma del grupo.';

  @override
  String analysisErrorStatus(int status) {
    return 'Error al generar el análisis (HTTP $status)';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String analysisGeneratedAt(String date) {
    return 'Generado el $date';
  }

  @override
  String get serverSection => 'Servidor';

  @override
  String get backendUrlLabel => 'URL del servidor';

  @override
  String get backendUrlHint => 'https://countscore.example.com';

  @override
  String get backendUrlDescription =>
      'Las funciones conectadas necesitan un servidor de CountScore: usa el servidor público o introduce aquí la dirección de uno que alojes tú (carpeta backend/). Sin servidor, ningún dato sale de este dispositivo.';

  @override
  String get backendNotConfigured => 'Ningún servidor configurado';

  @override
  String get serverConsentTitle => '¿Usar el servidor público de CountScore?';

  @override
  String serverConsentBody(String server) {
    return 'Los grupos, la sincronización y el análisis con IA pasan por un servidor. CountScore ofrece uno público: $server, gestionado por el desarrollador de CountScore y accesible a través de Cloudflare. Si aceptas, este dispositivo le envía las partidas que compartes o mandas analizar —nombres de partida y de jugadores, puntuaciones, comentarios de ronda y, para un análisis, las 10 últimas partidas de cada jugador— y tu apodo de grupo. Un análisis con IA lo redacta el proveedor de IA al que llama el servidor. Todavía no se ha enviado nada.';
  }

  @override
  String get serverConsentLimits =>
      'Gratis, con límites: cada grupo dispone de unos pocos análisis con IA por semana. Puedes cambiar a tu propio servidor, o desactivarlo, en cualquier momento en Ajustes.';

  @override
  String get serverConsentAccept => 'Aceptar y continuar';

  @override
  String get serverConsentDecline => 'Ahora no';

  @override
  String get useDefaultServer => 'Usar el servidor público';

  @override
  String get backendUrlInvalid =>
      'Dirección no válida. Introduce una URL completa, por ejemplo https://countscore.example.com';

  @override
  String get backendUrlInsecure =>
      'http:// solo se acepta en una red local. Usa https:// para un servidor público.';

  @override
  String get testConnection => 'Probar la conexión';

  @override
  String get connectionOk => 'El servidor responde';

  @override
  String get connectionFailed => 'El servidor no responde';

  @override
  String get serverUrlSaved => 'Servidor guardado';

  @override
  String get analysisRequiresBackend =>
      'Este análisis requiere un servidor. Configura uno en los ajustes.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get serverUrlCleared => 'Servidor borrado';

  @override
  String get groupSection => 'Grupo';

  @override
  String get groupDescription =>
      'Comparte partidas con los demás dispositivos del grupo. Las partidas compartidas, sus jugadores, puntuaciones, comentarios y análisis se envían a tu servidor; las demás partidas se quedan en este dispositivo.';

  @override
  String get groupNeedsServer => 'Primero configura un servidor arriba.';

  @override
  String get groupCreate => 'Crear un grupo';

  @override
  String get groupJoin => 'Unirse a un grupo';

  @override
  String get groupNameLabel => 'Nombre del grupo';

  @override
  String get groupNicknameLabel => 'Tu apodo';

  @override
  String get groupNicknameHint => 'Los demás miembros del grupo lo verán';

  @override
  String groupNicknameCurrent(String nickname) {
    return 'Tu apodo: $nickname';
  }

  @override
  String get groupNicknameEdit => 'Cambiar tu apodo';

  @override
  String get shareTokenLabel => 'Código de invitación';

  @override
  String get shareTokenHint =>
      'Pega el código que te envió un miembro del grupo';

  @override
  String get shareTokenExplain =>
      'Envía este código a los dispositivos que deban unirse al grupo. Cualquiera que lo tenga puede unirse.';

  @override
  String get shareTokenCopy => 'Copiar código';

  @override
  String get shareTokenCopied => 'Código copiado';

  @override
  String get shareTokenRotate => 'Nuevo código';

  @override
  String get shareTokenRotateConfirm =>
      'El código anterior dejará de servir para unirse. Los dispositivos que ya están en el grupo no se ven afectados.';

  @override
  String get groupLeave => 'Salir del grupo';

  @override
  String get groupLeft => 'Has salido del grupo';

  @override
  String get groupJoined => 'Te has unido al grupo';

  @override
  String get syncNow => 'Sincronizar';

  @override
  String syncStatusIdle(String time) {
    return 'Sincronizado a las $time';
  }

  @override
  String get syncStatusSyncing => 'Sincronizando…';

  @override
  String get syncStatusOffline =>
      'Servidor inaccesible: los cambios se enviarán más tarde';

  @override
  String get syncStatusUnauthorized =>
      'El servidor ya no acepta este dispositivo. Sal del grupo y vuelve a unirte.';

  @override
  String get syncStatusError => 'Error del servidor durante la sincronización';

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes',
      one: '1 cambio pendiente',
    );
    return '$_temp0';
  }

  @override
  String syncRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios rechazados por el servidor',
      one: '1 cambio rechazado por el servidor',
    );
    return '$_temp0';
  }

  @override
  String get groupErrorUnknownToken =>
      'Código de invitación desconocido o reemplazado';

  @override
  String get groupErrorRateLimited =>
      'Demasiados intentos. Vuelve a intentarlo en un minuto.';

  @override
  String get groupErrorUnreachable => 'Servidor inaccesible';

  @override
  String get groupErrorServer => 'Error del servidor';

  @override
  String get shareWithGroup => 'Compartir con el grupo';

  @override
  String shareWithGroupSubtitle(String name) {
    return 'Los dispositivos de $name verán y editarán esta partida';
  }

  @override
  String shareGameConfirm(String name) {
    return 'La partida, sus jugadores, puntuaciones y comentarios se enviarán a $name. No se puede deshacer.';
  }

  @override
  String get gameSharedDone => 'Partida compartida con el grupo';

  @override
  String get gameSharedBadge => 'Partida compartida';

  @override
  String invalidPlayerNamesForSync(String names) {
    return 'Estos nombres no se pueden compartir: $names. Usa letras, dígitos, espacios, guiones, apóstrofos o puntos (32 caracteres como máximo).';
  }

  @override
  String roundRenumbered(int number) {
    return 'Esa ronda ya se había introducido en otro dispositivo, así que pasa a ser la ronda $number.';
  }

  @override
  String gameDeletedElsewhere(String name) {
    return 'La partida «$name» se eliminó en otro dispositivo';
  }

  @override
  String get groupDevices => 'Dispositivos';

  @override
  String get groupDevicesExplain =>
      'Aquí puedes quitar del grupo un teléfono perdido o vendido.';

  @override
  String get groupDeviceThisOne => 'Este dispositivo';

  @override
  String groupDeviceLastSeen(String date) {
    return 'Visto por última vez: $date';
  }

  @override
  String get groupDeviceRevoke => 'Quitar';

  @override
  String groupDeviceRevokeConfirm(String label) {
    return '¿Quitar «$label» del grupo? Dejará de sincronizar. El código de invitación también cambia: los miembros conservan el acceso, pero habrá que compartir el nuevo código para invitar a alguien.';
  }

  @override
  String groupDeviceRevoked(String label) {
    return '«$label» se ha quitado. El código de invitación ha cambiado.';
  }

  @override
  String get reportCommentary => 'Denunciar este comentario';

  @override
  String get reportCommentarySubject =>
      'CountScore — denuncia de un comentario de IA';

  @override
  String reportCommentaryBody(String reference, String commentary) {
    return '¿Qué problema tiene este comentario generado por IA?\n\n\n---\nReferencia: $reference\nComentario:\n$commentary';
  }

  @override
  String reportCommentaryNoMailApp(String email) {
    return 'No se encontró ninguna aplicación de correo. Escribe a $email para denunciar este comentario.';
  }

  @override
  String get gameRulesTitle => 'Reglas del juego';

  @override
  String get gameRulesInApp => 'En CountScore';

  @override
  String get gameRulesSection => 'Las reglas';

  @override
  String get gameRulesNoElimination => 'Sin eliminación durante la partida';

  @override
  String gameRulesEliminationOver(int threshold) {
    return 'Un jugador queda eliminado al superar los $threshold puntos';
  }

  @override
  String gameRulesEliminationUnder(int threshold) {
    return 'Un jugador queda eliminado por debajo de $threshold puntos';
  }

  @override
  String gameRulesEndFirstOver(int threshold) {
    return 'La partida termina en cuanto un jugador alcanza los $threshold puntos';
  }

  @override
  String gameRulesEndFirstUnder(int threshold) {
    return 'La partida termina en cuanto un jugador baja de $threshold puntos';
  }

  @override
  String gameRulesEndLastOver(int threshold) {
    return 'La partida termina cuando todos los jugadores menos uno superan los $threshold puntos';
  }

  @override
  String gameRulesEndLastUnder(int threshold) {
    return 'La partida termina cuando todos los jugadores menos uno bajan de $threshold puntos';
  }

  @override
  String get gameRulesNoEnd =>
      'Sin final automático: tú decides cuándo termina la partida';

  @override
  String get gameRulesEmptyTitle => 'Todavía no hay reglas';

  @override
  String get gameRulesEmptyHint =>
      'Anota cómo cuenta los puntos tu mesa: así todos tendréis la misma versión.';

  @override
  String get gameRulesWrite => 'Escribir las reglas';

  @override
  String get gameRulesEditTitle => 'Editar las reglas';

  @override
  String get gameRulesEditorHint =>
      'Las reglas de tu mesa. Se admite Markdown.';

  @override
  String get gameRulesFromGroup => 'Reglas de tu grupo';

  @override
  String get gameRulesRestoreDefault => 'Restaurar las reglas originales';

  @override
  String get gameRulesSaved => 'Reglas guardadas';

  @override
  String get gameRulesRestored => 'Reglas originales restauradas';

  @override
  String get gameRulesDisclaimer =>
      'Resumen redactado para CountScore a partir de las reglas tal como se juegan habitualmente. Los nombres de los juegos pertenecen a sus propietarios y se citan solo de forma descriptiva.';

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
  String get gameTypeNameOther => 'Otro';

  @override
  String get gameTypeNameOtherSortKey => 'Otro';

  @override
  String get gameTypeNameSkyjo => 'Skyjo';

  @override
  String get gameTypeNameSkyjoSortKey => 'Skyjo';

  @override
  String get gameTypeNamePresident => 'Presidente';

  @override
  String get gameTypeNamePresidentSortKey => 'Presidente';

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
  String get gameTypeNameRami => 'Rummy';

  @override
  String get gameTypeNameRamiSortKey => 'Rummy';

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
  String get gameTypeNameSixNimmt => '¡Toma 6!';

  @override
  String get gameTypeNameSixNimmtSortKey => '¡Toma 6!';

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
  String get groupDeviceOwner => 'Propietario';

  @override
  String get groupDeviceMakeOwner => 'Hacer propietario';

  @override
  String groupDeviceMakeOwnerConfirm(String label) {
    return '¿Ceder el grupo a «$label»? Este dispositivo ya no podrá quitar dispositivos ni cambiar el código de invitación.';
  }

  @override
  String groupDeviceOwnerChanged(String label) {
    return '«$label» es ahora el propietario del grupo.';
  }

  @override
  String get groupDevicesExplainMember =>
      'Solo el propietario del grupo puede quitar un dispositivo o cambiar el código de invitación.';

  @override
  String get groupErrorNotOwner =>
      'Solo el propietario del grupo puede hacerlo';

  @override
  String get whoStarts => '¿Quién empieza?';

  @override
  String get whoStartsAgain => 'Sortear de nuevo';

  @override
  String get diceRoller => 'Tirar los dados';

  @override
  String get diceCount => 'Número de dados';

  @override
  String get diceRollAgain => 'Volver a tirar';

  @override
  String diceTotal(int total) {
    return 'Suma: $total';
  }

  @override
  String get resumeGame => 'Reanudar';

  @override
  String get recentGames => 'Recientes';

  @override
  String get gameInProgress => 'En curso';

  @override
  String roundNumber(int number) {
    return 'ronda $number';
  }

  @override
  String gameLeader(String name, String score) {
    return '$name va en cabeza · $score';
  }

  @override
  String gameWonBy(String name) {
    return 'Ganada por $name';
  }

  @override
  String boardRank(int rank) {
    String _temp0 = intl.Intl.pluralLogic(
      rank,
      locale: localeName,
      other: '$rank.º',
      one: '$rank.º',
    );
    return '$_temp0';
  }

  @override
  String get boardViewRows => 'Una fila por jugador';

  @override
  String get boardViewLanes => 'Una columna por jugador';

  @override
  String get boardSeatOrder => 'Orden de juego';

  @override
  String boardRoundShort(int number) {
    return 'M$number';
  }

  @override
  String get boardPlayer => 'Jugador';

  @override
  String get boardTotal => 'Puntos';

  @override
  String get boardLeader => 'En cabeza';

  @override
  String get groupSettingsTitle => 'Comentarios y consumo';

  @override
  String get groupSettingsDescription =>
      'El estilo y el idioma de los comentarios que el servidor escribe para las partidas del grupo. Cualquier miembro puede cambiarlos.';

  @override
  String get groupCommentStyle => 'Estilo de los comentarios';

  @override
  String get groupCommentStyleNarrative => 'Narrativo';

  @override
  String get groupCommentStyleHumorous => 'Humorístico';

  @override
  String get groupCommentStyleAnalytical => 'Analítico';

  @override
  String get groupCommentLanguage => 'Idioma de los comentarios';

  @override
  String get groupSettingsSaved => 'Ajustes del grupo guardados';

  @override
  String get groupUsageTitle => 'Consumo del LLM este mes';

  @override
  String groupUsageAmount(String used, String budget) {
    return '$used gastados de $budget';
  }

  @override
  String groupUsageResets(String date) {
    return 'Se reinicia el $date';
  }

  @override
  String get statsBestWinRate => 'Mejor porcentaje de victorias';

  @override
  String statsWinsOutOfGames(int wins, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      wins,
      locale: localeName,
      other: '$wins victorias de $games',
      one: '$wins victoria de $games',
      zero: 'Ninguna victoria de $games',
    );
    return '$_temp0';
  }

  @override
  String get statsColumnPlayer => 'Jugador';

  @override
  String get statsColumnGames => 'Partidas';

  @override
  String statsUnranked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas · aún sin clasificar',
      one: '$count partida · aún sin clasificar',
    );
    return '$_temp0';
  }

  @override
  String statsLeaderboardFooter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Clasificación a partir de $count partidas terminadas. Toca un jugador para ver su ficha.',
      one:
          'Clasificación a partir de $count partida terminada. Toca un jugador para ver su ficha.',
    );
    return '$_temp0';
  }

  @override
  String statsGamesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'partidas',
      one: 'partida',
    );
    return '$_temp0';
  }

  @override
  String statsWinsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'victorias',
      one: 'victoria',
    );
    return '$_temp0';
  }

  @override
  String get statsAverageRank => 'puesto medio';

  @override
  String statsRankChartTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puesto, últimas $count partidas',
      one: 'Puesto, última partida',
    );
    return '$_temp0';
  }

  @override
  String get statsTrendImproving => 'mejorando';

  @override
  String get statsTrendDeclining => 'en retroceso';

  @override
  String get statsTrendSteady => 'estable';

  @override
  String statsRankOrdinal(String rank) {
    return '$rank.º';
  }

  @override
  String statsWinStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha: $count victorias',
      one: 'Racha: $count victoria',
      zero: 'Sin racha en curso',
    );
    return '$_temp0';
  }

  @override
  String statsRecord(String total) {
    return 'Récord: $total';
  }

  @override
  String statsOnGameType(String gameType) {
    return 'En $gameType';
  }

  @override
  String get statsAverageTotal => 'Total final medio';

  @override
  String get statsBestTotal => 'Mejor total final';

  @override
  String get statsMostBeaten => 'Rival más derrotado';

  @override
  String get statsOpenPlayerCard => 'ver la ficha';

  @override
  String get shareResult => 'Compartir el resultado';

  @override
  String get shareAnalysis => 'Compartir el análisis';

  @override
  String shareResultSubject(String gameName) {
    return 'Resultado: $gameName';
  }

  @override
  String shareResultTitle(String date) {
    return 'Partida del $date';
  }

  @override
  String shareResultStanding(int rank, String name, int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points puntos',
      one: '$points punto',
    );
    return '$rank. $name — $_temp0';
  }

  @override
  String shareResultFooter(String appName, String url) {
    return 'Puntuaciones llevadas con $appName: $url';
  }

  @override
  String get shareFailed => 'No se pudo abrir el menú para compartir';

  @override
  String get newGameNameLabel => 'Nombre';

  @override
  String get newGameGameLabel => 'Juego';

  @override
  String newGameAllGames(int count) {
    return 'Todos los juegos ($count)';
  }

  @override
  String get newGamePlayersLabel => 'Jugadores · orden de juego';

  @override
  String get newGameDragToReorder => 'arrastra para reordenar';

  @override
  String get newGameDealer => 'reparte';

  @override
  String get newGameAddPlayer => 'Añadir un jugador';

  @override
  String newGameStart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empezar · $count jugadores',
      one: 'Empezar · 1 jugador',
      zero: 'Empezar',
    );
    return '$_temp0';
  }

  @override
  String get whoIsPlayingTitle => '¿Quién juega?';

  @override
  String get whoIsPlayingSearchHint => 'Nombre, o jugador nuevo';

  @override
  String get whoIsPlayingFrequent => 'Juega a menudo contigo';

  @override
  String whoIsPlayingSameAs(String gameName) {
    return 'Los mismos jugadores que «$gameName»';
  }

  @override
  String whoIsPlayingCreate(String name) {
    return 'Crear «$name»';
  }

  @override
  String whoIsPlayingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count jugadores',
      one: 'Añadir 1 jugador',
      zero: 'Listo',
    );
    return '$_temp0';
  }

  @override
  String defaultGameName(int number) {
    return 'Partida $number';
  }

  @override
  String get pwaUpdateReady => 'Hay una nueva versión de CountScore lista';

  @override
  String get pwaUpdateReload => 'Recargar';

  @override
  String get appUpdateAvailable =>
      'Hay una nueva versión de CountScore disponible';

  @override
  String get appUpdateDownload => 'Actualizar';

  @override
  String get appUpdateDownloaded =>
      'La nueva versión de CountScore se ha descargado';

  @override
  String get appUpdateRestart => 'Reiniciar';

  @override
  String get thresholdIsRequired => 'Se requiere un umbral para esta condición';

  @override
  String thresholdTooLarge(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'El umbral no puede exceder $maxString';
  }

  @override
  String get deletionImpossible => 'Eliminación imposible';

  @override
  String gameTypeInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count juegos usan este tipo: no se pueden eliminar.',
      one: '1 juego usa este tipo: no se puede eliminar.',
    );
    return '$_temp0';
  }

  @override
  String confirmDeleteGameType(String name) {
    return '¿Realmente deseas eliminar el tipo de juego \"$name\"?';
  }

  @override
  String get winDirectionChangeTitle => '¿Invertir quién gana?';

  @override
  String winDirectionChangeWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'La clasificación de $count juegos terminados de este tipo se invertirá: sus ganadores serán los últimos.',
      one: 'La clasificación de 1 juego terminado de este tipo se invertirá: su ganador será el último.',
    );
    return '$_temp0';
  }

  @override
  String get winDirectionContradiction =>
      'La condición de final del juego recompensa lo opuesto del ganador elegido. Una regla de la casa podría quererlo así.';

  @override
  String get rulesOutOfDateTitle => '¿Actualizar las reglas?';

  @override
  String get rulesOutOfDateMessage =>
      'Las reglas de este tipo aún describen la condición anterior.';

  @override
  String get later => 'Más tarde';

  @override
  String get currentIcon => 'Icono actual';

  @override
  String get currentColor => 'Color actual';

  @override
  String get groupDeviceClaimOwner => 'Asumir la propiedad';

  @override
  String groupDeviceClaimOwnerConfirm(String label) {
    return '«$label» es el propietario del grupo, pero hace mucho que no da señales. ¿Asumir la propiedad en este dispositivo?';
  }

  @override
  String get groupDeviceOwnerClaimed =>
      'Este dispositivo es ahora el propietario del grupo.';

  @override
  String get groupErrorOwnerActive =>
      'El propietario del grupo ha dado señales hace poco: no se puede asumir la propiedad.';

  @override
  String groupErrorTooManyGroups(int max) {
    return 'Este dispositivo ya está en el número máximo de grupos ($max). Sal primero de uno.';
  }

  @override
  String get groupCreatedOwnerExplain =>
      'Grupo creado. Este dispositivo es su propietario; el rol puede cederse a otro en Dispositivos.';

  @override
  String get boardEliminated => 'Eliminado';

  @override
  String get soundsSection => 'Sonidos';

  @override
  String get gameSounds => 'Sonidos del juego';

  @override
  String get gameSoundsDescription =>
      'Un sonido cuando un jugador queda eliminado, cuando se gana la partida y al terminar el temporizador';

  @override
  String get turnTimer => 'Temporizador de turno';

  @override
  String get turnTimerLess => 'Menos tiempo';

  @override
  String get turnTimerMore => 'Más tiempo';

  @override
  String get turnTimerStart => 'Iniciar';

  @override
  String get turnTimerPause => 'Pausar';

  @override
  String get turnTimerReset => 'Reiniciar';

  @override
  String get turnTimerTimeUp => '¡Se acabó el tiempo!';

  @override
  String get configShareOpen => 'Compartir por código QR';

  @override
  String get configShareTitle => 'Compartir esta configuración';

  @override
  String get configShareExplainServer =>
      'Escanea este código con otro teléfono para configurarlo con el mismo servidor.';

  @override
  String configShareExplainGroup(String name) {
    return 'Escanea este código con otro teléfono para configurarlo con el mismo servidor y unirse al grupo $name. Contiene el código de invitación del grupo: muéstraselo solo a las personas que deseas que se unan al grupo.';
  }

  @override
  String get configShareWebAppLabel => 'Dirección de la aplicación web';

  @override
  String get configShareWebAppHelper =>
      'La dirección donde tu servidor sirve la aplicación web CountScore, por ejemplo https://countscore.example.com/countscore. El código abre esta página.';

  @override
  String get configShareWebAppNeeded =>
      'Introduce la dirección de la aplicación web para mostrar el código.';

  @override
  String get configShareQrLabel => 'Código QR del enlace de configuración';

  @override
  String get configShareCopyLink => 'Copiar enlace';

  @override
  String get configShareLinkCopied => 'Enlace copiado';

  @override
  String get configShareTooLong =>
      'Este enlace es demasiado largo para caber en un código QR. Usa «Copiar enlace».';

  @override
  String get replaceConfigTitle => '¿Reemplazar la configuración?';

  @override
  String replaceConfigCurrent(String value) {
    return 'Actual: $value';
  }

  @override
  String replaceConfigNew(String value) {
    return 'Nuevo: $value';
  }

  @override
  String replaceConfigInvite(String code) {
    return 'código de invitación $code';
  }

  @override
  String get replaceConfigConfirm => 'Reemplazar';

  @override
  String replaceConfigUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count cambios de este dispositivo aún no han alcanzado el grupo. Si te vas ahora, el grupo nunca los recibirá.',
      one: '1 cambio de este dispositivo aún no ha alcanzado el grupo. Si te vas ahora, el grupo nunca lo recibirá.',
    );
    return '$_temp0';
  }

  @override
  String get replaceConfigLeaveAnyway => 'Salir de todas formas';

  @override
  String get replaceConfigDone => 'Configuración reemplazada';

  @override
  String get replaceConfigUnchanged =>
      'Este dispositivo ya utiliza esta configuración';

  @override
  String get joinLinkHandOverMessage =>
      'Este enlace puede abrirse en la aplicación CountScore para Android. Si no está instalada, se abre Play Store en su lugar.';

  @override
  String get joinLinkOpenInApp => 'Abrir en la aplicación';

  @override
  String get joinLinkContinueHere => 'Continuar en el navegador';

  @override
  String get gameTypeMaxRounds => 'Número máximo de rondas';

  @override
  String get gameTypeMaxRoundsHelper => 'Déjalo vacío para no poner límite';

  @override
  String gameTypeMaxRoundsRange(int min, int max) {
    return 'Entre $min y $max rondas';
  }

  @override
  String gameRulesEndMaxRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La partida termina tras $count rondas',
      one: 'La partida termina tras $count ronda',
    );
    return '$_temp0';
  }

  @override
  String gameRulesEndOrMaxRounds(String condition, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$condition, o tras $count rondas',
      one: '$condition, o tras $count ronda',
    );
    return '$_temp0';
  }

  @override
  String boardRoundProgress(int current, int total) {
    return 'Ronda $current de $total';
  }

  @override
  String get gameTypeNameChouineurs => 'Chouineurs';

  @override
  String get gameTypeNameChouineursSortKey => 'Chouineurs';

  @override
  String get groupsSection => 'Grupos';

  @override
  String groupsMaxReached(int max) {
    return 'Número máximo de grupos alcanzado ($max): sal de uno para crear o unirte a otro.';
  }

  @override
  String groupLeaveConfirmNamed(String name) {
    return 'Este dispositivo sale del grupo $name. Sus partidas compartidas se quedan en este dispositivo, pero dejarán de sincronizarse. Tus otros grupos no cambian.';
  }

  @override
  String clearServerLeavesGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Borrar el servidor hace salir de los $count grupos. Las partidas compartidas se quedan en este dispositivo.',
      one: 'Borrar el servidor hace salir del grupo. Las partidas compartidas se quedan en este dispositivo.',
    );
    return '$_temp0';
  }

  @override
  String replaceConfigLeavesGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Este dispositivo saldrá de estos $count grupos (sus partidas se quedan en este dispositivo):',
      one: 'Este dispositivo saldrá de este grupo (sus partidas se quedan en este dispositivo):',
    );
    return '$_temp0';
  }

  @override
  String get joinGroupTooTitle => '¿Unirse también a este grupo?';

  @override
  String joinGroupTooBody(String code) {
    return 'Este dispositivo se unirá al grupo del código de invitación $code, en el mismo servidor. Sigue en tus grupos actuales:';
  }

  @override
  String get joinGroupTooConfirm => 'Unirse';

  @override
  String joinLinkAlreadyMember(String name) {
    return 'Este dispositivo ya está en el grupo $name: no cambia nada.';
  }

  @override
  String get newGameShareWith => 'Compartir con';

  @override
  String get newGameLocalOnly => 'Solo este dispositivo';

  @override
  String get newGameLocalSubtitle => 'La partida se queda en este dispositivo.';

  @override
  String get shareGameChooseGroup =>
      '¿Con qué grupo compartir esta partida? La partida, sus jugadores, puntuaciones y comentarios se enviarán allí. No se puede deshacer.';

  @override
  String gameSharedWith(String name) {
    return 'Compartida con $name';
  }
}
