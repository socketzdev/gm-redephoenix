new
	PlayerText:RollTD[MAX_PLAYERS][49],
	RoulleteItem[MAX_PLAYERS][4][16],
	bool:RouletteOpen[MAX_PLAYERS char],
	RoulleteItemAmount[MAX_PLAYERS][4][16],
	RoulleteItemMoney[MAX_PLAYERS][4][16];

new PlayerText:RoulettePageSlot[MAX_PLAYERS][16],
	PlayerText:RoulettePageAmount[MAX_PLAYERS][16],
	RollTimeUpdate[MAX_PLAYERS];

enum enumrollitem
{
    rollItem,
    rollMoney
}

new RollPrizeBronze[][enumrollitem] =
{
    {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1},
    {434}, {19528}, {19081}, {19142}, {3026}, {954},
    {441}, {19528}, {19082}, {2966}, {19080}, {1274},
    {441}, {19578}, {19083}, {19058}, {2966}, {1274},
    {1853}, {19578}, {19084}, {3026}, {3026}, {1854},
    {12}, {19054}, {19055}, {19055}, {19055}, {1654},
    {12}, {19054}, {19054}, {19056}, {1654}, {1654},
    {19570}, {19570}, {19570}, {2768}, {2768}, {2768},
    {19570}, {19570}, {19570}, {2768}, {2768}, {2768}
};

new RollPrizeSilver[][enumrollitem] =
{
    {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1},
    {434}, {441}, {19058}, {1550}, {2035}, {1274},
    {535}, {464}, {19058}, {19142}, {1234}, {1276},
    {45}, {465}, {3016}, {19142}, {1234}, {18688},
    {45}, {564}, {370}, {18728}, {19605}, {19632},
    {69}, {501}, {18871}, {2036}, {19606}, {1855},
    {21}, {19054}, {19054}, {19056}, {1654}, {1654},
    {19570}, {19570}, {19570}, {2768}, {2768}, {2768},
    {19570}, {19570}, {19570}, {2768}, {2768}, {2768}
};

new RollPrizeGold[][enumrollitem] =
{
    {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1},
    {434}, {137}, {18688}, {1276}, {19058}, {2036},
    {535}, {144}, {18688}, {1276}, {1008}, {19141},
    {603}, {146}, {2992}, {1276}, {18871}, {19197},
    {434}, {19801}, {2992}, {19057}, {3016}, {1855},
    {581}, {19142}, {1550}, {19058}, {11745}, {1855},
    {21}, {19142}, {1550}, {370}, {370}, {1856},
    {19570}, {19570}, {19570}, {2768}, {2768}, {2768},
    {19570}, {19570}, {19570}, {2768}, {2768}, {2768}
};

new RollPrizePlatinum[][enumrollitem] =
{
    {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1}, {0, 1},
    {411}, {2510}, {19801}, {2912}, {19918}, {19057},
    {560}, {18688}, {19142}, {19142}, {18728}, {18728},
    {434}, {19314}, {2035}, {2036}, {2035}, {2036},
    {434}, {1550}, {1550}, {2487}, {2499}, {19037},
    {603}, {18632}, {19315}, {19331}, {3524}, {19904},
    {603}, {168}, {178}, {212}, {217}, {19553},
    {581}, {581}, {522}, {145}, {154}, {162},
    {1853}, {1854}, {1855}, {1854}, {1853}, {1853}
};

stock BuyRoulette(playerid)
{
    new rollname[12], cost;
    
    switch(GetPVarInt(playerid, "RollType"))
    {
        case 0: rollname = "Bronze", cost = 400;
        case 1: rollname = "Prata", cost = 1500;
        case 2: rollname = "Ouro", cost = 3000;
        case 3: rollname = "Platina", cost = 5000;
    }
    
    format(MEGAString, sizeof MEGAString, "\
	{BEB455}Custo da Roleta %s: %i Moedas VIP\n\
	{FFFFFF}Gostaria de comprar uma roleta?", rollname, cost);
    ShowPlayerDialog(playerid, DIALOG_ROLETA, DIALOG_STYLE_MSGBOX, fmat_return("{BFBBBA}Disponível: {BEB455}%i Moedas VIP", PlayerInfo[playerid][pMoedas]), MEGAString, "Pagar", "Cancelar");
    
    return SetPVarInt(playerid, "RollCost", cost);
}

