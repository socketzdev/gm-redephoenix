enum enum_MorroInfo
{
	bool:mComecou,

	mDono,
	mDinheiro,
	mBestPlayer,
	
	mPontosDono,
	mPontos,
	mPontosORG[MAX_ORGS],
	
	mTempo,
	mTimer,

	mMVP,
	Text:mText[6],

    mArea[5],
    mGZ[5]
}
new MorroInfo[enum_MorroInfo],
	bool:EntrouMorro[MAX_PLAYERS],
	MorroKills[MAX_PLAYERS];

new Float:MorroGZ[5][4] =
{
	{1994.30, -1100.80, 2056.80, -920.80},
	{2056.80, -1126.30, 2126.80, -920.80},
	{2185.30, -1154.50, 2281.40, -934.40},
	{2126.80, -1126.30, 2185.30, -934.40},
	{2281.40, -1135.00, 2747.70, -945.00}
};

// Foreach ---------------------------------------------------------------------

new Iterator:GuerraMorro<MAX_ORGS>;

// Publlic ---------------------------------------------------------------------

new GetOrgCor[MAX_ORGS] =
{
    COR_BRANCO,
    COR_PM,
    COR_BOPE,
    COR_EXERCITO,
    COR_MEDICOS,
    COR_AZTECAS,
    COR_TALIBAN,
    COR_GOVERNO,
    COR_HITMAN,
    COR_REPORTER,
    COR_RUSSA,
    COR_PCC,
    COR_ROTA,
    COR_GATE,
    COR_DETRAN,
    COR_GROOVE,
    COR_ALQAEDA,
    COR_PC,
    COR_BALLAS,
    COR_VAGOS,
    COR_YAKUZA,
    COR_SONS,
    COR_CN,
    COR_CV,
    COR_MAYANS,
	COR_PF,
	COR_TRIAD
};

RP::CarregarMorro()
{
    new data[2];
    data[0] = STREAMER_ARRAY_MORRO;

	Loop:i(0, 5)
 	{
		MorroInfo[mGZ][i] = GangZoneCreate(MorroGZ[i][0], MorroGZ[i][1], MorroGZ[i][2], MorroGZ[i][3]);
  		MorroInfo[mArea][i] = CreateDynamicRectangle(MorroGZ[i][0], MorroGZ[i][1], MorroGZ[i][2], MorroGZ[i][3]);

  		data[1] = i;
  		Streamer_SetArrayData(STREAMER_TYPE_AREA, MorroInfo[mArea][i], E_STREAMER_EXTRA_ID, data, sizeof(data));
   	}

	MorroInfo[mComecou] = false;
 	MorroInfo[mTimer] = -1;

	for(new x; x < MAX_ORGS; x ++)
  		MorroInfo[mPontosORG][x] = 0;

  	MorroInfo[mPontosDono] = 0;
   	MorroInfo[mPontos] = 0;
   	MorroInfo[mDinheiro] = 0;
   	MorroInfo[mTempo] = 0;
	MorroInfo[mBestPlayer] = INVALID_PLAYER_ID;
   	
   	// foreach
   	
   	Iter_Add(GuerraMorro, 1);
   	Iter_Add(GuerraMorro, 2);
   	Iter_Add(GuerraMorro, 3);
   	Iter_Add(GuerraMorro, 5);
   	Iter_Add(GuerraMorro, 11);
   	Iter_Add(GuerraMorro, 12);
   	Iter_Add(GuerraMorro, 13);
   	Iter_Add(GuerraMorro, 15);
   	Iter_Add(GuerraMorro, 17);
   	Iter_Add(GuerraMorro, 18);
   	Iter_Add(GuerraMorro, 19);
   	Iter_Add(GuerraMorro, 23);
   	Iter_Add(GuerraMorro, 25);
}

// Stocks ----------------------------------------------------------------------

