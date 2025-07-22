new localCorpo[19][21] =
{
	"Desconhecido",
    "Espinha",
    "Cabeça",
	"Braço Esquerdo",
	"Braço Direto",
	"Mão Esquerda",
	"Mão Direita",
	"Coxa esquerda",
	"Coxa Direita",
	"Pé Esquerdo",
	"Pé Direito",
	"Panturrilha Direita",
	"Panturrilha Esquerda",
	"Antebraço Esquerdo",
	"Antebraço Direito",
	"Clavícula Esquerda",
	"Clavícula Direita",
	"Pescoço",
	"Mandíbula"
};

// Menu de Locais

new Locais[5][18] =
{
	"Local Padrão",
	"HQ da Organização",
	"Casa (Própria)",
	"Casa (Alugada)",
	"HQ da Família"
};

// Loteria

new Jackpot = 0;

// Textdraws

new Text:textVelocimetro[6];
new Text:textVelocimetro3[4];
new Text:textVelocimetro4_PC[14], Text:textVelocimetro4_Mobile[14];

// Helper/Outros

new UltimoAJ;
new LigandoServidor;
new DIALOG_CREATE_CREW_COR_String[3986];

// Banco central de san andreas

// new Porta_Hackeada[2],
//	Hackeamento_Objeto[2] = INVALID_STREAMER_ID,
	new Text3D:portinhaBanco[2],
	bool:portinhaStatus[2],
	secretariaBanco[10],
	npcRico[4],
	npcPobre[9],
	segurancaNPC[2];


// Arrays

#define STREAMER_ARRAY_RADIO		115
#define STREAMER_ARRAY_CELAS        116
#define STREAMER_ARRAY_PORTAO       117
#define STREAMER_ARRAY_MORRO        118
#define STREAMER_ARRAY_CSPAWNADA    119
#define STREAMER_ARRAY_CPICKUP    	120
#define STREAMER_ARRAY_FENO         121
#define STREAMER_ARRAY_MEDKIT       122
#define STREAMER_ARRAY_TR           123
#define STREAMER_ARRAY_DESMANCHE   	124
#define STREAMER_ARRAY_ENTRADA      125
#define STREAMER_ARRAY_ECASA        126
#define STREAMER_ARRAY_EEMPRESA     127
#define STREAMER_ARRAY_EFAZENDA     128
#define STREAMER_ARRAY_EFAMILIA     129
#define STREAMER_ARRAY_EGARAGEM     130
#define STREAMER_ARRAY_SCASA        131
#define STREAMER_ARRAY_SEMPRESA     132
#define STREAMER_ARRAY_SGARAGEM     133
#define STREAMER_ARRAY_AREANEUTRA   134
#define STREAMER_ARRAY_EMBOSCADA    135
#define STREAMER_ARRAY_ELEVADOR     136

// Informações dos Veículos

enum vInfo
{
    vID,

    vColor1,
    vColor2,

    vPaintjob,
    vMod[MAX_MODS],

    vPlaca[32],
    vPlayer,
    vVirtualWorld,
    vInterior,

    Text3D:vLabel,

    bool:vCriado,
    bool:vAdmin,
    vCargo,

    vOrgID,
    vGuerraID,
    vLocal,
    vEmprego,

    vFamID,
    vRegistro,
    vTimer,

    vBlindagem,
    vGasolina,
    vGasMax,

    bool:vConce,
    vConcePreco,

    bool:vMotor,
    bool:vFarol,
    bool:vCapo,
    bool:vMala,
    vTrancado,
    bool:vAlarme,

    vProdutos,
    vProdutosMax,

    vPatioSlot,
    bool:vApreendido,

    bool:vEvento,
    bool:vUsadoEvento,

    Float:vMilhagem,

    vDesmanche,
    vDesmancheVaga,

    bool:vAluguel
}
new VehicleInfo[MAX_VEHICLES][vInfo],
	PlacaVerificando[MAX_PLAYERS][10];

// ...

new KickProxy = false;

// Time

enum enum_ClockTime
{
	dDays,
	dDayf[20],

    dDay,
    dYear,
    dMonth,

    tSecond,
    tMinute,
    tHour
}
new ClockTime[enum_ClockTime];

// Rendimento

new SeRendeu[MAX_PLAYERS],
	LiberarHD[MAX_PLAYERS];

// Compras

enum enum_ListaObjeto
{
    oModelid,
    oName[30],
    oPrice
};
new const ListaObjeto[][enum_ListaObjeto] =
{
	{8615, "Escada", 75000},
    {8572, "Escada Média", 75000},
    {8613, "Escada Grande", 75000},
    {10244, "Escada Pier", 75000},
    {3749, "Entrada Yakuza", 75000},
    {9482, "Entrada Chinatown", 75000},
    {8556, "Entrada de Condomínio", 75000},
    {994, "Grade Pequena", 75000},
    {8674, "Grade Média", 75000},
    {7212, "Grade Gigante", 75000},
    {9697, "Linhas de Estacionamento", 75000},
    {18846, "OVNI", 75000},
    {2188, "Mesa de Blackjack", 75000},
    {1978, "Mesa de Roleta", 75000},
    {2115, "Mesa de Madeira", 75000},
    {11717, "Sofá", 75000},
    {18856, "Jaula", 75000},
    {7073, "Outdoor Cowboy", 75000},
    {2964, "Mesa de Sinuca", 75000},
    {19128, "Pista de Dança", 75000},
    {14467, "Estátua do Big Smoke", 75000},
    {3939, "Mini-Galpão", 75000},
    {3578, "Barreira", 75000},
    {3279, "Torre de Guarda", 75000},
    {3471, "Estátua de Leão", 75000},
    {1632, "Rampa", 75000},
    {14791, "Ringue", 75000},
    {11470, "Vaca", 75000}
};

