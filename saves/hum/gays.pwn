#define MAX_GAYS (20)
new GayInfo[MAX_GAYS][MAX_PLAYER_NAME];

// Callbacks

forward CarregarGays();
public CarregarGays()
{
	// antes de tudo ...

	Loop:i(0, MAX_GAYS)
		format(GayInfo[i], 8, "Ninguém");

	// ...

	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
	    new
			gay_id;

	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "gay_id", gay_id);
	        cache_get_value(rowid, "gay_nome", GayInfo[gay_id], MAX_PLAYER_NAME);
	    }
	}
	return printf("-> %04d : Gays carregados.", rows);
}

stock SalvarGay(gay_id)
{
	new
		Query[56];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `gay_id` FROM `equipe_gays` WHERE `gay_id` = %d;", gay_id);
	mysql_tquery(MySQL, Query, "SalvarGay_", "i", gay_id);
	return 1;
}

forward SalvarGay_(gay_id);
public SalvarGay_(gay_id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `equipe_gays` SET \
    		`gay_nome` = '%e' \
    		WHERE `gay_id` = %d;",
        GayInfo[gay_id],
		gay_id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    else
    {
    	mysql_tquery(MySQL, fmat_return("INSERT INTO `equipe_gays`(`gay_id`) VALUES (%d);", gay_id));
    	SalvarGay(gay_id);
    }
}

forward GaysVaga();
public GaysVaga()
{
	Loop:i(0, MAX_GAYS)
	{
	    if(!strcmp(GayInfo[i], "Ninguém", false))
			return 1;
	}
	return 0;
}

// Comandos

CMD:newgay(playerid, const params[])
{
	if(CheckAdmin(playerid, 1339))
	    return 1;

	if(!GaysVaga())
		return SendMensagemUso(playerid, "Não há mais vagas na lista, use: /cleargay primeiro.");

	new vaga;
	if(sscanf(params, "ud", sscanfid, vaga))
		return SendMensagemUso(playerid, "/novogay [ID/Parte do Nick] [Vaga]");

	if(vaga < 0 || vaga >= MAX_GAYS)
		return SendMensagemUso(playerid, "Vaga manima 0, maximo 19!");

	if(!Comparar(GayInfo[vaga], "Ninguém"))
	   	return SendMensagemUso(playerid, "Já há um gay nessa vaga, limpe ela primeiro: /cleargay.");

	if(!CheckConnect(sscanfid))
	    return SendMensagemErro(playerid, "Não há nenhum jogador on-line com esse ID/Nick!");
	    
	SendClientMessage(sscanfid, COR_SERVER, "* Administrador: %s, Tornou você o novo gay do servidor!", PlayerName(playerid));
	SendClientMessage(playerid, COR_SERVER, "* Você tornou %s o novo gay do servidor.", PlayerName(sscanfid));

	format(GayInfo[vaga], MAX_PLAYER_NAME, PlayerName(sscanfid));
	SalvarGay(vaga);
	return 1;
}
alias:newgay("novogay")

CMD:cleargay(playerid, const params[])
{
	if(CheckAdmin(playerid, 1339))
	    return 1;

	if(sscanf(params, "d", sscanfid))
		return SendMensagemUso(playerid, "/cleargay [Vaga]");

	if(sscanfid < 0 || sscanfid >= MAX_GAYS)
		return SendMensagemUso(playerid, "Vaga mï¿½nima 0, mï¿½ximo 19!");

	SendClientMessage(playerid, COR_SERVER, "* Você limpou a vaga de: %s, Número [%d]!", GayInfo[sscanfid], sscanfid);

	format(GayInfo[sscanfid], 8, "Ninguém");
	SalvarGay(sscanfid);
	return 1;
}
alias:cleargay("limpargay")

CMD:gays(playerid)
{
	format(MEGAString, sizeof MEGAString, "Vaga\tTipo\tMembro\n\
	00\tGayzão\t%s\n\
	01\tGayzinho\t%s\n\
	02\tBiba\t%s\n\
	03\tLíder\t%s\n", GayInfo[0], GayInfo[1], GayInfo[2], GayInfo[3]);
	Loop:i(4, 20)
	{
		format(stringPCMD, sizeof(stringPCMD), "%02d\tGay\t%s\n", i, GayInfo[i]);
		strcat(MEGAString, stringPCMD);
	}
	ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_TABLIST_HEADERS, "Gays do Servidor", MEGAString, "Fechar", "");
    return 1;
}
