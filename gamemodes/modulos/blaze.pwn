new bool:blazeAberto[MAX_PLAYERS];

new bool:blazeComecou[MAX_PLAYERS];
new blazeQuantia[MAX_PLAYERS];

new blazeMinas[MAX_PLAYERS];
new blazeGemas[MAX_PLAYERS];

new minasBomba[MAX_PLAYERS][25];
new blazeGemasPega[MAX_PLAYERS];

new PlayerText:blazeText[MAX_PLAYERS][18];
new PlayerText:blazeMultiplicadores[MAX_PLAYERS][9];
new PlayerText:blazeMines[MAX_PLAYERS][25];

new Float:blazeMines_Pos[25][2] =
{
// 	Box						 
	{284.000000, 135.000000},
	{324.000000, 135.000000},
	{364.000000, 135.000000},
	{404.000000, 135.000000},
	{444.000000, 135.000000},

	{284.000000, 177.000000},
	{324.000000, 177.000000},
	{364.000000, 177.000000},
	{404.000000, 177.000000},
	{444.000000, 177.000000},

	{284.000000, 219.000000},
	{324.000000, 219.000000},
	{364.000000, 219.000000},
	{404.000000, 219.000000},
	{444.000000, 219.000000},

	{284.000000, 261.000000},
	{324.000000, 261.000000},
	{364.000000, 261.000000},
	{404.000000, 261.000000},
	{444.000000, 261.000000},
	
	{284.000000, 303.000000},
	{324.000000, 303.000000},
	{364.000000, 303.000000},
	{404.000000, 303.000000},
	{444.000000, 303.000000}
};

//------------------------------------------------------------------------------

stock ShowPlayerBlaze(playerid)
{
	if(blazeAberto[playerid])
	    return 0;
	    
	blazeAberto[playerid] = true;
	
	blazeComecou[playerid] = false;
	blazeQuantia[playerid] = 0;
	
	blazeMinas[playerid] = 2;
	blazeGemas[playerid] = 23;
	
	Loop:i(0, 20)
	{
	    minasBomba[playerid][i] = false;
	}
	
	blazeGemasPega[playerid] = 0;
	
	CreatePlayerBlazeText(playerid);

	Loop:i(0, 18)
	    PlayerTextDrawShow(playerid, blazeText[playerid][i]);
	
	SelectTextDraw(playerid, 0x0F1923FF);
	return 1;
}

Float:CalcularMultiplicador(gemas)
{
    new Float:multiplicador = 1.0 + (gemas * 0.05);

    for(new i = 0; i < gemas; i++)
    {
        multiplicador += 0.05;
    }

    return multiplicador;
}

stock bombaGenerate(playerid)
{
	new total = 25 - blazeMinas[playerid],
		mina = random(total);

	adicionarBomba(playerid, mina);
	
	SendClientMessage(playerid, -1, "bombaGenerate(playerid)");
	return 1;
}

stock adicionarBomba(playerid, mina)
{
	if(minasBomba[playerid][mina])
	{
	    bombaGenerate(playerid);
	    return 1;
	}

    minasBomba[playerid][mina] = true;
    return 1;
}

//------------------------------------------------------------------------------