stock GetRollUpdatePrice(playerid)
{
	new cost;

    switch(GetPVarInt(playerid, "RollType"))
    {
        case 0: cost = 500;
        case 1: cost = 1000;
        case 2: cost = 5000;
        case 3: cost = 15000;
    }
	return cost;
}

stock ShowRoulette(playerid)
{
    if(RouletteOpen{playerid})
		return false;

    HideRoulette(playerid);
    CreateRoulette(playerid);

    RouletteOpen{playerid} = true;

    PlayerTextDrawSetString(playerid, RollTD[playerid][41], fmat_return("%i", PlayerInfo[playerid][pMoedas]));
    PlayerTextDrawSetSelectable(playerid, RollTD[playerid][43], true);

    for(new i; i < 49; i++)
		PlayerTextDrawShow(playerid, RollTD[playerid][i]);

    CreateRoulettePage(playerid);
    return SelectTextDraw(playerid, InvColor[ModeloInventario[playerid][invColor]][2]);
}

stock HideRoulette(playerid)
{
    if(!RouletteOpen{playerid})
		return false;

    if(RollTimeUpdate[playerid])
		return SelectTextDraw(playerid, 0xC0C0C0AA);

    RouletteOpen{playerid} = false;

    for(new i; i < 49; i++)
    {
        PlayerTextDrawDestroy(playerid, RollTD[playerid][i]);

        if(i < 16)
        {
			PlayerTextDrawDestroy(playerid, RoulettePageSlot[playerid][i]);
			PlayerTextDrawDestroy(playerid, RoulettePageAmount[playerid][i]);
		}
    }

    DeletePVar(playerid, "RollType");
    DeletePVar(playerid, "RollPrice");
    
    return CancelSelectTextDraw(playerid);
}

