#define MAX_YOUTUBERS (20)

//------------------------------------------------------------------------------

enum enum_YoutuberInfo
{
	yt_id,
	
	yt_nome[MAX_PLAYER_NAME],
	yt_setadopor[MAX_PLAYER_NAME],

	yt_level,
	yt_data,
	yt_ultimapromo,
	
	yt_funcao[32]
}
new YoutuberInfo[MAX_YOUTUBERS][enum_YoutuberInfo],
    Iterator:Youtubers<MAX_YOUTUBERS>,
    PlayerYoutuberID[MAX_PLAYERS] = -1;

new YoutubeRank[][12] =
{
	"Nenhum",       // 0
	"Iniciante",    // 1
	"Experiente",   // 2
	"Master",       // 3
	"Parceiro",     // 4
	"Oficial",      // 5
	"Auxiliar",     // 6
	"Responsável"  	// 7
};

new AnuncioYoutube = 0,
	AnuncioYoutubePlayer[MAX_PLAYERS] = 0;

new bool:EmLive[MAX_PLAYERS];

//------------------------------------------------------------------------------

RP::CarregarYoutubers()
{
    new rows;
    cache_get_row_count(rows);

    if(rows)
    {
        new id;
        for(new rowid; rowid < rows; rowid ++)
        {
            id = Iter_Free(Youtubers);
            if(id == -1 || id == cellmin)
            {
                printf("[ERROR] Houve um erro ao carregar os Youtubers.");
                return SendRconCommand("exit");
            }

            cache_get_value_int(rowid, "yt_id", YoutuberInfo[id][yt_id]);
            
            cache_get_value(rowid, "yt_nome", YoutuberInfo[id][yt_nome], MAX_PLAYER_NAME);
            cache_get_value(rowid, "yt_setadopor", YoutuberInfo[id][yt_setadopor], MAX_PLAYER_NAME);
            
            cache_get_value_int(rowid, "yt_level", YoutuberInfo[id][yt_level]);
            cache_get_value_int(rowid, "yt_data", YoutuberInfo[id][yt_data]);
            cache_get_value_int(rowid, "yt_ultimapromo", YoutuberInfo[id][yt_ultimapromo]);
            
            cache_get_value(rowid, "yt_funcao", YoutuberInfo[id][yt_funcao], 32);
            
			Iter_Add(Youtubers, id);
        }
    }
    return printf("-> %04d : YouTubers carregados.", rows);
}

stock SalvarYoutuber(id)
{
    new Query[68];

    mysql_format(MySQL, Query, sizeof Query, "SELECT `yt_id` FROM `equipe_youtubers` WHERE `yt_id` = %d;", YoutuberInfo[id][yt_id]);
    mysql_tquery(MySQL, Query, "SalvarYoutuber_", "d", id);
}

RP::SalvarYoutuber_(id)
{
    if(cache_num_rows())
    {
        mysql_format(MySQL, MEGAString, sizeof MEGAString, "UPDATE `equipe_youtubers` SET \
            `yt_nome`='%e',\
            `yt_funcao`='%e',\
            `yt_level`=%d,\
            `yt_ultimapromo`=%d \
            WHERE `yt_id`=%d;",
            YoutuberInfo[id][yt_nome],
            YoutuberInfo[id][yt_funcao],
            YoutuberInfo[id][yt_level],
            YoutuberInfo[id][yt_ultimapromo],
            YoutuberInfo[id][yt_id]);
        mysql_pquery(MySQL, MEGAString);
    }
}

//------------------------------------------------------------------------------

stock GetYoutuberIndex(playerid)
{
    new index = -1;
    foreach(new id: Youtubers)
    {
        if(strcmp(YoutuberInfo[id][yt_nome], PlayerName(playerid)) == 0)
        {
            index = YoutuberInfo[id][yt_id];
            break;
        }
    }
    return index;
}

stock GetYoutuberID(playerid)
{
    new index = -1;
    foreach(new id: Youtubers)
    {
        if(strcmp(YoutuberInfo[id][yt_nome], PlayerName(playerid)) == 0)
        {
            index = id;
            break;
        }
    }
    return index;
}

