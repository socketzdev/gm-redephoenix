#define MAX_RADIOS                  10
#define MAX_HELPERS      			26
#define MAX_LOCUTORES           	15
#define MAX_PIX             		100
#define MAX_ADMINS       			26
#define MAX_FAMILIAS                40
#define MAX_MEMBERS      			25
#define MAX_MODS         			14
#define MAX_BAUS         			50
#define MAX_INCENDIOS 				15
#define MAX_ATIVIDADE 				31
#define MAX_MACONHA       			100
#define MAX_CARGOS_ORG        		7
#define MAX_VIDA_TORRE      		10000
#define MAX_ZONE_NAME    			28
#define MAX_PORTOES 				250

#define TIME_ROUND      			(900+1)
#define function
#define CAMERA_MOVE_TIME 			5000
#define FLOAT_INFINITY      		(Float:0x7F800000)
#define JUMPER 						1
#define BOOMER 						2
#define UMDIA            			3600*24
#define GasMax           			100
#define MaxVuln          			100
#define MaxVulnMoto 	   			50
#define CKPOINT_NENHUM   			0
#define CHECKPOINT_HOME  			12
#define KEY_HORN         			2

// VPN

#define HTTP_IP_API_URL				"ip-api.com/csv"
#define HTTP_IP_API_END         	"?fields=country,countryCode,region,regionName,city,zip,lat,lon,timezone,isp,org,as,reverse,query,status,message"
#define HTTP_VPN_API_URL        	"check.getipintel.net/check.php?contact=youremail@gmail.com&ip="

// Celular

#define CUSTO_LEVEL             	500
#define CUSTO_CALL              	100
#define LEVEL_EXP               	6
#define cchargetime             	60

// Nome do servidor

#define SIGLA              			"RP"

// Rota��o dos itens

#define POS_X 						0
#define POS_Y 						1
#define POS_Z 						2
#define POS_ZOOM 					3

// An�ncio de itens/moedas

#define MAX_ANUNCIOS 				100
#define MAX_ANPAGINA 				25

#define PRECO_ANUNCIAR 				50000

#define BODY_PART_UNKNOWN 0

// MySQL

	#define Host        "localhost"
	#define User        "root"
	#define DB          "database"
	#define Pass        ""

	#if defined MAX_PLAYERS
		#undef    MAX_PLAYERS
	#endif
	#define MAX_PLAYERS (304)

// Plataforma
enum
{
	ANDROID,
	PC
}

#define IsPlayerAndroid(%0) 		GetPVarInt(%0, "NotAndroid") 				// Descri��o: 0 = Android | 1 = PC.