stock OrgMorro(orgid)
{
	switch(orgid)
	{
	    case 1, 2, 3, 5, 11, 12, 13, 15, 17, 18, 19, 23, 25:
	    {
			return 1;
		}
	}
	return 0;
}

stock IsPlayerOrgMorro(playerid)
{
	new orgid = GetPlayerOrg(playerid);
	
	switch(orgid)
	{
	    case 1, 2, 3, 5, 11, 12, 13, 15, 17, 18, 19, 23, 25:
	    {
			return 1;
		}
		case 8, 26:
		{
		    new contrato = GoChase[playerid];
		    
		    if(contrato == INVALID_PLAYER_ID)
		    {
		        return 0;
		    }
		    else
		    {
		        if(OrgMorro(GetPlayerOrg(contrato)))
		        {
		            return 1;
		        }
		        else
		        {
					return 0;
		        }
		    }
		}
	}
	return 0;
}

stock IsPlayerInMorroArea(playerid)
{
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);

    if(x >= 1994.30 && y >= -1100.80 && x <= 2056.80 && y <= -920.80) return 1;
    else if(x >= 2056.80 && y >= -1126.30 && x <= 2126.80 && y <= -920.80) return 1;
    else if(x >= 2185.30 && y >= -1154.50 && x <= 2281.40 && y <= -934.40) return 1;
    else if(x >= 2126.80 && y >= -1126.30 && x <= 2185.30 && y <= -934.40) return 1;
    else if(x >= 2632.70 && y >= -1135.00 && x <= 2747.70 && y <= -945.00) return 1;
    else if(x >= 2281.40 && y >= -1135.00 && x <= 2632.70 && y <= -945.00) return 1;
    return 0;
}

stock IsPlayerInMorro(playerid)
{
    return Iter_Contains(forMorro, playerid);
}

stock gSendMessage(color, const message[], type = 0, send_message = INVALID_PLAYER_ID)
{
	if(type == 1)
	{
		foreach(new i: GuerraMorro)
		{
      		SendFamilyMessage(i, color, message, .salvarlog = false);
		}
	}
	else
	{
		if(send_message != INVALID_PLAYER_ID)
		{
		    SendClientMessage(send_message, color, message);
		}

		foreach(new playerid: forMorro)
		{
	        SendClientMessage(playerid, color, message);
		}
	}
	return 1;
}

stock GetOrgNameGM(orgid)
{
	new string[14];
	switch(orgid)
	{
		case 1: format(string, 4, "P.M");
		case 2: format(string, 5, "BOPE");
		case 3: format(string, 9, "Exercito");
		case 5: format(string, 12, "Los Aztecas");
		case 11: format(string, 4, "PCC");
		case 12: format(string, 5, "ROTA");
		case 13: format(string, 5, "GATE");
		case 15: format(string, 14, "Groove Street");
		case 17: format(string, 4, "P.C");
		case 18: format(string, 7, "Ballas");
		case 19: format(string, 10, "Los Vagos");
		case 23: format(string, 4, "C.V");
		case 25: format(string, 4, "P.F");
		default: format(string, 13, "Desconhecido");
	}
	return string;
}

//------------------------------------------------------------------------------

