#define 	MAX_EMPRESAS 		20
#define 	MAX_SEMPRESAS  		26

// ---------- Empresas com Interior ---------
enum enum_EmpresaInfo
{
	Float:bEntrada[3],
	Float:bSaida[3],

	bDono[MAX_PLAYER_NAME],
	bExtorcao[MAX_PLAYER_NAME],
	bNome[255],

 	bInterior,
 	bWorld,

 	bValor,
	bComprada,
 	bLevel,

 	bValorEntrada,
 	bCofre,

 	bDias,
 	bData,
 	bValorImposto,

 	bool:bCreated
}
new EmpresaInfo[MAX_EMPRESAS][enum_EmpresaInfo],
 	EmpresaEntrada[MAX_PLAYERS] = -1,
 	BizzPickup[MAX_EMPRESAS],
 	BizzExitPickup[MAX_EMPRESAS],
 	Text3D:BizzLabel[MAX_EMPRESAS];

// Stocks

forward CarregarEmpresas();
public CarregarEmpresas()
{
	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
	    new
			bizz_id;

	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "empresa_id", bizz_id);

			cache_get_value(rowid, "empresa_entrada", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", EmpresaInfo[bizz_id][bEntrada]);

			cache_get_value(rowid, "empresa_saida", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", EmpresaInfo[bizz_id][bSaida]);

			cache_get_value(rowid, "empresa_dono", EmpresaInfo[bizz_id][bDono], MAX_PLAYER_NAME);
			cache_get_value(rowid, "empresa_extorcao", EmpresaInfo[bizz_id][bExtorcao], MAX_PLAYER_NAME);
			cache_get_value(rowid, "empresa_nome", EmpresaInfo[bizz_id][bNome], 24);

			cache_get_value_int(rowid, "empresa_interior", EmpresaInfo[bizz_id][bInterior]);
			cache_get_value_int(rowid, "empresa_world", EmpresaInfo[bizz_id][bWorld]);

            cache_get_value_int(rowid, "empresa_valor", EmpresaInfo[bizz_id][bValor]);
            cache_get_value_int(rowid, "empresa_comprada", EmpresaInfo[bizz_id][bComprada]);

            cache_get_value_int(rowid, "empresa_level", EmpresaInfo[bizz_id][bLevel]);

            cache_get_value_int(rowid, "empresa_valor_entrada", EmpresaInfo[bizz_id][bValorEntrada]);
            cache_get_value_int(rowid, "empresa_cofre", EmpresaInfo[bizz_id][bCofre]);

            cache_get_value_int(rowid, "empresa_dias", EmpresaInfo[bizz_id][bDias]);
            cache_get_value_int(rowid, "empresa_data", EmpresaInfo[bizz_id][bData]);
            cache_get_value_int(rowid, "empresa_valor_imposto", EmpresaInfo[bizz_id][bValorImposto]);

			if(EmpresaInfo[bizz_id][bComprada])
			{
				format(gstring, 300, "%s (ID: %d)\n\
				{FFFFFF}Taxa de Entrada: R${228B22}%d\n\n\
				{FFFFFF}Dono: {FFE4E1}%s\n\
				{FFFFFF}Extorção: {FFE4E1}%s\n\
				{FFFFFF}Saldo Cofre: R${228B22}%s\n\n\
				{BEBEBE}Para entrar, pressione {6495ED}F{BEBEBE}.", EmpresaInfo[bizz_id][bNome], bizz_id, EmpresaInfo[bizz_id][bValorEntrada], EmpresaInfo[bizz_id][bDono], EmpresaInfo[bizz_id][bExtorcao], ConvertMoney(EmpresaInfo[bizz_id][bCofre]));

			 	BizzLabel[bizz_id] = CreateDynamic3DTextLabel(gstring, 0x87CEEBFF, EmpresaInfo[bizz_id][bEntrada][0], EmpresaInfo[bizz_id][bEntrada][1], EmpresaInfo[bizz_id][bEntrada][2]+0.5, 20.0, .worldid = 0, .interiorid = 0, .testlos = 1);
	            BizzPickup[bizz_id] = CreateDynamicPickup(bizz_id == 13 ? 1254 : 19523, 23, EmpresaInfo[bizz_id][bEntrada][0], EmpresaInfo[bizz_id][bEntrada][1], EmpresaInfo[bizz_id][bEntrada][2], .worldid = 0, .interiorid = 0);
			}
			else
			{
				format(gstring, 300, "ID: %d\n\
				%s\n\
				Esta empresa está a venda!\n\
				Valor: R$%s\n\
				Nivel: %d\n\n\
				Para Comprar Digite /compraremp.", bizz_id, EmpresaInfo[bizz_id][bNome], ConvertMoney(EmpresaInfo[bizz_id][bValor]), EmpresaInfo[bizz_id][bLevel]);

			    BizzPickup[bizz_id] = CreateDynamicPickup(1273, 23, EmpresaInfo[bizz_id][bEntrada][0], EmpresaInfo[bizz_id][bEntrada][1], EmpresaInfo[bizz_id][bEntrada][2], .worldid = 0, .interiorid = 0);
				BizzLabel[bizz_id] = CreateDynamic3DTextLabel(gstring, COR_VERDE, EmpresaInfo[bizz_id][bEntrada][0], EmpresaInfo[bizz_id][bEntrada][1], EmpresaInfo[bizz_id][bEntrada][2]+0.5, 20.0, .worldid = 0, .interiorid = 0, .testlos = 1);
			}

            BizzExitPickup[bizz_id] = CreateDynamicPickup(1318, 23, EmpresaInfo[bizz_id][bSaida][0], EmpresaInfo[bizz_id][bSaida][1], EmpresaInfo[bizz_id][bSaida][2], .worldid = EmpresaInfo[bizz_id][bWorld], .interiorid = EmpresaInfo[bizz_id][bInterior]);

			EmpresaInfo[bizz_id][bCreated] = true;

			// Setar as entradas

			new data[2];

			data[0] = STREAMER_ARRAY_EEMPRESA, data[1] = bizz_id;
			Streamer_SetArrayData(STREAMER_TYPE_PICKUP, BizzPickup[bizz_id], E_STREAMER_EXTRA_ID, data, 2);

            data[0] = STREAMER_ARRAY_SEMPRESA;
			Streamer_SetArrayData(STREAMER_TYPE_PICKUP, BizzExitPickup[bizz_id], E_STREAMER_EXTRA_ID, data, 2);
		}
	}
	return printf("-> %04d : Empresas carregadas.", rows);
}

