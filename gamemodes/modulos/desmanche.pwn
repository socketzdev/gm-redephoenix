#define MAX_DESMANCHES 			(10)
#define MAX_VEICULOS_DESMANCHE 	(20)

enum enum_DesmancheInfo
{
	dID,

	Float:dPos[3],
	Float:dPosArea[4],

	dVencimento,
	dVencimentoData,

	dCofre,

	dLider[MAX_PLAYER_NAME],

	dVehicleID[MAX_VEICULOS_DESMANCHE],
	dVehicleMoney[MAX_VEICULOS_DESMANCHE],

	dArea,

	dPickup,
	Text3D:dText3D
}
new DesmancheInfo[MAX_DESMANCHES][enum_DesmancheInfo],
	DesmancheInfo_Membros[MAX_DESMANCHES][10][MAX_PLAYER_NAME],
	Float:DesmancheInfo_Pos[MAX_DESMANCHES][MAX_VEICULOS_DESMANCHE][4],
	Iterator:Desmanches<MAX_DESMANCHES>,
	DesmancheSelecionado[MAX_PLAYERS] = -1,
	InviteOffer3[MAX_PLAYERS] = INVALID_PLAYER_ID,
    AntiFloodDesmanches[MAX_DESMANCHES],
    AntiFloodDesmanche;