stock CreateRoulettePage(playerid)
{
    new
		Float:X = 166.966507, Float:Y[2],
		j,
		Float:X2 = 181.101501;

    for(new i; i < 16; i++)
    {
        if(i == 8)
			j = 0;

        if(i < 8)
			Y[0] = 144.070404;
        else
			Y[0] = 190.070404;

        RoulettePageSlot[playerid][i] = CreatePlayerTextDraw(playerid, X+j*34.9, Y[0], "LD_SPAC:WHITE");
        PlayerTextDrawLetterSize(playerid, RoulettePageSlot[playerid][i], 0.000000, 0.000000);
        PlayerTextDrawTextSize(playerid, RoulettePageSlot[playerid][i], 28.270000, 33.270000);
        PlayerTextDrawAlignment(playerid, RoulettePageSlot[playerid][i], TEXT_DRAW_ALIGN_LEFT);
        PlayerTextDrawColour(playerid, RoulettePageSlot[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawUseBox(playerid, RoulettePageSlot[playerid][i], false);
        PlayerTextDrawBoxColour(playerid, RoulettePageSlot[playerid][i], 0x80808080);
        PlayerTextDrawSetShadow(playerid, RoulettePageSlot[playerid][i], false);
        PlayerTextDrawSetOutline(playerid, RoulettePageSlot[playerid][i], 0);
        PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][i], 0x191919FF);
        PlayerTextDrawFont(playerid, RoulettePageSlot[playerid][i], TEXT_DRAW_FONT_MODEL_PREVIEW);
        PlayerTextDrawSetProportional(playerid, RoulettePageSlot[playerid][i], false);
        PlayerTextDrawSetSelectable(playerid, RoulettePageSlot[playerid][i], false);
        PlayerTextDrawShow(playerid, RoulettePageSlot[playerid][i]);

        if(i < 8)
			Y[1] = 164.048889;
        else
			Y[1] = 210.048889;

        RoulettePageAmount[playerid][i] = CreatePlayerTextDraw(playerid, X2+j*34.9, Y[1], "_");
        PlayerTextDrawLetterSize(playerid, RoulettePageAmount[playerid][i], 0.145500, 0.683461);
        PlayerTextDrawTextSize(playerid, RoulettePageAmount[playerid][i], 1280.000000, 1280.000000);
        PlayerTextDrawAlignment(playerid, RoulettePageAmount[playerid][i], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, RoulettePageAmount[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawUseBox(playerid, RoulettePageAmount[playerid][i], false);
        PlayerTextDrawBoxColour(playerid, RoulettePageAmount[playerid][i], 0x80808080);
        PlayerTextDrawSetShadow(playerid, RoulettePageAmount[playerid][i], false);
        PlayerTextDrawSetOutline(playerid, RoulettePageAmount[playerid][i], 1);
        PlayerTextDrawBackgroundColour(playerid, RoulettePageAmount[playerid][i], 0x19191980);
        PlayerTextDrawFont(playerid, RoulettePageAmount[playerid][i], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, RoulettePageAmount[playerid][i], true);
        PlayerTextDrawSetSelectable(playerid, RoulettePageAmount[playerid][i], false);
        PlayerTextDrawShow(playerid, RoulettePageAmount[playerid][i]);

        j++;
    }
    return 1;
}

//------------------------------------------------------------------------------

new RollUpdatePage[MAX_PLAYERS];

RP::RollUpdate(playerid)
{
    ++RollTimeUpdate[playerid];
	++RollUpdatePage[playerid];

    if(RollTimeUpdate[playerid] > 15)
    {
        RollTimeUpdate[playerid] = 1;

        PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][15], 0x191919FF);
        PlayerTextDrawShow(playerid, RoulettePageSlot[playerid][15]);
    }

    new page = RollTimeUpdate[playerid], rand = random(25), rand2 = random(30), rand3 = random(40), roll = GetPVarInt(playerid, "RollType");

	PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][page - 1], 0x191919FF);
    PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][page], InvColor[ModeloInventario[playerid][invColor]][1]);

    PlayerTextDrawShow(playerid, RoulettePageSlot[playerid][page]);
	PlayerTextDrawShow(playerid, RoulettePageSlot[playerid][page-1]);

    if(RollUpdatePage[playerid] >= 1 && RollUpdatePage[playerid] <= 15 + rand)
	{
		SetTimerEx("RollUpdate", 150, false, "d", playerid);
	}
	else if(RollUpdatePage[playerid] >= 15 + rand && RollUpdatePage[playerid] <= 35 + rand2)
	{
		SetTimerEx("RollUpdate", 350, false, "d", playerid);
	}
	else if(RollUpdatePage[playerid] >= 35 + rand2 && RollUpdatePage[playerid] <= 40 + rand3)
	{
		SetTimerEx("RollUpdate", 550, false, "d", playerid);
	}
	else if(RollUpdatePage[playerid] >= 40 + rand3)
    {
        if(RoulleteItemMoney[playerid][roll][page])
        {
            GivePlayerMoneyEx(playerid, RoulleteItemAmount[playerid][roll][page]);
			EscreverLog_MySQL("Roleta", "%s [ID: %d] recebeu R$%s de dinheiro", PlayerName(playerid), PlayerInfo[playerid][pID], ConvertMoney(RoulleteItemAmount[playerid][roll][page]));
			
            format(MEGAString, sizeof MEGAString, "\
			{FFFFFF}\n\n\
			Parabens por receber: {97FC9A}R$%s.\n\
			Tenha um bom jogo!\n\n",  ConvertMoney(RoulleteItemAmount[playerid][roll][page]));
        }
        else
        {
            AddItem(playerid, RoulleteItem[playerid][roll][page], RoulleteItemAmount[playerid][roll][page]);
			EscreverLog_MySQL("Roleta", "%s [ID: %d] recebeu o item: %s [%d] (%d unidades)", PlayerName(playerid), PlayerInfo[playerid][pID], NomeItemID(RoulleteItem[playerid][roll][page]), RoulleteItem[playerid][roll][page], RoulleteItemAmount[playerid][roll][page]);

			format(MEGAString, sizeof MEGAString, "\
			{FFFFFF}\n\n\
			Parabens por receber: {97FC9A}%s (%i){FFFFFF}.\n\
			Tenha um bom jogo!\n\n", NomeItemID(RoulleteItem[playerid][roll][page]), RoulleteItemAmount[playerid][roll][page]);
        }

        ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, " ", MEGAString, "Obrigado", "");

        RollUpdatePage[playerid] = 0;
		RollTimeUpdate[playerid] = 0;

        PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][page], 0xBABC49FF);
		PlayerTextDrawShow(playerid, RoulettePageSlot[playerid][page]);
    }
}

