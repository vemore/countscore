// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'CountScore';

  @override
  String get homeTitle => 'Início';

  @override
  String get playersListTitle => 'Lista de Jogadores';

  @override
  String get gameTypesTitle => 'Tipos de Jogo';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String get newGame => 'Novo Jogo';

  @override
  String get noGames => 'Sem jogos';

  @override
  String get noGamesOfThisType => 'Sem jogos deste tipo';

  @override
  String get createFirstGame => 'Crie seu primeiro jogo';

  @override
  String get newWithSamePlayers => 'Novo com os mesmos jogadores';

  @override
  String get playAgain => 'Jogar de novo';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Excluir';

  @override
  String get confirmDeletion => 'Confirmar exclusão';

  @override
  String confirmDeleteGame(String name) {
    return 'Você realmente deseja excluir o jogo \"$name\"?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get renameGame => 'Renomear jogo';

  @override
  String get gameName => 'Nome do jogo';

  @override
  String get save => 'Salvar';

  @override
  String get allGames => 'Todos os jogos';

  @override
  String get filterGames => 'Filtrar partidas';

  @override
  String get applyFilter => 'Aplicar';

  @override
  String get resetFilter => 'Redefinir';

  @override
  String get selectGameType => 'Selecione um tipo de jogo';

  @override
  String get gameType => 'Tipo de jogo';

  @override
  String get loadingGameTypes => 'Carregando tipos de jogo...';

  @override
  String get lowestScoreWins => 'Menor pontuação ganha';

  @override
  String get highestScoreWins => 'Maior pontuação ganha';

  @override
  String get players => 'Jogadores';

  @override
  String get add => 'Adicionar';

  @override
  String get pleaseEnterName => 'Por favor, insira um nome';

  @override
  String get clear => 'Limpar';

  @override
  String get remove => 'Remover';

  @override
  String get game => 'Jogo';

  @override
  String get editGame => 'Editar partida';

  @override
  String get editGameDialogTitle => 'Editar partida';

  @override
  String get removePlayer => 'Remover jogador';

  @override
  String get addPlayerToGame => 'Adicionar jogador';

  @override
  String get warningRemovePlayer =>
      'Atenção! Remover este jogador excluirá todas as suas pontuações desta partida. Esta ação é irreversível.';

  @override
  String confirmRemovePlayer(String playerName) {
    return 'Você realmente deseja remover $playerName desta partida?';
  }

  @override
  String get playerRemoved => 'Jogador removido da partida';

  @override
  String get deleteLastRound => 'Excluir última rodada';

  @override
  String get confirm => 'Confirmar';

  @override
  String get confirmDeleteLastRound => 'Excluir a última rodada?';

  @override
  String get noPlayersInGame => 'Não há jogadores neste jogo';

  @override
  String get round => 'Rodada';

  @override
  String boardRoundButton(int round) {
    return 'Rodada $round';
  }

  @override
  String keypadCaption(String player, int round) {
    return '$player · rodada $round';
  }

  @override
  String keypadCaptionWithPosition(
    String player,
    int round,
    int position,
    int count,
  ) {
    return '$player · rodada $round · $position/$count';
  }

  @override
  String keypadTotalAfter(String total) {
    return 'total depois: $total';
  }

  @override
  String keypadNext(String player) {
    return 'Próximo\n$player';
  }

  @override
  String get keypadValidateRound => 'Validar rodada';

  @override
  String get keypadToggleSign => 'Trocar sinal';

  @override
  String get keypadBackspace => 'Apagar um dígito';

  @override
  String get keypadShortcutTitle => 'Atalho do teclado';

  @override
  String get keypadShortcutKind => 'Tipo de tecla';

  @override
  String get keypadShortcutKindValue => 'Inserir um valor';

  @override
  String get keypadShortcutKindMultiply =>
      'Multiplicar a pontuação (só positiva)';

  @override
  String get keypadShortcutKindAdd => 'Somar à pontuação';

  @override
  String get keypadShortcutAmount => 'Número';

  @override
  String get keypadShortcutLabel => 'Texto da tecla (opcional)';

  @override
  String keypadShortcutAddRange(int min, int max) {
    return 'Um número inteiro entre $min e $max, diferente de 0';
  }

  @override
  String keypadShortcutAmountRange(int min, int max) {
    return 'Um número inteiro entre $min e $max';
  }

  @override
  String get appearance => 'Aparência';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get system => 'Sistema';

  @override
  String get screen => 'Tela';

  @override
  String get keepScreenAwake => 'Manter tela ativa';

  @override
  String get keepScreenAwakeDescription =>
      'Impede que a tela desligue durante um jogo';

  @override
  String get backup => 'Backup';

  @override
  String get exportDatabase => 'Exportar banco de dados';

  @override
  String get exportDatabaseDescription =>
      'Salve todos os seus jogos em um arquivo';

  @override
  String get databaseExportedTo => 'Banco de dados exportado para:';

  @override
  String get errorDuringExport => 'Erro durante a exportação:';

  @override
  String get importDatabase => 'Importar banco de dados';

  @override
  String get importDatabaseDescription =>
      'Restaure seus jogos de um arquivo de backup';

  @override
  String get confirmation => 'Confirmação';

  @override
  String get importWarning =>
      'A importação substituirá todos os seus dados atuais. Um backup automático será criado antes da importação.\n\nDeseja continuar?';

  @override
  String get import => 'Importar';

  @override
  String get databaseImportedSuccessfully =>
      'Banco de dados importado com sucesso';

  @override
  String get importSuccessful => 'Importação bem-sucedida';

  @override
  String get importSuccessMessage =>
      'O banco de dados foi importado com sucesso.\n\nO aplicativo será fechado agora. Por favor, abra-o novamente para ver os novos dados.';

  @override
  String get ok => 'OK';

  @override
  String get errorDuringImport => 'Erro durante a importação:';

  @override
  String get noPlayers => 'Sem jogadores';

  @override
  String get playersAppearMessage =>
      'Os jogadores aparecerão aqui assim que\nvocê criar jogos';

  @override
  String gamesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jogos',
      one: '1 jogo',
      zero: '0 jogos',
    );
    return '$_temp0';
  }

  @override
  String winsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vitórias',
      one: '1 vitória',
      zero: '0 vitórias',
    );
    return '$_temp0';
  }

  @override
  String get changeColor => 'Alterar cor';

  @override
  String get renamePlayer => 'Renomear jogador';

  @override
  String get newName => 'Novo nome';

  @override
  String playerRenamedTo(String name) {
    return 'Jogador renomeado para \"$name\"';
  }

  @override
  String get deletePlayer => 'Excluir jogador';

  @override
  String confirmDeletePlayer(String name, int count) {
    return 'Você realmente deseja excluir \"$name\"?\n\nEste jogador será removido de todos os $count jogo(s).';
  }

  @override
  String playerDeleted(String name) {
    return 'Jogador \"$name\" excluído';
  }

  @override
  String get chooseColor => 'Escolha uma cor';

  @override
  String get noGameTypes => 'Sem tipos de jogo';

  @override
  String get edit => 'Editar';

  @override
  String get newType => 'Novo tipo';

  @override
  String get editType => 'Editar tipo';

  @override
  String get newGameType => 'Novo tipo de jogo';

  @override
  String get gameTypeName => 'Nome do tipo de jogo';

  @override
  String get icon => 'Ícone:';

  @override
  String get color => 'Cor:';

  @override
  String get chooseIcon => 'Escolha um ícone';

  @override
  String get nameIsRequired => 'O nome é obrigatório';

  @override
  String get create => 'Criar';

  @override
  String get ranking => 'Classificação';

  @override
  String get noCurrentGame => 'Nenhum jogo atual';

  @override
  String get noScoresRecorded => 'Nenhuma pontuação registrada';

  @override
  String get playerStatistics => 'Estatísticas do Jogador';

  @override
  String get noStatisticsAvailable => 'Nenhuma estatística disponível';

  @override
  String get gamesPlayed => 'Jogos disputados';

  @override
  String get wins => 'Vitórias';

  @override
  String get winRate => 'Taxa de vitória';

  @override
  String get byGameType => 'Por tipo de jogo';

  @override
  String get rate => 'Taxa';

  @override
  String version(String version) {
    return 'Versão $version';
  }

  @override
  String get appDescription =>
      'Aplicativo de gerenciamento de pontuação para suas sessões de jogo por Vincent Moreau';

  @override
  String get features => 'Recursos';

  @override
  String get featureDifferentGameTypes => 'Diferentes tipos de jogo';

  @override
  String get featurePlayerManagement => 'Gerenciamento de jogadores';

  @override
  String get featureDetailedStatistics => 'Estatísticas detalhadas';

  @override
  String get featureCustomization => 'Personalização';

  @override
  String get featureDarkLightTheme => 'Tema escuro/claro';

  @override
  String get featureGroupSharing => 'Compartilhamento em grupo';

  @override
  String get featureGameAnalysis => 'Análise de partidas por IA';

  @override
  String get rateApp => 'Avaliar o CountScore';

  @override
  String get search => 'Pesquisar';

  @override
  String get newPlayerName => 'Nome do novo jogador';

  @override
  String get noPlayersFound => 'Nenhum jogador encontrado';

  @override
  String get close => 'Fechar';

  @override
  String get playerEliminationCondition => 'Condição de Eliminação do Jogador';

  @override
  String get gameOverCondition => 'Condição de Fim de Jogo';

  @override
  String get none => 'Nenhuma';

  @override
  String get overThreshold => 'Acima do limite';

  @override
  String get underThreshold => 'Abaixo do limite';

  @override
  String get firstPlayerOver => 'Primeiro jogador a atingir';

  @override
  String get firstPlayerUnder => 'Primeiro jogador abaixo';

  @override
  String get lastPlayerOver => 'Último jogador em jogo (os outros acima)';

  @override
  String get lastPlayerUnder => 'Último jogador em jogo (os outros abaixo)';

  @override
  String get threshold => 'Limite';

  @override
  String get conditionType => 'Tipo de Condição';

  @override
  String get continuePlay => 'Continuar Jogando';

  @override
  String gameEndWinner(String name) {
    return '$name vence';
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
      other: '$count rodadas',
      one: '$count rodada',
    );
    return '$_temp0';
  }

  @override
  String get gameEndLowestWins => 'vence a menor pontuação';

  @override
  String get gameEndHighestWins => 'vence a maior pontuação';

  @override
  String get gameEndAnalysis => 'Análise';

  @override
  String get gameEndResults => 'Resultados';

  @override
  String get rankingEliminationNote =>
      'Classificação por ordem de eliminação: quem sai mais tarde fica à frente, independentemente dos totais.';

  @override
  String get endGame => 'Terminar Jogo';

  @override
  String get reopenGame => 'Reabrir jogo';

  @override
  String get gameFinished => 'Terminado';

  @override
  String get undo => 'Desfazer';

  @override
  String get gameReopened => 'Partida reaberta';

  @override
  String get comment => 'Comentário';

  @override
  String get enterComment => 'Escrever um comentário';

  @override
  String get analyzeGame => 'Analisar partida';

  @override
  String get analysisTitle => 'Análise da partida';

  @override
  String get analysisStyle => 'Estilo de análise';

  @override
  String get analysisStyleProfessor => 'O professor';

  @override
  String get analysisStyleCommentator => 'O narrador esportivo';

  @override
  String get analysisStyleDocumentary => 'O documentário de natureza';

  @override
  String get analysisStyleNoir => 'O detetive';

  @override
  String get analysisStyleBard => 'O bardo';

  @override
  String get analysisStyleCoach => 'O treinador';

  @override
  String get analysisStyleConsultant => 'O consultor';

  @override
  String get analysisStyleAstrologer => 'O astrólogo';

  @override
  String get analysisStyleRealityTv => 'O reality show';

  @override
  String get generatingAnalysis => 'Gerando análise…';

  @override
  String get generateAnalysis => 'Gerar análise';

  @override
  String get regenerateAnalysis => 'Regenerar análise';

  @override
  String get deleteAnalysis => 'Excluir análise';

  @override
  String get confirmRegenerateAnalysis =>
      'Regenerar? A análise atual será substituída.';

  @override
  String get confirmDeleteAnalysis => 'Excluir a análise desta partida?';

  @override
  String get analysisError => 'Falha ao gerar a análise';

  @override
  String get analysisErrorUnavailable =>
      'O servidor de análise está temporariamente indisponível. Tente novamente mais tarde.';

  @override
  String get analysisErrorGroupBudget =>
      'O seu grupo esgotou o orçamento de análises deste mês. É renovado no início do próximo mês.';

  @override
  String analysisErrorWeeklyLimit(String date) {
    return 'O seu grupo atingiu o limite semanal de análises. Disponível novamente a $date.';
  }

  @override
  String get analysisStyleGroupDefault =>
      'Nenhum estilo escolhido: este jogo partilhado é analisado no estilo e no idioma do grupo.';

  @override
  String analysisErrorStatus(int status) {
    return 'Falha ao gerar a análise (HTTP $status)';
  }

  @override
  String get retry => 'Tentar novamente';

  @override
  String analysisGeneratedAt(String date) {
    return 'Gerado em $date';
  }

  @override
  String get serverSection => 'Servidor';

  @override
  String get backendUrlLabel => 'URL do servidor';

  @override
  String get backendUrlHint => 'https://countscore.example.com';

  @override
  String get backendUrlDescription =>
      'As funções ligadas precisam de um servidor CountScore: use o servidor público ou introduza aqui o endereço de um servidor que aloje (pasta backend/). Sem servidor, nenhum dado sai deste dispositivo.';

  @override
  String get backendNotConfigured => 'Nenhum servidor configurado';

  @override
  String get serverConsentTitle => 'Usar o servidor público do CountScore?';

  @override
  String serverConsentBody(String server) {
    return 'Grupos, sincronização e análise por IA passam por um servidor. O CountScore oferece um público: $server, gerido pelo programador do CountScore e acedido através da Cloudflare. Se aceitar, este dispositivo envia-lhe os jogos que partilha ou manda analisar — nomes do jogo e dos jogadores, pontuações, comentários de ronda e, para uma análise, os últimos 10 jogos de cada jogador — e a sua alcunha no grupo. Uma análise por IA é escrita pelo fornecedor de IA que o servidor chama. Ainda nada foi enviado.';
  }

  @override
  String get serverConsentLimits =>
      'Gratuito, com limites: cada grupo tem algumas análises por IA por semana. Pode mudar para o seu próprio servidor, ou desativá-lo, a qualquer momento nas Configurações.';

  @override
  String get serverConsentAccept => 'Aceitar e continuar';

  @override
  String get serverConsentDecline => 'Agora não';

  @override
  String get useDefaultServer => 'Usar o servidor público';

  @override
  String get backendUrlInvalid =>
      'Endereço inválido. Informe uma URL completa, por exemplo https://countscore.example.com';

  @override
  String get backendUrlInsecure =>
      'http:// só é aceito em uma rede local. Use https:// para um servidor público.';

  @override
  String get testConnection => 'Testar conexão';

  @override
  String get connectionOk => 'O servidor está respondendo';

  @override
  String get connectionFailed => 'O servidor não está respondendo';

  @override
  String get serverUrlSaved => 'Servidor salvo';

  @override
  String get analysisRequiresBackend =>
      'Esta análise precisa de um servidor. Configure um nas configurações.';

  @override
  String get openSettings => 'Abrir configurações';

  @override
  String get serverUrlCleared => 'Servidor removido';

  @override
  String get groupSection => 'Grupo';

  @override
  String get groupDescription =>
      'Partilhe jogos com os outros dispositivos do grupo. Os jogos partilhados, os seus jogadores, pontuações, comentários e análises são enviados para o seu servidor; os restantes jogos ficam neste dispositivo.';

  @override
  String get groupNeedsServer => 'Configure primeiro um servidor acima.';

  @override
  String get groupCreate => 'Criar um grupo';

  @override
  String get groupJoin => 'Entrar num grupo';

  @override
  String get groupNameLabel => 'Nome do grupo';

  @override
  String get groupNicknameLabel => 'Seu apelido';

  @override
  String get groupNicknameHint => 'Os outros membros do grupo vão vê-lo';

  @override
  String groupNicknameCurrent(String nickname) {
    return 'Seu apelido: $nickname';
  }

  @override
  String get groupNicknameEdit => 'Alterar seu apelido';

  @override
  String get shareTokenLabel => 'Código de convite';

  @override
  String get shareTokenHint => 'Cole o código enviado por um membro do grupo';

  @override
  String get shareTokenExplain =>
      'Envie este código aos dispositivos que devem entrar no grupo. Quem o tiver pode entrar.';

  @override
  String get shareTokenCopy => 'Copiar código';

  @override
  String get shareTokenCopied => 'Código copiado';

  @override
  String get shareTokenRotate => 'Novo código';

  @override
  String get shareTokenRotateConfirm =>
      'O código antigo deixará de permitir entrar no grupo. Os dispositivos que já são membros não são afetados.';

  @override
  String get groupLeave => 'Sair do grupo';

  @override
  String get groupLeft => 'Saiu do grupo';

  @override
  String get groupJoined => 'Entrou no grupo';

  @override
  String get syncNow => 'Sincronizar';

  @override
  String syncStatusIdle(String time) {
    return 'Sincronizado às $time';
  }

  @override
  String get syncStatusSyncing => 'A sincronizar…';

  @override
  String get syncStatusOffline =>
      'Servidor inacessível — as alterações serão enviadas mais tarde';

  @override
  String get syncStatusUnauthorized =>
      'O servidor já não aceita este dispositivo. Saia do grupo e volte a entrar.';

  @override
  String get syncStatusError => 'Erro do servidor durante a sincronização';

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterações pendentes',
      one: '1 alteração pendente',
    );
    return '$_temp0';
  }

  @override
  String syncRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterações recusadas pelo servidor',
      one: '1 alteração recusada pelo servidor',
    );
    return '$_temp0';
  }

  @override
  String get groupErrorUnknownToken =>
      'Código de convite desconhecido ou substituído';

  @override
  String get groupErrorRateLimited =>
      'Demasiadas tentativas. Tente novamente dentro de um minuto.';

  @override
  String get groupErrorUnreachable => 'Servidor inacessível';

  @override
  String get groupErrorServer => 'Erro do servidor';

  @override
  String get shareWithGroup => 'Partilhar com o grupo';

  @override
  String shareWithGroupSubtitle(String name) {
    return 'Os dispositivos de $name vão ver e editar este jogo';
  }

  @override
  String shareGameConfirm(String name) {
    return 'O jogo, os seus jogadores, pontuações e comentários serão enviados para $name. A partilha não pode ser anulada.';
  }

  @override
  String get gameSharedDone => 'Jogo partilhado com o grupo';

  @override
  String get gameSharedBadge => 'Jogo partilhado';

  @override
  String invalidPlayerNamesForSync(String names) {
    return 'Estes nomes não podem ser partilhados: $names. Use letras, algarismos, espaços, hífenes, apóstrofos ou pontos (32 caracteres no máximo).';
  }

  @override
  String roundRenumbered(int number) {
    return 'Essa ronda já tinha sido registada noutro dispositivo, por isso passou a ser a ronda $number.';
  }

  @override
  String gameDeletedElsewhere(String name) {
    return 'O jogo «$name» foi eliminado noutro dispositivo';
  }

  @override
  String get groupDevices => 'Dispositivos';

  @override
  String get groupDevicesExplain =>
      'Um celular perdido ou vendido pode ser removido do grupo aqui.';

  @override
  String get groupDeviceThisOne => 'Este dispositivo';

  @override
  String groupDeviceLastSeen(String date) {
    return 'Visto pela última vez: $date';
  }

  @override
  String get groupDeviceRevoke => 'Remover';

  @override
  String groupDeviceRevokeConfirm(String label) {
    return 'Remover “$label” do grupo? Ele deixará de sincronizar. O código de convite também muda: os membros mantêm o acesso, mas será preciso compartilhar o novo código para convidar alguém.';
  }

  @override
  String groupDeviceRevoked(String label) {
    return '“$label” foi removido. O código de convite mudou.';
  }

  @override
  String get reportCommentary => 'Denunciar este comentário';

  @override
  String get reportCommentarySubject =>
      'CountScore — denúncia de comentário de IA';

  @override
  String reportCommentaryBody(String reference, String commentary) {
    return 'Qual é o problema deste comentário gerado por IA?\n\n\n---\nReferência: $reference\nComentário:\n$commentary';
  }

  @override
  String reportCommentaryNoMailApp(String email) {
    return 'Nenhum app de e-mail encontrado. Escreva para $email para denunciar este comentário.';
  }

  @override
  String get gameRulesTitle => 'Regras do jogo';

  @override
  String get gameRulesInApp => 'No CountScore';

  @override
  String get gameRulesSection => 'As regras';

  @override
  String get gameRulesNoElimination => 'Sem eliminação durante a partida';

  @override
  String gameRulesEliminationOver(int threshold) {
    return 'Um jogador é eliminado acima de $threshold pontos';
  }

  @override
  String gameRulesEliminationUnder(int threshold) {
    return 'Um jogador é eliminado abaixo de $threshold pontos';
  }

  @override
  String gameRulesEndFirstOver(int threshold) {
    return 'A partida termina assim que um jogador atinge $threshold pontos';
  }

  @override
  String gameRulesEndFirstUnder(int threshold) {
    return 'A partida termina assim que um jogador cai abaixo de $threshold pontos';
  }

  @override
  String gameRulesEndLastOver(int threshold) {
    return 'A partida termina quando todos os jogadores, menos um, passam de $threshold pontos';
  }

  @override
  String gameRulesEndLastUnder(int threshold) {
    return 'A partida termina quando todos os jogadores, menos um, caem abaixo de $threshold pontos';
  }

  @override
  String get gameRulesNoEnd =>
      'Sem fim automático: você decide quando a partida termina';

  @override
  String get gameRulesEmptyTitle => 'Ainda sem regras';

  @override
  String get gameRulesEmptyHint =>
      'Anote como a sua mesa conta os pontos: assim todos terão a mesma versão.';

  @override
  String get gameRulesWrite => 'Escrever as regras';

  @override
  String get gameRulesEditTitle => 'Editar as regras';

  @override
  String get gameRulesEditorHint =>
      'As regras da sua mesa. Markdown é suportado.';

  @override
  String get gameRulesFromGroup => 'Regras do seu grupo';

  @override
  String get gameRulesRestoreDefault => 'Restaurar as regras originais';

  @override
  String get gameRulesSaved => 'Regras salvas';

  @override
  String get gameRulesRestored => 'Regras originais restauradas';

  @override
  String get gameRulesDisclaimer =>
      'Resumo escrito para o CountScore a partir das regras como são normalmente jogadas. Os nomes dos jogos pertencem aos seus proprietários e são citados apenas de forma descritiva.';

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
  String get gameTypeNameOther => 'Outro';

  @override
  String get gameTypeNameOtherSortKey => 'Outro';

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
  String get gameTypeNameTarot => 'Tarô';

  @override
  String get gameTypeNameTarotSortKey => 'Tarô';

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
  String get gameTypeNameSixNimmt => 'Pega em 6';

  @override
  String get gameTypeNameSixNimmtSortKey => 'Pega em 6';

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
  String get groupDeviceOwner => 'Proprietário';

  @override
  String get groupDeviceMakeOwner => 'Tornar proprietário';

  @override
  String groupDeviceMakeOwnerConfirm(String label) {
    return 'Passar o grupo para “$label”? Este dispositivo não poderá mais remover dispositivos nem mudar o código de convite.';
  }

  @override
  String groupDeviceOwnerChanged(String label) {
    return '“$label” agora é o proprietário do grupo.';
  }

  @override
  String get groupDevicesExplainMember =>
      'Só o proprietário do grupo pode remover um dispositivo ou mudar o código de convite.';

  @override
  String get groupErrorNotOwner => 'Só o proprietário do grupo pode fazer isso';

  @override
  String get whoStarts => 'Quem começa?';

  @override
  String get whoStartsAgain => 'Sortear de novo';

  @override
  String get diceRoller => 'Lançar os dados';

  @override
  String get diceCount => 'Número de dados';

  @override
  String get diceRollAgain => 'Lançar de novo';

  @override
  String diceTotal(int total) {
    return 'Soma: $total';
  }

  @override
  String get resumeGame => 'Retomar';

  @override
  String get recentGames => 'Recentes';

  @override
  String get gameInProgress => 'Em andamento';

  @override
  String roundNumber(int number) {
    return 'rodada $number';
  }

  @override
  String gameLeader(String name, String score) {
    return '$name lidera · $score';
  }

  @override
  String gameWonBy(String name) {
    return 'Vencida por $name';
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
  String get boardViewRows => 'Uma linha por jogador';

  @override
  String get boardViewLanes => 'Uma coluna por jogador';

  @override
  String get boardSeatOrder => 'Ordem de jogo';

  @override
  String boardRoundShort(int number) {
    return 'Rd.$number';
  }

  @override
  String get boardPlayer => 'Jogador';

  @override
  String get boardTotal => 'Pontos';

  @override
  String get boardLeader => 'Na liderança';

  @override
  String get groupSettingsTitle => 'Comentários e consumo';

  @override
  String get groupSettingsDescription =>
      'O estilo e o idioma dos comentários que o servidor escreve para as partidas do grupo. Qualquer membro pode alterá-los.';

  @override
  String get groupCommentStyle => 'Estilo dos comentários';

  @override
  String get groupCommentStyleNarrative => 'Narrativo';

  @override
  String get groupCommentStyleHumorous => 'Bem-humorado';

  @override
  String get groupCommentStyleAnalytical => 'Analítico';

  @override
  String get groupCommentLanguage => 'Idioma dos comentários';

  @override
  String get groupSettingsSaved => 'Configurações do grupo salvas';

  @override
  String get groupUsageTitle => 'Consumo do LLM este mês';

  @override
  String groupUsageAmount(String used, String budget) {
    return '$used gastos de $budget';
  }

  @override
  String groupUsageResets(String date) {
    return 'Reinicia em $date';
  }

  @override
  String get statsBestWinRate => 'Melhor taxa de vitórias';

  @override
  String statsWinsOutOfGames(int wins, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      wins,
      locale: localeName,
      other: '$wins vitórias em $games',
      one: '$wins vitória em $games',
      zero: 'Nenhuma vitória em $games',
    );
    return '$_temp0';
  }

  @override
  String get statsColumnPlayer => 'Jogador';

  @override
  String get statsColumnGames => 'Partidas';

  @override
  String statsUnranked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas · ainda sem classificação',
      one: '$count partida · ainda sem classificação',
    );
    return '$_temp0';
  }

  @override
  String statsLeaderboardFooter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Classificação a partir de $count partidas terminadas. Toque num jogador para ver a ficha.',
      one:
          'Classificação a partir de $count partida terminada. Toque num jogador para ver a ficha.',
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
      other: 'vitórias',
      one: 'vitória',
    );
    return '$_temp0';
  }

  @override
  String get statsAverageRank => 'posição média';

  @override
  String statsRankChartTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posição, últimas $count partidas',
      one: 'Posição, última partida',
    );
    return '$_temp0';
  }

  @override
  String get statsTrendImproving => 'em progresso';

  @override
  String get statsTrendDeclining => 'em queda';

  @override
  String get statsTrendSteady => 'estável';

  @override
  String statsRankOrdinal(String rank) {
    return '$rank.º';
  }

  @override
  String statsWinStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência: $count vitórias',
      one: 'Sequência: $count vitória',
      zero: 'Sem sequência em curso',
    );
    return '$_temp0';
  }

  @override
  String statsRecord(String total) {
    return 'Recorde: $total';
  }

  @override
  String statsOnGameType(String gameType) {
    return 'Em $gameType';
  }

  @override
  String get statsAverageTotal => 'Total final médio';

  @override
  String get statsBestTotal => 'Melhor total final';

  @override
  String get statsMostBeaten => 'Adversário mais derrotado';

  @override
  String get statsOpenPlayerCard => 'ver a ficha';

  @override
  String get shareResult => 'Partilhar o resultado';

  @override
  String get shareAnalysis => 'Partilhar a análise';

  @override
  String shareResultSubject(String gameName) {
    return 'Resultado: $gameName';
  }

  @override
  String shareResultTitle(String date) {
    return 'Partida de $date';
  }

  @override
  String shareResultStanding(int rank, String name, int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points pontos',
      one: '$points ponto',
    );
    return '$rank. $name — $_temp0';
  }

  @override
  String shareResultFooter(String appName, String url) {
    return 'Pontuações registadas com $appName: $url';
  }

  @override
  String get shareFailed => 'Não foi possível abrir a partilha';

  @override
  String get newGameNameLabel => 'Nome';

  @override
  String get newGameGameLabel => 'Jogo';

  @override
  String newGameAllGames(int count) {
    return 'Todos os jogos ($count)';
  }

  @override
  String get newGamePlayersLabel => 'Jogadores · ordem de jogo';

  @override
  String get newGameDragToReorder => 'arraste para reordenar';

  @override
  String get newGameDealer => 'dá as cartas';

  @override
  String get newGameAddPlayer => 'Adicionar um jogador';

  @override
  String newGameStart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Começar · $count jogadores',
      one: 'Começar · 1 jogador',
      zero: 'Começar',
    );
    return '$_temp0';
  }

  @override
  String get whoIsPlayingTitle => 'Quem joga?';

  @override
  String get whoIsPlayingSearchHint => 'Nome, ou novo jogador';

  @override
  String get whoIsPlayingFrequent => 'Joga muitas vezes com você';

  @override
  String whoIsPlayingSameAs(String gameName) {
    return 'Os mesmos jogadores de “$gameName”';
  }

  @override
  String whoIsPlayingCreate(String name) {
    return 'Criar “$name”';
  }

  @override
  String whoIsPlayingConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionar $count jogadores',
      one: 'Adicionar 1 jogador',
      zero: 'Concluir',
    );
    return '$_temp0';
  }

  @override
  String defaultGameName(int number) {
    return 'Partida $number';
  }

  @override
  String get pwaUpdateReady => 'Uma nova versão do CountScore está pronta';

  @override
  String get pwaUpdateReload => 'Recarregar';

  @override
  String get appUpdateAvailable =>
      'Uma nova versão do CountScore está disponível';

  @override
  String get appUpdateDownload => 'Atualizar';

  @override
  String get appUpdateDownloaded => 'A nova versão do CountScore foi baixada';

  @override
  String get appUpdateRestart => 'Reiniciar';

  @override
  String get thresholdIsRequired => 'Um limite é necessário para esta condição';

  @override
  String thresholdTooLarge(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'O limite não pode exceder $maxString';
  }

  @override
  String get deletionImpossible => 'Exclusão impossível';

  @override
  String gameTypeInUse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jogos usam este tipo: não podem ser excluídos.',
      one: '1 jogo usa este tipo: não pode ser excluído.',
    );
    return '$_temp0';
  }

  @override
  String confirmDeleteGameType(String name) {
    return 'Você realmente deseja excluir o tipo de jogo \"$name\"?';
  }

  @override
  String get winDirectionChangeTitle => 'Inverter o vencedor?';

  @override
  String winDirectionChangeWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'A classificação de $count jogos concluídos deste tipo será invertida: seus vencedores se tornarão os últimos.',
      one: 'A classificação de 1 jogo concluído deste tipo será invertida: seu vencedor se tornará o último.',
    );
    return '$_temp0';
  }

  @override
  String get winDirectionContradiction =>
      'A condição de fim de jogo recompensa o oposto do vencedor escolhido. Uma regra da casa pode querer exatamente isso.';

  @override
  String get rulesOutOfDateTitle => 'Atualizar as regras?';

  @override
  String get rulesOutOfDateMessage =>
      'As regras deste tipo ainda descrevem a condição anterior.';

  @override
  String get later => 'Mais tarde';

  @override
  String get currentIcon => 'Ícone atual';

  @override
  String get currentColor => 'Cor atual';

  @override
  String get groupDeviceClaimOwner => 'Assumir a propriedade';

  @override
  String groupDeviceClaimOwnerConfirm(String label) {
    return '“$label” é o proprietário do grupo, mas não dá sinal há muito tempo. Assumir a propriedade neste dispositivo?';
  }

  @override
  String get groupDeviceOwnerClaimed =>
      'Este dispositivo agora é o proprietário do grupo.';

  @override
  String get groupErrorOwnerActive =>
      'O proprietário do grupo deu sinal recentemente: não é possível assumir a propriedade.';

  @override
  String groupErrorTooManyGroups(int max) {
    return 'Este dispositivo já está no número máximo de grupos ($max). Saia de um primeiro.';
  }

  @override
  String get groupCreatedOwnerExplain =>
      'Grupo criado. Este dispositivo é o proprietário; esse papel pode ser passado para outro em Dispositivos.';

  @override
  String get boardEliminated => 'Eliminado';

  @override
  String get soundsSection => 'Sons';

  @override
  String get gameSounds => 'Sons do jogo';

  @override
  String get gameSoundsDescription =>
      'Um som quando um jogador é eliminado, quando a partida é ganha e quando o cronômetro termina';

  @override
  String get turnTimer => 'Cronômetro de turno';

  @override
  String get turnTimerLess => 'Menos tempo';

  @override
  String get turnTimerMore => 'Mais tempo';

  @override
  String get turnTimerStart => 'Iniciar';

  @override
  String get turnTimerPause => 'Pausar';

  @override
  String get turnTimerReset => 'Redefinir';

  @override
  String get turnTimerTimeUp => 'Acabou o tempo!';

  @override
  String get configShareOpen => 'Partilhar por QR code';

  @override
  String get configShareTitle => 'Partilhar esta configuração';

  @override
  String get configShareExplainServer =>
      'Digitalize este código com outro telefone para o configurar com o mesmo servidor.';

  @override
  String configShareExplainGroup(String name) {
    return 'Digitalize este código com outro telefone para o configurar com o mesmo servidor e entrar no grupo $name. Contém o código de convite do grupo: mostre apenas às pessoas que deseja no grupo.';
  }

  @override
  String get configShareWebAppLabel => 'Endereço da aplicação web';

  @override
  String get configShareWebAppHelper =>
      'O endereço onde o seu servidor serve a aplicação web CountScore, por exemplo https://countscore.example.com/countscore. O código abre esta página.';

  @override
  String get configShareWebAppNeeded =>
      'Introduza o endereço da aplicação web para mostrar o código.';

  @override
  String get configShareQrLabel => 'QR code da ligação de configuração';

  @override
  String get configShareCopyLink => 'Copiar ligação';

  @override
  String get configShareLinkCopied => 'Ligação copiada';

  @override
  String get configShareTooLong =>
      'Esta ligação é demasiado longa para caber num QR code. Use «Copiar ligação».';

  @override
  String get replaceConfigTitle => 'Substituir a configuração?';

  @override
  String replaceConfigCurrent(String value) {
    return 'Atual: $value';
  }

  @override
  String replaceConfigNew(String value) {
    return 'Novo: $value';
  }

  @override
  String replaceConfigInvite(String code) {
    return 'código de convite $code';
  }

  @override
  String get replaceConfigConfirm => 'Substituir';

  @override
  String replaceConfigUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count alterações neste dispositivo ainda não chegaram ao grupo. Se sair agora, o grupo nunca as receberá.',
      one: '1 alteração neste dispositivo ainda não chegou ao grupo. Se sair agora, o grupo nunca a receberá.',
    );
    return '$_temp0';
  }

  @override
  String get replaceConfigLeaveAnyway => 'Sair assim mesmo';

  @override
  String get replaceConfigDone => 'Configuração substituída';

  @override
  String get replaceConfigUnchanged =>
      'Este dispositivo já usa esta configuração';

  @override
  String get joinLinkHandOverMessage =>
      'Esta ligação pode abrir na aplicação CountScore para Android. Se a aplicação não estiver instalada, abre a Play Store.';

  @override
  String get joinLinkOpenInApp => 'Abrir na aplicação';

  @override
  String get joinLinkContinueHere => 'Continuar no navegador';

  @override
  String get gameTypeMaxRounds => 'Número máximo de rodadas';

  @override
  String get gameTypeMaxRoundsHelper => 'Deixe vazio para não limitar';

  @override
  String gameTypeMaxRoundsRange(int min, int max) {
    return 'Entre $min e $max rodadas';
  }

  @override
  String gameRulesEndMaxRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A partida termina após $count rodadas',
      one: 'A partida termina após $count rodada',
    );
    return '$_temp0';
  }

  @override
  String gameRulesEndOrMaxRounds(String condition, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$condition, ou após $count rodadas',
      one: '$condition, ou após $count rodada',
    );
    return '$_temp0';
  }

  @override
  String boardRoundProgress(int current, int total) {
    return 'Rodada $current de $total';
  }

  @override
  String get gameTypeNameChouineurs => 'Chouineurs';

  @override
  String get gameTypeNameChouineursSortKey => 'Chouineurs';

  @override
  String get groupsSection => 'Grupos';

  @override
  String groupsMaxReached(int max) {
    return 'Número máximo de grupos atingido ($max): saia de um para criar ou entrar em outro.';
  }

  @override
  String groupLeaveConfirmNamed(String name) {
    return 'Este dispositivo sai do grupo $name. Os jogos partilhados ficam neste dispositivo, mas deixam de ser sincronizados. Os seus outros grupos não mudam.';
  }

  @override
  String clearServerLeavesGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Apagar o servidor faz sair dos $count grupos. Os jogos partilhados ficam neste dispositivo.',
      one: 'Apagar o servidor faz sair do grupo. Os jogos partilhados ficam neste dispositivo.',
    );
    return '$_temp0';
  }

  @override
  String replaceConfigLeavesGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Este dispositivo vai sair destes $count grupos (os jogos continuam neste dispositivo):',
      one: 'Este dispositivo vai sair deste grupo (os jogos continuam neste dispositivo):',
    );
    return '$_temp0';
  }

  @override
  String get joinGroupTooTitle => 'Entrar também neste grupo?';

  @override
  String joinGroupTooBody(String code) {
    return 'Este dispositivo vai entrar no grupo do código de convite $code, no mesmo servidor. Continua nos grupos atuais:';
  }

  @override
  String get joinGroupTooConfirm => 'Entrar';

  @override
  String joinLinkAlreadyMember(String name) {
    return 'Este dispositivo já está no grupo $name: nada muda.';
  }

  @override
  String get newGameShareWith => 'Partilhar com';

  @override
  String get newGameLocalOnly => 'Só neste dispositivo';

  @override
  String get newGameLocalSubtitle => 'O jogo fica neste dispositivo.';

  @override
  String get shareGameChooseGroup =>
      'Com qual grupo partilhar este jogo? O jogo, os seus jogadores, pontuações e comentários serão enviados para lá. A partilha não pode ser anulada.';

  @override
  String gameSharedWith(String name) {
    return 'Partilhado com $name';
  }
}
