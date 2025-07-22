enum pInfo
{
	 ORM:pORMID,

	 pID,
	 pNick[MAX_PLAYER_NAME],
     pSenha[BCRYPT_HASH_LENGTH],

	 pSince,
	 pLU,

	 pLevel,
	 pDataRegistro,
	 pAdmin,
	 pCasa,
	 pIP[30],
	 pSerial[300],
	 pCaixaConquista,
     pDest[32],
	 pArmasb,
	 pHelper,
	 Float:LastSpeed,
	 pAvaliacoes,
	 pVIP,
	 pSocio,
	 pConnectTime,
	 pPontosCaixa,
	 pSex,
	 pRespeito,
	 
	 pDinheiro,
	 pConta,
	 pDinheiroSujo,
	 
	 pCrimes,
	 pPresos,
	 pKills,
	 pAKills,
	 pAMortes,
	 pDeaths,
	 pAgendaT,
	 pLottoNr,
	 pEmprego,
	 pSalario,
	 pHeadValue,
	 pHeadContract,
	 pJailed,
  	 pJailTime,
  	 pRespJailed[MAX_PLAYER_NAME],
  	 pMotivoJailed[64],
  	 pBloqueadoChatDuvida,
	 pMats,
	 pLider,
	 pMembro,
	 pCargo,
	 pSkin,
	 pDetSkill,
	 pLawSkill,
	 pMechSkill,
	 pDrogasSkill,
	 pMinerSkill,
	 pTeam,
	 pNumber,
	 pHousekey,
	 pAluguelkey,
	 pBizkey,
	 pFazkey,
	 pCarLic,
	 pMotoLic,
	 pFlyLic,
	 pBoatLic,
	 pCamOniLic,
	 pGunLic,
	 pAvisos,
	 pCasado,
  	 pCasadoCom[64],
  	 pSpawn,
  	 pSafeDroga[4],
	 psMats,
	 pLuta,
	 pDorgado,
	 pDorgado2,
	 pDoenca,
	 pCreditos,
	 pLastLogin[20],
  	 pCaixinha,
	 pRoubosEvitados,
	 pSequestros,
	 pMultas,
	 pMaconheiro,
	 pCheirador,
	 pCracudo,
	 pPsicopata,
	 pPreso,
	 pCarcereiro,
	 pCacador,
	 pAtiradorElite,
	 pBazucador,
	 pAssaltante,
	 pLadrao,
	 pConquista[31],
	 pDominador,
	 pTraficante,
	 pMatador,
	 pIncendio,
	 pApagado,
	 pAlcolatra,
	 pWinner,
	 pDeejay,
	 pDegolador,
	 pTitulo[128],
     pPontos,
     pMulta,
	 pNotebook,
	 pConexaoLogin,
	 pBonus,
	 pNoob,
	 pValidadeCarro,
	 pValidadeMoto,
	 pValidadeBarco,
	 pValidadeAviao,
	 pValidadeOnibus,
	 pDiaVIP,
	 pTiroteio,
	 pMoedas,
	 pReceberMoedas,
	 pTutorial,
	 pAtendimentos,
     pSino,
	 pMissao,
	 pFome,
	 pSede,
	 pDuvidaMensagens,
     pMinutosPayDay,
	 pSegundosPayDay,
  	 pFamilia,
	 pFamiliaLider,
	 pFamiliaSubLider,
  	 pTempoHospital,
  	 Float:pMark[3],
  	 pEntrarOrgTempo,
  	 pOuros,
  	 pUltimoDano,
  	 pCars,
  	 pPixador,
	 pTempoFaz,
	 bool:pMorto,
	 pMaconha,
	 pCocaina,
	 pCrack,
	 pLSD,
	 pVOIP,
	 pVOIPBloqueado,
	 pDesde[11],
	 pReg,
	 pDeslogouGMX,
	 pLocutor,
	 pBolsa,
	 pLiderDesmanche,
	 pDesmanche,
     pAjustado,
     pVPN_Liberado,
     pViagens,
     pOcultarTitulo,
     pYoutuber,
     
     pRouboCarro,
     pCarrosDesmanchados,
     pLavagens,
     pRounds,
	 pBeta
}
new PlayerInfo[MAX_PLAYERS][pInfo],
	g_MysqlRaceCheck[MAX_PLAYERS],
	gPlayerLogged[MAX_PLAYERS],
	gPlayerConnected[MAX_PLAYERS];

// Monitoramento

enum tvEstagios
{
	ESTAGIO_NENHUM,
	ESTAGIO_DESCONECTADO,
	ESTAGIO_DESCONECTADO_2,
	ESTAGIO_DESCONECTADO_3
}

enum enum_TVInfo
{
	bool:tvMonitorando,
	tvEstagios:tvEstagio,

	tvMonitorandoID,
	tvSendoMonitoradoID,
}
new TVInfo[MAX_PLAYERS][enum_TVInfo];

// Configura��es

