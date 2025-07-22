#define MAX_RIFAS (10)

// Variï¿½veis

enum RifaStatus
{
    RIFA_NAO_INICIADA,
    RIFA_EM_ANDAMENTO,
    RIFA_ENCERRADA
}

enum enum_RifaInfo
{
	rifa_id,
	RifaStatus:rifa_status,
	
	rifa_nome[50],
	rifa_descricao[50],
	
	rifa_moedas,
	rifa_dinheiro
}
new RifaInfo[MAX_RIFAS][enum_RifaInfo],
    Iterator:Rifa<MAX_RIFAS>;

// - Criando rifas

enum parte_criar_rifa
{
	parte_nenhum,
	parte_nome,
	parte_descricao,
	parte_moedas,
	parte_dinheiro
}

new
	parte_criar_rifa:CriandoRifa_parte[MAX_PLAYERS] = parte_nenhum,
	RifaStatus:CriandoRifa_status[MAX_PLAYERS] = RIFA_NAO_INICIADA,
	CriandoRifa_nome[MAX_PLAYERS][50],
	CriandoRifa_descricao[MAX_PLAYERS][50],
	CriandoRifa_moedas[MAX_PLAYERS],
	CriandoRifa_dinheiro[MAX_PLAYERS];

// Stocks

// - Banco de dados

forward CarregarRifas();
public CarregarRifas()
{
	new rows;
	cache_get_row_count(rows);

	if(rows)
	{
	    new id;
	
	    for(new rowid; rowid < rows; ++rowid)
	    {
			id = Iter_Free(Rifa);
			
			if(id == -1 || id == cellmin)
			    break;
	    
	        cache_get_value_int(rowid, "rifa_id", RifaInfo[id][rifa_id]);
	        cache_get_value_int(rowid, "rifa_status", _:RifaInfo[id][rifa_status]);
	        
	        cache_get_value(rowid, "rifa_nome", RifaInfo[id][rifa_nome], 50);
	        cache_get_value(rowid, "rifa_descricao", RifaInfo[id][rifa_descricao], 50);
	        
	        cache_get_value_int(rowid, "rifa_moedas", RifaInfo[id][rifa_moedas]);
	        cache_get_value_int(rowid, "rifa_dinheiro", RifaInfo[id][rifa_dinheiro]);
	        
	        Iter_Add(Rifa, id);
	    }
	}
	return printf("-> %04d : Rifas carregadas.", rows);
}

stock SalvarRifa(id)
{
	new Query[61];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `rifa_id` FROM `rifas` WHERE `rifa_id` = %d;", id);
	mysql_tquery(MySQL, Query, "SalvarRifa_", "i", id);
	return 1;
}

RP::SalvarRifa_(id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `rifas` SET \
    		`rifa_status` = %d,\
    		`rifa_nome` = '%e',\
    		`rifa_descricao` = '%e',\
    		`rifa_moedas` = %d,\
    		`rifa_dinheiro` = %d \
    		WHERE `rifa_id` = %d;",
        _:RifaInfo[id][rifa_status],
        RifaInfo[id][rifa_nome],
        RifaInfo[id][rifa_descricao],
        RifaInfo[id][rifa_moedas],
        RifaInfo[id][rifa_dinheiro],
		id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    return 1;
}

forward CriandoRifa(playerid, id);
public CriandoRifa(playerid, id)
{
	if(id == -1)
	    return SendMensagemErro(playerid, "Não foi possível criar a Rifa.");

    RifaInfo[id][rifa_id] = cache_insert_id();
    RifaInfo[id][rifa_status] = CriandoRifa_status[playerid];

	format(RifaInfo[id][rifa_nome], 50, CriandoRifa_nome[playerid]);
	format(RifaInfo[id][rifa_descricao], 50, CriandoRifa_descricao[playerid]);

    RifaInfo[id][rifa_moedas] = CriandoRifa_moedas[playerid];
    RifaInfo[id][rifa_dinheiro] = CriandoRifa_dinheiro[playerid];

    Iter_Add(Rifa, id);

	SendClientMessage(playerid, COR_VERDE, "Rifa #%d criada com sucesso! Digite /listarifas para ver as disponíveis.", RifaInfo[id][rifa_id]);
    EscreverLog_MySQL("Rifa", "%s [ID: %d] criou a Rifa #d com o nome: [%s], descrição: [%s] e valores: [Moedas: %s | Dinheiro: %s]", PlayerName(playerid), PlayerInfo[playerid][pID], CriandoRifa_nome[playerid], CriandoRifa_descricao[playerid], ConvertMoney(CriandoRifa_moedas[playerid]), ConvertMoney(CriandoRifa_dinheiro[playerid]));
	return 1;
}