forward CarregarDesmanches();
public CarregarDesmanches()
{
	new rows;
	cache_get_row_count(rows);

	if(rows > 0)
	{
		new
			id,
			vehicleid,
			data[2];

		data[0] = STREAMER_ARRAY_DESMANCHE;

		for(new rowid; rowid < rows; ++rowid)
		{
            id = Iter_Free(Desmanches);

            cache_get_value_int(rowid, "desmanche_id", DesmancheInfo[id][dID]);

 			cache_get_value(rowid, "desmanche_pos", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[3]", DesmancheInfo[id][dPos]);

			cache_get_value(rowid, "desmanche_area_pos", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>a<f>[4]", DesmancheInfo[id][dPosArea]);

			cache_get_value_int(rowid, "desmanche_vencimento", DesmancheInfo[id][dVencimento]);
			cache_get_value_int(rowid, "desmanche_vencimento_data", DesmancheInfo[id][dVencimentoData]);

			cache_get_value_int(rowid, "desmanche_cofre", DesmancheInfo[id][dCofre]);

            cache_get_value(rowid, "desmanche_lider", DesmancheInfo[id][dLider], MAX_PLAYER_NAME);

		    cache_get_value(rowid, "desmanche_membro_0", DesmancheInfo_Membros[id][0], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_1", DesmancheInfo_Membros[id][1], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_2", DesmancheInfo_Membros[id][2], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_3", DesmancheInfo_Membros[id][3], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_4", DesmancheInfo_Membros[id][4], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_5", DesmancheInfo_Membros[id][5], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_6", DesmancheInfo_Membros[id][6], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_7", DesmancheInfo_Membros[id][7], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_8", DesmancheInfo_Membros[id][8], MAX_PLAYER_NAME);
		    cache_get_value(rowid, "desmanche_membro_9", DesmancheInfo_Membros[id][9], MAX_PLAYER_NAME);

			cache_get_value(rowid, "desmanche_veiculo_id_0", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][0], DesmancheInfo[id][dVehicleMoney][0], DesmancheInfo_Pos[id][0][0], DesmancheInfo_Pos[id][0][1], DesmancheInfo_Pos[id][0][2], DesmancheInfo_Pos[id][0][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_1", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][1], DesmancheInfo[id][dVehicleMoney][1], DesmancheInfo_Pos[id][1][0], DesmancheInfo_Pos[id][1][1], DesmancheInfo_Pos[id][1][2], DesmancheInfo_Pos[id][1][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_2", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][2], DesmancheInfo[id][dVehicleMoney][2], DesmancheInfo_Pos[id][2][0], DesmancheInfo_Pos[id][2][1], DesmancheInfo_Pos[id][2][2], DesmancheInfo_Pos[id][2][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_3", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][3], DesmancheInfo[id][dVehicleMoney][3], DesmancheInfo_Pos[id][3][0], DesmancheInfo_Pos[id][3][1], DesmancheInfo_Pos[id][3][2], DesmancheInfo_Pos[id][3][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_4", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][4], DesmancheInfo[id][dVehicleMoney][4], DesmancheInfo_Pos[id][4][0], DesmancheInfo_Pos[id][4][1], DesmancheInfo_Pos[id][4][2], DesmancheInfo_Pos[id][4][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_5", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][5], DesmancheInfo[id][dVehicleMoney][5], DesmancheInfo_Pos[id][5][0], DesmancheInfo_Pos[id][5][1], DesmancheInfo_Pos[id][5][2], DesmancheInfo_Pos[id][5][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_6", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][6], DesmancheInfo[id][dVehicleMoney][6], DesmancheInfo_Pos[id][6][0], DesmancheInfo_Pos[id][6][1], DesmancheInfo_Pos[id][6][2], DesmancheInfo_Pos[id][6][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_7", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][7], DesmancheInfo[id][dVehicleMoney][7], DesmancheInfo_Pos[id][7][0], DesmancheInfo_Pos[id][7][1], DesmancheInfo_Pos[id][7][2], DesmancheInfo_Pos[id][7][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_8", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][8], DesmancheInfo[id][dVehicleMoney][8], DesmancheInfo_Pos[id][8][0], DesmancheInfo_Pos[id][8][1], DesmancheInfo_Pos[id][8][2], DesmancheInfo_Pos[id][8][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_9", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][9], DesmancheInfo[id][dVehicleMoney][9], DesmancheInfo_Pos[id][9][0], DesmancheInfo_Pos[id][9][1], DesmancheInfo_Pos[id][9][2], DesmancheInfo_Pos[id][9][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_10", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][10], DesmancheInfo[id][dVehicleMoney][10], DesmancheInfo_Pos[id][10][0], DesmancheInfo_Pos[id][10][1], DesmancheInfo_Pos[id][10][2], DesmancheInfo_Pos[id][10][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_11", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][11], DesmancheInfo[id][dVehicleMoney][11], DesmancheInfo_Pos[id][11][0], DesmancheInfo_Pos[id][11][1], DesmancheInfo_Pos[id][11][2], DesmancheInfo_Pos[id][11][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_12", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][12], DesmancheInfo[id][dVehicleMoney][12], DesmancheInfo_Pos[id][12][0], DesmancheInfo_Pos[id][12][1], DesmancheInfo_Pos[id][12][2], DesmancheInfo_Pos[id][12][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_13", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][13], DesmancheInfo[id][dVehicleMoney][13], DesmancheInfo_Pos[id][13][0], DesmancheInfo_Pos[id][13][1], DesmancheInfo_Pos[id][13][2], DesmancheInfo_Pos[id][13][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_14", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][14], DesmancheInfo[id][dVehicleMoney][14], DesmancheInfo_Pos[id][14][0], DesmancheInfo_Pos[id][14][1], DesmancheInfo_Pos[id][14][2], DesmancheInfo_Pos[id][14][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_15", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][15], DesmancheInfo[id][dVehicleMoney][15], DesmancheInfo_Pos[id][15][0], DesmancheInfo_Pos[id][15][1], DesmancheInfo_Pos[id][15][2], DesmancheInfo_Pos[id][15][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_16", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][16], DesmancheInfo[id][dVehicleMoney][16], DesmancheInfo_Pos[id][16][0], DesmancheInfo_Pos[id][16][1], DesmancheInfo_Pos[id][16][2], DesmancheInfo_Pos[id][16][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_17", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][17], DesmancheInfo[id][dVehicleMoney][17], DesmancheInfo_Pos[id][17][0], DesmancheInfo_Pos[id][17][1], DesmancheInfo_Pos[id][17][2], DesmancheInfo_Pos[id][17][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_18", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][18], DesmancheInfo[id][dVehicleMoney][18], DesmancheInfo_Pos[id][18][0], DesmancheInfo_Pos[id][18][1], DesmancheInfo_Pos[id][18][2], DesmancheInfo_Pos[id][18][3]);

			cache_get_value(rowid, "desmanche_veiculo_id_19", MEGAString, sizeof MEGAString);
			sscanf(MEGAString, "p<,>ddffff", DesmancheInfo[id][dVehicleID][19], DesmancheInfo[id][dVehicleMoney][19], DesmancheInfo_Pos[id][19][0], DesmancheInfo_Pos[id][19][1], DesmancheInfo_Pos[id][19][2], DesmancheInfo_Pos[id][19][3]);

            Loop:i(0, MAX_VEICULOS_DESMANCHE)
            {
             	if(DesmancheInfo[id][dVehicleID][i] != 0)
             	{
             		vehicleid = DesmancheInfo[id][dVehicleID][i];

             		VehicleInfo[vehicleid][vDesmanche] = id;
             		VehicleInfo[vehicleid][vDesmancheVaga] = i;

             		SetVehiclePos(vehicleid, DesmancheInfo_Pos[id][i][0], DesmancheInfo_Pos[id][i][1], DesmancheInfo_Pos[id][i][2]);
             		SetVehicleZAngle(vehicleid, DesmancheInfo_Pos[id][i][3]);
              	}
            }

            // ...

            format(stringPCMD, 121, "\
			Desmanche (ID: %d)\n\
			{FFFFFF}Dono: {FFDAB9}%s\n\n\
			{A9A9A9}Digite {FFFFFF}/desmanche {A9A9A9}para acessar", id, DesmancheInfo[id][dLider]);
			DesmancheInfo[id][dText3D] = CreateDynamic3DTextLabel(stringPCMD, 0xFFFFFFFF, DesmancheInfo[id][dPos][0], DesmancheInfo[id][dPos][1], DesmancheInfo[id][dPos][2], 15.0, .worldid = 0, .interiorid = 0, .testlos = 1);
			DesmancheInfo[id][dPickup] = CreateDynamicPickup(18633, 23, DesmancheInfo[id][dPos][0], DesmancheInfo[id][dPos][1], DesmancheInfo[id][dPos][2], .worldid = 0, .interiorid = 0);

            // ...

            DesmancheInfo[id][dArea] = CreateDynamicRectangle(DesmancheInfo[id][dPosArea][0], DesmancheInfo[id][dPosArea][1], DesmancheInfo[id][dPosArea][2], DesmancheInfo[id][dPosArea][3]);

           	data[1] = id;
  			Streamer_SetArrayData(STREAMER_TYPE_AREA, DesmancheInfo[id][dArea], E_STREAMER_EXTRA_ID, data, sizeof(data));

  			Iter_Add(Desmanches, id);
		}
	}
	return printf("-> %04d : Desmanches carregados.", rows);
}

stock RP_CreateDesmanche(playerid, Float:X, Float:Y, Float:Z, Float:xX, Float:xY, Float:yX, Float:yY)
{
	new
		id = Iter_Free(Desmanches);

	if(id == -1)
 		return -1;

	new
	    Query[322], data[2];

    mysql_format(MySQL, Query, sizeof Query, "INSERT INTO `desmanches` (`desmanche_pos`, `desmanche_area_pos`, `desmanche_lider`, `desmanche_vencimento`, `desmanche_vencimento_data`) VALUES('%f, %f, %f', '%f, %f, %f, %f', '%e', 31, %d);", X, Y, Z, xX, xY, yX, yY, PlayerName(playerid), ClockTime[dDay]);
    mysql_tquery(MySQL, Query, "RP_CreateDesmancheInsertDB", "ii", id, playerid);

    id = Iter_Free(Desmanches);

    DesmancheInfo[id][dPos][0] = X;
    DesmancheInfo[id][dPos][1] = Y;
    DesmancheInfo[id][dPos][2] = Z;

    DesmancheInfo[id][dPosArea][0] = xX;
    DesmancheInfo[id][dPosArea][1] = xY;
    DesmancheInfo[id][dPosArea][2] = yX;
    DesmancheInfo[id][dPosArea][3] = yY;

    DesmancheInfo[id][dVencimento] = 31;
    DesmancheInfo[id][dVencimentoData] = ClockTime[dDay];

    DesmancheInfo[id][dCofre] = 0;

    format(DesmancheInfo[id][dLider], MAX_PLAYER_NAME, PlayerName(playerid));

    Loop:i(0, MAX_VEICULOS_DESMANCHE)
    {
    	if(i < 10)
			format(DesmancheInfo_Membros[id][i], 8, "Ninguém");

     	DesmancheInfo[id][dVehicleID][i] = 0;
     	DesmancheInfo[id][dVehicleMoney][i] = 0;

     	DesmancheInfo_Pos[id][i][0] = DesmancheInfo_Pos[id][i][1] = DesmancheInfo_Pos[id][i][2] = DesmancheInfo_Pos[id][i][3] = 0.0;
    }

    // ...

    format(stringPCMD, 121, "\
	Desmanche (ID: %d)\n\
	{FFFFFF}Dono: {FFDAB9}%s\n\n\
	{A9A9A9}Digite {FFFFFF}/desmanche {A9A9A9}para acessar", id, DesmancheInfo[id][dLider]);
	DesmancheInfo[id][dText3D] = CreateDynamic3DTextLabel(stringPCMD, 0xFFFFFFFF, DesmancheInfo[id][dPos][0], DesmancheInfo[id][dPos][1], DesmancheInfo[id][dPos][2], 15.0, .worldid = 0, .interiorid = 0, .testlos = 1);
	DesmancheInfo[id][dPickup] = CreateDynamicPickup(18633, 23, DesmancheInfo[id][dPos][0], DesmancheInfo[id][dPos][1], DesmancheInfo[id][dPos][2], .worldid = 0, .interiorid = 0);

    // ...

    DesmancheInfo[id][dArea] = CreateDynamicRectangle(DesmancheInfo[id][dPosArea][0], DesmancheInfo[id][dPosArea][1], DesmancheInfo[id][dPosArea][2], DesmancheInfo[id][dPosArea][3]);

    data[0] = STREAMER_ARRAY_DESMANCHE;
   	data[1] = id;

	Streamer_SetArrayData(STREAMER_TYPE_AREA, DesmancheInfo[id][dArea], E_STREAMER_EXTRA_ID, data, sizeof(data));
	Iter_Add(Desmanches, id);
	return id;
}

forward RP_CreateDesmancheInsertDB(id, playerid);
public RP_CreateDesmancheInsertDB(id, playerid)
{
    DesmancheInfo[id][dID] = cache_insert_id();

	PlayerInfo[playerid][pLiderDesmanche] = DesmancheInfo[id][dID];
	PlayerInfo[playerid][pDesmanche] = DesmancheInfo[id][dID];
	return 1;
}

stock RP_DestroyDesmanche(desmanche_id, loop)
{
	if(!Iter_Contains(Desmanches, desmanche_id))
	    return 0;

	new
		vehicleid, Query[135];

	DesmancheInfo[desmanche_id][dPos] = 0.0;
	DesmancheInfo[desmanche_id][dPosArea] = 0.0;

	if(strcmp(DesmancheInfo[desmanche_id][dLider], "Ninguém", false))
	{
	    sscanfid = ReturnUser(DesmancheInfo[desmanche_id][dLider]);
		if(CheckConnect(sscanfid))
		{
		    PlayerInfo[sscanfid][pLiderDesmanche] = -1;
			PlayerInfo[sscanfid][pDesmanche] = -1;

			OnPlayerSave(sscanfid);
		}
		else
		{
  			mysql_format(MySQL, Query, sizeof(Query), "UPDATE `players` SET `LiderDesmanche` = -1, `Desmanche` = -1 WHERE BINARY `Nick` = '%e';", DesmancheInfo[desmanche_id][dLider]);
     		mysql_tquery(MySQL, Query);
		}
	}

    DesmancheInfo[desmanche_id][dLider][0] = EOS;

    Loop:i(0, MAX_VEICULOS_DESMANCHE)
    {
    	if(i < 10)
    	{
	  		if(strcmp(DesmancheInfo_Membros[desmanche_id][i], "Ninguém", false))
			{
			    sscanfid = ReturnUser(DesmancheInfo_Membros[desmanche_id][i]);
				if(CheckConnect(sscanfid))
				{
				    PlayerInfo[sscanfid][pLiderDesmanche] = -1;
					PlayerInfo[sscanfid][pDesmanche] = -1;

					OnPlayerSave(sscanfid);
				}
				else
				{
		  			mysql_format(MySQL, Query, sizeof(Query), "UPDATE `players` SET `LiderDesmanche` = -1, `Desmanche` = -1 WHERE BINARY `Nick` = '%e';", DesmancheInfo_Membros[desmanche_id][i]);
		     		mysql_tquery(MySQL, Query);
				}
			}

	    	DesmancheInfo_Membros[desmanche_id][i][0] = EOS;
    	}

    	if(DesmancheInfo[desmanche_id][dVehicleID][i] != 0)
    	{
     		vehicleid = DesmancheInfo[desmanche_id][dVehicleID][i];

     		VehicleInfo[vehicleid][vDesmanche] = -1;
     		VehicleInfo[vehicleid][vDesmancheVaga] = 0;

     		SetVehicleToRespawn(vehicleid);
    	}

     	DesmancheInfo[desmanche_id][dVehicleID][i] = 0;
     	DesmancheInfo[desmanche_id][dVehicleMoney][i] = 0;

     	DesmancheInfo_Pos[desmanche_id][i][0] = DesmancheInfo_Pos[desmanche_id][i][1] = DesmancheInfo_Pos[desmanche_id][i][2] = DesmancheInfo_Pos[desmanche_id][i][3] = 0.0;
    }

	if(IsValidDynamicPickup(DesmancheInfo[desmanche_id][dPickup]))
		DestroyDynamicPickup(DesmancheInfo[desmanche_id][dPickup]), DesmancheInfo[desmanche_id][dPickup] = INVALID_STREAMER_ID;

	if(IsValidDynamic3DTextLabel(DesmancheInfo[desmanche_id][dText3D]))
		DestroyDynamic3DTextLabel(DesmancheInfo[desmanche_id][dText3D]), DesmancheInfo[desmanche_id][dText3D] = INVALID_3DTEXT_ID;

	// ...

    mysql_format(MySQL, Query, sizeof Query, "DELETE FROM `desmanches` WHERE `desmanche_id` = %d;", DesmancheInfo[desmanche_id][dID]);
    mysql_tquery(MySQL, Query);

    // ...

	DesmancheInfo[desmanche_id][dID] = -1;

	if(!loop)
		Iter_Remove(Desmanches, desmanche_id);
	return 1;
}

stock GetDesmancheIndex(id)
{
    foreach(new i: Desmanches)
    {
        if(DesmancheInfo[i][dID] == id)
        {
            return i;
        }
    }
    return -1;
}

RP::TemVagaDesmanche(desmanche_id)
{
	for(new i = 0; i < 10; i++)
	{
     	if(strcmp(DesmancheInfo_Membros[desmanche_id][i], "Ninguém", true) == 0)
			return 1;
	}
	return 0;
}

RP::InviteDesmanche(const invited[], desmanche_id)
{
	Loop:i(0, 10)
	{
		if(!strcmp(invited, DesmancheInfo_Membros[desmanche_id][i], false))
			break;

 		if(strcmp("Ninguém", DesmancheInfo_Membros[desmanche_id][i], false))
			continue;

        format(DesmancheInfo_Membros[desmanche_id][i], MAX_PLAYER_NAME, invited);
        mysql_tquery(MySQL, fmat_return("UPDATE `desmanches` SET `desmanche_membro_%d` = '%s' WHERE `desmanche_id` = %d;", i, invited, DesmancheInfo[desmanche_id][dID]));
		break;
	}
	return 1;
}

RP::ClearMemberDesmanche(const expulsed[], desmanche_id)
{
	Loop:i(0, 10)
	{
 		if(strcmp(expulsed, DesmancheInfo_Membros[desmanche_id][i], false))
			continue;

 		if(!strcmp("Ninguém", DesmancheInfo_Membros[desmanche_id][i], false))
			continue;

 		if(!strcmp(expulsed, DesmancheInfo_Membros[desmanche_id][i], false))
 		{
 			mysql_tquery(MySQL, fmat_return("UPDATE `desmanches` SET `desmanche_membro_%d` = 'Ninguém' WHERE `desmanche_membro_%d` = '%s' AND `desmanche_id` = %d;", i, i, DesmancheInfo_Membros[desmanche_id][i], DesmancheInfo[desmanche_id][dID]));
  			format(DesmancheInfo_Membros[desmanche_id][i], MAX_PLAYER_NAME, "Ninguém");
 		}
	}
	return 1;
}

CMD:desmanche(playerid, const params[])
{
    new option[24], text[64];
	if(sscanf(params, "s[24]S()[64]", option, text))
	{
		foreach(new id: Desmanches)
	    {
     		if(!IsPlayerInRangeOfPoint(playerid, 2.0, DesmancheInfo[id][dPos][0], DesmancheInfo[id][dPos][1], DesmancheInfo[id][dPos][2]))
       			continue;

            DesmancheSelecionado[playerid] = id;

			ShowPlayerDialog(playerid, DIALOG_DESMANCHE, DIALOG_STYLE_LIST, fmat_return("{FFFFFF}Menu do Desmanche (ID: {87CEEB}%d{FFFFFF})", id), "\
			Detalhes do Desmanche\n\
			Membros do Desmanche\n\
			Veículos Roubados\n\
			Central de Ajuda", "Selecionar", "Fechar");
			return 1;
	    }

	    SendMensagemErro(playerid, "Você não está próximo a nenhum Menu de um Desmanche!");
	    return 1;
	}

    if(strcmp(option, "ajuda", true) == 0)
	{
    	SendMensagemUso(playerid, "/desmanche [Nome]");
    	SendClientMessage(playerid, COR_LIGHTRED, "INFO: {FFFFFF}fixar, anunciar, chat, limpar, sacar, convidar, sair, aceitar, recusar.");
 	}
 	else if(strcmp(option, "sair", true) == 0)
	{
  		if(PlayerInfo[playerid][pDesmanche] == -1)
  		    return SendMensagemErro(playerid, "Você não está em nenhum desmanche!");

		new id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

		format(stringPCMD, sizeof(stringPCMD), "[Desmanche] %s saiu do Desmanche ID: %d!", PlayerName(playerid), id);
		SendDesmancheMessage(id, COR_ALQAEDA, stringPCMD);

		if(PlayerInfo[playerid][pLiderDesmanche] != -1 && strcmp(PlayerName(playerid), DesmancheInfo[id][dLider], false) == 0)
		{
			format(DesmancheInfo[id][dLider], 8, "Ninguém");
			mysql_tquery(MySQL, fmat_return("UPDATE `desmanches` SET `desmanche_lider` = 'Ninguém' WHERE `desmanche_id` = %d;", DesmancheInfo[id][dID]));
		}

		ClearMemberDesmanche(PlayerName(playerid), id); // Já salva todos os dados nessa variável

		PlayerInfo[playerid][pDesmanche] = -1;
		PlayerInfo[playerid][pLiderDesmanche] = -1;
    }
    else if(strcmp(option, "sacar", true) == 0)
    {
        if(PlayerInfo[playerid][pLiderDesmanche] == -1)
        	return SendMensagemErro(playerid, "Você não é Líder de nenhum desmanche.");

		if(sscanf(text, "d", sscanfid))
		   	return SendMensagemUso(playerid, "/desmanche Sacar [Quantidade de Dinheiro]");

		new id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

		if(DesmancheInfo[id][dCofre] < sscanfid)
		    return SendClientMessage(playerid, COR_LIGHTRED, "O cofre do desmanche não possui isso tudo!");

		SendClientMessage(playerid, COR_SERVER, "[Desmanche] Você sacou R$%s do cofre do seu desmanche.", ConvertMoney(sscanfid));

		DesmancheInfo[id][dCofre] -= sscanfid;
		GivePlayerMoneyEx(playerid, sscanfid);

		OnPlayerSave(playerid);
		mysql_tquery(MySQL, fmat_return("UPDATE `desmanches` SET `desmanche_cofre` = %d WHERE `desmanche_id` = %d;", DesmancheInfo[id][dCofre], DesmancheInfo[id][dID]));
    }
    else if(strcmp(option, "convidar", true) == 0)
    {
        if(PlayerInfo[playerid][pLiderDesmanche] == -1)
        	return SendMensagemErro(playerid, "Você não é Líder de nenhum desmanche.");

		if(sscanf(text, "u", sscanfid))
		   	return SendMensagemUso(playerid, "/desmanche Convidar [ID/Parte do Nick]");

		if(!CheckConnect(sscanfid))
		    return SendMensagemErro(playerid, "Não há nenhum jogador on-line com esse ID/Nick!");

   		if(sscanfid == playerid)
			return SendMensagemErro(playerid, "Você não pode convidar você mesmo.");

		if(PlayerInfo[sscanfid][pDesmanche] != -1)
			return SendMensagemErro(playerid, "Este jogador já é um membro de um desmanche.");

		new id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

		if(!TemVagaDesmanche(id))
			return SendMensagemErro(playerid, "Não há mais vagas no desmanche.");

		SendClientMessage(playerid, COR_SERVER, "[Desmanche] Você convidou %s para o seu desmanche. Aguarde até que ele aceite.", PlayerName(sscanfid));

		SendClientMessage(sscanfid, COR_SERVER, "[Desmanche] Você foi convidado por %s para o seu desmanche ID: %d.", PlayerName(playerid), id);
		SendClientMessage(sscanfid, COR_SERVER, "[Desmanche] Caso queira aceitar, digite /desmanche aceitar. Senão, digite /desmanche recusar.");

		InviteOffer3[sscanfid] = playerid;
    }
	else if(strcmp(option, "aceitar", true) == 0)
	{
	    if(PlayerInfo[playerid][pDesmanche] != -1)
	        return SendMensagemErro(playerid, "Você já é membro de um desmanche.");

		sscanfid = InviteOffer3[playerid];

        if(sscanfid == INVALID_PLAYER_ID)
		    return SendMensagemErro(playerid, "Você não foi convidado para nenhum desmanche.");

        new id = GetDesmancheIndex(PlayerInfo[sscanfid][pDesmanche]);

		if(!TemVagaDesmanche(id))
			return SendMensagemErro(playerid, "Não há mais vagas no desmanche.");

		InviteDesmanche(PlayerName(playerid), id);
		PlayerInfo[playerid][pDesmanche] = PlayerInfo[sscanfid][pDesmanche];

		SendClientMessage(playerid, COR_SERVER, "[Desmanche] Você aceitou o convite de %s para o desmanche ID: %d. Seja bem vindo.", PlayerName(sscanfid), id);
		SendClientMessage(sscanfid, COR_SERVER, "[Desmanche] O player %s aceitou o seu convite para participar de seu desmanche.", PlayerName(playerid));

		format(stringPCMD, sizeof(stringPCMD), "[Desmanche] %s é o novo Membro do Desmanche, de boas vindas a ele!", PlayerName(playerid));
		SendDesmancheMessage(id, COR_ALQAEDA, stringPCMD);

		InviteOffer3[playerid] = INVALID_PLAYER_ID;
	}
	else if(strcmp(option, "recusar", true) == 0)
	{
	    if(InviteOffer3[playerid] == INVALID_PLAYER_ID)
		    return SendMensagemErro(playerid, "Você não foi convidado para nenhum desmanche.");

		SendClientMessage(InviteOffer3[playerid], COR_SERVER, "[Desmanche] O jogador %s recusou o seu convite para o seu desmanche.", PlayerName(playerid));
        SendClientMessage(playerid, COR_SERVER, "[Desmanche] Você recusou o convite para entrar no desmanche.");

        InviteOffer3[playerid] = INVALID_PLAYER_ID;
	}
	else if(strcmp(option, "limpar", true) == 0)
	{
        if(PlayerInfo[playerid][pLiderDesmanche] == -1)
        	return SendMensagemErro(playerid, "Você não é Líder de nenhum desmanche.");

		if(sscanf(text, "d", sscanfid))
			return SendMensagemUso(playerid, "/desmanche Limpar [Vaga]");

		if(sscanfid < 0 || sscanfid >= 10)
		    return SendMensagemErro(playerid, "Essa vaga é inválida! Coloque uma de 0 a 10.");

		new desmanche_id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);
   		SendClientMessage(playerid, COR_ALQAEDA, "* Você limpou a vaga de %s(Vaga: %d) de seu desmanche.", DesmancheInfo_Membros[desmanche_id][sscanfid], sscanfid);

		new giveid = ReturnUser(DesmancheInfo_Membros[desmanche_id][sscanfid]);
    	if(CheckConnect(giveid))
		{
			if(PlayerInfo[giveid][pSpawn] == 3)
				PlayerInfo[giveid][pSpawn] = 0;

			PlayerInfo[giveid][pLiderDesmanche] = -1;
			PlayerInfo[giveid][pDesmanche] = -1;

	   	 	OnPlayerSave(giveid);
			SendClientMessage(giveid, COR_LIGHTRED, "* %s limpou a sua vaga do desmanche.", PlayerName(playerid));
		}
		else
		{
    		new Query[135];

  			mysql_format(MySQL, Query, sizeof(Query), "UPDATE `players` SET `LiderDesmanche` = -1, `Desmanche` = -1 WHERE BINARY `Nick` = '%e';", DesmancheInfo_Membros[desmanche_id][sscanfid]);
     		mysql_tquery(MySQL, Query);
		}

		ClearMemberDesmanche(DesmancheInfo_Membros[desmanche_id][sscanfid], desmanche_id);
	}
	else if(strcmp(option, "fixar", true) == 0)
	{
        if(PlayerInfo[playerid][pDesmanche] == -1)
        	return SendMensagemErro(playerid, "Você não participa de nenhum desmanche.");

        if(PlayerInfo[playerid][pEmprego] != 9)
        	return SendMensagemErro(playerid, "VocÊ não é um Ladrão de Veículos!");

        if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
        	return SendMensagemErro(playerid, "Você não está em nenhum veículo!");

        new
        	vehicleid = GetPlayerVehicleID(playerid),
        	id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

		if(VehicleInfo[vehicleid][vFamID] != -1)
			return SendMensagemUso(playerid, "Veículos de famílias não podem ser fixados no desmanche!");

		if(VehicleInfo[vehicleid][vPlayer] != INVALID_PLAYER_ID)
			return SendMensagemUso(playerid, "Os veiculos dos jogadores não podem ser fixados no desmanche!");

		if(VehicleInfo[vehicleid][vOrgID] == 0)
			return SendMensagemErro(playerid, "Veículos do Spawn Civil não podem ser fixados no desmanche!");

		if(VehicleInfo[vehicleid][vOrgID] == GetPlayerOrg(playerid))
			return SendMensagemErro(playerid, "Você não pode fixar o veículo de sua organização no desmanche!");

		if(!IsPlayerInDynamicArea(playerid, DesmancheInfo[id][dArea]))
			return SendMensagemErro(playerid, "Você não está em seu desmanche!");

		if(sscanf(text, "d", sscanfid))
			return SendMensagemUso(playerid, "/desmanche Fixar [Valor para recuperar o veículo]");

		if(sscanfid < 1 || sscanfid > 100000)
			return SendMensagemErro(playerid, "Você inseriu um valor muito baixo ou muito alto!");

		new vaga = -1;

		Loop:i(0, MAX_VEICULOS_DESMANCHE)
		{
			if(DesmancheInfo[id][dVehicleID][i] != 0)
				continue;

			vaga = i;
			break;
		}

		if(vaga == -1)
			return SendMensagemErro(playerid, "Não há mais vagas para fixar veículos no seu desmanche!");

		new Float:vpos[4];

		GetVehiclePos(vehicleid, vpos[0], vpos[1], vpos[2]);
		GetVehicleZAngle(vehicleid, vpos[3]);

		// Remover do veículo

		RemovePlayerFromVehicle(playerid);

		VehicleInfo[vehicleid][vDesmanche] = id;
		VehicleInfo[vehicleid][vDesmancheVaga] = vaga;

		// Setar as variáveis

		DesmancheInfo[id][dVehicleID][vaga] = vehicleid;
		DesmancheInfo[id][dVehicleMoney][vaga] = sscanfid;
		DesmancheInfo_Pos[id][vaga] = vpos;

		// Desligar o veículo

		SetEngineFarol(vehicleid, false);

		// Enviar a mensagem ao cabra macho .. DEPOIS NÃO ESQUEÇA DE POR NO MYSQL

		++PlayerInfo[playerid][pCarrosDesmanchados];
		SendDesmancheMessage(id, COR_SERVER, fmat_return("[Desmanche] %s fixou o veículo %s da %s no desmanche.", PlayerName(playerid), getVehicleName(vehicleid), GetVehicleDono(vehicleid)));

		// MySQL

		new Query[201];

		mysql_format(MySQL, Query, sizeof(Query), "UPDATE `desmanches` SET `desmanche_veiculo_id_%d` = '%d, %d, %f, %f, %f, %f' WHERE `desmanche_id` = %d;", vaga, vehicleid, sscanfid, vpos[0], vpos[1], vpos[2], vpos[3], DesmancheInfo[id][dID]);
 		mysql_tquery(MySQL, Query);
	}
	else if(strcmp(option, "anunciar", true) == 0)
	{
        if(PlayerInfo[playerid][pDesmanche] == -1)
        	return SendMensagemErro(playerid, "Você não é Membro de nenhum desmanche.");

		if(PlayerInfo[playerid][pBloqueadoChatDuvida] > 0)
  			return SendClientMessage(playerid, COR_LIGHTRED, "ERRO: {FFFFFF}Você está com o chat de (/an, /gov, /ang, /anf, /n, /no e /v) bloqueado por %s!",ConvertTime(PlayerInfo[playerid][pBloqueadoChatDuvida]));

		if(PlayerInfo[playerid][pJailed] != 0)
		    return SendMensagemErro(playerid, "Você não pode usar este comando agora!");

		new
			id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

	    if(GetTickCount()-AntiFloodDesmanches[id] < 90000)
	        return SendClientMessage(playerid, COR_GRAD1, "* O seu desmanche já mandou um anúncio a pouco tempo, aguarde %d segundos.", 90-floatround((GetTickCount()-AntiFloodDesmanches[id])/1000));

	    if(GetTickCount()-AntiFloodDesmanche < 60000)
	        return SendClientMessage(playerid, COR_GRAD1, "* Algum desmanche já mandou um anúncio a pouco tempo, aguarde %d segundos.", 60-floatround((GetTickCount()-AntiFloodDesmanche)/1000));

        new anuncio[64];
		if(sscanf(text, "s[64]", anuncio))
			return SendMensagemUso(playerid, "/desmanche Anunciar [Mensagem]");

	    if(TentouDivulgar(playerid, anuncio))
	        return 1;

		format(stringPCMD, sizeof(stringPCMD), "[Desmanche %02d]: %s - %s[%d] - Cel:[%s]", id, anuncio, PlayerName(playerid), playerid, PlayerNumero(playerid));
		SendClientMessageToAll(0xFFDAB9FF, stringPCMD);

	    AntiFloodDesmanche = GetTickCount();
	    AntiFloodDesmanches[id] = GetTickCount();

		GiveSEmpresaMoney(7, 200);
		DepositarOrgGrana(7, 15);

		foreach(new i: forOrganizacoes[9])
  		{
  		    if(!CheckConnect(i) || SeRendeu[i])
				continue;

     		GivePlayerMoneyEx(i, 300);

     		GameTextForPlayer(i, "~w~anúncio gerado~n~bônus: ~g~r$300", 5000, 1);
     		PlayerPlaySound(i, 1058, 0.0, 0.0, 0.0);
		}
	}
	else if(strcmp(option, "chat", true) == 0)
	{
        if(PlayerInfo[playerid][pDesmanche] == -1)
        	return SendMensagemErro(playerid, "Você não é Membro de nenhum desmanche.");

		if(PlayerInfo[playerid][pJailed] != 0)
		    return SendMensagemErro(playerid, "Você não pode usar este comando agora!");

        new message[128];
		if(sscanf(text, "s[128]", message))
			return SendMensagemUso(playerid, "/desmanche Chat [Mensagem]");

	    if(TentouDivulgar(playerid, message))
	        return 1;

		new
			id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

	   	SendDesmancheMessage(id, COR_SERVER, fmat_return("[Chat Desmanche] %s(%d): %s", PlayerName(playerid), playerid, message));
	   	
		foreach(new i: forAdmins)
		{
			if(!CheckConnect(i))
				continue;

			if(!OrelhaInfo[i][orelhas_desmanche] || i == playerid || GetPlayerDesmanche(i) == GetPlayerDesmanche(playerid))
			    continue;

			SendClientMessage(i, COR_SERVER, "[Desmanche %d] - %s(%d): %s", id, PlayerName(playerid), playerid, message);
		}
	}
  	return 1;
}