stock CreatePlayerBlazeText(playerid)
{
	if(GetPVarInt(playerid, "isBlazeTextVisible"))
		return false;

	SetPVarInt(playerid, "isBlazeTextVisible", true);

	blazeText[playerid][0] = CreatePlayerTextDraw(playerid, 180.000000, 119.000000, "~n~");
	PlayerTextDrawFont(playerid, blazeText[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][0], 0.600000, 27.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][0], 487.500000, 0.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][0], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][0], -1);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][0], 438578687);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][0], false);

	blazeText[playerid][1] = CreatePlayerTextDraw(playerid, 281.000000, 119.000000, "~n~");
	PlayerTextDrawFont(playerid, blazeText[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][1], 0.600000, 27.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][1], 278.500000, 0.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][1], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][1], -1);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][1], 842745343);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][1], false);

	blazeText[playerid][2] = CreatePlayerTextDraw(playerid, 187.000000, 128.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][2], 52.500000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][2], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][2], 253305855);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][2], true);

	blazeText[playerid][3] = CreatePlayerTextDraw(playerid, 241.000000, 128.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][3], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][3], 16.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][3], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][3], 842745343);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][3], false);

	blazeText[playerid][4] = CreatePlayerTextDraw(playerid, 258.000000, 128.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][4], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][4], 16.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][4], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][4], 842745343);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][4], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][4], false);

	blazeText[playerid][5] = CreatePlayerTextDraw(playerid, 241.500000, 128.500000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][5], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][5], 15.000000, 18.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][5], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][5], 438578687);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][5], 438578687);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][5], true);

	blazeText[playerid][6] = CreatePlayerTextDraw(playerid, 258.500000, 128.500000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][6], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][6], 15.000000, 18.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][6], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][6], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][6], 438578687);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][6], 438578687);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][6], true);

	blazeText[playerid][7] = CreatePlayerTextDraw(playerid, 190.000000, 130.000000, "Quantia");
	PlayerTextDrawFont(playerid, blazeText[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][7], 0.133332, 0.699998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][7], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][7], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][7], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][7], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][7], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][7], false);

	blazeText[playerid][8] = CreatePlayerTextDraw(playerid, 190.000000, 138.000000, "0");
	PlayerTextDrawFont(playerid, blazeText[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][8], 0.137500, 0.699998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][8], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][8], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][8], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][8], -1);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][8], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][8], false);

	blazeText[playerid][9] = CreatePlayerTextDraw(playerid, 230.000000, 134.000000, "R$");
	PlayerTextDrawFont(playerid, blazeText[playerid][9], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][9], 0.179166, 0.849999);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][9], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][9], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][9], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][9], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][9], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][9], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][9], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][9], false);

	blazeText[playerid][10] = CreatePlayerTextDraw(playerid, 244.500000, 134.500000, "1/2");
	PlayerTextDrawFont(playerid, blazeText[playerid][10], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][10], 0.150000, 0.749998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][10], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][10], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][10], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][10], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][10], -1397633537);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][10], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][10], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][10], false);

	blazeText[playerid][11] = CreatePlayerTextDraw(playerid, 262.500000, 134.500000, "x2");
	PlayerTextDrawFont(playerid, blazeText[playerid][11], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][11], 0.150000, 0.749998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][11], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][11], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][11], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][11], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][11], -1397633537);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][11], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][11], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][11], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][11], false);

	blazeText[playerid][12] = CreatePlayerTextDraw(playerid, 188.000000, 154.000000, "NUMERO DE MINAS"); // Multiplicador atual
	PlayerTextDrawFont(playerid, blazeText[playerid][12], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][12], 0.104166, 0.599999);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][12], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][12], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][12], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][12], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][12], 2038142463);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][12], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][12], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][12], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][12], false);

	blazeText[playerid][13] = CreatePlayerTextDraw(playerid, 187.000000, 161.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][13], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][13], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][13], 87.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][13], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][13], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][13], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][13], 253305855);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][13], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][13], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][13], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][13], true);

	blazeText[playerid][14] = CreatePlayerTextDraw(playerid, 191.000000, 166.000000, "2");
	PlayerTextDrawFont(playerid, blazeText[playerid][14], TEXT_DRAW_FONT_3);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][14], 0.191666, 0.949998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][14], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][14], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][14], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][14], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][14], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][14], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][14], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][14], false);

	blazeText[playerid][15] = CreatePlayerTextDraw(playerid, 264.000000, 167.000000, "~d~"); // Esconder para o Multiplicador atual
	PlayerTextDrawFont(playerid, blazeText[playerid][15], TEXT_DRAW_FONT_3);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][15], 0.100000, 0.749998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][15], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][15], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][15], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][15], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][15], -16776961);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][15], -16776961);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][15], -16777166);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][15], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][15], false);

	blazeText[playerid][16] = CreatePlayerTextDraw(playerid, 187.000000, 186.000000, "LD_SPAC:white");  // Depois alterar, quando come�ar o jogo
	PlayerTextDrawFont(playerid, blazeText[playerid][16], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][16], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][16], 87.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][16], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][16], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][16], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][16], -869776385);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][16], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][16], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][16], true);

	blazeText[playerid][17] = CreatePlayerTextDraw(playerid, 211.000000, 192.000000, "Comecar o jogo");  // Depois alterar, quando come�ar o jogo
	PlayerTextDrawFont(playerid, blazeText[playerid][17], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][17], 0.137500, 0.749998);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][17], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][17], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][17], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][17], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][17], -1);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][17], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][17], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][17], false);

	Loop:i(0, 25)
	{
		blazeMines[playerid][i] = CreatePlayerTextDraw(playerid, blazeMines_Pos[i][0], blazeMines_Pos[i][1], "TextDraw");
		PlayerTextDrawFont(playerid, blazeMines[playerid][i], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawLetterSize(playerid, blazeMines[playerid][i], 0.600000, 2.000000);
		PlayerTextDrawTextSize(playerid, blazeMines[playerid][i], 39.000000, 40.500000);
		PlayerTextDrawSetOutline(playerid, blazeMines[playerid][i], 1);
		PlayerTextDrawSetShadow(playerid, blazeMines[playerid][i], false);
		PlayerTextDrawAlignment(playerid, blazeMines[playerid][i], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, blazeMines[playerid][i], -1);
		PlayerTextDrawBackgroundColour(playerid, blazeMines[playerid][i], 590297599);
		PlayerTextDrawBoxColour(playerid, blazeMines[playerid][i], 50);
		PlayerTextDrawUseBox(playerid, blazeMines[playerid][i], true);
		PlayerTextDrawSetProportional(playerid, blazeMines[playerid][i], true);
		PlayerTextDrawSetSelectable(playerid, blazeMines[playerid][i], true);
		PlayerTextDrawSetPreviewModel(playerid, blazeMines[playerid][i], 19479);
		PlayerTextDrawSetPreviewRot(playerid, blazeMines[playerid][i], -10.000000, 0.000000, -20.000000, 1.000000);
		PlayerTextDrawSetPreviewVehicleColours(playerid, blazeMines[playerid][i], 1, 1);

		PlayerTextDrawShow(playerid, blazeMines[playerid][i]);
	}
	return 1;
}