forward ComprandoRifa(playerid, id);
public ComprandoRifa(playerid, id)
{
	if(id == -1)
	    return SendMensagemErro(playerid, "Não foi possível comprar esta Rifa.");

	new numero = cache_insert_id();

	GivePlayerMoedas(playerid, -RifaInfo[id][rifa_moedas]);
	GivePlayerMoneyEx(playerid, -RifaInfo[id][rifa_dinheiro]);

    SendClientMessage(playerid, COR_VERDE, "[RIFA] Você comprou o número %d na Rifa do %s #%d.", numero, RifaInfo[id][rifa_nome], RifaInfo[id][rifa_id]);
    EscreverLog_MySQL("Rifa", "%s [ID: %d] comprou o número %d na Rifa #%d", PlayerName(playerid), PlayerInfo[playerid][pID], numero, RifaInfo[id][rifa_id]);
	return 1;
}

forward SorteandoRifa(playerid, id);
public SorteandoRifa(playerid, id)
{
	if(id == -1)
	    return SendMensagemErro(playerid, "Não foi possível sortear esta Rifa.");

    if(cache_num_rows())
    {
        new sorteio_rifa_id, sorteio_rifa_owner_id, sorteio_rifa_numero;
    
        cache_get_value_int(0, "rifa_id", sorteio_rifa_id);
        cache_get_value_int(0, "rifa_owner_id", sorteio_rifa_owner_id);
        cache_get_value_int(0, "rifa_numero", sorteio_rifa_numero);
        
        SendClientMessage(playerid, COR_VERDE, "[RIFA] O número sorteado foi o {FF0000}%d {00FF00}do ganhador %s [ID: %d] da Rifa %d.", sorteio_rifa_numero, getNickById(sorteio_rifa_owner_id), sorteio_rifa_owner_id, sorteio_rifa_id);
    }
    else
        SendMensagemErro(playerid, "Ninguém comprou algum número nessa rifa ainda!");
	return 1;
}

forward MostrarRifas(playerid);
public MostrarRifas(playerid)
{
	new rows;
	cache_get_row_count(rows);

	if(rows)
	{
	    new rifa, numero;
	    format(MEGAString, 15, "Rifa\tNúmero\n");
	
	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "rifa_id", rifa);
	        cache_get_value_int(rowid, "rifa_numero", numero);
	    
			format(MEGAString, sizeof MEGAString, "%sRifa {AFAFAF}#%d\tnº {00ff00}%d\n", MEGAString, rifa, numero);
	    }
	    
	    ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_TABLIST_HEADERS, "Meus números da Rifa", MEGAString, "Fechar", "");
	}
	else
	    ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, " ", "{FFFFFF}Não foi encontrado nenhuma rifa no banco de dados!", "Fechar", "");
	return 1;
}

// - Outros

stock ShowDialogCriarRifa(playerid)
{
	new Str_rifa_status[21];

	switch(CriandoRifa_status[playerid])
	{
		case RIFA_NAO_INICIADA: format(Str_rifa_status, 21, "{FFA500}Não iniciada");
	    case RIFA_EM_ANDAMENTO: format(Str_rifa_status, 21, "{00FF00}Em andamento");
	    case RIFA_ENCERRADA:    format(Str_rifa_status, 18, "{FF0000}Encerrada");
	}
	
	format(MEGAString, sizeof MEGAString, "\
	Opção\tInformação\n\
	Status da Rifa\t%s\n\
	Nome da Rifa\t{A4A4A4}%s\n\
	Descrição da Rifa\t{6E6E6E}%s\n\
	Moedas VIP\t{00AAFF}%s\n\
	Dinheiro\tR${00AA00}%s\n\
	{6E6E6E}Criar Rifa", Str_rifa_status, CriandoRifa_nome[playerid], CriandoRifa_descricao[playerid], ConvertMoney(CriandoRifa_moedas[playerid]), ConvertMoney(CriandoRifa_dinheiro[playerid]));
	ShowPlayerDialog(playerid, DIALOG_CRIANDO_RIFA, DIALOG_STYLE_TABLIST_HEADERS, "Criando Rifa", MEGAString, "Selecionar", "Fechar");
	return 1;
}