stock RollUpdateModel(playerid, roll)
{
    if(RollTimeUpdate[playerid])
		return 1;

    SetPVarInt(playerid, "RollType", roll);
	SetPVarInt(playerid, "RollUpdatePrice", GetRollUpdatePrice(playerid));

	PlayerTextDrawSetString(playerid, RollTD[playerid][13], fmat_return("%d_Moedas_VIP", GetPVarInt(playerid, "RollUpdatePrice")));

    new rand, itemid, icon[3];

    for(new i; i < 16; i++)
    {
        switch(roll)
        {
            case 0:
            {
                if(!RoulleteItem[playerid][0][i])
                {
                    rand = random(sizeof(RollPrizeBronze));
                    
                    RoulleteItem[playerid][0][i] = RollPrizeBronze[rand][rollItem];
					RoulleteItemAmount[playerid][0][i] = 1;

					if(RollPrizeBronze[rand][rollMoney])
					{
						RoulleteItemAmount[playerid][0][i] = random(10000000);
						RoulleteItemMoney[playerid][0][i] = true;
					}
				}
            }
            case 1:
            {
                if(!RoulleteItem[playerid][1][i])
                {
                    rand = random(sizeof(RollPrizeSilver));
                    
                    RoulleteItem[playerid][1][i] = RollPrizeSilver[rand][rollItem];
					RoulleteItemAmount[playerid][1][i] = 1;

					if(RollPrizeSilver[rand][rollMoney])
					{
						RoulleteItemAmount[playerid][1][i] = random(10000000);
						RoulleteItemMoney[playerid][1][i] = true;
					}
				}
            }
            case 2:
            {
                if(!RoulleteItem[playerid][2][i])
                {
                    rand = random(sizeof(RollPrizeGold));
                    
                    RoulleteItem[playerid][2][i] = RollPrizeGold[rand][rollItem];
					RoulleteItemAmount[playerid][2][i] = 1;

					if(RollPrizeGold[rand][rollMoney])
					{
						RoulleteItemAmount[playerid][2][i] = random(10000000);
						RoulleteItemMoney[playerid][2][i] = true;
					}
				}
            }
            case 3:
            {
                if(!RoulleteItem[playerid][3][i])
                {
                    rand = random(sizeof(RollPrizePlatinum));
                    
                    RoulleteItem[playerid][3][i] = RollPrizePlatinum[rand][rollItem];
					RoulleteItemAmount[playerid][3][i] = 1;

					if(RollPrizePlatinum[rand][rollMoney])
					{
						RoulleteItemAmount[playerid][3][i] = random(10000000);
						RoulleteItemMoney[playerid][3][i] = true;
					}
			    }
            }
        }

        if(RoulleteItemAmount[playerid][roll][i] == 0)
		{
			RoulleteItemAmount[playerid][roll][i] = 1;
		}

		if(!RoulleteItemMoney[playerid][roll][i])
        {
            itemid = RoulleteItem[playerid][roll][i];
			icon = "";

			PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][i], 0x191919FF);

			PlayerTextDrawSetPreviewModel(playerid, RoulettePageSlot[playerid][i], itemid);
            PlayerTextDrawSetPreviewRot(playerid, RoulettePageSlot[playerid][i], AtualizarPos(itemid, POS_X), AtualizarPos(itemid, POS_Y), AtualizarPos(itemid, POS_Z), AtualizarPos(itemid, POS_ZOOM));
        }
        else
        {
            icon = "R$";

			PlayerTextDrawSetPreviewModel(playerid,  RoulettePageSlot[playerid][i], 1550);
			PlayerTextDrawSetPreviewRot(playerid,  RoulettePageSlot[playerid][i], -30.0, 0.0, 0.0, 1.0);

            PlayerTextDrawBackgroundColour(playerid, RoulettePageSlot[playerid][i], 0x191919FF);
        }

        PlayerTextDrawSetString(playerid, RoulettePageAmount[playerid][i], fmat_return("%s%i", icon, RoulleteItemAmount[playerid][roll][i]));
        PlayerTextDrawShow(playerid, RoulettePageSlot[playerid][i]), PlayerTextDrawShow(playerid, RoulettePageAmount[playerid][i]);
    }

    PlayerTextDrawSetString(playerid, RollTD[playerid][42], fmat_return("%i", GetInvCount(playerid, 1853 + roll)));
    PlayerTextDrawSetSelectable(playerid, RollTD[playerid][29], true);

	PlayerTextDrawShow(playerid, RollTD[playerid][29]);

    SetRouletteSelectTable(playerid, roll);
    return 1;
}