stock SalvarEmpresa(bizz_id)
{
	new
		Query[62];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `empresa_id` FROM `empresas` WHERE `empresa_id` = %d;", bizz_id);
	mysql_tquery(MySQL, Query, "SalvarEmpresa_", "i", bizz_id);
	return 1;
}

forward SalvarEmpresa_(bizz_id);
public SalvarEmpresa_(bizz_id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `empresas` SET \
    		`empresa_entrada` = '%f, %f, %f', `empresa_saida` = '%f, %f, %f',\
    		`empresa_dono` = '%e', `empresa_extorcao` = '%e', `empresa_nome` = '%e',\
    		`empresa_interior` = %d, `empresa_world` = %d,\
    		`empresa_valor` = %d, `empresa_comprada` = %d,\
    		`empresa_level` = %d,\
    		`empresa_valor_entrada` = %d, `empresa_cofre` = %d,\
    		`empresa_dias` = %d, `empresa_data` = %d, `empresa_valor_imposto` = %d \
    		WHERE `empresa_id` = %d;",
        EmpresaInfo[bizz_id][bEntrada][0], EmpresaInfo[bizz_id][bEntrada][1], EmpresaInfo[bizz_id][bEntrada][2], EmpresaInfo[bizz_id][bSaida][0], EmpresaInfo[bizz_id][bSaida][1], EmpresaInfo[bizz_id][bSaida][2],
        EmpresaInfo[bizz_id][bDono], EmpresaInfo[bizz_id][bExtorcao], EmpresaInfo[bizz_id][bNome],
        EmpresaInfo[bizz_id][bInterior], EmpresaInfo[bizz_id][bWorld],
        EmpresaInfo[bizz_id][bValor], EmpresaInfo[bizz_id][bComprada],
        EmpresaInfo[bizz_id][bLevel],
        EmpresaInfo[bizz_id][bValorEntrada], EmpresaInfo[bizz_id][bCofre],
        EmpresaInfo[bizz_id][bDias], EmpresaInfo[bizz_id][bData], EmpresaInfo[bizz_id][bValorImposto],
		bizz_id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    else
    {
    	mysql_tquery(MySQL, fmat_return("INSERT INTO `empresas`(`empresa_id`) VALUES (%d);", bizz_id));
    	SalvarEmpresa(bizz_id);
    }
}