RP::ChecarYoutuber(playerid)
{
	foreach(new i: Youtubers)
	{
	    if(!strcmp(YoutuberInfo[i][yt_nome], PlayerName(playerid), false))
			return i;
	}
	return -1;
}

RP::VagaYoutubers()
{
    new
		id = Iter_Free(Youtubers);

    if(id == -1 || id == cellmin)
        return 0;

	return 1;
}

//------------------------------------------------------------------------------

stock CriarYoutuber(playerid, level, youtuber, const funcao[])
{
    new id = Iter_Free(Youtubers);
    if(id == cellmin || id == -1)
        return SendMensagemErro(youtuber, "Não há mais vagas de YouTuber no Servidor.");

    new
		Query[225];

    mysql_format(MySQL, Query, sizeof Query, "INSERT INTO `equipe_youtubers`(`yt_nome`, `yt_level`, `yt_setadopor`, `yt_funcao`, `yt_data`) VALUES('%e', %d, '%e', '%e', %d);", PlayerName(playerid), level, PlayerName(youtuber), funcao, gettime());
    mysql_pquery(MySQL, Query, "CriarYoutuber_", "ddd", playerid, level, youtuber);
    return 1;
}

RP::CriarYoutuber_(playerid, level, youtuber)
{
    new
		id = Iter_Free(Youtubers),
		index = cache_insert_id(),
		Query[61];

    if(id == -1 || id == cellmin)
    {
        SendMensagemErro(youtuber, "Não há mais vagas de YouTuber no Servidor.");
        mysql_tquery(MySQL, fmat_return("DELETE FROM `equipe_youtubers` WHERE `yt_id` = %d;", index));
        return 0;
    }

    if(index == -1)
        return SendMensagemErro(playerid, "Ocorreu um erro na criação do YouTuber.");

    Iter_Add(Youtubers, id);

    mysql_format(MySQL, Query, sizeof Query, "SELECT * FROM `equipe_youtubers` WHERE `yt_id` = %d LIMIT 1;", index);
    mysql_pquery(MySQL, Query, "CriarYoutuber_1", "ddddd", playerid, level, youtuber, index, id);
    return 1;
}

RP::CriarYoutuber_1(playerid, level, youtuber, index, id)
{
    if(cache_num_rows())
    {
        cache_get_value_int(0, "yt_id", YoutuberInfo[id][yt_id]);
        
        cache_get_value(0, "yt_nome", YoutuberInfo[id][yt_nome], MAX_PLAYER_NAME);
        cache_get_value(0, "yt_setadopor", YoutuberInfo[id][yt_setadopor], MAX_PLAYER_NAME);
        
        cache_get_value_int(0, "yt_level", YoutuberInfo[id][yt_level]);
        cache_get_value_int(0, "yt_data", YoutuberInfo[id][yt_data]);
        cache_get_value_int(0, "yt_ultimapromo", YoutuberInfo[id][yt_ultimapromo]);
        
        cache_get_value(0, "yt_funcao", YoutuberInfo[id][yt_funcao], 32);

        PlayerYoutuberID[playerid] = id;
    }
    else
    {
        SendMensagemErro(youtuber, "Não há mais vagas de YouTuber no Servidor.");
        mysql_tquery(MySQL, fmat_return("DELETE FROM `equipe_youtubers` WHERE `yt_id` = %d;", index));
    }
}

stock DeletarYoutuber(id)
{
    new
		Query[51];

    mysql_format(MySQL, Query, sizeof Query, "DELETE FROM `equipe_youtubers` WHERE `yt_id` = %d;", YoutuberInfo[id][yt_id]);
    mysql_tquery(MySQL, Query);

    YoutuberInfo[id][yt_id] = 0;
    
    format(YoutuberInfo[id][yt_nome], 8, "Ninguém");
    YoutuberInfo[id][yt_setadopor][0] = EOS;
    
    YoutuberInfo[id][yt_level] = 0;
    YoutuberInfo[id][yt_data] = 0;
    YoutuberInfo[id][yt_ultimapromo] = 0;
    
   	YoutuberInfo[id][yt_funcao][0] = EOS;

    Iter_SafeRemove(Youtubers, id, id);
	return id;
}