CMD:dchat(playerid, const params[])
{
    if(PlayerInfo[playerid][pDesmanche] == -1)
    	return SendMensagemErro(playerid, "Você não é Membro de nenhum desmanche.");

	if(PlayerInfo[playerid][pJailed] != 0)
	    return SendMensagemErro(playerid, "Você não pode usar este comando agora!");

    new message[128];
	if(sscanf(params, "s[128]", message))
		return SendMensagemUso(playerid, "/dchat [Mensagem] - (Chat do desmanche)");

    if(TentouDivulgar(playerid, message))
        return 1;

	new
		id = GetDesmancheIndex(PlayerInfo[playerid][pDesmanche]);

   	SendDesmancheMessage(id, COR_SERVER, fmat_return("[Chat Desmanche] %s(%d): %s", PlayerName(playerid), playerid, message));
   	return 1;
}

CMD:criardesmanche(playerid, const params[])
{
	if(CheckAdmin(playerid, 1341))
		return 1;

    new Float:xx, Float:xy, Float:yx, Float:yy;

    if(sscanf(params, "uffff", sscanfid, xx, xy, yx, yy))
        return SendMensagemUso(playerid, "/criardesmanche [ID/Parte do Nick] [MinX] [MinY] [MaxX] [MaxY]");

	if(!CheckConnect(sscanfid))
	    return SendMensagemErro(playerid, "Não há nenhum jogador on-line com esse ID/Nick!");

    if(PlayerInfo[sscanfid][pDesmanche] != -1)
        return SendMensagemErro(playerid, "Este jogador já participa de um desmanche!");

    new Float:pos[3];
    GetPlayerPos(playerid, pos[0], pos[1], pos[2]);

    RP_CreateDesmanche(sscanfid, pos[0], pos[1], pos[2], xx, xy, yx, yy);
    return 1;
}