enum
{
	CIDADE_LS,
	CIDADE_LV,
	CIDADE_SF
}

enum p_Config
{
	cFomeSede,
	cUpagem,
	cChatTerritorio,
	cChatDuvida,
	cChatAoVivo,
	cChatVIP,
	cChatSocio,
    cCaixinha,
    cAnuncio,
	cRG,
	cSkinFixa,
	cMoedas,
	cCronometro,
	cLogarDireto,
	cLogarDiretoIP[30],
	cLogarDiretoSerial[300],
	cVelocimetro, 				// 0 = Padr�o, 1 = Personalizado, 2 = Personalizado tipo 2.
	cInventario, 				// 0 = Canto Direito, 1 = Em cima do item, 2 = Di�logo.
	cVOIP,
	cInventarioCor,
	cFormatoFS,            		// 0 = Progresso, 1 = Icone.
	cAudio,
	cAlerta,
	cChatEmprego,
	cCidade,
	cEvento,
	cEntrada,
	cRespeito,
	cWidescreen,
	cLimiteObjetos
}
new ConfigInfo[MAX_PLAYERS][p_Config];

/* Uber

enum uberStatus
{
	normal,
	trabalhando
}

enum uberPediuStatus
{
	nao_pediu,
	aguardando,
	aceito,
	em_transito
}

enum enum_UberInfo
{
	uberStatus:uStatus,
	uDinheiro
}
new UberInfo[MAX_PLAYERS][enum_UberInfo],
	bool:pediuUber[MAX_PLAYERS],
	uberPediuStatus:pediuUber_status[MAX_PLAYERS],
	pediuUber_tempo[MAX_PLAYERS],
	Float:pediuUber_local[MAX_PLAYERS][3],
	pediuUber_jogador[MAX_PLAYERS] = INVALID_PLAYER_ID,
	pediuUber_total[MAX_PLAYERS];

*/

// Textdraws

new PlayerText:textVelocimetroPlayer[MAX_PLAYERS][5];
new PlayerText:textVelocimetroPlayer2[MAX_PLAYERS][6];
new PlayerText:textVelocimetroPlayer3[MAX_PLAYERS][6];
new PlayerText:textVelocimetroPlayer4[MAX_PLAYERS][21];

// Variaveis do Velocimetro

new bool:PlayerVelocimetro[MAX_PLAYERS];

new PlayerVelocimetroTimer[MAX_PLAYERS];
new PlayerVehicleTimer[MAX_PLAYERS];

// Celular

new CallSeconds[MAX_PLAYERS];
new CellTime[MAX_PLAYERS];
new PhoneOnline[MAX_PLAYERS];
new Mobile[MAX_PLAYERS] = INVALID_PLAYER_ID;
new CallCost[MAX_PLAYERS];

// INFO do jogador

#define PlayerName(%0) 		_PlayerName[%0]
#define PlayerVersion(%0) 	_PlayerVersion[%0]
#define PlayerIp(%0) 		_PlayerIP[%0]
#define PlayerSerial(%0) 	_PlayerSerial[%0]
#define PlayerAndroid(%0) 	_PlayerAndroid[%0]
#define PlayerName(%0) 		_PlayerName[%0]

new _PlayerName[MAX_PLAYERS][MAX_PLAYER_NAME];
new _PlayerVersion[MAX_PLAYERS][MAX_PLAYER_NAME];
new _PlayerIP[MAX_PLAYERS][16];
new _PlayerSerial[MAX_PLAYERS][41];
new _PlayerAndroid[MAX_PLAYERS][16];

// Brilho

new bool:StatusNickBrilhoso[MAX_PLAYERS],
	TimerNickBrilhoso[MAX_PLAYERS] = -1,
	bool:StatusCarroBrilhoso[MAX_PLAYERS],
	TimerCarroBrilhoso[MAX_PLAYERS] = -1;

// Outros

new Sequestrado[MAX_PLAYERS],
	PlayerMutado[MAX_PLAYERS];
	
// Acess�rios

#define MAX_PLAYER_ATTACHED_ITEMS MAX_PLAYER_ATTACHED_OBJECTS-1

enum enum_AcessorioInfo
{
    accID,
	accHidden,

    accModelid,
    accBone,

	Float:accOffset[3],
	Float:accRot[3],
	Float:accScale[3],

	accColor[2]
}
new AcessorioInfo[MAX_PLAYERS][MAX_PLAYER_ATTACHED_ITEMS][enum_AcessorioInfo];

// Contrato

new GoChase[MAX_PLAYERS] = INVALID_PLAYER_ID;
new GetChased[MAX_PLAYERS] = INVALID_PLAYER_ID;

// Duty

new AdminTrabalhando[MAX_PLAYERS];
new HelperTrabalhando[MAX_PLAYERS];

new playerLoopCounter[MAX_PLAYERS], nextPlayerFound[MAX_PLAYERS], proximoid[MAX_PLAYERS], previousPlayerFound[MAX_PLAYERS];