stock gIniciarGuerraMorro()
{
	if(MorroInfo[mComecou])
	    return 1;

    SoundToAll(1133);

	SendClientMessageToAll(0xAFAFAFFF, "| ---------------------------- | {00AAFF}GUERRA NO MORRO {AFAFAF}| ---------------------------- |");
    SendClientMessageToAll(0xAFAFAFFF, ">         {ff6347}ATENÇÃO: {B4B5B7}A Guerra no Morro iniciou!");
    SendClientMessageToAll(0xAFAFAFFF, ">         Boa sorte para todas as organizações participantes!");
	SendClientMessageToAll(0xAFAFAFFF, ">         {FFFFFF}OBS: Para informaçoes sobre a guerra digite: {AFAFAF}/infoguerra{FFFFFF}!");
	SendClientMessageToAll(0xAFAFAFFF, "-------------------------------------------------------------------------------------------------");

	gSendMessage(COR_AMARELO2, "ATENÇÃ: Sua organização é uma das concorrentes da guerra no morro, reuna os membros e mãos a obra!", .type = 1);

	MorroInfo[mPontosDono] = 0;
	
	Loop:i(0, MAX_ORGS)
		MorroInfo[mPontosORG][i] = 0;
	
	MorroInfo[mDono] = 0;
	MorroInfo[mPontos] = 0;
	
	MorroInfo[mDinheiro] = 0;
	MorroInfo[mTempo] = 40 * 60;
	MorroInfo[mBestPlayer] = INVALID_PLAYER_ID;

	MorroInfo[mComecou] = true;

	//--------------------------------------------------------------------------

	new stringorg[170], stringpoints[210];

    foreach(new i: GuerraMorro)
    {
		format(stringorg, sizeof stringorg, "%s%s%s~n~", stringorg, MorroInfo[mDono] == i ? ("~g~~h~[L]~w~") : ("~w~"), GetOrgNameGM(i));
       	format(stringpoints, sizeof stringpoints, "%s~y~~h~%d~n~", stringpoints, MorroInfo[mPontosORG][i]);
	}

    TextDrawSetString(MorroInfo[mText][4], stringorg);
    TextDrawSetString(MorroInfo[mText][5], stringpoints);

	//--------------------------------------------------------------------------

	foreach(new i: PlayerLogged)
	{
	    MorroKills[i] = 0;
	}

    if(MorroInfo[mTimer] != -1)
        KillTimer(MorroInfo[mTimer]);
    MorroInfo[mTimer] = SetTimer("UpdateMorro", 1000, true);
    return 1;
}

stock gTerminarGuerraMorro()
{
    SoundToAll(1133);
	SendClientMessageToAll(0xB4B5B7FF, "| ---------------------------- | {00AAFF}GUERRA NO MORRO {AFAFAF}| ---------------------------- |");

	switch(MorroInfo[mDono])
	{
	    case 0:
	    {
	        SendClientMessageToAll(0xAFAFAFFF, ">          {ff6347}ATENÇÃO: {B4B5B7}Nenhuma organização venceu a guerra no Morro.");
	        SendClientMessageToAll(0xAFAFAFFF, ">          Numero total de mortes na guerra: {FFFF00}%d Mortes{AFAFAF}.", MorroInfo[mPontos]);
	        SendClientMessageToAll(0xAFAFAFFF, ">          {FFFFFF}OBS: Mais sorte na Próxima Vez.");
	    }
	    default:
	    {
	        SendClientMessageToAll(0xAFAFAFFF, "          {ff6347}ATENÇÃO: {FFFFFF}A Organização: {FFFF00}%s {FFFFFF}saiu como vencedora da guerra no Morro!!", GetOrgName2(MorroInfo[mDono]));
	        SendClientMessageToAll(0xAFAFAFFF, "          {FFFFFF}A Organização foi responsável por {FFFF00}%d {FFFFFF}das {FFFF00}%d {FFFFFF}mortes da guerra!", MorroInfo[mPontosORG][MorroInfo[mDono]], MorroInfo[mPontos]);
	        SendClientMessageToAll(0xAFAFAFFF, "          OBS: Cada player da organização ganhou {00AA00}R$%s {AFAFAF}e 1 Caixa Surpresa Ouro por terem vencido a guerra!", ConvertMoney(MorroInfo[mDinheiro]));

			foreach(new i: forOrganizacoes[MorroInfo[mDono]])
			{
				GivePlayerMoneyEx(i, MorroInfo[mDinheiro]);
				AddItem(i, 19056, 1);

                GameTextForPlayer(i, "mission passed!~n~~w~respect +", 5000, 0);
			}
		}
	}

    SendClientMessageToAll(0xB4B5B7FF, "-------------------------------------------------------------------------------------------------");
	mysql_tquery(MySQL, fmat_return("UPDATE `outros` SET `morro` = %d;", MorroInfo[mDono]));

	//--------------------------------------------------------------------------

    Loop:i(0, 6)
    {
        // Fechar as TextDraw
        
        TextDrawHideForAll(MorroInfo[mText][i]);
        
        // Gangzone

		if(i < 5)
		{
			GangZoneStopFlashForAll(MorroInfo[mGZ][i]);

	        if(MorroInfo[mDono] == 0)
	        {
	            GangZoneShowForAll(MorroInfo[mGZ][i], 0xAAAAAAAA);
			}
			else
			{
			    GangZoneShowForAll(MorroInfo[mGZ][i], (GetOrgCor[MorroInfo[mDono]] & ~0xFF) | 0xAA);
	        }
		}
	}

   	MorroInfo[mComecou] = false;
   	
    if(MorroInfo[mTimer] != -1)
        KillTimer(MorroInfo[mTimer]), MorroInfo[mTimer] = -1;

    Loop:i(0, MAX_ORGS)
	    MorroInfo[mPontosORG][i] = 0;
    
    MorroInfo[mPontosDono] = 0;
    MorroInfo[mPontos] = 0;

    MorroInfo[mDinheiro] = 0;
    MorroInfo[mTempo] = 0;
	MorroInfo[mBestPlayer] = INVALID_PLAYER_ID;
	
	foreach(new i: forMorro)
	{
	    if(GetPlayerVirtualWorld(i) == 5000)
	        SetPlayerVirtualWorld(i, 0);

	    EntrouMorro[i] = false;

		if(Iter_Contains(forMorro, i))
			Iter_SafeRemove(forMorro, i, i);
	}
    return 1;
}

