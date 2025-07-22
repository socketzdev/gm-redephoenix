#define 	MAX_FAZENDAS     		40

enum enum_FazendaInfo
{
	Float:fEntrada[3],

	fDono[MAX_PLAYER_NAME],
	fExtorcao[MAX_PLAYER_NAME],
	fNome[255],

 	fValor,
	fComprada,

 	fLevel,
 	fCofre,

 	fDias,
 	fData,
 	fValorImposto,

	fProdutos,
	fMaxProdutos,
	fProdutosRequeridos,
	fPrecoProdutos,

	Text3D:fTextCofre,
	fDamageCofre,

	fFazPickup,
 	bool:fCreated
}
new FazendaInfo[MAX_FAZENDAS][enum_FazendaInfo],
	TimerFazenda[MAX_FAZENDAS] = -1,
	RoubarFazendaNovamente[MAX_FAZENDAS],
	Text3D:FBizzLabel[MAX_FAZENDAS];

new FazendaEntrada[MAX_PLAYERS],
	DinamitouCofre[MAX_PLAYERS] = -1;

forward CarregarFazendas();
public CarregarFazendas()
{
	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
	    new
			farm_id;

	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "fazenda_id", farm_id);

			cache_get_value(rowid, "fazenda_entrada", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", FazendaInfo[farm_id][fEntrada]);

			cache_get_value(rowid, "fazenda_dono", FazendaInfo[farm_id][fDono], MAX_PLAYER_NAME);
			cache_get_value(rowid, "fazenda_extorcao", FazendaInfo[farm_id][fExtorcao], MAX_PLAYER_NAME);
			cache_get_value(rowid, "fazenda_nome", FazendaInfo[farm_id][fNome], 24);

            cache_get_value_int(rowid, "fazenda_valor", FazendaInfo[farm_id][fValor]);
            cache_get_value_int(rowid, "fazenda_comprada", FazendaInfo[farm_id][fComprada]);

            cache_get_value_int(rowid, "fazenda_level", FazendaInfo[farm_id][fLevel]);
            cache_get_value_int(rowid, "fazenda_cofre", FazendaInfo[farm_id][fCofre]);

            cache_get_value_int(rowid, "fazenda_dias", FazendaInfo[farm_id][fDias]);
            cache_get_value_int(rowid, "fazenda_data", FazendaInfo[farm_id][fData]);
            cache_get_value_int(rowid, "fazenda_valor_imposto", FazendaInfo[farm_id][fValorImposto]);

            cache_get_value_int(rowid, "fazenda_produtos", FazendaInfo[farm_id][fProdutos]);
            cache_get_value_int(rowid, "fazenda_maximo_produtos", FazendaInfo[farm_id][fMaxProdutos]);
            cache_get_value_int(rowid, "fazenda_produtos_requeridos", FazendaInfo[farm_id][fProdutosRequeridos]);
            cache_get_value_int(rowid, "fazenda_preco_produto", FazendaInfo[farm_id][fPrecoProdutos]);

			if(FazendaInfo[farm_id][fComprada])
			{
				format(gstring, 300, "{FFFFFF}Fazenda (ID: %d)\n\
				Dono: {00FF00}%s\n\
				{FFFFFF}Nome: {33AA33}%s\n\
				{FFFFFF}Fundos: {33AA33}R$%s\n\
				{FFFFFF}Produtos: {00FFFF}%d\n\
				{FFFFFF}Produtos Requerido: {00FFFF}%d\n\
				{FFFFFF}Preço por produto: {33AA33}R$%d", farm_id, FazendaInfo[farm_id][fDono], FazendaInfo[farm_id][fNome], ConvertMoney(FazendaInfo[farm_id][fCofre]), FazendaInfo[farm_id][fProdutos], FazendaInfo[farm_id][fProdutosRequeridos], FazendaInfo[farm_id][fPrecoProdutos]);

				FBizzLabel[farm_id] = CreateDynamic3DTextLabel(gstring, 0xFFFFFFAA, FazendaInfo[farm_id][fEntrada][0], FazendaInfo[farm_id][fEntrada][1], FazendaInfo[farm_id][fEntrada][2]+0.5, 20.0, .worldid = 0, .interiorid = 0, .testlos = 1);
				FazendaInfo[farm_id][fFazPickup] = CreateDynamicPickup(1580, 23, FazendaInfo[farm_id][fEntrada][0], FazendaInfo[farm_id][fEntrada][1], FazendaInfo[farm_id][fEntrada][2], .worldid = 0, .interiorid = 0);
			}
			else
			{
				format(gstring, 300, "ID: %d\n\
				%s\n\
				Esta Fazenda está a venda!\n\
				Valor: R$%s\n\
				Nível: %d\n\
				Produtos Requeridos: %d\n\
				Preço por Produto: R$%s\n\
				Para comprar digite /comprarfazenda", farm_id, FazendaInfo[farm_id][fNome], ConvertMoney(FazendaInfo[farm_id][fValor]), FazendaInfo[farm_id][fLevel], FazendaInfo[farm_id][fMaxProdutos], ConvertMoney(FazendaInfo[farm_id][fPrecoProdutos]));

	 			FBizzLabel[farm_id] = CreateDynamic3DTextLabel(gstring, COR_AZULBB, FazendaInfo[farm_id][fEntrada][0], FazendaInfo[farm_id][fEntrada][1], FazendaInfo[farm_id][fEntrada][2]+0.5, 20.0, .worldid = 0, .interiorid = 0, .testlos = 1);
				FazendaInfo[farm_id][fFazPickup] = CreateDynamicPickup(1579, 23, FazendaInfo[farm_id][fEntrada][0], FazendaInfo[farm_id][fEntrada][1], FazendaInfo[farm_id][fEntrada][2], .worldid = 0, .interiorid = 0);
			}

			FazendaInfo[farm_id][fDamageCofre] = 200;
            FazendaInfo[farm_id][fCreated] = true;

			format(stringPCMD, sizeof stringPCMD, "O Cofre Possui R${FFFFFF}%s{B4B5B7} de grana\nDano: %d\nPara arrombar, digite: {FFFFFF}/dinamitar", ConvertMoney(FazendaInfo[farm_id][fCofre]), FazendaInfo[farm_id][fDamageCofre]);
			FazendaInfo[farm_id][fTextCofre] = CreateDynamic3DTextLabel(stringPCMD, 0xB4B5B7FF, 280.3590, 308.8750, 1003.3928, 30.0, .worldid = farm_id, .interiorid = 3, .testlos = 1);

			// Setar as entradas

			new data[2];

			data[0] = STREAMER_ARRAY_EFAZENDA, data[1] = farm_id;
			Streamer_SetArrayData(STREAMER_TYPE_PICKUP, FazendaInfo[farm_id][fFazPickup], E_STREAMER_EXTRA_ID, data, 2);
		}
	}
	return printf("-> %04d : Fazendas carregadas.", rows);
}