stock SetRouletteSelectTable(playerid, roll)
{
    if(RollTimeUpdate[playerid])
		return 1;
		
	new color = ModeloInventario[playerid][invColor];
		
    PlayerTextDrawSetSelectable(playerid, RollTD[playerid][18], roll == 0 ? false : true);
    for(new i; i < 4; i++)
	{
		PlayerTextDrawColour(playerid, RollTD[playerid][i + 14], roll == 0 ? InvColor[color][2] : InvColor[color][1]);
		PlayerTextDrawBoxColour(playerid, RollTD[playerid][i + 14], roll == 0 ? InvColor[color][2] : InvColor[color][1]);
		
		PlayerTextDrawShow(playerid, RollTD[playerid][i + 14]);
	}
	
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][23], roll == 1 ? false : true);
    for(new i; i < 4; i++)
	{
		PlayerTextDrawColour(playerid, RollTD[playerid][i + 19], roll == 1 ? InvColor[color][2] : InvColor[color][1]);
		PlayerTextDrawBoxColour(playerid, RollTD[playerid][i + 19], roll == 1 ? InvColor[color][2] : InvColor[color][1]);
		
		PlayerTextDrawShow(playerid, RollTD[playerid][i + 19]);
	}
	
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][28], roll == 2 ? false : true);
    for(new i; i < 4; i++)
	{
		PlayerTextDrawColour(playerid, RollTD[playerid][i + 24], roll == 2 ? InvColor[color][2] : InvColor[color][1]);
		PlayerTextDrawBoxColour(playerid, RollTD[playerid][i + 24], roll == 2 ? InvColor[color][2] : InvColor[color][1]);
		
		PlayerTextDrawShow(playerid, RollTD[playerid][i + 24]);
	}
	
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][48], roll == 3 ? false : true);
    for(new i; i < 4; i++)
	{
		PlayerTextDrawColour(playerid, RollTD[playerid][i + 44], roll == 3 ? InvColor[color][2] : InvColor[color][1]);
		PlayerTextDrawBoxColour(playerid, RollTD[playerid][i + 44], roll == 3 ? InvColor[color][2] : InvColor[color][1]);
		
		PlayerTextDrawShow(playerid, RollTD[playerid][i + 44]);
	}
	
	return PlayerTextDrawShow(playerid, RollTD[playerid][18]), PlayerTextDrawShow(playerid, RollTD[playerid][23]), PlayerTextDrawShow(playerid, RollTD[playerid][28]), PlayerTextDrawShow(playerid, RollTD[playerid][48]);
}

stock OpenRoullete(playerid, roll = 0)
{
    ShowRoulette(playerid);
    return RollUpdateModel(playerid, roll);
}