stock gCheckPontos(playerid, killerid)
{
	if(!IsPlayerInMorro(playerid) || !IsPlayerInMorro(killerid))
		return 0;

	if((PlayerInfo[killerid][pAdmin] > 0 && AdminTrabalhando[killerid]) || (PlayerInfo[killerid][pHelper] > 0 && HelperTrabalhando[killerid]))
		return 0;

	new
		orgplayerid = GetPlayerOrg(playerid),
		orgkillerid = GetPlayerOrg(killerid);

	if(orgplayerid != orgkillerid)
	{
		if(OrgMorro(orgplayerid) && OrgMorro(orgkillerid))
		{
		    MorroInfo[mPontosORG][orgkillerid]++;
		    MorroInfo[mPontos]++;

			MorroInfo[mDinheiro] += random(3524);

		    format(stringPCMD, sizeof stringPCMD, "** [Guerra do Morro]: %s matou %s(%s) e pontuou para a organização %s.", PlayerName(killerid), PlayerName(playerid), GetOrgName(orgplayerid), GetOrgName(orgkillerid));
		    gSendMessage(GetOrgCor[orgkillerid], stringPCMD);

			//------------------------------------------------------------------

		    if(MorroInfo[mPontosORG][orgkillerid] > MorroInfo[mPontosDono])
			{
				if(MorroInfo[mDono] != orgkillerid)
				{
		     		format(stringPCMD, sizeof stringPCMD, "[Guerra do Morro]: {FFFFFF}A Organização [%s] acaba de assumir a liderançaa com [%d mortes]!", GetOrgName(orgkillerid), MorroInfo[mPontosORG][orgkillerid]);
					gSendMessage(COR_DBLUE, stringPCMD, .type = 1);

					SendFamilyMessage(orgkillerid, COR_SERVER, "*** Vocês agora estão na liderança da guerra no morro, não deixem que a tomem de vocês ***");
				}
				
	     		MorroInfo[mPontosDono] = MorroInfo[mPontosORG][orgkillerid];
	     		MorroInfo[mDono] = orgkillerid;
			}

			//------------------------------------------------------------------

			++MorroKills[playerid];

			if(MorroInfo[mBestPlayer] != INVALID_PLAYER_ID)
			{
				foreach(new i: PlayerLogged)
				{
			   	 	if(MorroKills[i] > MorroKills[MorroInfo[mBestPlayer]])
			   	 	{
			        	MorroInfo[mBestPlayer] = i;
			    	}
				}
			}
			else
			{
			    MorroInfo[mBestPlayer] = killerid;
			}

			//------------------------------------------------------------------

			new stringorg[170], stringpoints[210];

	        foreach(new i: GuerraMorro)
	        {
				format(stringorg, sizeof stringorg, "%s%s%s~n~", stringorg, MorroInfo[mDono] == i ? ("~g~~h~[L]~w~") : ("~w~"), GetOrgNameGM(i));
		       	format(stringpoints, sizeof stringpoints, "%s~y~~h~%d~n~", stringpoints, MorroInfo[mPontosORG][i]);
			}

	        TextDrawSetString(MorroInfo[mText][4], stringorg);
	        TextDrawSetString(MorroInfo[mText][5], stringpoints);
			return 1;
		}
	}
	return 0;
}