stock SalvarFazenda(farm_id)
{
	new
		Query[62];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `fazenda_id` FROM `fazendas` WHERE `fazenda_id` = %d;", farm_id);
	mysql_tquery(MySQL, Query, "SalvarFazenda_", "i", farm_id);
	return 1;
}

forward SalvarFazenda_(farm_id);
public SalvarFazenda_(farm_id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `fazendas` SET \
    		`fazenda_entrada` = '%f, %f, %f',\
    		`fazenda_dono` = '%e', `fazenda_extorcao` = '%e', `fazenda_nome` = '%e',\
    		`fazenda_valor` = %d, `fazenda_comprada` = %d,\
    		`fazenda_level` = %d, `fazenda_cofre` = %d,\
    		`fazenda_dias` = %d, `fazenda_data` = %d, `fazenda_valor_imposto` = %d,\
    		`fazenda_produtos` = %d, `fazenda_maximo_produtos` = %d, `fazenda_produtos_requeridos` = %d, `fazenda_preco_produto` = %d \
    		WHERE `fazenda_id` = %d;",
        FazendaInfo[farm_id][fEntrada][0], FazendaInfo[farm_id][fEntrada][1], FazendaInfo[farm_id][fEntrada][2],
        FazendaInfo[farm_id][fDono], FazendaInfo[farm_id][fExtorcao], FazendaInfo[farm_id][fNome],
        FazendaInfo[farm_id][fValor], FazendaInfo[farm_id][fComprada],
        FazendaInfo[farm_id][fLevel], FazendaInfo[farm_id][fCofre],
        FazendaInfo[farm_id][fDias], FazendaInfo[farm_id][fData], FazendaInfo[farm_id][fValorImposto],
        FazendaInfo[farm_id][fProdutos], FazendaInfo[farm_id][fMaxProdutos], FazendaInfo[farm_id][fProdutosRequeridos], FazendaInfo[farm_id][fPrecoProdutos],
		farm_id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    else
    {
    	mysql_tquery(MySQL, fmat_return("INSERT INTO `fazendas`(`fazenda_id`) VALUES (%d);", farm_id));
    	SalvarFazenda(farm_id);
    }
}

stock SalvarFazendas()
{
	Loop:farm_id(0, MAX_FAZENDAS)
		SalvarFazenda(farm_id);
}

stock GiveFazendaMoney(id, money)
{
	if(id < 0 || id > MAX_FAZENDAS)
	    return 0;

  	if(!FazendaInfo[id][fCreated] || strcmp(FazendaInfo[id][fDono], "Ninguém", true) == 0)
       	return 0;

    if(strcmp(FazendaInfo[id][fExtorcao], "Ninguém") == 0 || money < 1)
    {
        FazendaInfo[id][fCofre] += money;
    }
    else
    {
        new giveid = ReturnUser(FazendaInfo[id][fExtorcao]);
        if(CheckConnect(giveid))
        {
			new impostoFazenda = floatround((money / 100 * GetValImposto(ImpostoInfo[impostos_faturamento_fazendas][impostoTipo])));

			FazendaInfo[id][fCofre] += floatround(money * 0.90) - impostoFazenda;
			GiveGovernoMoney(impostoFazenda, impostos_faturamento_fazendas);

  			GivePlayerBanco(giveid, floatround(money * 0.10));
        }
        else
            FazendaInfo[id][fCofre] += money;
    }

   	mysql_tquery(MySQL, fmat_return("UPDATE `fazendas` SET `fazenda_cofre` = %d WHERE `fazenda_id` = %d;", FazendaInfo[id][fCofre], id));
   	AtualizarFazenda(id);
   	return 1;
}