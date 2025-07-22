#define 	MAX_SISTEMAS 			51

// Variáveis

enum
{
	sistema_fomesede,
	sistema_hospital,
	sistema_bonusrp,
	sistema_anticheat,
	sistema_bonusplatina,
	sistema_chatnoob,
	sistema_missoes,
	sistema_voip,
	sistema_lojavip,
	sistema_lojarp,
	sistema_chatservidor,
	sistema_wallhack,
	sistema_musicalogin,
	sistema_audiostream,
	sistema_avisoadmin,
	sistema_crashinfo,
	sistema_chatnovato,
	sistema_chatdono,
	sistema_gmxauto,
	sistema_recuperarsenha,
	sistema_trade,
	sistema_conquistas,
	sistema_dominacao,
	sistema_chatvip,
	sistema_chatsocio,
	sistema_mudarnick,
	sistema_registromensagens,
	sistema_alertalogin,
	sistema_mensagemdano,
	sistema_divulguer,
	sistema_mensagemdiamante,
	sistema_contrato,
	sistema_medkit,
	sistema_consultalogs,
	sistema_registrologs,
	sistema_dropitens,
	sistema_salvartunning,
	sistema_procurar,
	sistema_arena,
	sistema_anuncio,
	sistema_anunciogov,
	sistema_entrarorg,
	sistema_kickauto,
	sistema_caixinha,
	sistema_payday,
	sistema_thepurge,
	sistema_maconha,
	sistema_incendio,
	sistema_antvpn,
	sistema_armas,
	sistema_corpo
}

