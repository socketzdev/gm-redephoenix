#include <YSI_Coding\y_hooks>
#include "../gamemodes/modulos/variaveis_player.pwn"    //Todas as variaveis como playerinfo etc
#include "../gamemodes/modulos/cores.pwn"  //Cores em geral
#include "../gamemodes/modulos/defines.pwn"            	// Definições importates para o servidor

new stringModuloDC[250], stringDoacao[250];
new ticketdc; //Salva o id do ticket atual criado mais recentemente
new NickDC[35], Float:Valor, Forma[35], LinkComprovante[125], NickDCC[60];
//new stringDiscord[1000];

// Certifique-se de que INVALID_PLAYER_ID esteja definido, geralmente é -1
#if !defined INVALID_PLAYER_ID
    #define INVALID_PLAYER_ID -1
#endif

// Adicione esta função aqui
stock GetPlayerIDByName(const name[])
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i))
        {
            new PlayerName[MAX_PLAYER_NAME];
            GetPlayerName(i, PlayerName, sizeof(PlayerName));
            if(!strcmp(PlayerName, name, true)) // Compara os nomes ignorando maiúsculas/minúsculas
            {
                return i;
            }
        }
    }
    return INVALID_PLAYER_ID; // Retorna -1 se o jogador não for encontrado
}

// Assumindo que dbHandle é seu manipulador de conexão MySQL, tipicamente definido globalmente ou passado.
// Para este exemplo, vamos assumir que é uma variável global.
// new MySQL:dbHandle; // Você deve ter isso inicializado em outro lugar do seu código.


forward ConfirmarMoedas();
public ConfirmarMoedas()
{
	    new
	        DCC_Channel:channel = DCC_GetCreatedPrivateChannel()
	    ;
		new DCC_Embed:embed2 = DCC_CreateEmbed();
	    DCC_SetEmbedTitle(embed2, "ATENCAO!");
	    DCC_SetEmbedColor(embed2, 0xdf5454);
        DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
		DCC_SetEmbedThumbnail(embed2, "https://i.imgur.com/ZQv9trV.jpg");
 	    DCC_SetEmbedDescription(embed2, stringDoacao);
	    DCC_SendChannelEmbedMessage(channel, embed2, "");
    	return 1;
}

forward MSGConfirmarMoedas(moedas);
public MSGConfirmarMoedas(moedas)
{
	    new DCC_Channel:channel = DCC_GetCreatedPrivateChannel();
		new hora, minuto, segundo, dia, mes, ano;
		gettime(hora, minuto, segundo);
		getdate(ano, mes, dia);

		new DCC_Embed:embed2 = DCC_CreateEmbed();
	    DCC_SetEmbedTitle(embed2, "ATENCAO!");
		DCC_SetEmbedDescription(embed2, stringDoacao);
	    
		DCC_AddEmbedField(embed2, "Moedas VIP", fmat_return("%s", SepararGrana(moedas)), true);
		DCC_AddEmbedField(embed2, "Data e Hora", fmat_return("%02d/%02d/%04d as %02d:%02d:%02d", dia, mes, ano, hora, minuto, segundo), true);
		DCC_SetEmbedColor(embed2, 0xdf5454);
        DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
        DCC_SetEmbedThumbnail(embed2, "https://i.imgur.com/ZQv9trV.jpg");
	    DCC_SendChannelEmbedMessage(channel, embed2, "");
    	return 1;
}

/*forward msgalterarsenha(const senha[], const conta[]);
public msgalterarsenha(const senha[], const conta[])
{
	new
	DCC_Channel:channel = DCC_GetCreatedPrivateChannel()
	;


	new DCC_Embed:embed2 = DCC_CreateEmbed();

	DCC_SetEmbedDescription(embed2, stringDiscord);
	format(stringPCMD, sizeof stringPCMD, "||%s||", senha);
	DCC_AddEmbedField(embed2, "Nova senha", stringPCMD, true);
	format(stringPCMD, sizeof stringPCMD, "%s", conta);
	DCC_AddEmbedField(embed2, "Conta", stringPCMD, true);
	DCC_SetEmbedTitle(embed2, "SENHA ALTERADA!");
	DCC_SetEmbedColor(embed2, 0xdf5454);
	DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
	DCC_SetEmbedThumbnail(embed2, "https://i.imgur.com/ZQv9trV.jpg");
	DCC_SendChannelEmbedMessage(channel, embed2, "");
	return 1;
}*/