stock SendYoutubeMessage(color, const message[], level = 1)
{
	foreach(new i: forYoutubers)
	{
		if(PlayerInfo[i][pYoutuber] >= level)
			SendClientMessage(i, color, message);
	}
	EscreverLog_MySQL("Youtubers", message);
	return 1;
}

//------------------------------------------------------------------------------

CMD:daryoutuber(playerid, const params[])
{
	if(!CheckConnect(playerid))
		return SendMensagemErro(playerid, "Você não está logado!");

	if(PlayerInfo[playerid][pYoutuber] < 6 && CheckAdmin(playerid, 1340, .infoserver = true))
		return 1;

	new level;
	if(sscanf(params, "ud", sscanfid, level))
		return SendMensagemUso(playerid, "/daryoutuber [ID/Parte do Nick] [Level de YouTuber]");

	if(!CheckConnect(sscanfid))
	    return SendMensagemErro(playerid, "Não há nenhum jogador on-line com esse ID/Nick!");

	if(level < 0 || level > 7)
	    return SendMensagemErro(playerid, "Cargo inválido, somente tem do level 1 ao 7 (0 retira o cargo).");

	if(PlayerInfo[sscanfid][pYoutuber] > PlayerInfo[playerid][pYoutuber])
	    return SendMensagemErro(playerid, "Você não pode promover um YouTuber acima do seu cargo.");

	if(PlayerInfo[playerid][pYoutuber] == 7 && PlayerInfo[playerid][pAdmin] < 1340)
		if(level < 0 || level > 6) return SendMensagemErro(playerid, "O Responsável pelos YouTubers só pode promover até o cargo (5).");

	if(PlayerInfo[playerid][pYoutuber] == 6 && PlayerInfo[playerid][pAdmin] < 1340)
		if(level < 0 || level > 5) return SendMensagemErro(playerid, "O Auxiliar pelos YouTubers só pode promover até o cargo (4).");

	if(level == 0)
	{
        if(Iter_Contains(forYoutubers, sscanfid))
    		Iter_Remove(forYoutubers, sscanfid);

		// Outros

		format(stringPCMD, sizeof stringPCMD, "[Retirada]: %s foi retirado dos YouTubers por %s, Cargo [%d]!", PlayerName(sscanfid), PlayerName(playerid), PlayerInfo[sscanfid][pYoutuber]);
		ABroadCast(COR_LIGHTRED, stringPCMD);
		EscreverLog_MySQL("Youtubers", stringPCMD);
		
		PlayerInfo[sscanfid][pYoutuber] = 0;
		EmLive[sscanfid] = false;
		
		SendClientMessage(sscanfid, COR_LIGHTRED, "Seu Cargo de YouTuber foi retirado por: %s!", PlayerName(playerid));

		new youtuberid = PlayerYoutuberID[sscanfid];

		if(youtuberid != -1)
		{
			DeletarYoutuber(youtuberid);
			PlayerYoutuberID[sscanfid] = -1;
		}

		OnPlayerSave(sscanfid);
		return 1;
	}

    if(!Iter_Contains(forYoutubers, sscanfid))
		Iter_Add(forYoutubers, sscanfid);

	// Outros

	SendClientMessage(sscanfid, COR_SERVER, "[YOUTUBE] Você foi promovido para nível %d por %s.", level, PlayerName(playerid));
	SendClientMessage(playerid, COR_SERVER, "Você promoveu o(a) %s para o level %d de YouTuber.", PlayerName(sscanfid), level);

	if(!PlayerInfo[sscanfid][pYoutuber])
		format(stringPCMD, sizeof(stringPCMD), "[Novo YouTuber]: %s adicionou %s para nível %d de YouTuber.", PlayerName(playerid), PlayerName(sscanfid), level);
	else if(level >= PlayerInfo[sscanfid][pYoutuber])
		format(stringPCMD, sizeof(stringPCMD), "[Promoção]: %s promoveu %s para nível %d de YouTuber.", PlayerName(playerid), PlayerName(sscanfid), level);
	else if(level <= PlayerInfo[sscanfid][pYoutuber])
		format(stringPCMD, sizeof(stringPCMD), "[Rebaixamento]: %s rebaixou %s para nível %d de YouTuber.", PlayerName(playerid), PlayerName(sscanfid), level);
	ABroadCast(COR_LIGHTRED, stringPCMD, .salvarlog = false);
	EscreverLog_MySQL("Youtubers", stringPCMD);

	PlayerInfo[sscanfid][pYoutuber] = level;

	// Outra parte do comando

    new TemYoutuber = -1;

    foreach(new id: Youtubers)
    {
        if(strcmp(YoutuberInfo[id][yt_nome], PlayerName(sscanfid)) == 0)
        {
            TemYoutuber = id;
            break;
        }
    }

    if(TemYoutuber == -1)
    {
        CriarYoutuber(sscanfid, level, playerid, "Desconhecido");
	}
	else
    {
        YoutuberInfo[TemYoutuber][yt_level] = level;
        YoutuberInfo[TemYoutuber][yt_ultimapromo] = gettime();

        SalvarYoutuber(TemYoutuber);
    }
	return 1;
}
alias:daryoutuber("daryt", "daryoutube")

