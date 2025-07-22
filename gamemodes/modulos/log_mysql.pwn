// Variï¿½veis

new countRows[MAX_PLAYERS],
	queryTable[MAX_PLAYERS][30],
	queryName[MAX_PLAYERS][30],
	queryFilter[MAX_PLAYERS][30],
	queryMin[MAX_PLAYERS],
	queryMax[MAX_PLAYERS],
	queryPage[MAX_PLAYERS],
 	AguardarLogs[MAX_PLAYERS],
	QUERY_PAGE = 25;
	
stock EscreverLog_MySQL(const log[], const source[], va_args<>)
{
	if(!MenuSistema[sistema_registrologs][msStatus])
	    return 0;

    new string[256], Query[500 + 256];
    va_format(string, sizeof(string), source, va_start<2>);

	if(strlen(string) > 250)
	    return 1;

    mysql_format(MySQL_logs, Query, sizeof Query, "INSERT INTO `%e`(`data`, `log`) VALUES(%d, '[%e] - %e');", log, gettime(), ConverterUnix(gettime(), .type = 1), string);
    mysql_tquery(MySQL_logs, Query);
    return 1;
}

stock showLogs(playerid, const table[], const name[], const filter[] = "", reset = true)
{
	if(strlen(table) > 30 || strlen(name) > 30 || strlen(filter) > 30)
	    return SendMensagemErro(playerid, "Você inseriu alguma informação muito grande!");

	if(reset)
	{
		if(!MenuSistema[sistema_consultalogs][msStatus])
			return SendMensagemErro(playerid, "A Consulta de Logs está desativada, consulte usando: (/menusistema).");

	    if(AguardarLogs[playerid]-gettime() > 0)
	        return SendClientMessage(playerid, COR_GRAD1, "Você só pode consultar os Logs a cada %d segundos!", AguardarLogs[playerid]-gettime());

	    queryMin[playerid] = 0;
	    queryMax[playerid] = QUERY_PAGE;
	}

	format(queryTable[playerid], 30, table);
	format(queryName[playerid], 30, name);
    format(queryFilter[playerid], 30, filter);

    //--------------------------------------------------------------------------

	new Query[51];

	mysql_format(MySQL_logs, Query, sizeof Query, "SHOW TABLES LIKE '%e';", table);
	mysql_tquery(MySQL_logs, Query, "LogSearch", "d", playerid);
	return 1;
}

// Query

RP::LogSearch(playerid)
{
    if(cache_num_rows())
    {
        ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, " ", "{FFFFFF}Aguarde enquanto os logs sejam lidos..", "Fechar", "");
        
        //----------------------------------------------------------------------
        
		new Query[105];
        
        if(isnull(queryFilter[playerid]))
        {
			mysql_format(MySQL_logs, Query, 51, "SELECT `id` FROM `%e`;", queryTable[playerid]);
        }
        else
        {
            mysql_format(MySQL_logs, Query, sizeof Query, "SELECT `id` FROM `%e` WHERE `log` LIKE '%%%e%%';", queryTable[playerid], queryFilter[playerid]);
        }
        
        mysql_tquery(MySQL_logs, Query, "LogSearch_2", "d", playerid);
	}
	else
	{
 		SendClientMessage(playerid, COR_LIGHTRED, "[LOG]: Não há logs em nosso Banco de Dados Referente a isso!");
	}
	return 1;
}

RP::LogSearch_2(playerid)
{
    cache_get_row_count(queryPage[playerid]);

    if(isnull(queryFilter[playerid]))
    {
        new Query[81];
    
        mysql_format(MySQL_logs, Query, sizeof Query, "SELECT * FROM `%e` ORDER BY `id` DESC LIMIT %d,%d;", queryTable[playerid], queryMin[playerid], QUERY_PAGE);
		mysql_tquery(MySQL_logs, Query, "LogSearch_3", "d", playerid);
	}
	else
	{
	    new Query[135];
	
	    mysql_format(MySQL_logs, Query, sizeof Query, "SELECT * FROM `%e` WHERE `log` LIKE '%%%e%%' ORDER BY `id` DESC LIMIT %d,%d;", queryTable[playerid], queryFilter[playerid], queryMin[playerid], QUERY_PAGE);
		mysql_tquery(MySQL_logs, Query, "LogSearch_3", "d", playerid);
	}

	AguardarLogs[playerid] = gettime()+2;
	return 1;
}

RP::LogSearch_3(playerid)
{
    new rows;
    cache_get_row_count(rows);

    if(rows)
    {
        new data, log[256];
        MEGAString_2[0] = EOS;

        for(new i; i < rows; ++i)
        {
            cache_get_value_int(i, "data", data);
            cache_get_value(i, "log", log, sizeof log);

            format(MEGAString_2, sizeof MEGAString_2, "%s%s\n", MEGAString_2, log);
        }

        countRows[playerid] = rows;
        ShowPlayerDialog(playerid, DIALOG_MYSQL_LOGS, DIALOG_STYLE_MSGBOX, isnull(queryFilter[playerid]) ? fmat_return("(%d/%d) - Log: %s", queryMin[playerid]/20, queryPage[playerid]/20, queryName[playerid]) : fmat_return("(%d/%d) - Log: %s, Pesquisa: %s", queryMin[playerid]/20, queryPage[playerid]/20, queryName[playerid], queryFilter[playerid]), MEGAString_2, "Opções", "Cancelar");
    }
    else
        ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, "Buscando log", "Não foi encontrado nenhum registro.", "Fechar", "");
	return 1;
}