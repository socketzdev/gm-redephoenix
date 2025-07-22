#define MAX_IMPOSTOS (9)

enum
{
	imposto_casas,
	imposto_empresas,
	imposto_fazendas,
	impostos_faturamento_empresas,
	impostos_faturamento_fazendas,
	imposto_venda_armas,
	imposto_aluguel,
	imposto_multas,
	imposto_renda
}

enum TipoImpostos
{
    impostomuitobaixo,
    impostobaixo,
    impostomedio,
    impostoalto,
    impostomuitoalto
}

new ListaImpostos[5][] =
{
    "Impostos muito baixo",
    "Impostos baixo",
    "Impostos médio",
    "Impostos alto",
    "Impostos muito alto"
};

enum enum_ImpostoInfo
{
	impostoNome[24],
	TipoImpostos:impostoTipo,
	impostoArrecadado
}
new ImpostoInfo[MAX_IMPOSTOS][enum_ImpostoInfo] =
{
	{"IPTU de Casas", impostomuitobaixo, 0},
	{"IPTU de Empresas", impostomuitobaixo, 0},
	{"IPTU de Fazendas", impostomuitobaixo, 0},
	{"Faturamento de Empresas", impostomuitobaixo, 0},
	{"Faturamento de Fazendas", impostomuitobaixo, 0},
	{"Venda de Armas", impostomuitobaixo, 0},
	{"Aluguel de Imóveis", impostomuitobaixo, 0},
	{"Multas", impostomuitobaixo, 0},
	{"Renda", impostomuitobaixo, 0}
};

Float:GetValImposto(TipoImpostos:TipoImposto)
{
    new Float:Imposto;
    switch(TipoImposto)
    {
        case impostomuitobaixo:	Imposto = 0.5;
        case impostobaixo:		Imposto = 1.0;
        case impostomedio: 		Imposto = 1.3;
        case impostoalto: 		Imposto = 1.8;
        case impostomuitoalto: 	Imposto = 2.2;
    }
    return Imposto;
}

stock GiveGovernoMoney(money, imposto = -1)
{
    if(strcmp(InfoOrg[7][orgLider], "Ninguém"))
    {
        if(imposto != -1)
        {
            ImpostoInfo[imposto][impostoArrecadado] += money;
            SalvarImposto(imposto);
        }

    	DepositarOrgGrana(7, money);
    	return 1;
	}
	return 0;
}

stock ShowAgenciaGOV(playerid)
{
	format(MEGAString, 47, "Imposto\tEstado do imposto\tValor arrecadado\n");

	Loop:i(0, MAX_IMPOSTOS)
	{
	    format(MEGAString, sizeof MEGAString, "%s%s\t{AFAFAF}%s\tR${00AA00}%s\n", MEGAString, ImpostoInfo[i][impostoNome], ListaImpostos[_:ImpostoInfo[i][impostoTipo]], ConvertMoney(ImpostoInfo[i][impostoArrecadado]));
	}
    ShowPlayerDialog(playerid, DIALOG_PREFEITURA, DIALOG_STYLE_TABLIST_HEADERS, "Agência do Governo Federal", MEGAString, "Selecionar", "Fechar");
    return 1;
}

forward CarregarImpostos();
public CarregarImpostos()
{
	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
	    new
			imposto_id;

	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "imposto_id", imposto_id);

	        cache_get_value_int(rowid, "imposto_tipo", _:ImpostoInfo[imposto_id][impostoTipo]);
	        cache_get_value_int(rowid, "imposto_arrecadado", ImpostoInfo[imposto_id][impostoArrecadado]);
	    }
	}
	return printf("-> %04d : Impostos carregados.", rows);
}

stock SalvarImposto(imposto_id)
{
	new
		Query[61];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `imposto_id` FROM `impostos` WHERE `imposto_id` = %d;", imposto_id);
	mysql_tquery(MySQL, Query, "SalvarImposto_", "i", imposto_id);
	return 1;
}

forward SalvarImposto_(imposto_id);
public SalvarImposto_(imposto_id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `impostos` SET \
    		`imposto_tipo` = %d,\
    		`imposto_arrecadado` = %d \
    		WHERE `imposto_id` = %d;",
        _:ImpostoInfo[imposto_id][impostoTipo],
        ImpostoInfo[imposto_id][impostoArrecadado],
		imposto_id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    else
    {
    	mysql_tquery(MySQL, fmat_return("INSERT INTO `impostos`(`imposto_id`) VALUES (%d);", imposto_id));
    	SalvarImposto(imposto_id);
    }
}