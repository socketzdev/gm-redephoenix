#define		Pasta_Logs              "Administrativo/Logs/%s.ini"

// Variï¿½veis

new AguardarLog[MAX_PLAYERS];

new LogName[MAX_PLAYERS][64],
	LogPage[MAX_PLAYERS],
	LogSelecionado[MAX_PLAYERS][128];

static LogLines[MAX_PLAYERS];

// Funï¿½ï¿½es

stock ExibirLog(playerid, const log[], const name[], pagina = 0)
{
	if(!MenuSistema[sistema_consultalogs][msStatus])
		return SendMensagemErro(playerid, "A Consulta de Logs está desativada, consulte usando: (/menusistema).");

	if(!fexist(log))
	    return SendClientMessage(playerid, COR_LIGHTRED, "[LOG]: Não há logs em nosso Banco de Dados Referente a isso!");

	if(AguardarLog[playerid]-gettime() > 0)
	    return SendClientMessage(playerid, COR_GRAD1, "* Aguarde %d segundos para poder visualizar um log novamente!", AguardarLog[playerid]-gettime());

	new
		lines = 25,
		linescount,
		testarproximo,
		numeropaginas,
		Buffer[1000],
		TotalLines,
	 	Lines,
	 	File:LogFile = fopen(log, io_read);

	if(!Comparar(LogSelecionado[playerid], log) || LogLines[playerid] == 0)
	{
	    LogLines[playerid] = 0;

		while(fread(LogFile, Buffer))
			LogLines[playerid]++;

        TotalLines = LogLines[playerid];
	}
	else
	    TotalLines = LogLines[playerid];

	if(TotalLines > 30)
		numeropaginas = TotalLines/30;
    testarproximo = pagina*30;

 	strmid(LogSelecionado[playerid], log, 0, strlen(log), 128);
 	strmid(LogName[playerid], name, 0, strlen(name), 64);

 	LogPage[playerid] = pagina;

	if(pagina > numeropaginas)
		return SendMensagemErro(playerid, "Não há mais logs para serem exibidos!");
	else if(pagina < 0)
		return ExibirLog(playerid, LogSelecionado[playerid], LogName[playerid]);

	fseek(LogFile, seek_start);
	MEGAString_2[0] = EOS;

    while(fread(LogFile, Buffer))
    {
    	Lines++;
    	if(TotalLines-Lines-testarproximo > lines)
    	    continue;

		strcat(MEGAString_2, Buffer);
		linescount++;

		if(linescount > lines)
			break;
	}

 	format(stringPCMD, sizeof stringPCMD, "(%d/%d) - Log: %s", pagina, numeropaginas, name);
 	ShowPlayerDialog(playerid, DIALOG_LOGS, DIALOG_STYLE_MSGBOX, stringPCMD, MEGAString_2, "Fechar", "Opções");

	fclose(LogFile);
	AguardarLog[playerid] = gettime()+1;
	return 1;
}

stock EscreverLog(const log[], const source[], va_args<>)
{
	if(!MenuSistema[sistema_registrologs][msStatus])
	    return 0;

	new File:fileLog, fileString[500], string[200];

	format(fileString, sizeof fileString, Pasta_Logs, log);
	fileLog = fopen(fileString, io_append);

	if(fileLog)
	{
	    static date[3];
	    static shour[3];

        getdate(date[2], date[1], date[0]);
        gettime(shour[0], shour[1], shour[2]);

        va_format(string, sizeof string, source, va_start<2>);

	    format(fileString, sizeof (fileString), "[%02d/%02d/%04d - %02d:%02d:%02d] - %s\r\n", date[0], date[1], date[2], shour[0], shour[1], shour[2], string);

	    fwrite(fileLog, fileString);
	    fclose(fileLog);
	}
	return 1;
}