RP::UpdateMorro()
{
	if(MorroInfo[mComecou])
	{
        if(MorroInfo[mTempo] > 0)
            MorroInfo[mTempo]--;
        else
        {
            gTerminarGuerraMorro();
            return 1;
        }

		//----------------------------------------------------------------------

        MorroInfo[mDinheiro] += 50 + random(10);

		if(MorroInfo[mBestPlayer] == INVALID_PLAYER_ID)
		{
			format(stringPCMD, sizeof stringPCMD, "Dinheiro: ~g~R$%s~n~~w~Tempo: ~p~%d~n~", ConvertMoney(MorroInfo[mDinheiro]), MorroInfo[mTempo]);
			TextDrawSetString(MorroInfo[mText][2], stringPCMD);
		}
		else
		{
			format(stringPCMD, sizeof stringPCMD, "Dinheiro: ~g~R$%s~n~~w~Tempo: ~p~%d~n~~w~Best Player: ~b~%s", ConvertMoney(MorroInfo[mDinheiro]), MorroInfo[mTempo], PlayerName(MorroInfo[mBestPlayer]));
			TextDrawSetString(MorroInfo[mText][2], stringPCMD);
		}
		
		//----------------------------------------------------------------------

        Loop:i(0, 5)
        {
			if(MorroInfo[mDono] == 0)
			{
   				GangZoneShowForAll(MorroInfo[mGZ][i], 0x000000AA);
   				GangZoneFlashForAll(MorroInfo[mGZ][i], 0xAAAAAAAA);
			}
   			else
   			{
        		GangZoneShowForAll(MorroInfo[mGZ][i], 0x000000AA);
				GangZoneFlashForAll(MorroInfo[mGZ][i], (GetOrgCor[MorroInfo[mDono]] & ~0xFF) | 0xAA);
			}
		}
	}
    else
    {
        KillTimer(MorroInfo[mTimer]);
		MorroInfo[mTimer] = -1;
	}
	return 1;
}

//------------------------------------------------------------------------------

stock ShowMorroTextDraws(playerid)
{
	if(!ConfigInfo[playerid][cFomeSede] && ConfigInfo[playerid][cFormatoFS] == 2)
	{
		fecharFomeSede(playerid);
	}

	Loop:t(0, 6)
		TextDrawShowForPlayer(playerid, MorroInfo[mText][t]);
	return 1;
}

stock HideMorroTextDraws(playerid)
{
	if(!ConfigInfo[playerid][cFomeSede] && ConfigInfo[playerid][cFormatoFS] == 2)
	{
		mostrarFomeSede(playerid);
	}

	Loop:t(0, 6)
		TextDrawHideForPlayer(playerid, MorroInfo[mText][t]);
	return 1;
}