stock SalvarEmpresas()
{
	Loop:bizz_id(0, MAX_EMPRESAS)
		SalvarEmpresa(bizz_id);
}

stock GiveEmpresaMoney(id, money)
{
	if(id < 0 || id > MAX_EMPRESAS)
	    return 0;

  	if(!EmpresaInfo[id][bCreated] || strcmp(EmpresaInfo[id][bDono], "Ninguém", true) == 0)
       	return 0;

	if(strcmp(EmpresaInfo[id][bExtorcao], "Ninguém", true) == 0)
 	{
  		EmpresaInfo[id][bCofre] += money;
    }
  	else
   	{
    	if(money < 1)
    	{
     		EmpresaInfo[id][bCofre] += money;
		}
		else
		{
			new giveid = ReturnUser(EmpresaInfo[id][bExtorcao]);
	  		if(CheckConnect(giveid))
	    	{
	    		new impostoEmpresas = floatround((money / 100 * GetValImposto(ImpostoInfo[impostos_faturamento_empresas][impostoTipo])));

	   			EmpresaInfo[id][bCofre] += floatround(money * 0.90) - impostoEmpresas;
	   			GiveGovernoMoney(impostoEmpresas, impostos_faturamento_empresas);

	      		GivePlayerBanco(giveid, floatround(money * 0.10));
	    	}
	    	else
	    	    EmpresaInfo[id][bCofre] += money;
		}
	}

	mysql_tquery(MySQL, fmat_return("UPDATE `empresas` SET `empresa_cofre` = %d WHERE `empresa_id` = %d;", EmpresaInfo[id][bCofre], id));
	AtualizarEmpresa(id);
 	return 1;
}

// ---------- Empresas sem Interior ---------
enum enum_SEmpresaInfo
{
	Float:sbEntrada[3],

	sbDono[MAX_PLAYER_NAME],
	sbExtorcao[MAX_PLAYER_NAME],
	sbNome[255],

 	sbInterior,
 	sbWorld,

 	sbValor,
	sbComprada,
 	sbLevel,

 	sbValorEntrada,
 	sbCofre,

 	sbDias,
 	sbData,
 	sbValorImposto,

	sbPickup,
 	bool:sbCreated
}
new SEmpresaInfo[MAX_SEMPRESAS][enum_SEmpresaInfo],
	Text3D:SBizzLabel[MAX_SEMPRESAS];

// Stocks