enum enum_MenuSistema
{
	msNome[36],
	msSalvamento[36],
	msStatus,
	msPermissao,
	msAlteracao[47]
}
new MenuSistema[MAX_SISTEMAS][enum_MenuSistema] =
{
	{"Fome e Sede", "FomeSede", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Hospital", "Hospital", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Bônus Payday e Territórial", "BonusRP", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Anti Cheat", "AntiCheat", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Caixa Platina", "BonusPlatina", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Canal /n", "ChatNoob", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Sistema de Missões", "Missoes", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Sistema de VoIP", "VoIP", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Loja VIP", "LojaVIP", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Loja RP", "LojaRP", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Chat do Servidor", "ChatServidor", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Wall-Hack", "WallHack", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Música no Login", "MusicaLogin", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Audio Stream", "AudioStream", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Aviso Administrativo", "AvisoAdministrativo", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Crash Info", "CrashInfo", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Chat Novato", "ChatNovato", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Aviso de CMDs Digitados(Chat Dono)", "ChatDono", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Reinicialização Automática(06:00H)", "GMXAutomatico", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Recuperação de Senha por Discord", "RecuperarSenha", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Trade de Item", "Trade", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Sistema de Conquistas", "Conquistas", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Dominação Territorial", "Dominar", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Chat VIP", "ChatVIP", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Chat Sócio", "ChatSocio", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Mudança de Nick", "MudarNick", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Registro de Mensagens", "RegistroMensagens", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Alerta Login", "AlertaLogin", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Mensagem ao causar dano", "MensagemDano", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Anti Divulgação", "AntiDivulguer", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Mensagem Sócio Diamante", "MensagemDiamante", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Contrato Aleatório (por hora)", "Contrato", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Criação de MedKit", "CriarMedKit", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Consulta de Logs", "ConsultarLogs", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Registro de Logs (Salvamento)", "RegistroLogs", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Drop de Itens", "DropItens", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Salvamento de Tunagem", "Tunagem", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Sistema de Procurar Jogadores", "Procurar", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Entrada da Arena de Duelo", "Arena", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Anúncios", "Anuncio", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Anúncios Governamentais e Gangsters", "AnuncioGov", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Entragem de ORG(Sócio)", "EntrarORG", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Verificação de Relógio Travado", "CheckRT", 0, 1341, "Ninguém, 00/00/00 ás 00:00:00"},
	{"Pegar Caixinha", "Caixinha", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
	{"PayDay", "PayDay", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
	{"The Purge", "ThePurge", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
    {"Mudinha de Maconha", "Maconha", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
    {"Incêndio", "Incendio", 0, 1342, "Ninguém, 00/00/00 ás 00:00:00"},
    {"Entrada de Jogadores Estrangeiros", "VPN", 0, 1340, "Ninguém, 00/00/00 ás 00:00:00"},
    {"Drop de Armas no Chão", "DropArmas", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"},
    {"Drop de Corpos", "DropCorpos", 0, 1339, "Ninguém, 00/00/00 ás 00:00:00"}
};

new Float:DistanciaTitulo,
	MaximoIP,
	LinkRadio[128],
	CaixaOuro_Status;
	
// Stocks

stock ShowDialogMenuSistema(playerid, page)
{
	switch(page)
	{
		case 1:
		{
			MEGAString_2[0] = EOS;
	  		strcat(MEGAString_2, "Permissão/Sistema\tInformações\tÚltima Alteração\n");

	    	Loop:i(0, 35)
	     	{
	      		if(i == sistema_avisoadmin)
	      		{
	        		format(stringPCMD, sizeof stringPCMD, "{7D8084}%d   {FFFFFF}%s\t{7D8084}%s\t{6E6E6E}%s\n", MenuSistema[i][msPermissao], MenuSistema[i][msNome], MenuSistema[i][msStatus] ? ("Conta, Level e IP") : ("Conta e Level"), MenuSistema[i][msAlteracao]);
					strcat(MEGAString_2, stringPCMD);
				}
				else if(i == sistema_wallhack)
				{
	   				format(stringPCMD, sizeof stringPCMD, "{7D8084}%d   {FFFFFF}%s{585858}(Clique Para Configurar)\t%s\t{6E6E6E}%s\n", MenuSistema[i][msPermissao], MenuSistema[i][msNome], MenuSistema[i][msStatus] ? ("{04B404}Habilitado") : ("{ff6347}Desabilitado"), MenuSistema[i][msAlteracao]);
					strcat(MEGAString_2, stringPCMD);
				}
				else
				{
	   				format(stringPCMD, sizeof stringPCMD, "{7D8084}%d   {FFFFFF}%s\t%s\t{6E6E6E}%s\n", MenuSistema[i][msPermissao], MenuSistema[i][msNome], MenuSistema[i][msStatus] ? ("{04B404}Habilitado") : ("{ff6347}Desabilitado"), MenuSistema[i][msAlteracao]);
					strcat(MEGAString_2, stringPCMD);
				}
	   		}
	   		strcat(MEGAString_2, "{FFFFFF}Próxima Página (>>>)");

	     	format(stringPCMD, sizeof stringPCMD, "{FFFFFF}Sistemas Disponíveis: ({00FF00}35/%02d{FFFFFF})", MAX_SISTEMAS+5);
	      	ShowPlayerDialog(playerid, DIALOG_SISTEMAS, DIALOG_STYLE_TABLIST_HEADERS, stringPCMD, MEGAString_2, "Alternar", "Fechar");
		}
		case 2:
		{
			MEGAString_2[0] = EOS;
			strcat(MEGAString_2, "Permissão/Sistema\tInformações\tÚltima Alteração\n");

			Loop:i(35, MAX_SISTEMAS)
	 		{
		 		format(stringPCMD, sizeof stringPCMD, "{7D8084}%d   {FFFFFF}%s\t%s\t{6E6E6E}%s\n", MenuSistema[i][msPermissao], MenuSistema[i][msNome], MenuSistema[i][msStatus] ? ("{04B404}Habilitado") : ("{ff6347}Desabilitado"), MenuSistema[i][msAlteracao]);
				strcat(MEGAString_2, stringPCMD);
	  		}

		   	strcat(MEGAString_2, "{7D8084}1341   {FFFFFF}Mapas\t{A4A4A4}>>\t{6E6E6E}**\n");
	    	strcat(MEGAString_2, "{7D8084}1340   {FFFFFF}Host Name\t{A4A4A4}>>\t{6E6E6E}**\n");
	    	strcat(MEGAString_2, "{7D8084}1340   {FFFFFF}Link da Rádio RP\t{A4A4A4}Clique para Gerenciar\t{6E6E6E}**\n");
	    	strcat(MEGAString_2, "{7D8084}1341   {FFFFFF}Veículo(Inventário) Loja VIP\t{A4A4A4}Clique para Gerenciar\t{6E6E6E}**\n");
	    	strcat(MEGAString_2, "{7D8084}1341   {FFFFFF}Configurar Caixa Surpresa\t{A4A4A4}Clique para Gerenciar\t{6E6E6E}**\n");
	    	strcat(MEGAString_2, "{7D8084}1340   {FFFFFF}Distância do Título\t{A4A4A4}Clique para Gerenciar\t{6E6E6E}**\n");
	     	strcat(MEGAString_2, "{7D8084}1342   {FFFFFF}Limitar Conexão por IP (Anti-BOT)\t{A4A4A4}Clique para Gerenciar\t{6E6E6E}**\n");
	     	strcat(MEGAString_2, "{7D8084}1342   {FFFFFF}Dano das Armas\t{A4A4A4}Clique para Gerenciar\t{6E6E6E}**\n");

			strcat(MEGAString_2, "{FFFFFF}Voltar Página (<<<)");

		   	format(stringPCMD, sizeof stringPCMD, "{FFFFFF}Sistemas Disponíveis: ({00FF00}%02d/%02d{FFFFFF})", MAX_SISTEMAS+5, MAX_SISTEMAS+5);
	     	ShowPlayerDialog(playerid, DIALOG_SISTEMAS_2, DIALOG_STYLE_TABLIST_HEADERS, stringPCMD, MEGAString_2, "Alternar", "Fechar");
		}
	}
	return 1;
}