/*CMD:moverdesmanche(playerid, const params[])
{
	if(CheckAdmin(playerid, 1341))
		return 1;

    new Float:xx, Float:xy, Float:yx, Float:yy;

    if(sscanf(params, "dffff", sscanfid, xx, xy, yx, yy))
        return SendMensagemUso(playerid, "/moverdesmanche [ID do Desmanche] [MinX] [MinY] [MaxX] [MaxY]");

	if(!Iter_Contains(Desmanches, sscanfid))
	    return SendMensagemErro(playerid, "Este desmanche não existe!");

	GetPlayerPos(playerid, DesmancheInfo[sscanfid][dPos][0], DesmancheInfo[sscanfid][dPos][1], DesmancheInfo[sscanfid][dPos][2]);

    DesmancheInfo[sscanfid][dPosArea][0] = xx;
    DesmancheInfo[sscanfid][dPosArea][1] = xy;
    DesmancheInfo[sscanfid][dPosArea][2] = yx;
    DesmancheInfo[sscanfid][dPosArea][3] = yy;

	if(IsValidDynamicPickup(DesmancheInfo[sscanfid][dPickup]))
		DestroyDynamicPickup(DesmancheInfo[sscanfid][dPickup]), DesmancheInfo[sscanfid][dPickup] = INVALID_STREAMER_ID;

	if(IsValidDynamic3DTextLabel(DesmancheInfo[sscanfid][dText3D]))
		DestroyDynamic3DTextLabel(DesmancheInfo[sscanfid][dText3D]), DesmancheInfo[sscanfid][dText3D] = INVALID_3DTEXT_ID;

    format(stringPCMD, 121, "\
	Desmanche (ID: %d)\n\
	{FFFFFF}Dono: {FFDAB9}%s\n\n\
	{A9A9A9}Digite {FFFFFF}/desmanche {A9A9A9}para acessar", sscanfid, DesmancheInfo[sscanfid][dLider]);
	DesmancheInfo[sscanfid][dText3D] = CreateDynamic3DTextLabel(stringPCMD, 0xFFFFFFFF, DesmancheInfo[sscanfid][dPos][0], DesmancheInfo[sscanfid][dPos][1], DesmancheInfo[sscanfid][dPos][2], 15.0, .worldid = 0, .interiorid = 0, .testlos = 1);
	DesmancheInfo[sscanfid][dPickup] = CreateDynamicPickup(18633, 23, DesmancheInfo[sscanfid][dPos][0], DesmancheInfo[sscanfid][dPos][1], DesmancheInfo[sscanfid][dPos][2], .worldid = 0, .interiorid = 0);

    SendClientMessage(playerid, -1, "O comando não está pronto, você bugou o desmanche, parabéns!");
    return 1;
}*/