CMD:any(playerid, const params[])
{
    if(!PlayerInfo[playerid][pYoutuber])
        return SendMensagemErro(playerid, "Você não está autorizado a utilizar este comando.");

	if(isnull(params))
		return SendMensagemUso(playerid, "/any [Mensagem]");

	if(TentouDivulgar(playerid, params) && PlayerInfo[playerid][pAdmin] < 1340)
	  	return 1;

	if(AnuncioYoutube - gettime() > 0)
	    return SendClientMessage(playerid, COR_GRAD1, "Alguém fez um anúncio recentemente, aguarde %s.", ConvertTime(AnuncioYoutube - gettime()));

	if(AnuncioYoutubePlayer[playerid] - gettime() > 0)
	    return SendClientMessage(playerid, COR_GRAD1, "Você já anúnciou recentemente, aguarde %s.", ConvertTime(AnuncioYoutubePlayer[playerid] - gettime()));

	switch(PlayerInfo[playerid][pYoutuber])
	{
	    case 1: AnuncioYoutubePlayer[playerid] = gettime() + (15 * 60);
	    case 2: AnuncioYoutubePlayer[playerid] = gettime() + (12 * 60);
	    case 3: AnuncioYoutubePlayer[playerid] = gettime() + (10 * 60);
		case 4: AnuncioYoutubePlayer[playerid] = gettime() + (8 * 60);
	    case 5: AnuncioYoutubePlayer[playerid] = gettime() + (5 * 60);
	}

	format(stringPCMD, sizeof stringPCMD, "[YouTuber %s] {FFFFFF}%s: {C4302B}%s", YoutubeRank[PlayerInfo[playerid][pYoutuber]], PlayerName(playerid), params);
	SendClientMessageToAll(0xC4302BFF, stringPCMD);
	
	AnuncioYoutube = gettime() + (2 * 60);
	return 1;
}
alias:any("avy", "avisoyoutube", "avisoyoutuber", "anuncioyoutube", "anuncioyoutuber")

CMD:cy(playerid, const params[])
{
    if(!PlayerInfo[playerid][pYoutuber])
        return SendMensagemErro(playerid, "Você não está autorizado a utilizar este comando.");

	if(isnull(params))
		return SendMensagemUso(playerid, "/cy [Mensagem] - Chat dos YouTubers");

	format(stringPCMD, sizeof(stringPCMD), "*%d* [{FFFFFF}%s{C4302B}] %s: %s", PlayerInfo[playerid][pYoutuber], YoutubeRank[PlayerInfo[playerid][pYoutuber]], PlayerName(playerid), params);
	SendYoutubeMessage(0xC4302BFF, stringPCMD);
	return 1;
}
alias:cy("chatyoutube", "chatyoutuber")