forward CarregarSEmpresas();
public CarregarSEmpresas()
{
	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
	    new
			sbizz_id;

	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "empresa_id", sbizz_id);

			cache_get_value(rowid, "empresa_entrada", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", SEmpresaInfo[sbizz_id][sbEntrada]);

			cache_get_value(rowid, "empresa_dono", SEmpresaInfo[sbizz_id][sbDono], MAX_PLAYER_NAME);
			cache_get_value(rowid, "empresa_extorcao", SEmpresaInfo[sbizz_id][sbExtorcao], MAX_PLAYER_NAME);
			cache_get_value(rowid, "empresa_nome", SEmpresaInfo[sbizz_id][sbNome], 24);

			cache_get_value_int(rowid, "empresa_interior", SEmpresaInfo[sbizz_id][sbInterior]);
			cache_get_value_int(rowid, "empresa_world", SEmpresaInfo[sbizz_id][sbWorld]);

            cache_get_value_int(rowid, "empresa_valor", SEmpresaInfo[sbizz_id][sbValor]);
            cache_get_value_int(rowid, "empresa_comprada", SEmpresaInfo[sbizz_id][sbComprada]);

            cache_get_value_int(rowid, "empresa_level", SEmpresaInfo[sbizz_id][sbLevel]);

            cache_get_value_int(rowid, "empresa_valor_entrada", SEmpresaInfo[sbizz_id][sbValorEntrada]);
            cache_get_value_int(rowid, "empresa_cofre", SEmpresaInfo[sbizz_id][sbCofre]);

            cache_get_value_int(rowid, "empresa_dias", SEmpresaInfo[sbizz_id][sbDias]);
            cache_get_value_int(rowid, "empresa_data", SEmpresaInfo[sbizz_id][sbData]);
            cache_get_value_int(rowid, "empresa_valor_imposto", SEmpresaInfo[sbizz_id][sbValorImposto]);

			if(SEmpresaInfo[sbizz_id][sbComprada])
			{
				format(gstring, 300, "ID: %d\n\
				%s\n\
				Dono: %s\n\
				Extorção: %s\n\
				Saldo Cofre: R$%s\n\
				Empresa Sem Interior.", sbizz_id, SEmpresaInfo[sbizz_id][sbNome], SEmpresaInfo[sbizz_id][sbDono], SEmpresaInfo[sbizz_id][sbExtorcao], ConvertMoney(SEmpresaInfo[sbizz_id][sbCofre]));

				SBizzLabel[sbizz_id] = CreateDynamic3DTextLabel(gstring, COR_VERDE, SEmpresaInfo[sbizz_id][sbEntrada][0], SEmpresaInfo[sbizz_id][sbEntrada][1], SEmpresaInfo[sbizz_id][sbEntrada][2]+0.5, 20.0, .worldid = 0, .interiorid = 0, .testlos = 1);
				SEmpresaInfo[sbizz_id][sbPickup] = CreateDynamicPickup(19523, 23, SEmpresaInfo[sbizz_id][sbEntrada][0], SEmpresaInfo[sbizz_id][sbEntrada][1], SEmpresaInfo[sbizz_id][sbEntrada][2], .worldid = 0, .interiorid = 0);
			}
			else
			{
				format(gstring, 300, "ID: %d\n\
				%s\n\
				Esta empresa está a venda!\n\
				Valor: R$%s\n\
				Nivel: %d\n\n\
				Para Comprar Digite /compraremp.", sbizz_id, SEmpresaInfo[sbizz_id][sbNome], ConvertMoney(SEmpresaInfo[sbizz_id][sbValor]), SEmpresaInfo[sbizz_id][sbLevel]);

				SBizzLabel[sbizz_id] = CreateDynamic3DTextLabel(gstring, COR_VERDE, SEmpresaInfo[sbizz_id][sbEntrada][0], SEmpresaInfo[sbizz_id][sbEntrada][1], SEmpresaInfo[sbizz_id][sbEntrada][2]+0.5, 20.0, .worldid = 0, .interiorid = 0, .testlos = 1);
				SEmpresaInfo[sbizz_id][sbPickup] = CreateDynamicPickup(1273, 23, SEmpresaInfo[sbizz_id][sbEntrada][0], SEmpresaInfo[sbizz_id][sbEntrada][1], SEmpresaInfo[sbizz_id][sbEntrada][2], .worldid = 0, .interiorid = 0);
			}

			SEmpresaInfo[sbizz_id][sbCreated] = true;
		}
	}
	return printf("-> %04d : Empresas sem Interior carregadas.", rows);
}