CMD:destruirdesmanche(playerid, const params[])
{
	if(CheckAdmin(playerid, 1341))
		return 1;

	if(sscanf(params, "d", sscanfid))
		return SendMensagemErro(playerid, "/destruirdesmanche [ID do Desmanche]");

	if(!Iter_Contains(Desmanches, sscanfid))
	    return SendMensagemErro(playerid, "Este desmanche não existe!");

	RP_DestroyDesmanche(sscanfid, false);
	SendClientMessage(playerid, COR_VERDE, "Perfeito! O desmanche foi destruído.");
	return 1;
}

CMD:desmanches(playerid)
{
    new
		Cont;

	format(MEGAString, 37, "ID\tLíder\tStatus\tVencimento\n");

	foreach(new i: Desmanches)
	{
		if(!Iter_Contains(Desmanches, i))
		    continue;

		format(MEGAString, sizeof MEGAString, "%s{A4A4A4}ID: %02d\t%s\t%s\t{00AAFF}%d {FFFFFF}Dias\n", MEGAString, i, DesmancheInfo[i][dLider], ReturnUser(DesmancheInfo[i][dLider]) != INVALID_PLAYER_ID ? "{088A08}[Online]" : "{A4A4A4}[Offline]", DesmancheInfo[i][dVencimento]);

		LoopShow[playerid][Cont] = i;
		Cont++;
	}

	format(stringPCMD, sizeof stringPCMD, "{FFFFFF}Desmanches Criados: ({00FF00}%d{FFFFFF})", Cont);
	ShowPlayerDialog(playerid, DIALOG_DESMANCHE_LOCALIZAR, DIALOG_STYLE_TABLIST_HEADERS, stringPCMD, MEGAString, "Localizar", "Fechar");
	return 1;
}

stock GetPlayerDesmanche(playerid)
{
	if(PlayerInfo[playerid][pLiderDesmanche] == -1)
		return PlayerInfo[playerid][pDesmanche];
	else
		return PlayerInfo[playerid][pLiderDesmanche];
}

stock SendDesmancheMessage(id, color, const message[])
{
	if(id == -1)
	    return 0;

    foreach(new i: PlayerLogged)
    {
        if(GetPlayerDesmanche(i) == DesmancheInfo[id][dID])
            SendClientMessage(i, color, message);
    }

    EscreverLog_MySQL("ChatDesmanche", "(Desmanche %d) %s", id, message);
    return 1;
}