stock ShowDialogEditarRifa(playerid, id)
{
	if(id == -1)
	    return SendMensagemErro(playerid, "Essa rifa não existe.");

	new Str_rifa_status[21];

	switch(RifaInfo[id][rifa_status])
	{
		case RIFA_NAO_INICIADA: format(Str_rifa_status, 21, "{FFA500}Não iniciada");
	    case RIFA_EM_ANDAMENTO: format(Str_rifa_status, 21, "{00FF00}Em andamento");
	    case RIFA_ENCERRADA:    format(Str_rifa_status, 18, "{FF0000}Encerrada");
	}

	format(MEGAString, sizeof MEGAString, "\
	Opção\tInformação\n\
	Status da Rifa\t%s\n\
	Nome da Rifa\t{A4A4A4}%s\n\
	Descrição da Rifa\t{6E6E6E}%s\n\
	Moedas VIP\t{00AAFF}%s\n\
	Dinheiro\tR${00AA00}%s\n\
	{6E6E6E}Sortear rifa\n\
	{FF0000}Deletar rifa", Str_rifa_status, RifaInfo[id][rifa_nome], RifaInfo[id][rifa_descricao], ConvertMoney(RifaInfo[id][rifa_moedas]), ConvertMoney(RifaInfo[id][rifa_dinheiro]));
	ShowPlayerDialog(playerid, DIALOG_EDITAR_RIFA_2, DIALOG_STYLE_TABLIST_HEADERS, "Editando Rifa", MEGAString, "Selecionar", "Fechar");
	return 1;
}

// Comandos

CMD:criarrifa(playerid)
{
	if(CheckAdmin(playerid, 1340))
	    return 1;
	    
    CriandoRifa_parte[playerid] = parte_nenhum;
    CriandoRifa_status[playerid] = RIFA_NAO_INICIADA;

	format(CriandoRifa_nome[playerid], 7, "Nenhum");
    format(CriandoRifa_descricao[playerid], 8, "Nenhuma");

    CriandoRifa_moedas[playerid] = 0;
    CriandoRifa_dinheiro[playerid] = 0;
	    
	ShowDialogCriarRifa(playerid);
	return 1;
}

CMD:listarifas(playerid)
{
	if(CheckAdmin(playerid, 1340))
	    return 1;

	new count, Str_rifa_status[21];
	format(MEGAString, 36, "ID Nome\tDescrição\tStatus\tValor\n");

	foreach(new id: Rifa)
	{
		switch(RifaInfo[id][rifa_status])
		{
			case RIFA_NAO_INICIADA: format(Str_rifa_status, 21, "{FFA500}Não iniciada");
		    case RIFA_EM_ANDAMENTO: format(Str_rifa_status, 21, "{00FF00}Em andamento");
		    case RIFA_ENCERRADA:    format(Str_rifa_status, 18, "{FF0000}Encerrada");
		}

	    format(MEGAString, sizeof MEGAString, "%s#%d %s\t%s\t%s\tMoedas VIP: {00AAFF}ï¿½%s {AFAFAF}- {FFFFFF}Dinheiro: R${00AA00}%s\n", MEGAString, RifaInfo[id][rifa_id], RifaInfo[id][rifa_nome], RifaInfo[id][rifa_descricao], Str_rifa_status, ConvertMoney(RifaInfo[id][rifa_moedas]), ConvertMoney(RifaInfo[id][rifa_dinheiro]));
	    LoopShow[playerid][count] = id, count++;
	}
	
	ShowPlayerDialog(playerid, DIALOG_EDITAR_RIFA, DIALOG_STYLE_TABLIST_HEADERS, "Rifas", MEGAString, "Selecionar", "Fechar");
	return 1;
}

CMD:rifas(playerid)
{
	new count;
	format(MEGAString, 29, "ID\tNome\tDescrição\tValor\n");

	foreach(new id: Rifa)
	{
	    format(MEGAString, sizeof MEGAString, "%s#%d\t%s\t%s\tMoedas VIP: {00AAFF}ï¿½%s {AFAFAF}- {FFFFFF}Dinheiro: R${00AA00}%s\n", MEGAString, RifaInfo[id][rifa_id], RifaInfo[id][rifa_nome], RifaInfo[id][rifa_descricao], ConvertMoney(RifaInfo[id][rifa_moedas]), ConvertMoney(RifaInfo[id][rifa_dinheiro]));
	    LoopShow[playerid][count] = id, count++;
	}

	ShowPlayerDialog(playerid, DIALOG_COMPRAR_RIFA, DIALOG_STYLE_TABLIST_HEADERS, "Rifas", MEGAString, "Comprar", "Fechar");
	return 1;
}

CMD:minhasrifas(playerid)
{
    ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, " ", "{FFFFFF}Aguarde enquanto suas rifas seja carregadas..", "Fechar", "");
    
    // Banco de dados
    
    new Query[67];
    
	mysql_format(MySQL, Query, sizeof Query, "SELECT * FROM `rifas_numeros` WHERE `rifa_owner_id` = %d;", PlayerInfo[playerid][pID]);
	mysql_tquery(MySQL, Query, "MostrarRifas", "i", playerid);
	return 1;
}
