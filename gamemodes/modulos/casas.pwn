#define		MAX_CASAS 		424 + 1
#define 	MAX_MOVEIS      55

enum enum_CasaInfo
{
	Float:hEntrada[3],
	Float:hSaida[3],

	hDono[MAX_PLAYER_NAME],
	hDesigner[MAX_PLAYER_NAME],
	hTipo[MAX_PLAYER_NAME],

	hDescricao[40],

	hTrancado,
	hComprado,

	hValorAluguel,
	hAlugado,

	hCofre,

	hValor,
	hLevel,

	hInt,
	hWorld,

	hDias,
	hData,
	hValorImposto,

	hGaragem,
	Float:hEntradaGaragem[3],
	hIntGaragem,

	hGaragemPickup,
	hGaragemPickupInt,
	Text3D:hGaragemText3D,
 	Text3D:hGaragemText3DInt,

	hMaconha,
	hCocaina,
	hCrack,
	hLSD,

	hInventarioSlot[9],
	hInventarioUnidades[9],

	hSale,
	hSalePrice,

	bool:hCreated
}
new CasaInfo[MAX_CASAS][enum_CasaInfo],
	Iterator:Casas<MAX_CASAS>,
	HouseEntered[MAX_PLAYERS],
	GarageEntered[MAX_PLAYERS],
	ContratandoDesigner_Designer[MAX_PLAYERS] = INVALID_PLAYER_ID,
    ContratandoDesigner_Dono[MAX_PLAYERS] = INVALID_PLAYER_ID,
    ContratandoDesigner_Casa[MAX_PLAYERS] = 999,
	bool:MenuCasa[MAX_PLAYERS];

new Text3D:HouseLabel[MAX_CASAS];

new HousePickup[MAX_CASAS];
new ExitPickup[MAX_CASAS];