forward Ativar();
public Ativar()
{
     			DCC_SetChannelParentCategory(DCC_GetCreatedGuildChannel(), DCC_FindChannelById("1377041635027849287"));

				new DCC_Embed:embed3 = DCC_CreateEmbed();
				DCC_SetEmbedTitle(embed3, "ATIVACAO DE MOEDAS");
	            DCC_SetEmbedColor(embed3, 0xDF5454);
	            DCC_SetEmbedFooter(embed3, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
	            DCC_SetEmbedThumbnail(embed3, "https://i.imgur.com/ZQv9trV.jpg");
				format(stringModuloDC, sizeof(stringModuloDC), "Solicitacao para ativacao de Moedas VIP de %s.", NickDCC);
	            DCC_SetEmbedDescription(embed3, stringModuloDC);
	            format(stringPCMD, sizeof stringPCMD, "%s", NickDC);
				DCC_AddEmbedField(embed3, "Nick", stringPCMD, true);
	            format(stringPCMD, sizeof stringPCMD, "R$%.02f", Valor);
	            DCC_AddEmbedField(embed3, "Valor Doado", stringPCMD, true);
	            format(stringPCMD, sizeof stringPCMD, "%s", Forma);
				DCC_AddEmbedField(embed3, "Forma de Pagamento", stringPCMD, true);
	            format(stringPCMD, sizeof stringPCMD, "%s", LinkComprovante);
	            DCC_AddEmbedField(embed3, "Comprovante", stringPCMD, true);
				new ano, mes, dia;
				getdate(ano, mes, dia);
				new hora, minuto, segundo;
	 			gettime(hora, minuto, segundo);
				format(stringPCMD, sizeof stringPCMD, "%02d/%02d/%04d as %02d:%02d:%02d", dia, mes, ano, hora, minuto, segundo);
	            DCC_AddEmbedField(embed3, "Data e Hora", stringPCMD, true);
				format(stringPCMD, sizeof stringPCMD, "#%04d", ticketdc-1);
	            DCC_AddEmbedField(embed3, "ID", stringPCMD, true);
	            format(stringPCMD, sizeof stringPCMD, "doacao-%04d", ticketdc);
	            DCC_SendChannelEmbedMessage(DCC_GetCreatedGuildChannel(), embed3, "@everyone");
				return 1;
}

forward Ajudaa();
public Ajudaa()
{
	    new
	        DCC_Channel:channel = DCC_GetCreatedPrivateChannel()
	    ;
		new DCC_Embed:embed2 = DCC_CreateEmbed();
	    DCC_SetEmbedTitle(embed2, "Comandos do Rede PhoenixBOT");
	    DCC_SetEmbedColor(embed2, 0xdf5454);
		DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
        //DCC_SetEmbedThumbnail(embed2, "https://i.imgur.com/ZQv9trV.jpg");
 	    DCC_SetEmbedDescription(embed2, stringPCMD);
	    DCC_SendChannelEmbedMessage(channel, embed2, "");
    	return 1;
}

public DCC_OnMessageCreate(DCC_Message:message)
{
	new DCC_Channel:channel;
	DCC_GetMessageChannel(message, channel);
 	new DCC_User:author;
	DCC_GetMessageAuthor(message, author);
	new stringDCC[500], command[70], params[128];
	DCC_GetMessageContent(message, stringDCC);
	sscanf(stringDCC, "s[65]d", command, params);
	if(!strcmp(command, "]ajudadsadsadsadsadsa", false))
	{
		DCC_SetBotPresenceStatus(DO_NOT_DISTURB);
	    return 1;
	}

	if(!strcmp(command, "]ajuda", false))
	{
		new iddodiscord[DCC_ID_SIZE];
	    DCC_GetUserId(author, iddodiscord, DCC_ID_SIZE);
	    new DCC_User:user = DCC_FindUserById(iddodiscord);
		format(stringPCMD, sizeof stringPCMD, "**Comandos normais:** (Privado do BOT)\n\n]id [ID/Parte do Nick]\n**Veja se um jogador esta on-line pelo ID ou pelo Nick.**\n\n]vinculardiscord [ID/Parte do Nick]\n**Vincule a sua conta do Discord com a do Jogo.**\n\n]ajuda\n**Veja todos os comandos do BOT.**\n\n]infoserver\n**Veja as informacoes atuais do Servidor.**\n\n]ativarmoedas [Nick] [Valor] [Forma] [Codigo/Comprovante]\n**Permite voce enviar uma solicitacao de ativacao de Moedas VIP de Pix e GiftCard.**\n\n]mudarsenha [Nova senha]\n**Permite voce alterar a senha de sua conta.**\n\n]sugestao [Sua sugestao]\n**Permite voce enviar uma sugestao para o servidor.**\n\n]changelog\n**Permite voce visualizar todas as Novidades do Servidor.**");
		DCC_CreatePrivateChannel(user, "Ajudaa");
	    return 1;
	}
	new bool:isBot;
	DCC_IsUserBot(author, isBot);
	if(!strcmp(command, "]id", false))
	{
		if(isBot){
			return 1;
		}
		new playerID;
		if(sscanf(stringDCC, "s[32]u", command, playerID))
		{
		    DCC_SendChannelMessage(channel, "```USE: ]id [ID/Parte do Nick]```");
			return 1;
		}


		if(!IsPlayerConnected(playerID))
		{
	   	    DCC_SendChannelMessage(channel, "```Nao ha nenhum jogador on-line com esse ID/Nick!```");
			return 1;
		}

		if(!gPlayerLogged[playerID])
		{
	   	    DCC_SendChannelMessage(channel, "```O Jogador esta na tela de login!```");
			return 1;
		}

 		new DCC_Embed:embed2 = DCC_CreateEmbed();
 		new stringTitle[128];
 		// === MODIFICADO AQUI ===
        new bool:isAndroidPlayer = IsPlayerAndroid(playerID) == ANDROID; // Assumindo que ANDROID é uma constante que define o valor para Android.
        if(isAndroidPlayer && PlayerInfo[playerID][pConnectTime] <= 11)
        {
            format(stringTitle, sizeof stringTitle, ":mobile_phone::star: %s", PlayerName(playerID));
        }
        else if(isAndroidPlayer && PlayerInfo[playerID][pConnectTime] >= 12)
        {
            format(stringTitle, sizeof stringTitle, ":mobile_phone::star2: %s", PlayerName(playerID));
        }
        else if(!isAndroidPlayer && PlayerInfo[playerID][pConnectTime] <= 11)
        {
            format(stringTitle, sizeof stringTitle, ":computer::star: %s", PlayerName(playerID));
        }
        else if(!isAndroidPlayer && PlayerInfo[playerID][pConnectTime] >= 12)
        {
            format(stringTitle, sizeof stringTitle, ":computer::star2: %s", PlayerName(playerID));
        }
        // =======================

 		new stringSkin[128];
		DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
 		format(stringSkin, sizeof stringSkin, "https://assets.open.mp/assets/images/skins/%d.png", GetPlayerSkin(playerID));
        DCC_SetEmbedTitle(embed2, stringTitle);
        DCC_SetEmbedColor(embed2, 0xffffff);
		DCC_SetEmbedThumbnail(embed2, stringSkin);
        DCC_SetEmbedDescription(embed2, "");

 		format(stringPCMD, sizeof stringPCMD, "%d", playerID);
  		DCC_AddEmbedField(embed2, "ID", stringPCMD, true);

 		format(stringPCMD, sizeof stringPCMD, "%d", PlayerInfo[playerID][pLevel]);
		DCC_AddEmbedField(embed2, "Level", stringPCMD, true);

    	format(stringPCMD, sizeof stringPCMD, "%d", GetPlayerPing(playerID));
  		DCC_AddEmbedField(embed2, "Ping", stringPCMD, true);
		if(PlayerInfo[playerID][pJailTime] >= 1)
  		{


	  		if(PlayerInfo[playerID][pJailed] == 1)
	  		{
    			format(stringPCMD, sizeof stringPCMD, "Penitenciaria");
				DCC_AddEmbedField(embed2, "Cadeia", stringPCMD, true);
	    		format(stringPCMD, sizeof stringPCMD, "%s", ConvertTime(PlayerInfo[playerID][pJailTime]));
				DCC_AddEmbedField(embed2, "Tempo", stringPCMD, true);
			}
	  		else if(PlayerInfo[playerID][pJailed] == 2)
	  		{
    			format(stringPCMD, sizeof stringPCMD, "Carandiru");
  				DCC_AddEmbedField(embed2, "Cadeia", stringPCMD, true);
				format(stringPCMD, sizeof stringPCMD, "%s", ConvertTime(PlayerInfo[playerID][pJailTime]));
				DCC_AddEmbedField(embed2, "Tempo", stringPCMD, true);
			}
	  		else if(PlayerInfo[playerID][pJailed] == 3)
	  		{
    			format(stringPCMD, sizeof stringPCMD, "Cadeia Admin");
				DCC_AddEmbedField(embed2, "Cadeia", stringPCMD, true);
	    		format(stringPCMD, sizeof stringPCMD, "%s", ConvertTime(PlayerInfo[playerID][pJailTime]));
				DCC_AddEmbedField(embed2, "Tempo", stringPCMD, true);
			}
		}



  		if(PlayerInfo[playerID][pAdmin] >= 1)
  		{
  				new lolz[120];
				if(PlayerInfo[playerID][pSex] == 1)
				{
					if(PlayerInfo[playerID][pAdmin] == 1)lolz = "Aprendiz";
					if(PlayerInfo[playerID][pAdmin] == 2)lolz = "Estagiario";
					if(PlayerInfo[playerID][pAdmin] == 3)lolz = "Auxiliar";
					if(PlayerInfo[playerID][pAdmin] == 4)lolz = "Moderador";
					if(PlayerInfo[playerID][pAdmin] == 349)lolz = "Helper";
					if(PlayerInfo[playerID][pAdmin] == 1337)lolz = "Administrador";
					if(PlayerInfo[playerID][pAdmin] == 1338)lolz = "Master";
					if(PlayerInfo[playerID][pAdmin] == 1339)lolz = "Diretor";
					if(PlayerInfo[playerID][pAdmin] == 1340)lolz = "Sub-Dono";
					if(PlayerInfo[playerID][pAdmin] == 1341)lolz = "Dono";
					if(PlayerInfo[playerID][pAdmin] == 1342)lolz = "Fundador";
				}
 				else if(PlayerInfo[playerID][pSex] == 2)
				{
					if(PlayerInfo[playerID][pAdmin] == 1)lolz = "Aprendiz";
					if(PlayerInfo[playerID][pAdmin] == 2)lolz = "Estagiaria";
					if(PlayerInfo[playerID][pAdmin] == 3)lolz = "Auxiliaria";
					if(PlayerInfo[playerID][pAdmin] == 4)lolz = "Moderador";
					if(PlayerInfo[playerID][pAdmin] == 349)lolz = "Helper";
					if(PlayerInfo[playerID][pAdmin] == 1337)lolz = "Administradora";
					if(PlayerInfo[playerID][pAdmin] == 1338)lolz = "Master";
					if(PlayerInfo[playerID][pAdmin] == 1339)lolz = "Diretora";
					if(PlayerInfo[playerID][pAdmin] == 1340)lolz = "Sub-Dona";
					if(PlayerInfo[playerID][pAdmin] == 1341)lolz = "Dona";
					if(PlayerInfo[playerID][pAdmin] == 1342)lolz = "Fundadora";
				}
	    		format(stringPCMD, sizeof stringPCMD, "%s", lolz);
				DCC_AddEmbedField(embed2, "Cargo Administrativo", stringPCMD, true);
  		}
   		DCC_SendChannelEmbedMessage(channel, embed2, "");
  	    return 1;
	}
	/*if(!strcmp(command, "]vinculardiscord", false))
	{
		if(isBot){
			return 1;
		}

		//if(VinculacaoSis == false)
		//{
		    //DCC_SendChannelMessage(channel, "```ERRO: Este sistema foi desativado por um Fundador/Dono/Sub-Dono/Diretor pelo painel de gerenciamento /menusistema.```");
			//return 1;
		//}

  		new playerID;
		if(sscanf(stringDCC, "s[32]u", command, playerID))
		{
		    DCC_SendChannelMessage(channel, "USE: ]vinculardiscord [ID/Parte do Nick]");
			return 1;
		}
 		stringiddc = playerID;  //DCC_GetUserId(author, iddodcstring[playerID], DCC_ID_SIZE);

		
   		new iddcv[DCC_ID_SIZE];
		DCC_GetUserId(author, iddcv, DCC_ID_SIZE);
		if(!IsPlayerConnected(playerID))
		{
	   	    DCC_SendChannelMessage(channel, "```Nao ha nenhum jogador on-line com esse ID/Nick!```");
			return 1;
		}

		if(!gPlayerLogged[playerID])
		{
	   	    DCC_SendChannelMessage(channel, "```O Jogador esta na tela de login!```");
			return 1;
		}

		new verificarjacriada[DCC_USERNAME_SIZE];
DCC_GetUserName(author, verificarjacriada, DCC_USERNAME_SIZE);

		if(IsDCVinculado(verificarjacriada)) return DCC_SendChannelMessage(channel, "Alguem ja vinculou este Discord a alguma conta do jogo!");
		if(IsDCVinculado2(PlayerName(playerID))) return DCC_SendChannelMessage(channel, "Este jogador ja esta vinculado com alguma conta do discord!");
		if(strcmp(VincularDCInfo[playerID][pDiscord], "", true) == 0)
		{
			if(IsPlayerConnected(playerID) && gPlayerLogged[playerID])
			{
			    stringcodigo = random(141187118);
			    codigodc[playerID] = stringcodigo;
			    iddodcstring[playerID] = iddcv;
				DCC_SendChannelMessage(channel, "Foi enviado uma mensagem para voce no seu Privado (DM)!");
				format(stringDiscord, sizeof stringDiscord, "Use o codigo abaixo para vincular sua conta do discord com a conta do servidor. Basta apenas copiar e colar no dialog in-game.");
				DCC_CreatePrivateChannel(DCC_FindUserById(iddcv), "SendDMMessage2");

				new nick[DCC_USERNAME_SIZE];
				DCC_GetUserName(author, nick, DCC_USERNAME_SIZE);
	            Armazenarstrubgdc[playerID] = nick;
				AC_ShowPlayerDialog(playerID, 14964, DIALOG_STYLE_INPUT, fmat_return("VinculaÃ§Ã£o de Conta (%s - @%s)", PlayerName(playerID), nick), "{FFFFFF}Digite o cÃ³digo que foi informado no Discord aqui.\n\nVinculando sua conta do discord com a do jogo, vocÃª terÃ¡ vÃ¡rios benefÃ­cios\ncomo: recuperar a conta, ter a TAG vinculado no discord, e entre outros\nbenefÃ­cios que serÃ¡ adicionado ao passar do tempo.\n\n{6E6E6E}Caso vocÃª tenha solicitado a vinculaÃ§Ã£o, digite o cÃ³digo que foi enviado\nem seu DM, caso nÃ£o, clique no botÐ³o 'Cancelar'.", "Vincular", "Cancelar");
				return 1;
			}
		}
		else
		{
		    DCC_SendChannelMessage(channel, "```ERRO: Este jogador ja tem um Discord vinculado!```");
		    return 1;
		}
		format(stringPCMD, sizeof stringPCMD, "```Nao ha nenhum jogador on-line com este ID/Nick ou nao esta logado no servidor!```");
  	    DCC_SendChannelMessage(channel, stringPCMD);
		return 1;
	}*/
	if(!strcmp(command, "]infoserver", true))
	{
			new PlayerConectado;
			foreach(new i: Player)
			{
				if(IsPlayerConnected(i))
				{
					PlayerConectado++;
				}
			}
			new DCC_Embed:embed2 = DCC_CreateEmbed();
			format(stringPCMD, sizeof stringPCMD, "%d/%d", PlayerConectado, 43);
			DCC_AddEmbedField(embed2, "Jogadores Online", stringPCMD, true);


		    DCC_SetEmbedTitle(embed2, GetWeekDay());
            DCC_SetEmbedColor(embed2, 0xDF5454);
            DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
			DCC_SetEmbedThumbnail(embed2, "https://i.imgur.com/ZQv9trV.jpg");
            DCC_SetEmbedDescription(embed2, "");
            DCC_SendChannelEmbedMessage(channel, embed2, "");
	  	    return 1;
	}
	if(!strcmp(command, "]aviso", true))
	{
		if(isBot){
			return 1;
		}
		if(sscanf(stringDCC, "s[32]s[5000]", command, stringPCMD))
		{
		    DCC_SendChannelMessage(channel, "```USE: ]aviso [Mensagem]```");
			return 1;
		}
		new bool:role1;
        DCC_HasGuildMemberRole(DCC_FindGuildById("1371356677885919252"), author, DCC_FindRoleById("1371533143428960408"), role1);
		new bool:role2;
        DCC_HasGuildMemberRole(DCC_FindGuildById("1371356677885919252"), author, DCC_FindRoleById("1371533578625749102"), role2);
        if(role1 == false && role2 == false)
        {
            DCC_SendChannelMessage(channel, "```ERRO: Voce nao e um Fundador/Dono!```");
			return 1;
		}
		if(strlen(stringPCMD) >= 5001)
		{
		    DCC_SendChannelMessage(channel, "```ERRO: Sua mensagem precisa ter menos de 5mil caracteres!```");
			return 1;
		}
		DCC_DeleteMessage(message);
		new DCC_Embed:embed2 = DCC_CreateEmbed();
        DCC_SetEmbedTitle(embed2, "Aviso da Administracao");
        DCC_SetEmbedColor(embed2, 0xDF5454);
		DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
        DCC_SetEmbedThumbnail(embed2, "https://i.imgur.com/ZQv9trV.jpg");
        DCC_SetEmbedDescription(embed2, stringPCMD);
   		DCC_SendChannelEmbedMessage(channel, embed2, "");
	    return 1;
	}
	if(!strcmp(command, "]ativarmoedas", true))
	{
			if(sscanf(stringDCC, "s[32]s[32]fs[32]s[115]", command, NickDC, Valor, Forma, LinkComprovante))
			{
				DCC_SendChannelMessage(channel, "```USE: ]ativarmoedas [Nick no Servidor] [Valor] [Forma de Pagamento] [Link do Comprovante]```");
				return 1;
			}
			if(strcmp(Forma, "Pix", true) == 0 || strcmp(Forma, "GiftCard", true) == 0)
			{
				if(strfind(LinkComprovante, "https://", true) != -1)
				{
					// Não precisamos mais de DOF2DC aqui.
					if(!IsContaValida(NickDC)) return DCC_SendChannelMessage(channel, "```Essa conta nao existe nos nossos bancos de dados.```");

					new Query[2*300];
					mysql_format(MySQL, Query, sizeof Query, "SELECT * FROM `players` WHERE `Nick`='%e' LIMIT 1;", NickDC); // Alterado de `users` para `players` e `user_nome` para `Nick`
			   		mysql_query(MySQL, Query);
					if(cache_num_rows())
					{

						new nomeconta[MAX_PLAYER_NAME];
						new levelplayer;
						new idskin;
						new orgplayer;


						cache_get_value(0, "Nick", nomeconta, MAX_PLAYER_NAME); // Alterado de `user_nome` para `Nick`
						cache_get_value_int(0, "Level", levelplayer); // Alterado de `user_level` para `Level`
						cache_get_value_int(0, "Skin", idskin); // Alterado de `user_skin` para `Skin`
						cache_get_value_int(0, "Membro", orgplayer);
						new DCC_Embed:embed2 = DCC_CreateEmbed();

						format(stringModuloDC, sizeof(stringModuloDC), "DOACAO #%04d EM ANALISE!", ticketdc);
						DCC_SetEmbedTitle(embed2, stringModuloDC);
						DCC_SetEmbedColor(embed2, 0xFFFFFF);
						DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
						DCC_SetEmbedThumbnail(embed2, fmat_return("https://assets.open.mp/assets/images/skins/%d.png", idskin));
						DCC_SetEmbedDescription(embed2, "Ola, seu ticket para ativacao das suas moedas foi aberto e dentro do prazo de 72 Horas um de nossos Fundadores/Donos ativarao suas moedas em sua conta, nao se preocupe, voce sera avisado aqui quando ja estiver ativo.");
						format(stringPCMD, sizeof stringPCMD, "%s", nomeconta);
						DCC_AddEmbedField(embed2, "Nickname", stringPCMD, true);
						format(stringPCMD, sizeof stringPCMD, "%d", levelplayer);
						DCC_AddEmbedField(embed2, "Level", stringPCMD, true);
						format(stringPCMD, sizeof stringPCMD, "%s", GetOrgName(orgplayer));
						DCC_AddEmbedField(embed2, "Organizacao", stringPCMD, true);
						DCC_SendChannelEmbedMessage(channel, embed2, "");
						format(stringPCMD, 50, "doacao %04d", ticketdc);
						DCC_CreateGuildChannel(DCC_FindGuildById("1377041635027849287"), stringPCMD, GUILD_TEXT, "Ativar");

						new nome[DCC_USERNAME_SIZE];
						new discrim[80];
						DCC_GetUserName(author, nome, DCC_USERNAME_SIZE);
						DCC_GetUserDiscriminator(author, discrim, sizeof discrim);
						format(NickDCC, sizeof NickDCC, "%s#%s", nome, discrim);


						// Substituição do DOF2 para MySQL INSERT
						new iddiscordp[DCC_ID_SIZE];
						DCC_GetUserId(author, iddiscordp, DCC_ID_SIZE);

						new mysqlQuery[512];
						mysql_format(MySQL, mysqlQuery, sizeof(mysqlQuery),"INSERT INTO doacoes_discord (iddc, nick, valor, forma, link_comprovante) VALUES ('%e', '%e', %f, '%e', '%e')",iddiscordp, NickDC, Valor, Forma, LinkComprovante);
						mysql_tquery(MySQL, mysqlQuery);
						// Fim da substituição

						ticketdc++;
						}
						else
						{
							DCC_SendChannelMessage(channel, "```ERRO nao foi possivel encontar essa conta em nosso bancos de dados.```");
							return 1;
						}
				}
				else
				{
							DCC_SendChannelMessage(channel, "Este link de comprovante e invalido, tente hospedar a imagem do comprovante no site do: https://imgur.com/.");
				}
			}
			else
			{
							DCC_SendChannelMessage(channel, "```Desculpe, mas apenas usamos estas formas de pagamento: Pix e GiftCard.```");
			}
	  	    return 1;
	}
	if(!strcmp(command, "]negar", true))
	{
		new channelname[50];
		new Motivo[101];
		DCC_GetChannelName(channel, channelname, sizeof(channelname));
		if(strfind(channelname, "doacao-", true) != -1)
		{
			if(sscanf(stringDCC, "s[32]s[100]", command, Motivo))
			{
				DCC_SendChannelMessage(channel, "```USE: ]negar [Motivo]```");
				return 1;
			}
			new donationID;
            sscanf(channelname, "s[7]d", donationID);

            new Query[200];
            mysql_format(MySQL, Query, sizeof(Query), "SELECT iddc, id FROM doacoes_discord WHERE id = %d;", donationID);
            mysql_query(MySQL, Query);

            if(cache_num_rows())
            {
		 	    new username[128];
				new nome[DCC_USERNAME_SIZE];
				new discrim[80];
				DCC_GetUserName(author, nome, DCC_USERNAME_SIZE);
				DCC_GetUserDiscriminator(author, discrim, sizeof discrim);
				format(username, sizeof username, "%s#%s", nome, discrim);

	            new iddiscord64[DCC_ID_SIZE]; // Tamanho ajustado para DCC_ID_SIZE
                cache_get_value(0, "iddc", iddiscord64, sizeof(iddiscord64));
                new ticketIdFromDB;
                cache_get_value_int(0, "id", ticketIdFromDB);

	            new DCC_User:user = DCC_FindUserById(iddiscord64);
				format(stringDoacao, sizeof stringDoacao, "Ola, houve um erro na confirmacao de sua doacao, seguinte erro: **( %s )**, mensagem enviada por: %s. Caso tenha duvidas entre em contato conosco.\n\n**ID do Ticket:** #%04d", Motivo, username, ticketIdFromDB);
				DCC_CreatePrivateChannel(user, "ConfirmarMoedas"); // Chama a forward ConfirmarMoedas que envia a embed

				DCC_DeleteChannel(channel);
                mysql_format(MySQL, Query, sizeof(Query), "DELETE FROM doacoes_discord WHERE id = %d;", donationID);
                mysql_tquery(MySQL, Query);
			}
			else
			{
				DCC_SendChannelMessage(channel, "```Essa doacao nao foi encontrada no banco de dados!```");
			}
		}
		else
		{
			DCC_SendChannelMessage(channel, "```Voce nao esta em nenhum canal de tickets de moedas.```");
		}
		return 1;
	}
	if(!strcmp(command, "]confirmar", true))
	{
		new channelname[50];
		new Moedas, Bonus;
		DCC_GetChannelName(channel, channelname, sizeof(channelname));
		if(strfind(channelname, "doacao-", true) != -1)
		{
			if(sscanf(stringDCC, "s[32]dd", command, Moedas, Bonus))
			{
				DCC_SendChannelMessage(channel, "```USE: ]confirmar [Moedas] [Moedas Bonus (use apenas para ofertas)]```");
				return 1;
			}
			if(Moedas == 0) return DCC_SendChannelMessage(channel, "```Voce nao pode confirmar 0 moedas. Em caso de negar a doacao use ]negar.```");
			
            new donationID;
            sscanf(channelname, "s[7]d", donationID);

            new Query[256];
            mysql_format(MySQL, Query, sizeof(Query), "SELECT iddc, nick, valor, forma, link_comprovante FROM doacoes_discord WHERE id = %d;", donationID);
            mysql_query(MySQL, Query);

            if(cache_num_rows())
            {
                new db_iddc[DCC_ID_SIZE];
                new db_nick[MAX_PLAYER_NAME];
                new Float:db_valor;
                new db_forma[32];
                new db_linkcomprovante[128];

                cache_get_value(0, "iddc", db_iddc, sizeof(db_iddc));
                cache_get_value(0, "nick", db_nick, sizeof(db_nick));
                cache_get_value_float(0, "valor", db_valor);
                cache_get_value(0, "forma", db_forma, sizeof(db_forma));
                cache_get_value(0, "link_comprovante", db_linkcomprovante, sizeof(db_linkcomprovante));

				if(!IsContaValida(db_nick)) return DCC_SendChannelMessage(channel, "```A conta que as moedas seria ativada nao esta criada, pode ser que o player tenha mudado seu nick. Use ]negar pedindo para fazer outra solicitacao.```");
				new QueryUser[2*300];
			   	mysql_format(MySQL, QueryUser, sizeof QueryUser, "SELECT `ReceberMoedas` FROM `players` WHERE `Nick`='%e' LIMIT 1;", db_nick); // Alterado de `users` para `players` e `user_nome` para `Nick` e `user_recebercoins` para `ReceberMoedas`
			   	mysql_query(MySQL, QueryUser);
				if(cache_num_rows())
				{
					new moedasantigas;
					cache_get_value_int(0, "ReceberMoedas", moedasantigas); // Alterado de `user_recebercoins` para `ReceberMoedas`

					new username[128];
					new nome[DCC_USERNAME_SIZE];
					new discrim[80];
					DCC_GetUserName(author, nome, DCC_USERNAME_SIZE);
					DCC_GetUserDiscriminator(author, discrim, sizeof discrim);
					format(username, sizeof username, "%s#%s", nome, discrim);

					// Atualiza o banco de dados primeiro
					mysql_format(MySQL, QueryUser, sizeof QueryUser, "UPDATE `players` SET `ReceberMoedas`='%d' WHERE `Nick`='%e';", moedasantigas + Moedas + Bonus, db_nick); // Alterado de `users` para `players` e `user_nome` para `Nick` e `user_recebercoins` para `ReceberMoedas`
					mysql_tquery(MySQL, QueryUser);

					// Verifica se o jogador está online e atualiza a variável em jogo
					new playerID = GetPlayerIDByName(db_nick); // Assumindo que você tem uma função que retorna o ID do jogador pelo nome
					if(playerID != INVALID_PLAYER_ID && IsPlayerConnected(playerID) && gPlayerLogged[playerID]) // Se o jogador está online e logado
					{
						PlayerInfo[playerID][pReceberMoedas] += Moedas + Bonus; // Atualiza variável em jogo
						format(stringPCMD, sizeof stringPCMD, "[Compra Confirmada] Voce fez uma compra e agora possui: [%s] Moedas VIP's a serem resgatadas, digite /menuvip para recebe-las!", ConvertMoney(PlayerInfo[playerID][pReceberMoedas]));
						SendClientMessage(playerID, 0x00B9FFFF, stringPCMD);
					}
					
					format(stringPCMD, sizeof(stringPCMD), "*1340* Adm-Cmd: %s (no discord) ativou (%s) Moedas VIP para %s!", username, ConvertMoney(Moedas+Bonus), db_nick);
					ABroadCast(COR_OBS,stringPCMD,1340);
					format(stringPCMD, sizeof(stringPCMD), "%s (no discord) ativou (%s) Moedas VIP para %s!", username, ConvertMoney(Moedas+Bonus), db_nick);
					RecebeuMoeda(stringPCMD);

					new DCC_Embed:embed2 = DCC_CreateEmbed();

				    DCC_SetEmbedTitle(embed2, "DOACAO");
		            DCC_SetEmbedColor(embed2, 0xDF5454);
		            DCC_SetEmbedFooter(embed2, "Rede Phoenix [SA-MP: PC/Android] - Todos os direitos reservados.", "https://i.imgur.com/j5qEvA5.png");
		            DCC_SetEmbedThumbnail(embed2, "https://cdn.discordapp.com/attachments/1095027144410812507/1098046741800042566/RedePhoenix.gif");
		            DCC_SetEmbedDescription(embed2, " ");
		            
		            format(stringPCMD, sizeof stringPCMD, "%s", db_nick);
		            DCC_AddEmbedField(embed2, "Nick", stringPCMD, true);
					format(stringPCMD, sizeof stringPCMD, "R$%.02f", db_valor);
		            DCC_AddEmbedField(embed2, "Valor Doado", stringPCMD, true);
		            if(Bonus == 0){ format(stringPCMD, sizeof stringPCMD, "%s", ConvertMoney(Moedas));
					}
		            else
		            {
		            	format(stringPCMD, sizeof stringPCMD, "%s (+%s de bonus) | Total: %s MV", ConvertMoney(Moedas), ConvertMoney(Bonus), ConvertMoney(Moedas + Bonus));
					}
		            DCC_AddEmbedField(embed2, "Quantidade de Moedas", stringPCMD, true);
					format(stringPCMD, sizeof stringPCMD, "%s", db_forma);
		            DCC_AddEmbedField(embed2, "Forma de Pagamento", stringPCMD, true);
		            format(stringPCMD, sizeof stringPCMD, "%s", db_linkcomprovante);
					DCC_AddEmbedField(embed2, "Comprovante", stringPCMD, true);
					new ano, mes, dia;
					getdate(ano, mes, dia);
					new hora, minuto, segundo;
		 			gettime(hora, minuto, segundo);
					format(stringPCMD, sizeof stringPCMD, "%02d/%02d/%04d as %02d:%02d:%02d", dia, mes, ano, hora, minuto, segundo);
		            DCC_AddEmbedField(embed2, "Data e Hora", stringPCMD, true);
					format(stringPCMD, sizeof stringPCMD, "#%04d", donationID);
		            DCC_AddEmbedField(embed2, "ID", stringPCMD, true);
		            DCC_SendChannelEmbedMessage(DCC_FindChannelById("1079561697460756510"), embed2, ""); // Canal de lucros

		            new iddiscord64[DCC_ID_SIZE]; // Tamanho ajustado
		            format(iddiscord64, sizeof iddiscord64, db_iddc);
					new DCC_User:user = DCC_FindUserById(iddiscord64);
					format(stringDoacao, sizeof stringDoacao, "Ola, sua doacao foi confirmada e o valor de Moedas VIP foram debitadas em sua conta! Para resgata-las entre no jogo e use o comando /lojavip e clique em 'Receber Moedas'. Qualquer duvida ou problema entre em contato conosco.");
					DCC_CreatePrivateChannel(user, "MSGConfirmarMoedas", "d", Moedas+Bonus); // Envia DM para o jogador

					DCC_DeleteChannel(channel); // Apaga o canal de doação

					// Remover do MySQL após a confirmação
                    mysql_format(MySQL, Query, sizeof(Query), "DELETE FROM doacoes_discord WHERE id = %d;", donationID);
                    mysql_tquery(MySQL, Query);
				}
				else
				{
					DCC_SendChannelMessage(channel, "```A conta que as moedas seria ativada nao esta criada, pode ser que o player tenha mudado seu nick. Use ]negar pedindo para fazer outra solicitacao.```");
					return 1;
				}
			}
			else
			{
				DCC_SendChannelMessage(channel, "```Essa doacao nao foi encontrada no banco de dados!```");
			}
		}
		else
		{
			DCC_SendChannelMessage(channel, "```Voce nao esta em nenhum canal de tickets de moedas.```");
		}
		return 1;
	}
	/*if(!strcmp(command, "]mudarsenha", false))
	{
		if(isBot){
			return 1;
		}

		new novasenha[16];
		new nome[DCC_USERNAME_SIZE];

				DCC_GetUserName(author, nome, DCC_USERNAME_SIZE); 

				if(sscanf(stringDCC, "s[32]s[16]", command, novasenha))
				{
					DCC_SendChannelMessage(channel, "```USE: ]mudarsenha [Nova senha]```");
					return 1;
		}


				new Query[70+MAX_PLAYER_NAME];
				mysql_format(MySQL, Query, sizeof Query, "SELECT `NOMEDISCORD` FROM `discords` WHERE `NOMEDISCORD`='%e';", nome);
				mysql_query(MySQL, Query);
				if(cache_num_rows())
				{
					mysql_format(MySQL, Query, sizeof Query, "SELECT `IDDISCORD`, `CONTAVINCULADA` FROM `discords` WHERE `NOMEDISCORD`='%e';", nome);
					mysql_query(MySQL, Query);

					new iddcccccc[129];
					new nomedacontaaa[MAX_PLAYER_NAME];
							
					cache_get_value(0, "IDDISCORD", iddcccccc, sizeof(iddcccccc));
					cache_get_value(0, "CONTAVINCULADA", nomedacontaaa, sizeof(nomedacontaaa));
					format(stringDiscord, sizeof stringDiscord, "Voce alterou a sua senha com sucesso. Tire uma SS para nao esquecer a nova senha!");
					DCC_CreatePrivateChannel(DCC_FindUserById(iddcccccc), "msgalterarsenha", "ss", novasenha, nomedacontaaa);


					mysql_format(MySQL, Query, sizeof Query, "SELECT * FROM `users` WHERE `user_nome`='%e' LIMIT 1;", nomedacontaaa);
					mysql_tquery(MySQL, Query);
					mysql_format(MySQL, Query, sizeof Query, "UPDATE `users` SET `Senha`='%s' WHERE `user_nome`='%e';", novasenha, nomedacontaaa);
					mysql_tquery(MySQL, Query);
		}
				else
				{
					DCC_SendChannelMessage(channel, "```Sua conta do discord nao esta vinculada com nenhuma conta do jogo.```");
					return 1;
				}
				return 1;
	}*/
	if(strfind(command, "]", true) != -1)
	{
		new iddodiscord[DCC_ID_SIZE];
	    DCC_GetUserId(author, iddodiscord, DCC_ID_SIZE);
		DCC_SendChannelMessage(channel, fmat_return("Ola <@%s>! O comando que voce digitou (`%s`) nao foi reconhecido, use `]ajuda`!", iddodiscord, command));
	}
	return 1;
}