enum enum_ListaMN
{
	lmnNome[22],
	lmnPreco,
	lmnModelid,
	lmnQuantidade
}
new ListaMN[][enum_ListaMN] =
{
	{"Dinamite", 10000, 1654, 1},
	{"Bomba CB", 9800, 1252, 1},
	{"Caixa de Equipamentos", 150000, 3014, 1},
	{"Decodificador", 7800, 19273, 1},
	{"Muda de Maconha", 8000, 2203, 1},
	{"MedKit", 12000, 11736, 1},
	{"Lata de Spray", 6000, 365, 9999},
	{"Molotov (5 unidades)", 12000, 344, 5}
};

new ListaBinco[] =
{
	1,
	2,
	3,
	4,
	7,
	11,
	12,
	14,
	21,
	25,
	26,
	27,
	29,
	31,
	35,
	36,
	37,
	38,
	58,
	60,
	62,
	67,
	86
};

new ListaZIP[] =
{
	95,
	96,
	99,
	119,
	138,
	139,
	140,
	156,
	159,
	160,
	170,
	180,
	196,
	198,
	201,
	214,
	221,
	222,
	230,
	250,
	252,
	292,
	297
};

enum enum_ListaHospital
{
	hNome[20],
	hPreco,
	hModelid,
	hQuantidade
}
new ListaHospital[][enum_ListaHospital] =
{
	{"Kit Médico", 4000, 11738, 1},
	{"MedKit", 8000, 11736, 1},
	{"Contrato Hospitalar", 250, 1581, 1}
};

//------------------------- Sistema de Organização -----------------------------

#define	MAX_MEMBROS_ORG (40)

enum enum_InfoOrg
{
	orgDinheiro,
	orgMateriais,

	orgMaconha,
	orgCocaina,
	orgCrack,
	orgLSD,

	orgSalario[7],

	orgLider[MAX_PLAYER_NAME],
	orgSubLider[MAX_PLAYER_NAME],
	orgSubLider2[MAX_PLAYER_NAME],

	ulLider,
	ulSubLider,
	ulSubLider2,

	orgDias,
	orgData,

	bool:orgDesativada,

	orgResponsavel[MAX_PLAYER_NAME],
	orgAdmissao,
	orgPontos
}
new InfoOrg[MAX_ORGS][enum_InfoOrg],
	TotalVendas[MAX_ORGS];

new OrgMembros[MAX_ORGS][MAX_MEMBROS_ORG][MAX_PLAYER_NAME];  	// Todos os membros da ORG
new UL_OrgMembros[MAX_ORGS][MAX_MEMBROS_ORG]; 					// Último Login dos membros da ORG

// black-list

new BLOrg_Nick[MAX_ORGS][MAX_MEMBROS_ORG][MAX_PLAYER_NAME];
new BLOrg_Motivo[MAX_ORGS][MAX_MEMBROS_ORG][24];
new BLOrg_Responsavel[MAX_ORGS][MAX_MEMBROS_ORG][50];

new ListaBL[MAX_PLAYERS];
new ArmazenarBanido[MAX_PLAYERS][MAX_PLAYER_NAME];

// jogador

new pCheckInfoOrg[MAX_PLAYERS];

// Orelhas ---------------------------------------------------------------------

#define MAX_ORELHAS (18)

enum
{
	orelhas_chatglobal,
	orelhas_cop,
	orelhas_dp,
	orelhas_gangster,
	orelhas_emprego,
	orelhas_familia,
	orelhas_arena,
	orelhas_evento,
	orelhas_lanhouse,
	orelhas_novato,
	orelhas_helper,
	orelhas_sms,
	orelhas_particular,
	orelhas_comandos,
	orelhas_votacao,
	orelhas_atendimento,
	orelhas_radinho,
	orelhas_desmanche
}
new OrelhaInfo[MAX_PLAYERS][MAX_ORELHAS];

enum enum_Orelha
{
    orelhaName[17],
    orelhaCargo
}
new Orelha[MAX_ORELHAS][enum_Orelha] =
{
	{"Chat Global", 1340},
	{"Rádio COP", 1339},
	{"Departamento COP", 1339},
	{"Chat Gangster", 1339},
	{"Chat Emprego", 1338},
	{"Chat Família", 1339},
	{"Chat Arena", 1337},
	{"Chat Evento", 1337},
	{"Chat Lan House", 1337},
	{"Chat Novato", 1337},
	{"Chat Helper", 1339},
	{"SMS", 1340},
	{"Particular", 1340},
	{"Comandos", 1341},
	{"Votação", 1337},
	{"Atendimento", 1339},
	{"Radinho", 1340},
	{"Chat Desmanche", 1337}
};