// Stocks
forward CarregarCasas();
public CarregarCasas()
{
	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
	    new
			house_id;

	    for(new rowid; rowid < rows; ++rowid)
	    {
	        cache_get_value_int(rowid, "casa_id", house_id);

			cache_get_value(rowid, "casa_entrada", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", CasaInfo[house_id][hEntrada]);

			cache_get_value(rowid, "casa_saida", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", CasaInfo[house_id][hSaida]);

			cache_get_value(rowid, "casa_dono", CasaInfo[house_id][hDono], MAX_PLAYER_NAME);
			cache_get_value(rowid, "casa_designer", CasaInfo[house_id][hDesigner], MAX_PLAYER_NAME);
			cache_get_value(rowid, "casa_tipo", CasaInfo[house_id][hTipo], 24);
			cache_get_value(rowid, "casa_descricao", CasaInfo[house_id][hDescricao], 40);

			cache_get_value_int(rowid, "casa_interior", CasaInfo[house_id][hInt]);
            CasaInfo[house_id][hWorld] = house_id;

            cache_get_value_int(rowid, "casa_valor", CasaInfo[house_id][hValor]);
            cache_get_value_int(rowid, "casa_comprado", CasaInfo[house_id][hComprado]);

            cache_get_value_int(rowid, "casa_level", CasaInfo[house_id][hLevel]);
            cache_get_value_int(rowid, "casa_trancado", CasaInfo[house_id][hTrancado]);

            cache_get_value_int(rowid, "casa_alugado", CasaInfo[house_id][hAlugado]);
            cache_get_value_int(rowid, "casa_valor_aluguel", CasaInfo[house_id][hValorAluguel]);

            cache_get_value_int(rowid, "casa_dias", CasaInfo[house_id][hDias]);
            cache_get_value_int(rowid, "casa_data", CasaInfo[house_id][hData]);

            cache_get_value_int(rowid, "casa_valor_imposto", CasaInfo[house_id][hValorImposto]);
            cache_get_value_int(rowid, "casa_cofre", CasaInfo[house_id][hCofre]);

            cache_get_value_int(rowid, "casa_garagem", CasaInfo[house_id][hGaragem]);
            cache_get_value_int(rowid, "casa_garagem_interior", CasaInfo[house_id][hIntGaragem]);

			cache_get_value(rowid, "casa_garagem_entrada", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", CasaInfo[house_id][hEntradaGaragem]);

            cache_get_value_int(rowid, "casa_maconha", CasaInfo[house_id][hMaconha]);
            cache_get_value_int(rowid, "casa_cocaina", CasaInfo[house_id][hCocaina]);
            cache_get_value_int(rowid, "casa_crack", CasaInfo[house_id][hCrack]);
            cache_get_value_int(rowid, "casa_lsd", CasaInfo[house_id][hLSD]);

			cache_get_value(rowid, "casa_inventario_slot", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<d>[9]", CasaInfo[house_id][hInventarioSlot]);

			cache_get_value(rowid, "casa_inventario_unidades", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<d>[9]", CasaInfo[house_id][hInventarioUnidades]);

            cache_get_value_int(rowid, "casa_sale", CasaInfo[house_id][hSale]);
            cache_get_value_int(rowid, "casa_saleprice", CasaInfo[house_id][hSalePrice]);

			if(CasaInfo[house_id][hComprado])
			{
			    if(CasaInfo[house_id][hSale])
			    {
					format(gstring, 300, "\
					ID: {00FF00}%d\n\
					{00FF00}Imovel a Venda!\n\
					{FFFFFF}Dono do Imovel: {00FF00}%s\n\
					{FFFFFF}PreÁo: R${00AA00}%s\n\
					{FFFFFF}Level: {00FF00}%d\n\
					{FFFFFF}Tipo: {00FF00}%s\n\
					{FFFFFF}DescriÁ„o: {00FF00}%s\n\
					{00FF00}Para Comprar, Digite: /comprarcasa.", house_id, CasaInfo[house_id][hDono], ConvertMoney(CasaInfo[house_id][hSalePrice]), CasaInfo[house_id][hLevel], CasaInfo[house_id][hTipo], CasaInfo[house_id][hDescricao]);
			    }
			    else
			    {
					if(CasaInfo[house_id][hAlugado])
					{
						format(gstring, 300, "ID: {33CCFF}%d\n\
						{FFFFFF}Dono do Imovel: {33CCFF}%s\n\
						{FFFFFF}Aluguel: R${00AA00}%s\n\
						{FFFFFF}Level: {33CCFF}%d\n\
						{FFFFFF}Tipo: {33CCFF}%s\n\
						{FFFFFF}Designer: {33CCFF}%s\n\
						{FFFFFF}DescriÁ„o: {33CCFF}%s\n\
						{FFFFFF}Para Alugar, Digite: /alugarquarto", house_id, CasaInfo[house_id][hDono], ConvertMoney(CasaInfo[house_id][hValorAluguel]), CasaInfo[house_id][hLevel], CasaInfo[house_id][hTipo], CasaInfo[house_id][hDesigner], CasaInfo[house_id][hDescricao]);
					}
					else
					{
						format(gstring, 300, "ID: {33CCFF}%d\n\
						{FFFFFF}Dono do Imovel: {33CCFF}%s\n\
						{FFFFFF}Level: {33CCFF}%d\n\
						{FFFFFF}Tipo: {33CCFF}%s\n\
						{FFFFFF}Designer: {33CCFF}%s\n\
						{FFFFFF}DescriÁ„o: {33CCFF}%s", house_id, CasaInfo[house_id][hDono], CasaInfo[house_id][hLevel], CasaInfo[house_id][hTipo], CasaInfo[house_id][hDesigner], CasaInfo[house_id][hDescricao]);
					}
				}

				ExitPickup[house_id] = CreateDynamicPickup(1318, 23, CasaInfo[house_id][hSaida][0], CasaInfo[house_id][hSaida][1], CasaInfo[house_id][hSaida][2], .worldid = house_id, .interiorid = CasaInfo[house_id][hInt]);
				HousePickup[house_id] = CreateDynamicPickup((CasaInfo[house_id][hSale]) ? 1273 : 1272, 23, CasaInfo[house_id][hEntrada][0], CasaInfo[house_id][hEntrada][1], CasaInfo[house_id][hEntrada][2], .worldid = 0, .interiorid = 0);

				HouseLabel[house_id] = CreateDynamic3DTextLabel(gstring, COR_BRANCO, CasaInfo[house_id][hEntrada][0], CasaInfo[house_id][hEntrada][1], CasaInfo[house_id][hEntrada][2]+0.5, 13.0, .worldid = 0, .interiorid = 0, .testlos = 1);
			}
			else
			{
				format(gstring, 300, "ID: %d\n\
				Imovel a Venda!\n\
				PreÁo: R$%s\n\
				Tipo: %s\n\
				Level Necessario: %d\n\
				Para Comprar, Digite: /comprarcasa.", house_id, ConvertMoney(CasaInfo[house_id][hValor]), CasaInfo[house_id][hTipo], CasaInfo[house_id][hLevel]);

				ExitPickup[house_id] = CreateDynamicPickup(1318, 23, CasaInfo[house_id][hSaida][0], CasaInfo[house_id][hSaida][1], CasaInfo[house_id][hSaida][2], .worldid = house_id, .interiorid = CasaInfo[house_id][hInt]);
				HousePickup[house_id] = CreateDynamicPickup(1273, 23, CasaInfo[house_id][hEntrada][0], CasaInfo[house_id][hEntrada][1], CasaInfo[house_id][hEntrada][2], .worldid = 0, .interiorid = 0);

				HouseLabel[house_id] = CreateDynamic3DTextLabel(gstring, 0x00FF00FF, CasaInfo[house_id][hEntrada][0], CasaInfo[house_id][hEntrada][1], CasaInfo[house_id][hEntrada][2]+0.5, 13.0, .worldid = 0, .interiorid = 0, .testlos = 1);
			}

			CasaInfo[house_id][hCreated] = true;

			if(!Iter_Contains(Casas, house_id))
	    		Iter_Add(Casas, house_id);

	    	AtualizarGaragem(house_id, true);
			LoadMoveis(house_id);

			// Setar as entradas
			
			new data[2];
			
			data[0] = STREAMER_ARRAY_ECASA, data[1] = house_id;
			Streamer_SetArrayData(STREAMER_TYPE_PICKUP, HousePickup[house_id], E_STREAMER_EXTRA_ID, data, 2);

            data[0] = STREAMER_ARRAY_SCASA;
			Streamer_SetArrayData(STREAMER_TYPE_PICKUP, ExitPickup[house_id], E_STREAMER_EXTRA_ID, data, 2);
		}
	}
	return printf("-> %04d : Casas carregadas.", rows);
}

stock SalvarCasa(house_id)
{
	new
		Query[54];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `casa_id` FROM `casas` WHERE `casa_id` = %d;", house_id);
	mysql_tquery(MySQL, Query, "SalvarCasa_", "i", house_id);
	return 1;
}

RP::SalvarCasa_(house_id)
{
    if(cache_num_rows())
    {
    	mysql_format(MySQL, MEGAString_2, sizeof MEGAString_2, "\
    		UPDATE `casas` SET \
    		`casa_entrada` = '%f, %f, %f', `casa_saida` = '%f, %f, %f',\
    		`casa_dono` = '%e', `casa_designer` = '%e', `casa_tipo` = '%e', `casa_descricao` = '%e',\
    		`casa_interior` = %d, `casa_valor` = %d, `casa_comprado` = %d, `casa_level` = %d, `casa_trancado` = %d,\
    		`casa_alugado` = %d, `casa_valor_aluguel` = %d,\
    		`casa_dias` = %d, `casa_data` = %d, `casa_valor_imposto` = %d,\
    		`casa_cofre` = %d,\
    		`casa_garagem` = %d, `casa_garagem_interior` = %d, `casa_garagem_entrada` = '%f, %f, %f',\
    		`casa_maconha` = %d, `casa_cocaina` = %d, `casa_crack` = %d, `casa_lsd` = %d,\
    		`casa_inventario_slot` = '%d, %d, %d, %d, %d, %d, %d, %d, %d', `casa_inventario_unidades` = '%d, %d, %d, %d, %d, %d, %d, %d, %d' \
    		WHERE `casa_id` = %d;",
		CasaInfo[house_id][hEntrada][0], CasaInfo[house_id][hEntrada][1], CasaInfo[house_id][hEntrada][2], CasaInfo[house_id][hSaida][0], CasaInfo[house_id][hSaida][1], CasaInfo[house_id][hSaida][2],
		CasaInfo[house_id][hDono], CasaInfo[house_id][hDesigner], CasaInfo[house_id][hTipo], CasaInfo[house_id][hDescricao],
		CasaInfo[house_id][hInt], CasaInfo[house_id][hValor], CasaInfo[house_id][hComprado], CasaInfo[house_id][hLevel], CasaInfo[house_id][hTrancado],
		CasaInfo[house_id][hAlugado], CasaInfo[house_id][hValorAluguel],
		CasaInfo[house_id][hDias], CasaInfo[house_id][hData], CasaInfo[house_id][hValorImposto],
		CasaInfo[house_id][hCofre],
		CasaInfo[house_id][hGaragem], CasaInfo[house_id][hIntGaragem], CasaInfo[house_id][hEntradaGaragem][0], CasaInfo[house_id][hEntradaGaragem][1], CasaInfo[house_id][hEntradaGaragem][2],
		CasaInfo[house_id][hMaconha], CasaInfo[house_id][hCocaina], CasaInfo[house_id][hCrack], CasaInfo[house_id][hLSD],
		CasaInfo[house_id][hInventarioSlot][0], CasaInfo[house_id][hInventarioSlot][1], CasaInfo[house_id][hInventarioSlot][2], CasaInfo[house_id][hInventarioSlot][3], CasaInfo[house_id][hInventarioSlot][4], CasaInfo[house_id][hInventarioSlot][5], CasaInfo[house_id][hInventarioSlot][6], CasaInfo[house_id][hInventarioSlot][7], CasaInfo[house_id][hInventarioSlot][8],
		CasaInfo[house_id][hInventarioUnidades][0], CasaInfo[house_id][hInventarioUnidades][1], CasaInfo[house_id][hInventarioUnidades][2], CasaInfo[house_id][hInventarioUnidades][3], CasaInfo[house_id][hInventarioUnidades][4], CasaInfo[house_id][hInventarioUnidades][5], CasaInfo[house_id][hInventarioUnidades][6], CasaInfo[house_id][hInventarioUnidades][7], CasaInfo[house_id][hInventarioUnidades][8],
		house_id);
		mysql_tquery(MySQL, MEGAString_2);
    }
    else
    {
    	mysql_tquery(MySQL, fmat_return("INSERT INTO `casas`(`casa_id`) VALUES (%d);", house_id));
    	SalvarCasa(house_id);
    }
}

stock SalvarCasas()
{
	foreach(new house_id: Casas)
		SalvarCasa(house_id);
}

stock DestruirCasa(casa)
{
	if(!CasaInfo[casa][hCreated])
		return 0;

	if(CasaInfo[casa][hComprado] == 1)
	{
	    new giveid = ReturnUser(CasaInfo[casa][hDono]);
	    if(CheckConnect(giveid))
	    {
	        PlayerInfo[giveid][pHousekey] = 999;

	        if(PlayerInfo[giveid][pSpawn] == 1)
	            PlayerInfo[giveid][pSpawn] = 0;

			OnPlayerSave(giveid);
		}
	}
	else
	{
		new Query[3*100];

		mysql_format(MySQL, Query, sizeof(Query), "UPDATE `players` SET `ChaveCasa` = 999 WHERE BINARY `Nick` = '%e';", CasaInfo[casa][hDono]);
		mysql_tquery(MySQL, Query);

		mysql_format(MySQL, Query, sizeof(Query), "UPDATE `players` SET `Spawn` = 0 WHERE BINARY `Nick` = '%e' AND `Spawn` = 1;", CasaInfo[casa][hDono]);
		mysql_tquery(MySQL, Query);
	}

	// Destruir itens

	if(IsValidDynamic3DTextLabel(HouseLabel[casa]))
		DestroyDynamic3DTextLabel(HouseLabel[casa]), HouseLabel[casa] = INVALID_3DTEXT_ID;

	if(IsValidDynamicPickup(HousePickup[casa]) && (GetDynamicPickupModel(HousePickup[casa]) == 1273 || GetDynamicPickupModel(HousePickup[casa]) == 19522))
		DestroyDynamicPickup(HousePickup[casa]), HousePickup[casa] = INVALID_STREAMER_ID;

	if(IsValidDynamicPickup(ExitPickup[casa]) && GetDynamicPickupModel(ExitPickup[casa]) == 1318)
		DestroyDynamicPickup(ExitPickup[casa]), ExitPickup[casa] = INVALID_STREAMER_ID;

	// Remover do foreach

	if(Iter_Contains(Casas, casa))
	    Iter_Remove(Casas, casa);

	// Declarar que a casa n√£o existe mais

	CasaInfo[casa][hCreated] = false;

	// Remover do mysql

	mysql_tquery(MySQL, fmat_return("DELETE FROM `casas` WHERE `casa_id` = %d;", casa));
	return 1;
}

// --------- Garagens ---------

// Vari√°veis

enum e_GARAGE_INTERIORS
{
	Float:gPosX,
	Float:gPosY,
	Float:gPosZ,
	Float:gPosA,
	gInterior
}
new GaragesInteriors[][e_GARAGE_INTERIORS] =
{
	{2562.3979, 1800.5627, 1501.6974, 270.4718, 50},
	{2569.4189, 1754.9158, 1501.7216, 270.3728, 51},
	{1371.2639, -1.6144, 1000.6898, 271.3461, 52}
};

// --------- M√≥veis ---------

// Vari√°veis

enum enum_MovelInfo
{
	mID_SQL,
	mModel,

	Float:mPos[3],
	Float:mRot[3],

	mObject
}
new MovelInfo[MAX_CASAS][MAX_MOVEIS][enum_MovelInfo];

// Stocks

stock countMoveis(casaid)
{
	new count;
	Loop:i(0, MAX_MOVEIS)
	{
		if(MovelInfo[casaid][i][mModel] != 0)
			count++;
	}
	return count;
}

stock resetarMoveis(house_id)
{
	Loop:i(0, MAX_MOVEIS)
	{
		if(MovelInfo[house_id][i][mModel] == 0)
		    continue;

		MovelInfo[house_id][i][mID_SQL] = 0;
		MovelInfo[house_id][i][mModel] = 0;

		MovelInfo[house_id][i][mPos][0] = 0.0;
		MovelInfo[house_id][i][mPos][1] = 0.0;
		MovelInfo[house_id][i][mPos][2] = 0.0;

		MovelInfo[house_id][i][mRot][0] = 0.0;
		MovelInfo[house_id][i][mRot][1] = 0.0;
		MovelInfo[house_id][i][mRot][2] = 0.0;

		if(IsValidDynamicObject(MovelInfo[house_id][i][mObject]))
			DestroyDynamicObject(MovelInfo[house_id][i][mObject]);
	}
	new Query[44];

	mysql_format(MySQL, Query, sizeof Query, "DELETE FROM `moveis` WHERE `casa_id` = %d;", house_id);
	mysql_tquery(MySQL, Query);
}

stock LoadMoveis(house_id)
{
	new Query[54];

	mysql_format(MySQL, Query, sizeof(Query), "SELECT * FROM `moveis` WHERE `casa_id` = %d LIMIT %d;", house_id, MAX_MOVEIS);
	mysql_tquery(MySQL, Query, "OnMoveisLoad", "i", house_id);
}

RP::OnMoveisLoad(house_id)
{
	new rows;
	cache_get_row_count(rows);

	if(rows)
	{
		for (new objectid = 0; objectid < rows; objectid++)
		{
			if(objectid == MAX_MOVEIS)
			{
				printf("[ERROR] MovelInfo array exceeded limit! (OnMoveisLoad)");
				return 0;
			}

			cache_get_value_int(objectid, "movel_id", MovelInfo[house_id][objectid][mID_SQL]);
			cache_get_value_int(objectid, "model_id", MovelInfo[house_id][objectid][mModel]);

	    	cache_get_value(objectid, "model_pos", MEGAString, sizeof MEGAString);
	    	sscanf(MEGAString, "p<,>a<f>[3]", MovelInfo[house_id][objectid][mPos]);

	    	cache_get_value(objectid, "model_rot", MEGAString, sizeof MEGAString);
    		sscanf(MEGAString, "p<,>a<f>[3]", MovelInfo[house_id][objectid][mRot]);

			new
				model = MovelInfo[house_id][objectid][mModel],
				Float:x = MovelInfo[house_id][objectid][mPos][0],
				Float:y = MovelInfo[house_id][objectid][mPos][1],
				Float:z = MovelInfo[house_id][objectid][mPos][2],
				Float:rx = MovelInfo[house_id][objectid][mRot][0],
				Float:ry = MovelInfo[house_id][objectid][mRot][1],
				Float:rz = MovelInfo[house_id][objectid][mRot][2];

			MovelInfo[house_id][objectid][mObject] = CreateDynamicObject(model, x, y, z, rx, ry, rz, .worldid = house_id, .interiorid = CasaInfo[house_id][hInt]);
		}
	}
	return 1;
}