stock SalvarSEmpresa(sbizz_id)
{
	new
		Query[62];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `empresa_id` FROM `sempresas` WHERE `empresa_id` = %d;", sbizz_id);
	mysql_tquery(MySQL, Query, "SalvarSEmpresa_", "i", sbizz_id);
	return 1;
}

forward SalvarSEmpresa_(sbizz_id);
public SalvarSEmpresa_(sbizz_id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `sempresas` SET \
    		`empresa_entrada` = '%f, %f, %f',\
    		`empresa_dono` = '%e', `empresa_extorcao` = '%e', `empresa_nome` = '%e',\
    		`empresa_interior` = %d, `empresa_world` = %d,\
    		`empresa_valor` = %d, `empresa_comprada` = %d,\
    		`empresa_level` = %d,\
    		`empresa_valor_entrada` = %d, `empresa_cofre` = %d,\
    		`empresa_dias` = %d, `empresa_data` = %d, `empresa_valor_imposto` = %d \
    		WHERE `empresa_id` = %d;",
        SEmpresaInfo[sbizz_id][sbEntrada][0], SEmpresaInfo[sbizz_id][sbEntrada][1], SEmpresaInfo[sbizz_id][sbEntrada][2],
        SEmpresaInfo[sbizz_id][sbDono], SEmpresaInfo[sbizz_id][sbExtorcao], SEmpresaInfo[sbizz_id][sbNome],
        SEmpresaInfo[sbizz_id][sbInterior], SEmpresaInfo[sbizz_id][sbWorld],
        SEmpresaInfo[sbizz_id][sbValor], SEmpresaInfo[sbizz_id][sbComprada],
        SEmpresaInfo[sbizz_id][sbLevel],
        SEmpresaInfo[sbizz_id][sbValorEntrada], SEmpresaInfo[sbizz_id][sbCofre],
        SEmpresaInfo[sbizz_id][sbDias], SEmpresaInfo[sbizz_id][sbData], SEmpresaInfo[sbizz_id][sbValorImposto],
		sbizz_id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    else
    {
    	mysql_tquery(MySQL, fmat_return("INSERT INTO `sempresas`(`empresa_id`) VALUES (%d);", sbizz_id));
    	SalvarSEmpresa(sbizz_id);
    }
}

stock SalvarSEmpresas()
{
	Loop:sbizz_id(0, MAX_SEMPRESAS)
		SalvarSEmpresa(sbizz_id);
}

stock GiveSEmpresaMoney(id, money)
{
	if(id < 0 || id > MAX_SEMPRESAS)
	    return 0;

  	if(!SEmpresaInfo[id][sbCreated] || !strcmp(SEmpresaInfo[id][sbDono], "Ninguém", false))
       	return 0;

  	if(!strcmp(SEmpresaInfo[id][sbExtorcao], "Ninguém", false) || money < 1)
    {
        SEmpresaInfo[id][sbCofre] += money;
    }
    else
    {
    	new giveid = ReturnUser(SEmpresaInfo[id][sbExtorcao]);
     	if(CheckConnect(giveid))
      	{
			new impostoEmpresas = floatround((money / 100 * GetValImposto(ImpostoInfo[impostos_faturamento_empresas][impostoTipo])));

			SEmpresaInfo[id][sbCofre] += floatround(money * 0.90) - impostoEmpresas;
			GiveGovernoMoney(impostoEmpresas, impostos_faturamento_empresas);

  			GivePlayerBanco(giveid, floatround(money * 0.10));
      	}
      	else
      	    SEmpresaInfo[id][sbCofre] += money;
    }

	mysql_tquery(MySQL, fmat_return("UPDATE `sempresas` SET `empresa_cofre` = %d WHERE `empresa_id` = %d;", SEmpresaInfo[id][sbCofre], id));
   	AtualizarSEmpresa(id);
    return 1;
}