stock alterarBlaze(playerid)
{
	if(GetPVarInt(playerid, "isBlazeMultiplierTextVisible"))
		return false;

	SetPVarInt(playerid, "isBlazeMultiplierTextVisible", true);

	//--------------------------------------------------------------------------
	
	PlayerTextDrawSetString(playerid, blazeText[playerid][12], "MULTIPLICADOR ATUAL");
	PlayerTextDrawSetString(playerid, blazeText[playerid][14], fmat_return("%.4f", CalcularMultiplicador(0)));
	PlayerTextDrawHide(playerid, blazeText[playerid][15]);

	// ---

	PlayerTextDrawDestroy(playerid, blazeText[playerid][16]);
	PlayerTextDrawDestroy(playerid, blazeText[playerid][17]);
	
	blazeText[playerid][16] = CreatePlayerTextDraw(playerid, 187.000000, 251.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeText[playerid][16], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][16], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][16], 87.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][16], 1);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][16], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][16], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeText[playerid][16], -869776385);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][16], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][16], true);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][16], true);

	blazeText[playerid][17] = CreatePlayerTextDraw(playerid, 231.000000, 257.000000, fmat_return("Retirar_%s_R$", ConvertMoney(blazeQuantia[playerid])));
	PlayerTextDrawFont(playerid, blazeText[playerid][17], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeText[playerid][17], 0.137500, 0.749997);
	PlayerTextDrawTextSize(playerid, blazeText[playerid][17], 425.500000, -5.500000);
	PlayerTextDrawSetOutline(playerid, blazeText[playerid][17], 0);
	PlayerTextDrawSetShadow(playerid, blazeText[playerid][17], false);
	PlayerTextDrawAlignment(playerid, blazeText[playerid][17], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, blazeText[playerid][17], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeText[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, blazeText[playerid][17], 50);
	PlayerTextDrawUseBox(playerid, blazeText[playerid][17], false);
	PlayerTextDrawSetProportional(playerid, blazeText[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, blazeText[playerid][17], false);

	PlayerTextDrawShow(playerid, blazeText[playerid][16]);
	PlayerTextDrawShow(playerid, blazeText[playerid][17]);
	
	//--------------------------------------------------------------------------

	blazeMultiplicadores[playerid][0] = CreatePlayerTextDraw(playerid, 188.000000, 187.000000, "PROXIMO MULTIPLICADOR");
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][0], 0.104166, 0.599999);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][0], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][0], 0);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][0], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][0], 2038142463);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][0], false);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][0], false);

	blazeMultiplicadores[playerid][1] = CreatePlayerTextDraw(playerid, 187.000000, 194.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][1], 87.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][1], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][1], 253305855);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][1], true);

	blazeMultiplicadores[playerid][2] = CreatePlayerTextDraw(playerid, 191.000000, 199.000000, fmat_return("%.4f", CalcularMultiplicador(1)));
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][2], TEXT_DRAW_FONT_3);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][2], 0.191666, 0.949998);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][2], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][2], 0);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][2], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][2], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][2], false);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][2], false);

	blazeMultiplicadores[playerid][3] = CreatePlayerTextDraw(playerid, 188.000000, 220.000000, "MINES");
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][3], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][3], 0.104166, 0.599999);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][3], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][3], 0);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][3], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][3], 2038142463);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][3], false);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][3], false);

	blazeMultiplicadores[playerid][4] = CreatePlayerTextDraw(playerid, 187.000000, 227.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][4], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][4], 43.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][4], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][4], 253305855);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][4], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][4], true);

	blazeMultiplicadores[playerid][5] = CreatePlayerTextDraw(playerid, 191.000000, 232.000000, fmat_return("%d", blazeMinas[playerid]));
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][5], TEXT_DRAW_FONT_3);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][5], 0.191666, 0.949998);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][5], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][5], 0);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][5], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][5], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][5], false);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][5], false);

	blazeMultiplicadores[playerid][6] = CreatePlayerTextDraw(playerid, 231.000000, 227.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][6], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][6], 43.000000, 19.500000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][6], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][6], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][6], 253305855);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][6], true);

	blazeMultiplicadores[playerid][7] = CreatePlayerTextDraw(playerid, 233.000000, 220.000000, "GEMS");
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][7], 0.104166, 0.599999);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][7], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][7], 0);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][7], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][7], 2038142463);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][7], false);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][7], false);

	blazeMultiplicadores[playerid][8] = CreatePlayerTextDraw(playerid, 235.000000, 232.000000, fmat_return("%d", blazeGemas[playerid]));
	PlayerTextDrawFont(playerid, blazeMultiplicadores[playerid][8], TEXT_DRAW_FONT_3);
	PlayerTextDrawLetterSize(playerid, blazeMultiplicadores[playerid][8], 0.191666, 0.949998);
	PlayerTextDrawTextSize(playerid, blazeMultiplicadores[playerid][8], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, blazeMultiplicadores[playerid][8], 0);
	PlayerTextDrawSetShadow(playerid, blazeMultiplicadores[playerid][8], false);
	PlayerTextDrawAlignment(playerid, blazeMultiplicadores[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, blazeMultiplicadores[playerid][8], -1128282113);
	PlayerTextDrawBackgroundColour(playerid, blazeMultiplicadores[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, blazeMultiplicadores[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, blazeMultiplicadores[playerid][8], false);
	PlayerTextDrawSetProportional(playerid, blazeMultiplicadores[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, blazeMultiplicadores[playerid][8], false);

	Loop:i(0, 9)
	{
 		PlayerTextDrawShow(playerid, blazeMultiplicadores[playerid][i]);
	}
	return 1;
 }