CMD:infoyoutubers(playerid)
{
    if(!PlayerInfo[playerid][pYoutuber])
        return SendMensagemErro(playerid, "Você não está autorizado a utilizar este comando.");

    format(MEGAString, 39, "Cargo\tYouTuber\tStatus\tResponsável\n");
    new level = 7, count;

    Novamente:

    foreach(new id: Youtubers)
    {
        if(YoutuberInfo[id][yt_level] == level)
        {
            LoopShow[playerid][count] = id;
     		strcat(MEGAString, fmat_return("{C4302B}%d.\t{C4302B}%s\t%s\t%s\n", YoutuberInfo[id][yt_level], YoutuberInfo[id][yt_nome], ReturnUser(YoutuberInfo[id][yt_nome]) != INVALID_PLAYER_ID ? "{00ff00}on-line" : "{ff0000}off-line", YoutuberInfo[id][yt_setadopor])), count++;
		}
    }

    if(level > 0)
    {
		--level;
        goto Novamente;
    }

    ShowPlayerDialog(playerid, DIALOG_YOUTUBERS, DIALOG_STYLE_TABLIST_HEADERS, fmat_return("{FFFFFF}YouTubers do Servidor: ({00FF00}%d{FFFFFF})", count), MEGAString, "Info+", "Fechar");
	return 1;
}
alias:infoyoutubers("infoyt", "infoyts", "infoyoutube", "youtubers", "yts")

CMD:live(playerid)
{
    if(!PlayerInfo[playerid][pYoutuber])
        return SendMensagemErro(playerid, "Você não está autorizado a utilizar este comando.");

	EmLive[playerid] = !EmLive[playerid];

	if(EmLive[playerid])
	{
		SendClientMessage(playerid, 0xdf4545FF, "[• LIVE] {FFFFFF}Você entrou no modo LIVE. Lembre-se de que esse modo só é permitido durante as lives. Caso não o utilize corretamente, estará sujeito a punições!");

		// Enviar mensagem para todos youtubers

	 	format(stringPCMD, sizeof stringPCMD, "[Stream] O YouTuber %s acaba de entrar no Modo Live!", PlayerName(playerid));
	    SendYoutubeMessage(0xC4302BFF, stringPCMD);
	}
	else
	{
		SendClientMessage(playerid, 0xf3f7f6FF, "[- LIVE OFF] {FFFFFF}Você saiu de modo LIVE.");

		// Enviar mensagem para todos youtubers

	 	format(stringPCMD, sizeof stringPCMD, "[Stream] O YouTuber %s saiu de Modo Live!", PlayerName(playerid));
	    SendYoutubeMessage(0xC4302BFF, stringPCMD);
	}
	return 1;
}

CMD:ajudayt(playerid)
{
    if(!PlayerInfo[playerid][pYoutuber])
        return SendMensagemErro(playerid, "Você não está autorizado a utilizar este comando.");

	ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, "Ajuda: {C4302B}YouTuber", "\
	{ffffff}Comandos:\n\
	{58D3F7}  * {ffffff}/cy {A4A4A4}- (Mandar uma mensagem no chat dos YouTubers)\n\
	{58D3F7}  * {ffffff}/any {A4A4A4}- (Enviar um anúncio exclusivo para anunciar sua Live)\n\
	{58D3F7}  * {ffffff}/live {A4A4A4}- (Entrar/Sair do Modo Live)\n\
	{58D3F7}  * {ffffff}/youtubers {A4A4A4}- (Ver a lista de YouTubers do Servidor)", "fechar", "");
	return 1;
}

CMD:lives(playerid)
{
	format(MEGAString, 17, "ID Nick\tCargo\n");

	foreach(new i: forYoutubers)
	{
		if(!EmLive[i])
		    continue;
	
		format(MEGAString, sizeof MEGAString, "%s{6E6E6E}%03d {FFFFFF}%s\t%s\n", MEGAString, i, PlayerName(i), YoutubeRank[PlayerInfo[i][pYoutuber]]);
	}
	
	ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Lista de YouTubers: {FF0000}AO VIVO", MEGAString, "Fechar", "");
	return 1;
}