stock CreateRoulette(playerid)
{
	new color = ModeloInventario[playerid][invColor];

	RollTD[playerid][0] = CreatePlayerTextDraw(playerid, 212.832993, 103.249298, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][0], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][0], 22.000000, 26.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][0], 0x191919FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][0], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][0], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][0], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][0], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][0], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][0], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][0], false);

	RollTD[playerid][1] = CreatePlayerTextDraw(playerid, 217.666702, 136.815506, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][1], 0.000000, -2.533200);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][1], 392.799805, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][1], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][1], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][1], 0x191919FF);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][1], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][1], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][1], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][1], false);

	RollTD[playerid][2] = CreatePlayerTextDraw(playerid, 225.833405, 109.023903, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][2], 0.000000, 2.719000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][2], 384.799805, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][2], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][2], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][2], 0x191919FF);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][2], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][2], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][2], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][2], false);

	RollTD[playerid][3] = CreatePlayerTextDraw(playerid, 232.933105, 239.265701, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][3], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][3], 22.000000, 26.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][3], 0x191919FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][3], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][3], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][3], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][3], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][3], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][3], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][3], false);

	RollTD[playerid][4] = CreatePlayerTextDraw(playerid, 217.000000, 107.956100, "particle:lamp_shad_64");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][4], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][4], 118.000000, 27.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][4], 0x00000032);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][4], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][4], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][4], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][4], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][4], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][4], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][4], false);

	RollTD[playerid][5] = CreatePlayerTextDraw(playerid, 375.733093, 103.334602, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][5], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][5], 22.000000, 26.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][5], 0x191919FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][5], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][5], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][5], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][5], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][5], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][5], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][5], false);

	RollTD[playerid][6] = CreatePlayerTextDraw(playerid, 354.633209, 239.009995, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][6], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][6], 22.000000, 26.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][6], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][6], 0x191919FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][6], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][6], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][6], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][6], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][6], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][6], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][6], false);

	RollTD[playerid][7] = CreatePlayerTextDraw(playerid, 237.700104, 253.277893, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][7], 0.000000, -2.533200);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][7], 371.799805, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][7], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][7], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][7], 0x191919FF);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][7], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][7], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][7], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][7], false);

	RollTD[playerid][8] = CreatePlayerTextDraw(playerid, 244.366592, 262.503815, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][8], 0.000000, -2.225600);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][8], 363.799805, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][8], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][8], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][8], 0x191919FF);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][8], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][8], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][8], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][8], false);

	RollTD[playerid][9] = CreatePlayerTextDraw(playerid, 239.966400, 235.691605, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][9], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][9], 17.000000, 19.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][9], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][9], 0xE39E1FFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][9], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][9], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][9], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][9], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][9], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][9], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][9], false);

	RollTD[playerid][10] = CreatePlayerTextDraw(playerid, 244.413, 240.000000, "MV");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][10], 0.168, 0.838);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][10], 1280.000000, 1280.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][10], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][10], 0x00000095);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][10], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][10], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][10], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][10], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][10], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][10], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][10], false);

	RollTD[playerid][11] = CreatePlayerTextDraw(playerid, 320.966705, 235.732407, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][11], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][11], 17.000000, 19.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][11], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][11], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][11], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][11], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][11], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][11], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][11], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][11], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][11], false);

	RollTD[playerid][12] = CreatePlayerTextDraw(playerid, 330.033203, 240.518600, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][12], 0.000000, 1.022600);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][12], 371.799805, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][12], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][12], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][12], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][12], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][12], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][12], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][12], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][12], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][12], false);

	RollTD[playerid][13] = CreatePlayerTextDraw(playerid, 348.883, 251.951004, "0_Moedas_VIP");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][13], 0.128199, 0.629199);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][13], 1280.000000, 1280.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][13], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, RollTD[playerid][13], 0xFFFFFF40);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][13], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][13], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][13], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][13], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][13], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][13], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][13], false);

	RollTD[playerid][14] = CreatePlayerTextDraw(playerid, 217.966705, 121.099899, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][14], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][14], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][14], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][14], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][14], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][14], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][14], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][14], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][14], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][14], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][14], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][14], false);

	RollTD[playerid][15] = CreatePlayerTextDraw(playerid, 248.033508, 120.985100, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][15], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][15], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][15], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][15], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][15], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][15], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][15], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][15], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][15], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][15], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][15], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][15], false);

	RollTD[playerid][16] = CreatePlayerTextDraw(playerid, 221.033005, 127.960197, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][16], 0.000000, 0.587000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][16], 255.010101, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][16], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][16], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][16], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][16], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][16], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][16], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][16], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][16], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][16], false);

	RollTD[playerid][17] = CreatePlayerTextDraw(playerid, 224.699707, 124.641701, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][17], 0.000000, 0.486900);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][17], 251.180206, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][17], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][17], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][17], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][17], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][17], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][17], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][17], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][17], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][17], false);

	RollTD[playerid][18] = CreatePlayerTextDraw(playerid, 223.000000, 124.444504, "BRONZE");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][18], 0.233300, 0.969299);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][18], 255.362305, 8.723691);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][18], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][18], 0xB95500FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][18], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][18], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][18], true);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][18], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][18], 0x00000067);
	PlayerTextDrawFont(playerid, RollTD[playerid][18], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][18], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][18], true);

	RollTD[playerid][19] = CreatePlayerTextDraw(playerid, 258.000000, 121.214699, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][19], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][19], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][19], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][19], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][19], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][19], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][19], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][19], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][19], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][19], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][19], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][19], false);

	RollTD[playerid][20] = CreatePlayerTextDraw(playerid, 288.066803, 121.099899, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][20], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][20], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][20], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][20], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][20], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][20], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][20], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][20], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][20], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][20], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][20], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][20], false);

	RollTD[playerid][21] = CreatePlayerTextDraw(playerid, 261.066406, 128.075104, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][21], 0.000000, 0.587000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][21], 295.040100, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][21], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][21], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][21], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][21], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][21], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][21], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][21], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][21], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][21], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][21], false);

	RollTD[playerid][22] = CreatePlayerTextDraw(playerid, 264.733002, 124.756500, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][22], 0.000000, 0.486900);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][22], 291.390503, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][22], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][22], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][22], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][22], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][22], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][22], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][22], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][22], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][22], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][22], false);

	RollTD[playerid][23] = CreatePlayerTextDraw(playerid, 266.000000, 124.559097, "PRATA");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][23], 0.233300, 0.969299);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][23], 293.996002, 8.723691);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][23], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][23], 0x808080FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][23], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][23], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][23], true);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][23], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][23], 0x00000081);
	PlayerTextDrawFont(playerid, RollTD[playerid][23], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][23], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][23], true);

	RollTD[playerid][24] = CreatePlayerTextDraw(playerid, 297.566711, 121.000000, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][24], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][24], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][24], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][24], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][24], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][24], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][24], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][24], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][24], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][24], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][24], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][24], false);

	RollTD[playerid][25] = CreatePlayerTextDraw(playerid, 327.633514, 120.885201, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][25], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][25], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][25], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][25], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][25], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][25], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][25], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][25], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][25], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][25], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][25], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][25], false);

	RollTD[playerid][26] = CreatePlayerTextDraw(playerid, 300.632904, 127.860199, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][26], 0.000000, 0.614300);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][26], 334.619507, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][26], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][26], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][26], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][26], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][26], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][26], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][26], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][26], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][26], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][26], false);

	RollTD[playerid][27] = CreatePlayerTextDraw(playerid, 304.299805, 124.541801, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][27], 0.000000, 0.453500);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][27], 331.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][27], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][27], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][27], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][27], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][27], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][27], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][27], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][27], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][27], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][27], false);

	RollTD[playerid][28] = CreatePlayerTextDraw(playerid, 307.000000, 124.344299, "OURO");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][28], 0.233300, 0.969299);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][28], 328.696991, 8.723691);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][28], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][28], 0xFFA500FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][28], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][28], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][28], true);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][28], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][28], 0x00000078);
	PlayerTextDrawFont(playerid, RollTD[playerid][28], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][28], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][28], true);

	RollTD[playerid][29] = CreatePlayerTextDraw(playerid, 292.767303, 237.376801, "");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][29], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][29], 13.000000, 15.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][29], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][29], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][29], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][29], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][29], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][29], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][29], 0x00000000);
	PlayerTextDrawFont(playerid, RollTD[playerid][29], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][29], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][29], false);
	PlayerTextDrawSetPreviewModel(playerid, RollTD[playerid][29], 1316);
	PlayerTextDrawSetPreviewRot(playerid, RollTD[playerid][29], 90.000000, 0.000000, 0.000000, 0.974900);

	RollTD[playerid][30] = CreatePlayerTextDraw(playerid, 300.700012, 254.207504, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][30], 0.000000, -1.392300);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][30], 311.799805, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][30], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][30], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][30], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][30], 0x191919FF);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][30], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][30], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][30], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][30], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][30], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][30], false);

	RollTD[playerid][31] = CreatePlayerTextDraw(playerid, 310.532898, 237.147202, "");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][31], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][31], -15.000000, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][31], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][31], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][31], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][31], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][31], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][31], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][31], 0x00000000);
	PlayerTextDrawFont(playerid, RollTD[playerid][31], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][31], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][31], false);
	PlayerTextDrawSetPreviewModel(playerid, RollTD[playerid][31], 19177);
	PlayerTextDrawSetPreviewRot(playerid, RollTD[playerid][31], 90.000000, 279.000000, 90.000000, 0.307500);

	RollTD[playerid][32] = CreatePlayerTextDraw(playerid, 232.000000, 257.463501, "particle:lamp_shad_64");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][32], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][32], 141.000000, -25.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][32], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][32], 0x00000036);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][32], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][32], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][32], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][32], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][32], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][32], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][32], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][32], false);

	RollTD[playerid][33] = CreatePlayerTextDraw(playerid, 136.866501, 128.951706, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][33], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][33], 56.000000, 63.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][33], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][33], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][33], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][33], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][33], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][33], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][33], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][33], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][33], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][33], false);

	RollTD[playerid][34] = CreatePlayerTextDraw(playerid, 413.733093, 128.881302, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][34], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][34], 56.000000, 63.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][34], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][34], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][34], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][34], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][34], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][34], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][34], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][34], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][34], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][34], false);

	RollTD[playerid][35] = CreatePlayerTextDraw(playerid, 165.499603, 141.006607, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][35], 0.000000, 4.293000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][35], 441.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][35], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][35], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][35], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][35], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][35], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][35], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][35], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][35], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][35], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][35], false);

	RollTD[playerid][36] = CreatePlayerTextDraw(playerid, 155.200104, 176.289398, "particle:lamp_shad_64");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][36], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][36], 296.000000, -37.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][36], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][36], 0xFFFFFF38);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][36], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][36], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][36], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][36], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][36], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][36], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][36], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][36], false);

	RollTD[playerid][37] = CreatePlayerTextDraw(playerid, 136.866501, 175.354507, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][37], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][37], 56.000000, 63.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][37], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][37], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][37], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][37], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][37], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][37], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][37], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][37], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][37], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][37], false);

	RollTD[playerid][38] = CreatePlayerTextDraw(playerid, 165.499603, 187.409500, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][38], 0.000000, 4.293000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][38], 441.000000, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][38], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][38], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][38], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][38], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][38], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][38], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][38], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][38], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][38], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][38], false);

	RollTD[playerid][39] = CreatePlayerTextDraw(playerid, 413.733093, 175.284103, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][39], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][39], 56.000000, 63.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][39], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][39], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][39], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][39], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][39], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][39], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][39], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][39], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][39], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][39], false);

	RollTD[playerid][40] = CreatePlayerTextDraw(playerid, 149.866806, 222.778198, "particle:lamp_shad_64");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][40], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][40], 296.000000, -37.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][40], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][40], 0xFFFFFF38);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][40], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][40], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][40], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][40], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][40], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][40], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][40], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][40], false);

	RollTD[playerid][41] = CreatePlayerTextDraw(playerid, 257.766510, 239.421204, "0");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][41], 0.214900, 1.110399);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][41], 262.494324, 9.993591);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][41], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][41], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][41], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][41], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][41], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][41], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][41], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][41], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][41], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][41], false);

	RollTD[playerid][42] = CreatePlayerTextDraw(playerid, 308.566406, 239.421204, "2");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][42], 0.214900, 1.110399);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][42], 1280.000000, 1280.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][42], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][42], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][42], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][42], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][42], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][42], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][42], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][42], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][42], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][42], false);

	RollTD[playerid][43] = CreatePlayerTextDraw(playerid, 335.700104, 240.336105, "UPDATE");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][43], 0.205500, 0.965300);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][43], 371.868103, 8.687700);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][43], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][43], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][43], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][43], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][43], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][43], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][43], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][43], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][43], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][43], false);

	RollTD[playerid][44] = CreatePlayerTextDraw(playerid, 337.133423, 121.000000, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][44], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][44], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][44], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][44], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][44], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][44], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][44], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][44], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][44], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][44], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][44], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][44], false);

	RollTD[playerid][45] = CreatePlayerTextDraw(playerid, 382.200226, 120.885201, "LD_BEAT:chit");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][45], 0.000000, 0.000000);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][45], 10.109900, 12.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][45], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][45], InvColor[color][2]);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][45], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][45], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][45], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][45], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][45], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][45], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][45], false);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][45], false);

	RollTD[playerid][46] = CreatePlayerTextDraw(playerid, 340.199615, 127.860199, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][46], 0.000000, 0.614300);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][46], 389.186218, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][46], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][46], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][46], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][46], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][46], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][46], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][46], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][46], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][46], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][46], false);

	RollTD[playerid][47] = CreatePlayerTextDraw(playerid, 343.866516, 124.541801, "Box");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][47], 0.000000, 0.453500);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][47], 385.566711, 0.000000);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][47], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][47], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][47], true);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][47], InvColor[color][2]);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][47], false);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][47], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][47], 0x000000FF);
	PlayerTextDrawFont(playerid, RollTD[playerid][47], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][47], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][47], false);

	RollTD[playerid][48] = CreatePlayerTextDraw(playerid, 347.733307, 124.344299, "PLATINA");
	PlayerTextDrawLetterSize(playerid, RollTD[playerid][48], 0.233300, 0.969299);
	PlayerTextDrawTextSize(playerid, RollTD[playerid][48], 388.794098, 8.723691);
	PlayerTextDrawAlignment(playerid, RollTD[playerid][48], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, RollTD[playerid][48], 0xE5E4E2FF);
	PlayerTextDrawUseBox(playerid, RollTD[playerid][48], false);
	PlayerTextDrawBoxColour(playerid, RollTD[playerid][48], 0x80808080);
	PlayerTextDrawSetShadow(playerid, RollTD[playerid][48], true);
	PlayerTextDrawSetOutline(playerid, RollTD[playerid][48], 0);
	PlayerTextDrawBackgroundColour(playerid, RollTD[playerid][48], 0x00000078);
	PlayerTextDrawFont(playerid, RollTD[playerid][48], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, RollTD[playerid][48], true);
	PlayerTextDrawSetSelectable(playerid, RollTD[playerid][48], true);
	return 1;
}
