// ---------------------------------------------------------- [TextDraws dos Desafios] ---------------------------------------------------------- //
new PlayerText:pDesafios[MAX_PLAYERS][17];
new PlayerText:textDesafios[MAX_PLAYERS][29];

stock CreatePlayerDesafioMenu(playerid)
{

	if(GetPVarInt(playerid, "isDesafioMenuHud"))
		return false;

	SetPVarInt(playerid, "isDesafioMenuHud", true);

	textDesafios[playerid][0] = CreatePlayerTextDraw(playerid, 318.000000, 108.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][0], 0.600000, 23.200012);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][0], 298.500000, 290.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][0], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][0], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][0], 255);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][0], false);

	textDesafios[playerid][1] = CreatePlayerTextDraw(playerid, 318.000000, 108.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][1], 0.600000, 20.300003);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][1], 298.500000, 290.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][1], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][1], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][1], 1296911656);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][1], false);

	textDesafios[playerid][2] = CreatePlayerTextDraw(playerid, 209.000000, 131.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][2], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][2], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][2], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][2], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][2], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][2], false);

	textDesafios[playerid][3] = CreatePlayerTextDraw(playerid, 283.000000, 131.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][3], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][3], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][3], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][3], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][3], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][3], false);

	textDesafios[playerid][4] = CreatePlayerTextDraw(playerid, 355.000000, 131.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][4], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][4], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][4], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][4], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][4], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][4], false);

	textDesafios[playerid][5] = CreatePlayerTextDraw(playerid, 427.000000, 131.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][5], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][5], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][5], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][5], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][5], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][5], false);

	textDesafios[playerid][6] = CreatePlayerTextDraw(playerid, 427.000000, 187.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][6], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][6], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][6], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][6], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][6], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][6], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][6], false);

	textDesafios[playerid][7] = CreatePlayerTextDraw(playerid, 356.000000, 187.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][7], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][7], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][7], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][7], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][7], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][7], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][7], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][7], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][7], false);

	textDesafios[playerid][8] = CreatePlayerTextDraw(playerid, 283.000000, 187.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][8], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][8], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][8], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][8], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][8], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][8], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][8], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][8], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][8], false);

	textDesafios[playerid][9] = CreatePlayerTextDraw(playerid, 209.000000, 187.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][9], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][9], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][9], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][9], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][9], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][9], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][9], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][9], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][9], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][9], false);

	textDesafios[playerid][10] = CreatePlayerTextDraw(playerid, 209.000000, 244.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][10], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][10], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][10], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][10], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][10], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][10], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][10], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][10], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][10], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][10], false);

	textDesafios[playerid][11] = CreatePlayerTextDraw(playerid, 283.000000, 244.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][11], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][11], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][11], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][11], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][11], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][11], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][11], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][11], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][11], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][11], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][11], false);

	textDesafios[playerid][12] = CreatePlayerTextDraw(playerid, 356.000000, 244.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][12], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][12], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][12], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][12], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][12], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][12], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][12], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][12], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][12], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][12], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][12], false);

	textDesafios[playerid][13] = CreatePlayerTextDraw(playerid, 428.000000, 244.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][13], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][13], 0.600000, 3.100002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][13], 298.500000, 50.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][13], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][13], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][13], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][13], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][13], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][13], 135);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][13], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][13], false);

	textDesafios[playerid][14] = CreatePlayerTextDraw(playerid, 318.000000, 295.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][14], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][14], 0.600000, 2.450002);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][14], 298.500000, 290.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][14], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][14], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][14], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][14], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][14], 1296911656);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][14], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][14], false);

	textDesafios[playerid][15] = CreatePlayerTextDraw(playerid, 319.000000, 113.000000, "DESAFIOS_EVOLUTION");
	PlayerTextDrawFont(playerid, textDesafios[playerid][15], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][15], 0.224998, 0.899999);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][15], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][15], 0);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][15], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][15], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][15], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][15], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][15], 50);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][15], false);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][15], false);

	textDesafios[playerid][16] = CreatePlayerTextDraw(playerid, 319.000000, 298.000000, "PROGRESSO");
	PlayerTextDrawFont(playerid, textDesafios[playerid][16], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][16], 0.166666, 0.699999);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][16], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][16], 0);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][16], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][16], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][16], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][16], 50);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][16], false);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][16], false);

	textDesafios[playerid][17] = CreatePlayerTextDraw(playerid, 246.000000, 145.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][17], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][17], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][17], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][17], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][17], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][17], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][17], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][17], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][17], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][17], false);

	textDesafios[playerid][18] = CreatePlayerTextDraw(playerid, 319.000000, 145.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][18], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][18], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][18], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][18], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][18], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][18], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][18], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][18], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][18], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][18], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][18], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][18], false);

	textDesafios[playerid][19] = CreatePlayerTextDraw(playerid, 391.000000, 145.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][19], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][19], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][19], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][19], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][19], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][19], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][19], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][19], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][19], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][19], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][19], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][19], false);

	textDesafios[playerid][20] = CreatePlayerTextDraw(playerid, 428.000000, 164.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][20], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][20], 0.600000, 2.000001);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][20], 298.500000, -1.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][20], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][20], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][20], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][20], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][20], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][20], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][20], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][20], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][20], false);

	textDesafios[playerid][21] = CreatePlayerTextDraw(playerid, 392.000000, 203.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][21], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][21], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][21], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][21], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][21], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][21], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][21], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][21], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][21], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][21], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][21], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][21], false);

	textDesafios[playerid][22] = CreatePlayerTextDraw(playerid, 320.000000, 203.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][22], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][22], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][22], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][22], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][22], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][22], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][22], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][22], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][22], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][22], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][22], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][22], false);

	textDesafios[playerid][23] = CreatePlayerTextDraw(playerid, 246.000000, 203.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][23], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][23], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][23], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][23], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][23], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][23], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][23], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][23], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][23], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][23], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][23], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][23], false);

	textDesafios[playerid][24] = CreatePlayerTextDraw(playerid, 209.000000, 220.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][24], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][24], 0.600000, 2.000001);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][24], 298.500000, -1.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][24], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][24], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][24], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][24], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][24], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][24], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][24], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][24], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][24], false);

	textDesafios[playerid][25] = CreatePlayerTextDraw(playerid, 246.000000, 259.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][25], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][25], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][25], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][25], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][25], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][25], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][25], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][25], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][25], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][25], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][25], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][25], false);

	textDesafios[playerid][26] = CreatePlayerTextDraw(playerid, 320.000000, 259.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][26], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][26], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][26], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][26], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][26], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][26], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][26], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][26], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][26], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][26], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][26], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][26], false);

	textDesafios[playerid][27] = CreatePlayerTextDraw(playerid, 392.000000, 259.000000, "_");
	PlayerTextDrawFont(playerid, textDesafios[playerid][27], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][27], 0.600000, -0.199995);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][27], 298.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][27], 1);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][27], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][27], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][27], -1);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][27], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][27], -16777081);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][27], true);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][27], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][27], false);

	textDesafios[playerid][28] = CreatePlayerTextDraw(playerid, 457.000000, 111.000000, "X");
	PlayerTextDrawFont(playerid, textDesafios[playerid][28], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textDesafios[playerid][28], 0.158332, 0.749998);
	PlayerTextDrawTextSize(playerid, textDesafios[playerid][28], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textDesafios[playerid][28], 0);
	PlayerTextDrawSetShadow(playerid, textDesafios[playerid][28], 0);
	PlayerTextDrawAlignment(playerid, textDesafios[playerid][28], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textDesafios[playerid][28], -1962934017);
	PlayerTextDrawBackgroundColour(playerid, textDesafios[playerid][28], 255);
	PlayerTextDrawBoxColour(playerid, textDesafios[playerid][28], 50);
	PlayerTextDrawUseBox(playerid, textDesafios[playerid][28], false);
	PlayerTextDrawSetProportional(playerid, textDesafios[playerid][28], true);
	PlayerTextDrawSetSelectable(playerid, textDesafios[playerid][28], false);

    // Clicaveis
	pDesafios[playerid][0] = CreatePlayerTextDraw(playerid, 306.000000, 279.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, pDesafios[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][0], 9.000000, 9.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][0], 1296911756);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][0], true);

	pDesafios[playerid][1] = CreatePlayerTextDraw(playerid, 316.000000, 279.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, pDesafios[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][1], 9.000000, 9.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][1], 1296911756);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][1], true);

	pDesafios[playerid][2] = CreatePlayerTextDraw(playerid, 326.000000, 279.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, pDesafios[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][2], 9.000000, 9.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][2], 1296911756);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][2], true);

	pDesafios[playerid][3] = CreatePlayerTextDraw(playerid, 188.000000, 129.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][3], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][3], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][3], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][3], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][3], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][3], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][3], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][3], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][3], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][3], 1, 1);

	pDesafios[playerid][4] = CreatePlayerTextDraw(playerid, 263.000000, 129.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][4], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][4], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][4], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][4], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][4], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][4], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][4], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][4], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][4], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][4], 1, 1);

	pDesafios[playerid][5] = CreatePlayerTextDraw(playerid, 334.000000, 129.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][5], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][5], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][5], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][5], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][5], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][5], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][5], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][5], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][5], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][5], 1, 1);

	pDesafios[playerid][6] = CreatePlayerTextDraw(playerid, 408.000000, 129.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][6], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][6], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][6], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][6], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][6], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][6], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][6], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][6], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][6], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][6], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][6], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][6], 1, 1);

	pDesafios[playerid][7] = CreatePlayerTextDraw(playerid, 408.000000, 187.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][7], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][7], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][7], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][7], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][7], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][7], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][7], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][7], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][7], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][7], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][7], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][7], 1, 1);

	pDesafios[playerid][8] = CreatePlayerTextDraw(playerid, 335.000000, 187.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][8], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][8], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][8], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][8], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][8], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][8], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][8], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][8], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][8], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][8], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][8], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][8], 1, 1);

	pDesafios[playerid][9] = CreatePlayerTextDraw(playerid, 262.000000, 187.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][9], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][9], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][9], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][9], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][9], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][9], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][9], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][9], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][9], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][9], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][9], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][9], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][9], 1, 1);

	pDesafios[playerid][10] = CreatePlayerTextDraw(playerid, 188.000000, 187.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][10], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][10], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][10], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][10], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][10], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][10], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][10], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][10], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][10], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][10], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][10], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][10], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][10], 1, 1);

	pDesafios[playerid][11] = CreatePlayerTextDraw(playerid, 188.000000, 245.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][11], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][11], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][11], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][11], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][11], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][11], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][11], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][11], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][11], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][11], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][11], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][11], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][11], 1, 1);

	pDesafios[playerid][12] = CreatePlayerTextDraw(playerid, 261.000000, 245.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][12], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][12], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][12], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][12], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][12], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][12], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][12], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][12], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][12], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][12], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][12], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][12], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][12], 1, 1);

	pDesafios[playerid][13] = CreatePlayerTextDraw(playerid, 335.000000, 245.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][13], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][13], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][13], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][13], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][13], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][13], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][13], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][13], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][13], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][13], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][13], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][13], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][13], 1, 1);

	pDesafios[playerid][14] = CreatePlayerTextDraw(playerid, 407.000000, 245.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pDesafios[playerid][14], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][14], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][14], 39.500000, 30.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][14], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][14], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][14], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][14], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][14], 0);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][14], 255);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][14], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][14], true);
	PlayerTextDrawSetPreviewRot(playerid, pDesafios[playerid][14], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pDesafios[playerid][14], 1, 1);

	pDesafios[playerid][15] = CreatePlayerTextDraw(playerid, 450.000000, 108.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, pDesafios[playerid][15], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][15], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][15], 13.500000, 13.500000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][15], 1);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][15], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][15], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pDesafios[playerid][15], 1296911756);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][15], 255);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][15], 50);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][15], true);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][15], true);

	pDesafios[playerid][16] = CreatePlayerTextDraw(playerid, 319.000000, 307.000000, "0/36");
	PlayerTextDrawFont(playerid, pDesafios[playerid][16], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, pDesafios[playerid][16], 0.166666, 0.699998);
	PlayerTextDrawTextSize(playerid, pDesafios[playerid][16], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, pDesafios[playerid][16], 0);
	PlayerTextDrawSetShadow(playerid, pDesafios[playerid][16], 0);
	PlayerTextDrawAlignment(playerid, pDesafios[playerid][16], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, pDesafios[playerid][16], -1);
	PlayerTextDrawBackgroundColour(playerid, pDesafios[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, pDesafios[playerid][16], 50);
	PlayerTextDrawUseBox(playerid, pDesafios[playerid][16], false);
	PlayerTextDrawSetProportional(playerid, pDesafios[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][16], false);

	if(PlayerInfo[playerid][pDesafioCompleto] == 0){    // DESAFIO 1
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][3], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][3], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 0) {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][3], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][3], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][3], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][3], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 1){    // DESAFIO 2
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][4], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][4], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 1){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][4], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][4], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][4], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][4], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 2){    // DESAFIO 3
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][5], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][5], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 2){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][5], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][5], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][5], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][5], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 3){    // DESAFIO 4
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][6], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][6], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 3){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][6], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][6], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][6], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][6], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 4){    // DESAFIO 5
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][7], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][7], 19804);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 4){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][7], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][7], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][7], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][7], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 5){    // DESAFIO 6
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][8], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][8], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 5){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][8], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][8], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][8], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][8], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 6){    // DESAFIO 7
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][9], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][9], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 6){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][9], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][9], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][9], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][9], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 7){    // DESAFIO 8
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][10], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][10], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 7){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][10], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][10], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][10], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][10], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 8){    // DESAFIO 9
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][11], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][11], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 8){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][11], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][11], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][11], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][11], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 9){    // DESAFIO 10
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][12], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][12], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 9){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][12], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][12], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][12], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][12], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 10){    // DESAFIO 11
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][13], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][13], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 10){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][13], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][13], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][13], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][13], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] == 11){    // DESAFIO 12
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][14], true);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][14], 1550);
	} else if(PlayerInfo[playerid][pDesafioCompleto] < 11){
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][14], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][14], 18631);
	} else {
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][14], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][14], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] >= 12){    // TODOS COMPLETOS
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][3], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][3], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][4], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][4], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][5], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][5], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][6], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][6], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][7], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][7], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][8], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][8], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][9], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][9], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][10], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][10], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][11], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][11], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][12], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][12], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][13], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][13], 1277);
		PlayerTextDrawSetSelectable(playerid, pDesafios[playerid][14], false);
		PlayerTextDrawSetPreviewModel(playerid, pDesafios[playerid][14], 1277);
	}

	if(PlayerInfo[playerid][pDesafioCompleto] <= 9)
		PlayerTextDrawSetString(playerid, pDesafios[playerid][16], fmat_return("0%d/36", PlayerInfo[playerid][pDesafioCompleto]));
	else 
		PlayerTextDrawSetString(playerid, pDesafios[playerid][16], fmat_return("%d/36", PlayerInfo[playerid][pDesafioCompleto]));

	Loop:i(0, 17)
		PlayerTextDrawShow(playerid, pDesafios[playerid][i]);
    
   	Loop:i(0, 29)
		PlayerTextDrawShow(playerid, textDesafios[playerid][i]);
    
    return 1;
}

stock DestroyMenuDesafios(playerid)
{

	if(!GetPVarInt(playerid, "isDesafioMenuHud"))
		return false;

	DeletePVar(playerid, "isDesafioMenuHud");

    Loop:i(0, 17)
		PlayerTextDrawDestroy(playerid, pDesafios[playerid][i]);

    Loop:i(0, 29)
		PlayerTextDrawDestroy(playerid, textDesafios[playerid][i]);

    return 1;
}

// ---------------------------------------------------------- [TextDraws do Sistema de Trazer Veículo] ---------------------------------------------------------- //
new PlayerText:pSolicitarCarro[MAX_PLAYERS][11];
new PlayerText:textSolicitarCarro[MAX_PLAYERS][19];

stock CreatePlayerSolicitarVMenu(playerid)
{
	if(GetPVarInt(playerid, "isSolicitarVMenuHud"))
		return false;

	SetPVarInt(playerid, "isSolicitarVMenuHud", true);

	textSolicitarCarro[playerid][0] = CreatePlayerTextDraw(playerid, 206.000000, 127.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][0], 18.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][0], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][0], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][0], false);

	textSolicitarCarro[playerid][1] = CreatePlayerTextDraw(playerid, 412.000000, 127.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][1], 18.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][1], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][1], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][1], false);

	textSolicitarCarro[playerid][2] = CreatePlayerTextDraw(playerid, 318.000000, 132.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][2], 0.600000, 0.100002);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][2], 298.500000, 204.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][2], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][2], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][2], 1296911871);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][2], false);

	textSolicitarCarro[playerid][3] = CreatePlayerTextDraw(playerid, 318.000000, 136.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][3], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][3], 0.600000, 14.800003);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][3], 298.500000, 215.500000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][3], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][3], 255);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][3], false);

	textSolicitarCarro[playerid][4] = CreatePlayerTextDraw(playerid, 318.000000, 136.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][4], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][4], 0.600000, 14.800003);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][4], 298.500000, 215.500000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][4], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][4], 1296911676);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][4], false);

	textSolicitarCarro[playerid][5] = CreatePlayerTextDraw(playerid, 318.000000, 132.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][5], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][5], 0.600000, -0.449995);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][5], 298.500000, 204.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][5], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][5], 1296911871);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][5], false);

	textSolicitarCarro[playerid][6] = CreatePlayerTextDraw(playerid, 318.000000, 148.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][6], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][6], 0.600000, 0.900003);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][6], 298.500000, 100.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][6], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][6], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][6], -1);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][6], 100);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][6], false);

	textSolicitarCarro[playerid][7] = CreatePlayerTextDraw(playerid, 269.000000, 146.000000, "l");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][7], 0.145833, 1.200000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][7], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][7], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][7], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][7], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][7], false);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][7], false);

	textSolicitarCarro[playerid][8] = CreatePlayerTextDraw(playerid, 274.000000, 148.000000, "MECANICA_LOS_SANTOS");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][8], 0.162499, 0.800000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][8], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][8], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][8], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][8], -1061109505);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][8], false);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][8], false);

	textSolicitarCarro[playerid][9] = CreatePlayerTextDraw(playerid, 317.000000, 240.000000, "CLIQUE_NO_VEICULO_QUE_DESEJA_SOLICITAR!");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][9], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][9], 0.129166, 0.750000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][9], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][9], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][9], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][9], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][9], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][9], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][9], false);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][9], false);

	textSolicitarCarro[playerid][10] = CreatePlayerTextDraw(playerid, 206.000000, 262.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][10], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][10], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][10], 18.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][10], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][10], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][10], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][10], 255);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][10], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][10], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][10], false);

	textSolicitarCarro[playerid][11] = CreatePlayerTextDraw(playerid, 412.000000, 262.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][11], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][11], 18.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][11], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][11], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][11], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][11], 255);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][11], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][11], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][11], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][11], false);

	textSolicitarCarro[playerid][12] = CreatePlayerTextDraw(playerid, 206.000000, 262.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][12], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][12], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][12], 18.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][12], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][12], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][12], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][12], 1296911676);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][12], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][12], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][12], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][12], false);

	textSolicitarCarro[playerid][13] = CreatePlayerTextDraw(playerid, 412.000000, 262.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][13], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][13], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][13], 18.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][13], 1);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][13], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][13], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][13], 1296911676);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][13], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][13], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][13], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][13], false);

	textSolicitarCarro[playerid][14] = CreatePlayerTextDraw(playerid, 318.000000, 272.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][14], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][14], 0.600000, 0.300002);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][14], 298.500000, 201.500000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][14], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][14], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][14], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][14], -1);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][14], 255);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][14], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][14], false);

	textSolicitarCarro[playerid][15] = CreatePlayerTextDraw(playerid, 318.000000, 272.000000, "_");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][15], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][15], 0.600000, 0.300002);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][15], 298.500000, 201.500000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][15], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][15], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][15], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][15], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][15], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][15], 1296911676);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][15], true);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][15], false);

	textSolicitarCarro[playerid][16] = CreatePlayerTextDraw(playerid, 332.000000, 247.000000, "R$75.000");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][16], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][16], 0.137500, 0.750000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][16], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][16], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][16], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][16], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][16], 1433087999);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][16], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][16], false);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][16], false);

	textSolicitarCarro[playerid][17] = CreatePlayerTextDraw(playerid, 303.000000, 247.000000, "SERA_COBRADO:");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][17], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][17], 0.137500, 0.750000);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][17], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][17], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][17], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][17], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][17], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][17], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][17], false);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][17], false);

	textSolicitarCarro[playerid][18] = CreatePlayerTextDraw(playerid, 417.000000, 139.000000, "X");
	PlayerTextDrawFont(playerid, textSolicitarCarro[playerid][18], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textSolicitarCarro[playerid][18], 0.125000, 0.649999);
	PlayerTextDrawTextSize(playerid, textSolicitarCarro[playerid][18], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textSolicitarCarro[playerid][18], 0);
	PlayerTextDrawSetShadow(playerid, textSolicitarCarro[playerid][18], 0);
	PlayerTextDrawAlignment(playerid, textSolicitarCarro[playerid][18], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textSolicitarCarro[playerid][18], -1962934017);
	PlayerTextDrawBackgroundColour(playerid, textSolicitarCarro[playerid][18], 255);
	PlayerTextDrawBoxColour(playerid, textSolicitarCarro[playerid][18], 50);
	PlayerTextDrawUseBox(playerid, textSolicitarCarro[playerid][18], false);
	PlayerTextDrawSetProportional(playerid, textSolicitarCarro[playerid][18], true);
	PlayerTextDrawSetSelectable(playerid, textSolicitarCarro[playerid][18], false);

    // Clicavel

	pSolicitarCarro[playerid][0] = CreatePlayerTextDraw(playerid, 217.000000, 181.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][0], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][0], 34.500000, 34.500000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][0], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][0], -1);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][0], 80);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][0], 255);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][0], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][0], true);
	PlayerTextDrawSetPreviewRot(playerid, pSolicitarCarro[playerid][0], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pSolicitarCarro[playerid][0], 1, 1);

	pSolicitarCarro[playerid][1] = CreatePlayerTextDraw(playerid, 259.000000, 181.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][1], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][1], 34.500000, 34.500000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][1], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][1], -1);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][1], 80);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][1], 255);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][1], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][1], true);
	PlayerTextDrawSetPreviewModel(playerid, pSolicitarCarro[playerid][1], 0);
	PlayerTextDrawSetPreviewRot(playerid, pSolicitarCarro[playerid][1], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pSolicitarCarro[playerid][1], 1, 1);

	pSolicitarCarro[playerid][2] = CreatePlayerTextDraw(playerid, 302.000000, 181.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][2], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][2], 34.500000, 34.500000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][2], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][2], -1);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][2], 80);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][2], 255);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][2], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][2], true);
	PlayerTextDrawSetPreviewModel(playerid, pSolicitarCarro[playerid][2], 0);
	PlayerTextDrawSetPreviewRot(playerid, pSolicitarCarro[playerid][2], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pSolicitarCarro[playerid][2], 1, 1);

	pSolicitarCarro[playerid][3] = CreatePlayerTextDraw(playerid, 344.000000, 181.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][3], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][3], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][3], 34.500000, 34.500000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][3], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][3], 80);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][3], 255);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][3], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][3], true);
	PlayerTextDrawSetPreviewModel(playerid, pSolicitarCarro[playerid][3], 0);
	PlayerTextDrawSetPreviewRot(playerid, pSolicitarCarro[playerid][3], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pSolicitarCarro[playerid][3], 1, 1);

	pSolicitarCarro[playerid][4] = CreatePlayerTextDraw(playerid, 385.000000, 181.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][4], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][4], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][4], 34.500000, 34.500000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][4], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][4], 80);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][4], 255);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][4], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][4], true);
	PlayerTextDrawSetPreviewModel(playerid, pSolicitarCarro[playerid][4], 0);
	PlayerTextDrawSetPreviewRot(playerid, pSolicitarCarro[playerid][4], -10.000000, 0.000000, -20.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, pSolicitarCarro[playerid][4], 1, 1);

	pSolicitarCarro[playerid][5] = CreatePlayerTextDraw(playerid, 413.000000, 137.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][5], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][5], 11.000000, 11.000000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][5], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][5], 1296911756);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, pSolicitarCarro[playerid][5], true);

	pSolicitarCarro[playerid][6] = CreatePlayerTextDraw(playerid, 234.000000, 216.000000, "CARRO1");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][6], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][6], 0.129166, 0.750000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][6], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][6], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][6], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][6], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][6], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, pSolicitarCarro[playerid][6], false);

	pSolicitarCarro[playerid][7] = CreatePlayerTextDraw(playerid, 276.000000, 216.000000, "NOME");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][7], 0.129166, 0.750000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][7], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][7], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][7], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][7], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][7], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][7], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, pSolicitarCarro[playerid][7], false);

	pSolicitarCarro[playerid][8] = CreatePlayerTextDraw(playerid, 319.000000, 216.000000, "NOME");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][8], 0.129166, 0.750000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][8], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][8], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][8], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][8], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][8], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][8], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, pSolicitarCarro[playerid][8], false);

	pSolicitarCarro[playerid][9] = CreatePlayerTextDraw(playerid, 361.000000, 216.000000, "NOME");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][9], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][9], 0.129166, 0.750000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][9], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][9], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][9], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][9], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][9], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][9], 50);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][9], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, pSolicitarCarro[playerid][9], false);

	pSolicitarCarro[playerid][10] = CreatePlayerTextDraw(playerid, 402.000000, 216.000000, "NOME");
	PlayerTextDrawFont(playerid, pSolicitarCarro[playerid][10], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, pSolicitarCarro[playerid][10], 0.129166, 0.750000);
	PlayerTextDrawTextSize(playerid, pSolicitarCarro[playerid][10], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, pSolicitarCarro[playerid][10], 0);
	PlayerTextDrawSetShadow(playerid, pSolicitarCarro[playerid][10], 0);
	PlayerTextDrawAlignment(playerid, pSolicitarCarro[playerid][10], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, pSolicitarCarro[playerid][10], 1296911871);
	PlayerTextDrawBackgroundColour(playerid, pSolicitarCarro[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, pSolicitarCarro[playerid][10], 50);
	PlayerTextDrawUseBox(playerid, pSolicitarCarro[playerid][10], false);
	PlayerTextDrawSetProportional(playerid, pSolicitarCarro[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, pSolicitarCarro[playerid][10], false);

    return 1;
}

stock DestroyMenuSolicitarV(playerid)
{

	if(!GetPVarInt(playerid, "isSolicitarVMenuHud"))
		return false;

	DeletePVar(playerid, "isSolicitarVMenuHud");

	Loop:i(0, 11)
		PlayerTextDrawDestroy(playerid, pSolicitarCarro[playerid][i]);

	Loop:i(0, 19)
		PlayerTextDrawDestroy(playerid, textSolicitarCarro[playerid][i]);

    return 1;
}

// ---------------------------------------------------------- [TextDraws do Sistema de Corrida] ---------------------------------------------------------- //

new PlayerText:textPlacarIlegal[MAX_PLAYERS][34];
stock CreatePlacarIlegal(playerid, nome)
{
	if(GetPVarInt(playerid, "IsPlacarIlegal"))
		return false;

	SetPVarInt(playerid, "IsPlacarIlegal", true);


	textPlacarIlegal[playerid][0] = CreatePlayerTextDraw(playerid, 44.000000, 232.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][0], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][0], 255);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][0], false);

	textPlacarIlegal[playerid][1] = CreatePlayerTextDraw(playerid, 113.000000, 232.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][1], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][1], 255);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][1], false);

	textPlacarIlegal[playerid][2] = CreatePlayerTextDraw(playerid, 44.000000, 232.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][2], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][2], 1296911676);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][2], false);

	textPlacarIlegal[playerid][3] = CreatePlayerTextDraw(playerid, 113.000000, 232.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][3], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][3], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][3], 1296911676);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][3], false);

	textPlacarIlegal[playerid][4] = CreatePlayerTextDraw(playerid, 87.000000, 238.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][4], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][4], 0.600000, 3.199997);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][4], 298.500000, 75.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][4], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][4], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][4], false);

	textPlacarIlegal[playerid][5] = CreatePlayerTextDraw(playerid, 87.000000, 238.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][5], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][5], 0.600000, 3.350003);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][5], 298.500000, 75.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][5], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][5], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][5], false);

	textPlacarIlegal[playerid][6] = CreatePlayerTextDraw(playerid, 87.000000, 236.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][6], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][6], 0.600000, 3.399993);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][6], 298.500000, 68.500000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][6], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][6], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][6], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][6], false);

	textPlacarIlegal[playerid][7] = CreatePlayerTextDraw(playerid, 87.000000, 236.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][7], 0.600000, 3.450001);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][7], 298.500000, 68.500000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][7], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][7], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][7], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][7], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][7], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][7], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][7], false);

	textPlacarIlegal[playerid][8] = CreatePlayerTextDraw(playerid, 48.000000, 242.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][8], 0.600000, 2.749996);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][8], 298.500000, -6.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][8], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][8], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][8], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][8], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][8], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][8], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][8], false);

	textPlacarIlegal[playerid][9] = CreatePlayerTextDraw(playerid, 48.000000, 242.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][9], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][9], 0.600000, 2.799999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][9], 298.500000, -6.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][9], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][9], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][9], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][9], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][9], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][9], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][9], false);

	textPlacarIlegal[playerid][10] = CreatePlayerTextDraw(playerid, 126.000000, 242.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][10], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][10], 0.600000, 2.750000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][10], 298.500000, -6.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][10], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][10], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][10], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][10], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][10], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][10], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][10], false);

	textPlacarIlegal[playerid][11] = CreatePlayerTextDraw(playerid, 126.000000, 242.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][11], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][11], 0.600000, 2.799999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][11], 298.500000, -6.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][11], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][11], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][11], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][11], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][11], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][11], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][11], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][11], false);

	textPlacarIlegal[playerid][12] = CreatePlayerTextDraw(playerid, 50.000000, 245.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][12], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][12], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][12], 19.000000, 19.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][12], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][12], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][12], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][12], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][12], 60);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][12], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][12], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][12], false);
	PlayerTextDrawSetPreviewModel(playerid, textPlacarIlegal[playerid][12], 0);
	PlayerTextDrawSetPreviewRot(playerid, textPlacarIlegal[playerid][12], -10.000000, 0.000000, 0.000000, 11.830009);
	PlayerTextDrawSetPreviewVehicleColours(playerid, textPlacarIlegal[playerid][12], 1, 1);

	textPlacarIlegal[playerid][13] = CreatePlayerTextDraw(playerid, 105.000000, 245.000000, "Preview_Model");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][13], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][13], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][13], 19.000000, 19.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][13], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][13], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][13], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][13], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][13], 60);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][13], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][13], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][13], false);
	PlayerTextDrawSetPreviewModel(playerid, textPlacarIlegal[playerid][13], 0);
	PlayerTextDrawSetPreviewRot(playerid, textPlacarIlegal[playerid][13], -10.000000, 0.000000, 0.000000, 11.830009);
	PlayerTextDrawSetPreviewVehicleColours(playerid, textPlacarIlegal[playerid][13], 1, 1);

	textPlacarIlegal[playerid][14] = CreatePlayerTextDraw(playerid, 53.000000, 248.000000, "HUD:radar_gangb");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][14], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][14], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][14], 13.000000, 13.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][14], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][14], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][14], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][14], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][14], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][14], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][14], false);

	textPlacarIlegal[playerid][15] = CreatePlayerTextDraw(playerid, 108.000000, 248.000000, "HUD:radar_gangy");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][15], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][15], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][15], 13.000000, 13.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][15], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][15], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][15], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][15], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][15], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][15], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][15], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][15], false);

	textPlacarIlegal[playerid][16] = CreatePlayerTextDraw(playerid, 87.000000, 271.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][16], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][16], 0.600000, 2.649998);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][16], 298.500000, 78.500000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][16], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][16], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][16], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][16], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][16], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][16], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][16], false);

	textPlacarIlegal[playerid][17] = CreatePlayerTextDraw(playerid, 87.000000, 271.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][17], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][17], 0.600000, 2.649998);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][17], 298.500000, 78.500000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][17], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][17], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][17], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][17], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][17], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][17], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][17], false);

	textPlacarIlegal[playerid][18] = CreatePlayerTextDraw(playerid, 87.000000, 237.000000, "CORRIDA");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][18], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][18], 0.170833, 0.649999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][18], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][18], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][18], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][18], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][18], -116);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][18], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][18], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][18], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][18], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][18], false);

	textPlacarIlegal[playerid][19] = CreatePlayerTextDraw(playerid, 87.000000, 250.000000, "00:00");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][19], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][19], 0.170833, 0.800000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][19], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][19], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][19], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][19], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][19], -116);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][19], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][19], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][19], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][19], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][19], false);

	textPlacarIlegal[playerid][20] = CreatePlayerTextDraw(playerid, 87.000000, 274.000000, "CHECKPOINTS_RESTANTES:");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][20], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][20], 0.170833, 0.649999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][20], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][20], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][20], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][20], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][20], -116);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][20], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][20], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][20], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][20], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][20], false);

	textPlacarIlegal[playerid][21] = CreatePlayerTextDraw(playerid, 87.000000, 284.000000, "(0/25)");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][21], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][21], 0.170833, 0.649999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][21], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][21], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][21], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][21], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][21], -116);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][21], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][21], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][21], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][21], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][21], false);

	textPlacarIlegal[playerid][22] = CreatePlayerTextDraw(playerid, 87.000000, 299.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][22], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][22], 0.600000, 2.199999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][22], 298.500000, 78.500000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][22], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][22], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][22], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][22], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][22], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][22], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][22], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][22], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][22], false);

	textPlacarIlegal[playerid][23] = CreatePlayerTextDraw(playerid, 87.000000, 299.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][23], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][23], 0.600000, 2.199999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][23], 298.500000, 78.500000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][23], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][23], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][23], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][23], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][23], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][23], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][23], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][23], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][23], false);

	textPlacarIlegal[playerid][24] = CreatePlayerTextDraw(playerid, 87.000000, 303.000000, "ADVERSARIO:");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][24], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][24], 0.170833, 0.649999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][24], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][24], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][24], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][24], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][24], -116);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][24], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][24], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][24], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][24], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][24], false);

	textPlacarIlegal[playerid][25] = CreatePlayerTextDraw(playerid, 44.000000, 312.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][25], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][25], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][25], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][25], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][25], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][25], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][25], 255);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][25], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][25], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][25], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][25], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][25], false);

	textPlacarIlegal[playerid][26] = CreatePlayerTextDraw(playerid, 113.000000, 312.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][26], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][26], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][26], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][26], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][26], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][26], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][26], 255);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][26], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][26], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][26], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][26], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][26], false);

	textPlacarIlegal[playerid][27] = CreatePlayerTextDraw(playerid, 44.000000, 312.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][27], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][27], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][27], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][27], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][27], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][27], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][27], 1296911676);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][27], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][27], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][27], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][27], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][27], false);

	textPlacarIlegal[playerid][28] = CreatePlayerTextDraw(playerid, 113.000000, 312.000000, "ld_beat:chit");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][28], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][28], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][28], 17.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][28], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][28], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][28], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][28], 1296911676);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][28], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][28], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][28], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][28], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][28], false);

	textPlacarIlegal[playerid][29] = CreatePlayerTextDraw(playerid, 87.000000, 305.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][29], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][29], 0.600000, 2.199999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][29], 298.500000, 67.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][29], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][29], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][29], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][29], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][29], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][29], 255);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][29], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][29], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][29], false);

	textPlacarIlegal[playerid][30] = CreatePlayerTextDraw(playerid, 87.000000, 305.000000, "_");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][30], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][30], 0.600000, 2.199999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][30], 298.500000, 67.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][30], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][30], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][30], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][30], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][30], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][30], 1296911676);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][30], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][30], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][30], false);

	textPlacarIlegal[playerid][31] = CreatePlayerTextDraw(playerid, 87.000000, 313.000000, "%s", PlayerName(nome));
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][31], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][31], 0.170833, 0.649999);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][31], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][31], 0);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][31], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][31], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][31], -106);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][31], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][31], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][31], false);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][31], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][31], false);

	textPlacarIlegal[playerid][32] = CreatePlayerTextDraw(playerid, 116.000000, 230.000000, "HUD:radar_flag");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][32], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][32], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][32], 13.000000, 13.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][32], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][32], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][32], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][32], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][32], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][32], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][32], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][32], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][32], false);

	textPlacarIlegal[playerid][33] = CreatePlayerTextDraw(playerid, 58.000000, 230.000000, "HUD:radar_flag");
	PlayerTextDrawFont(playerid, textPlacarIlegal[playerid][33], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textPlacarIlegal[playerid][33], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textPlacarIlegal[playerid][33], -13.000000, 13.000000);
	PlayerTextDrawSetOutline(playerid, textPlacarIlegal[playerid][33], 1);
	PlayerTextDrawSetShadow(playerid, textPlacarIlegal[playerid][33], 0);
	PlayerTextDrawAlignment(playerid, textPlacarIlegal[playerid][33], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textPlacarIlegal[playerid][33], -1);
	PlayerTextDrawBackgroundColour(playerid, textPlacarIlegal[playerid][33], 255);
	PlayerTextDrawBoxColour(playerid, textPlacarIlegal[playerid][33], 50);
	PlayerTextDrawUseBox(playerid, textPlacarIlegal[playerid][33], true);
	PlayerTextDrawSetProportional(playerid, textPlacarIlegal[playerid][33], true);
	PlayerTextDrawSetSelectable(playerid, textPlacarIlegal[playerid][33], false);

	Loop:i(0, 34)
		PlayerTextDrawShow(playerid, textPlacarIlegal[playerid][i]);

	return 1;
}

stock DestroyPlacarIlegal(playerid)
{

	if(!GetPVarInt(playerid, "IsPlacarIlegal"))
		return false;

	DeletePVar(playerid, "IsPlacarIlegal");

	Loop:i(0, 34)
		PlayerTextDrawDestroy(playerid, textPlacarIlegal[playerid][i]);

    return 1;
}

// ---------------------------------------------------------- [TextDraws dos Velocimetros] ---------------------------------------------------------- //

stock CreateVelocimetro(playerid)
{
	if(GetPVarInt(playerid, "IsVelocimetro"))
		return false;

	SetPVarInt(playerid, "IsVelocimetro", true);

	textVelocimetroPlayer[playerid][0] = CreatePlayerTextDraw(playerid,615.000000, 359.000000, "Nenhum");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer[playerid][0], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer[playerid][0], 0);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer[playerid][0], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer[playerid][0], 0.330000, 1.299999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer[playerid][0], -156);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer[playerid][0], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer[playerid][0], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer[playerid][0], true);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer[playerid][0], false);

    textVelocimetroPlayer[playerid][1] = CreatePlayerTextDraw(playerid,615.000000, 375.000000, "000 km/h");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer[playerid][1], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer[playerid][1], 0);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer[playerid][1], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer[playerid][1], 0.250000, 1.299999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer[playerid][1], -156);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer[playerid][1], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer[playerid][1], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer[playerid][1], true);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer[playerid][1], false);

    textVelocimetroPlayer[playerid][2] = CreatePlayerTextDraw(playerid,615.000000, 389.000000, "0 litros");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer[playerid][2], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer[playerid][2], 0);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer[playerid][2], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer[playerid][2], 0.250000, 1.299999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer[playerid][2], -156);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer[playerid][2], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer[playerid][2], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer[playerid][2], true);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer[playerid][2], false);

    textVelocimetroPlayer[playerid][3] = CreatePlayerTextDraw(playerid,613.000000, 403.000000, "0%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer[playerid][3], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer[playerid][3], 0);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer[playerid][3], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer[playerid][3], 0.250000, 1.299999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer[playerid][3], -156);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer[playerid][3], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer[playerid][3], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer[playerid][3], true);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer[playerid][3], false);

    textVelocimetroPlayer[playerid][4] = CreatePlayerTextDraw(playerid,615.000000, 416.000000, "0%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer[playerid][4], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer[playerid][4], 0);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer[playerid][4], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer[playerid][4], 0.250000, 1.299999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer[playerid][4], -156);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer[playerid][4], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer[playerid][4], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer[playerid][4], true);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer[playerid][4], false);

	Loop:i(0, 5)
		PlayerTextDrawShow(playerid, textVelocimetroPlayer[playerid][i]);

	return 1;
}

stock DestroyVelocimetro(playerid)
{

	if(!GetPVarInt(playerid, "IsVelocimetro"))
		return false;

	DeletePVar(playerid, "IsVelocimetro");

	Loop:i(0, 5)
		PlayerTextDrawDestroy(playerid, textVelocimetroPlayer[playerid][i]);

    return 1;
}

stock CreateVelocimetro2(playerid)
{
	if(GetPVarInt(playerid, "IsVelocimetro2"))
		return false;

	SetPVarInt(playerid, "IsVelocimetro2", true);

	textVelocimetroPlayer2[playerid][0] = CreatePlayerTextDraw(playerid, 142.000, 329.000, "~g~0");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer2[playerid][0], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer2[playerid][0], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer2[playerid][0], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer2[playerid][0], 0.470, 1.800);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer2[playerid][0], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer2[playerid][0], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer2[playerid][0], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer2[playerid][0], true);
	PlayerTextDrawBoxColour(playerid ,textVelocimetroPlayer2[playerid][0], 0x80808080);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer2[playerid][0], false);

    textVelocimetroPlayer2[playerid][1] = CreatePlayerTextDraw(playerid, 187.000, 327.000, "~w~KM/h");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer2[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer2[playerid][1], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer2[playerid][1], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer2[playerid][1], 0.490, 2.200);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer2[playerid][1], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer2[playerid][1], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer2[playerid][1], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer2[playerid][1], false);
	PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer2[playerid][1], 0x80808080);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer2[playerid][1], false);

    textVelocimetroPlayer2[playerid][2] = CreatePlayerTextDraw(playerid,138.000, 369.000, "Blindagem: ~w~0%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer2[playerid][2], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer2[playerid][2], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer2[playerid][2], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer2[playerid][2], 0.280, 1.000);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer2[playerid][2], 0xFFFFFFD8);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer2[playerid][2], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer2[playerid][2], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer2[playerid][2], true);
	PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer2[playerid][2], 0x80808080);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer2[playerid][2], false);

    textVelocimetroPlayer2[playerid][3] = CreatePlayerTextDraw(playerid,138.000, 378.000, "Lataria: ~w~0%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer2[playerid][3], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer2[playerid][3], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer2[playerid][3], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer2[playerid][3], 0.280, 1.100);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer2[playerid][3], 0xFFFFFFD8);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer2[playerid][3], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer2[playerid][3], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer2[playerid][3], true);
	PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer2[playerid][3], 0x80808080);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer2[playerid][3], false);

    textVelocimetroPlayer2[playerid][4] = CreatePlayerTextDraw(playerid,138.000, 360.000, "Combustivel: ~w~100%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer2[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer2[playerid][4], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer2[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer2[playerid][4], 0.280, 1.100);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer2[playerid][4], 0xFFFFFFD8);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer2[playerid][4], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer2[playerid][4], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer2[playerid][4], true);
	PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer2[playerid][4], 0x80808080);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer2[playerid][4], false);

    textVelocimetroPlayer2[playerid][5] = CreatePlayerTextDraw(playerid,145.000, 402.000, "~p~Nenhum");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer2[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer2[playerid][5], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer2[playerid][5], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer2[playerid][5], 0.280, 1.400);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer2[playerid][5], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer2[playerid][5], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer2[playerid][5], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer2[playerid][5], true);
	PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer2[playerid][5], 0x80808080);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer2[playerid][5], false);

	Loop:i(0, 6)
		PlayerTextDrawShow(playerid, textVelocimetroPlayer2[playerid][i]);

	return 1;
}

stock DestroyVelocimetro2(playerid)
{

	if(!GetPVarInt(playerid, "IsVelocimetro2"))
		return false;

	DeletePVar(playerid, "IsVelocimetro2");

	Loop:i(0, 6)
		PlayerTextDrawDestroy(playerid, textVelocimetroPlayer2[playerid][i]);

    return 1;
}

stock CreateVelocimetro3(playerid)
{
	if(GetPVarInt(playerid, "IsVelocimetro3"))
		return false;

	SetPVarInt(playerid, "IsVelocimetro3", true);

	textVelocimetroPlayer3[playerid][0] = CreatePlayerTextDraw(playerid, 211.000000, 301.000000, "Imagem do veiculo");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer3[playerid][0], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer3[playerid][0], 0x00000000);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer3[playerid][0], TEXT_DRAW_FONT_MODEL_PREVIEW);
    PlayerTextDrawTextSize(playerid, textVelocimetroPlayer3[playerid][0], 50.000000, 60.000000);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer3[playerid][0], 0.449999, 1.100000);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer3[playerid][0], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer3[playerid][0], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer3[playerid][0], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer3[playerid][0], true);
	PlayerTextDrawBoxColour(playerid ,textVelocimetroPlayer3[playerid][0], 0x000000FF);
    PlayerTextDrawSetSelectable(playerid, textVelocimetroPlayer3[playerid][0], false);
	PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer3[playerid][0], 0);
	PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer3[playerid][0], -16.000000, 0.000000, -55.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, textVelocimetroPlayer3[playerid][0], 65535, 65535);

    textVelocimetroPlayer3[playerid][1] = CreatePlayerTextDraw(playerid, 151.000000, 331.000000, "Nenhum");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer3[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer3[playerid][1], 0x00000099);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer3[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer3[playerid][1], 0.259999, 1.399999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer3[playerid][1], 0xFFFFFFAA);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer3[playerid][1], 1);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer3[playerid][1], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer3[playerid][1], 2);

    textVelocimetroPlayer3[playerid][2] = CreatePlayerTextDraw(playerid, 150.000000, 348.000000, "0");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer3[playerid][2], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer3[playerid][2], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer3[playerid][2], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer3[playerid][2], 0.529999, 2.399998);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer3[playerid][2], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer3[playerid][2], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer3[playerid][2], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer3[playerid][2], false);

    textVelocimetroPlayer3[playerid][3] = CreatePlayerTextDraw(playerid, 236.000000, 362.000000, "0 Litros");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer3[playerid][3], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer3[playerid][3], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer3[playerid][3], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer3[playerid][3], 0.259999, 1.399999);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer3[playerid][3], 0xF9A005FF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer3[playerid][3], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer3[playerid][3], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer3[playerid][3], false);

    textVelocimetroPlayer3[playerid][4] = CreatePlayerTextDraw(playerid, 151.000000, 383.000000, "Lataria: 0%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer3[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer3[playerid][4], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer3[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer3[playerid][4], 0.239999, 1.000000);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer3[playerid][4], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer3[playerid][4], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer3[playerid][4], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer3[playerid][4], false);

    textVelocimetroPlayer3[playerid][5] = CreatePlayerTextDraw(playerid, 151.000000, 392.000000, "Blindagem: 0%");
    PlayerTextDrawAlignment(playerid, textVelocimetroPlayer3[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer3[playerid][5], 0x000000FF);
    PlayerTextDrawFont(playerid, textVelocimetroPlayer3[playerid][5], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer3[playerid][5], 0.239999, 1.000000);
    PlayerTextDrawColour(playerid, textVelocimetroPlayer3[playerid][5], 0xFFFFFFFF);
    PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer3[playerid][5], 0);
    PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer3[playerid][5], true);
    PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer3[playerid][5], false);

	Loop:i(0, 6)
		PlayerTextDrawShow(playerid, textVelocimetroPlayer3[playerid][i]);

	return 1;
}

stock DestroyVelocimetro3(playerid)
{

	if(!GetPVarInt(playerid, "IsVelocimetro3"))
		return false;

	DeletePVar(playerid, "IsVelocimetro3");

	Loop:i(0, 6)
		PlayerTextDrawDestroy(playerid, textVelocimetroPlayer3[playerid][i]);

    return 1;
}

stock CreateVelocimetro4(playerid)
{
	if(GetPVarInt(playerid, "IsVelocimetro4"))
		return false;

	SetPVarInt(playerid, "IsVelocimetro4", true);

	if(IsPlayerAndroid(playerid) == ANDROID)
	{
		textVelocimetroPlayer4[playerid][0] = CreatePlayerTextDraw(playerid, 145, 406.5, "D"); // Fárol
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][0], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][0], -0.13749900460243, 1);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][0], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][0], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][0], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][0], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][0], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][0], TEXT_DRAW_ALIGN_LEFT);

		textVelocimetroPlayer4[playerid][1] = CreatePlayerTextDraw(playerid, 145.5, 411.39999389648, "LD_SPAC:white"); // Fárol
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][1], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][1], 2, 0.60000002384186);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][1], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][1], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][1], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][1], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][1], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][1], true);

		textVelocimetroPlayer4[playerid][2] = CreatePlayerTextDraw(playerid, 145.5, 409.60000610352, "LD_SPAC:white"); // Fárol
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][2], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][2], 2, 0.60000002384186);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][2], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][2], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][2], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][2], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][2], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][2], true);

		textVelocimetroPlayer4[playerid][3] = CreatePlayerTextDraw(playerid, 145.5, 413, "LD_SPAC:white"); // Fárol
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][3], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][3], 2, 0.60000002384186);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][3], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][3], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][3], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][3], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][3], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][3], true);

		textVelocimetroPlayer4[playerid][4] = CreatePlayerTextDraw(playerid, 210, 390, "LD_SPAC:white"); // Em cima do velocimetro
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][4], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][4], -11, 0.5);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][4], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][4], 0x0000002E);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][4], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][4], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][4], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][4], true);

		textVelocimetroPlayer4[playerid][5] = CreatePlayerTextDraw(playerid, 157, 406.70001220703, "o"); // Portas
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][5], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][5], 0.13750000298023, 0.80000001192093);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][5], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][5], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][5], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][5], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][5], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][5], TEXT_DRAW_ALIGN_LEFT);

		textVelocimetroPlayer4[playerid][6] = CreatePlayerTextDraw(playerid, 156.60000610352, 411.5, "LD_SPAC:white"); // Portas
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][6], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][6], 4.5, 4);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][6], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][6], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][6], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][6], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][6], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][6], true);

		textVelocimetroPlayer4[playerid][7] = CreatePlayerTextDraw(playerid, 159, 404.79998779297, "previwer"); // Motor
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][7], true);
		PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer4[playerid][7], 0x00000031);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][7], 0x00000000);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][7], 22, 16);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][7], 0.60000002384186, 2);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][7], 0xFFFFFFFF);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][7], true);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][7], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][7], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][7], 0);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][7], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer4[playerid][7], 19177);
		PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer4[playerid][7], 0, -90, 0, 1);

		textVelocimetroPlayer4[playerid][8] = CreatePlayerTextDraw(playerid, 158, 396.5, "previwer"); // Motor
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][8], true);
		PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer4[playerid][8], 0x00000031);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][8], 0x00000000);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][8], 33, 32.5);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][8], 0.60000002384186, 2);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][8], 0xFFFFFFFF);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][8], true);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][8], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][8], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][8], 0);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][8], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer4[playerid][8], 19177);
		PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer4[playerid][8], 0, -90, 0, 1);

		textVelocimetroPlayer4[playerid][9] = CreatePlayerTextDraw(playerid, 170, 410.79998779297, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][9], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][9], 4, 4);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][9], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][9], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][9], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][9], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][9], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][9], true);

		textVelocimetroPlayer4[playerid][10] = CreatePlayerTextDraw(playerid, 170, 409, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][10], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][10], 4, 1);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][10], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][10], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][10], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][10], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][10], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][10], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][10], true);

		textVelocimetroPlayer4[playerid][11] = CreatePlayerTextDraw(playerid, 171.5, 410, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][11], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][11], 1, 4.5);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][11], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][11], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][11], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][11], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][11], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][11], true);

		textVelocimetroPlayer4[playerid][12] = CreatePlayerTextDraw(playerid, 175.5, 410.70001220703, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][12], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][12], 1, 4.5);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][12], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][12], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][12], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][12], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][12], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][12], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][12], true);

		textVelocimetroPlayer4[playerid][13] = CreatePlayerTextDraw(playerid, 174, 397, "0%"); // Lataria
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][13], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][13], 0.12916499376297, 0.75);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][13], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][13], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][13], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][13], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][13], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][13], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][14] = CreatePlayerTextDraw(playerid, 220, 369, "Nenhum"); // Nome do veículo
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][14], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][14], 0.1416649967432, 0.85000002384186);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][14], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][14], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][14], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][14], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][14], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][14], TEXT_DRAW_ALIGN_RIGHT);

		textVelocimetroPlayer4[playerid][15] = CreatePlayerTextDraw(playerid, 205, 390, "0"); // Velocimetro
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][15], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][15], 0.3499990105629, 1.5999970436096);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][15], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][15], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][15], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][15], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][15], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][15], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][16] = CreatePlayerTextDraw(playerid, 132, 357, "previwer"); // Modelo do veículo
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][16], true);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][16], 0x00000000);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][16], 49, 61);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][16], 0.60000002384186, 2);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][16], 0xFFFFFFFF);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][16], true);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][16], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][16], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][16], 0);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][16], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer4[playerid][16], 400);
		PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer4[playerid][16], -10, 0, -20, 1);

		textVelocimetroPlayer4[playerid][17] = CreatePlayerTextDraw(playerid, 215, 422.5, "0%"); // Quantidade de Gasolina
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][17], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][17], 0.12899500131607, 0.75);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][17], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][17], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][17], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][17], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][17], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][17], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][18] = CreatePlayerTextDraw(playerid, 204, 412, "Blindagem: 0%"); // Quantidade de Blindagem
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][18], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][18], 0.095830000936985, 0.69999802112579);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][18], 0xFFFFFF68);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][18], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][18], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][18], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][18], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][18], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][19] = CreatePlayerTextDraw(playerid, 148, 426.5, "~n~"); // Barra de Gasolina
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][19], TEXT_DRAW_FONT_1);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][19], 0.57499998807907, 0);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][19], -1);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][19], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][19], 1);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][19], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][19], true);
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][19], true);
		PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer4[playerid][19], 0xFFFFFFFF);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][19], 204, 17.5);

		textVelocimetroPlayer4[playerid][20] = CreatePlayerTextDraw(playerid, 205.500, 380.810, "00000000"); // Milhagem
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][20], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][20], 0.12916499376297, 0.75);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][20], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][20], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][20], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][20], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][20], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][20], TEXT_DRAW_ALIGN_CENTRE);
	}
	else
	{
		textVelocimetroPlayer4[playerid][0] = CreatePlayerTextDraw(playerid, 555, 406.5, "D"); // Fárol
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][0], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][0], -0.13749900460243, 1);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][0], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][0], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][0], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][0], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][0], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][0], TEXT_DRAW_ALIGN_LEFT);

		textVelocimetroPlayer4[playerid][1] = CreatePlayerTextDraw(playerid, 555.5, 411.39999389648, "LD_SPAC:white"); // Fárol
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][1], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][1], 2, 0.60000002384186);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][1], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][1], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][1], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][1], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][1], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][1], true);

		textVelocimetroPlayer4[playerid][2] = CreatePlayerTextDraw(playerid, 555.5, 409.60000610352, "LD_SPAC:white"); // Fárol
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][2], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][2], 2, 0.60000002384186);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][2], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][2], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][2], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][2], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][2], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][2], true);

		textVelocimetroPlayer4[playerid][3] = CreatePlayerTextDraw(playerid, 555.5, 413, "LD_SPAC:white"); // Fárol
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][3], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][3], 2, 0.60000002384186);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][3], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][3], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][3], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][3], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][3], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][3], true);

		textVelocimetroPlayer4[playerid][4] = CreatePlayerTextDraw(playerid, 620, 390, "LD_SPAC:white"); // Em cima do velocimetro
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][4], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][4], -11, 0.5);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][4], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][4], 0x0000002E);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][4], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][4], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][4], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][4], true);

		textVelocimetroPlayer4[playerid][5] = CreatePlayerTextDraw(playerid, 567, 406.70001220703 , "o"); // Portas
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][5], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][5], 0.13750000298023, 0.80000001192093);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][5], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][5], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][5], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][5], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][5], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][5], TEXT_DRAW_ALIGN_LEFT);

		textVelocimetroPlayer4[playerid][6] = CreatePlayerTextDraw(playerid, 566.59997558594, 411.5, "LD_SPAC:white"); // Portas
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][6], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][6], 4.5, 4);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][6], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][6], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][6], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][6], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][6], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][6], true);

		textVelocimetroPlayer4[playerid][7] = CreatePlayerTextDraw(playerid, 569, 404.79998779297, "previwer"); // Motor
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][7], true);
		PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer4[playerid][7], 0x00000031);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][7], 0x00000000);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][7], 22, 16);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][7], 0.60000002384186, 2);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][7], 0xFFFFFFFF);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][7], true);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][7], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][7], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][7], 0);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][7], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer4[playerid][7], 19177);
		PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer4[playerid][7], 0, -90, 0, 1);

		textVelocimetroPlayer4[playerid][8] = CreatePlayerTextDraw(playerid, 568, 396.5, "previwer"); // Motor
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][8], true);
		PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer4[playerid][8], 0x00000031);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][8], 0x00000000);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][8], 33, 32.5);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][8], 0.60000002384186, 2);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][8], 0xFFFFFFFF);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][8], true);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][8], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][8], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][8], 0);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][8], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer4[playerid][8], 19177);
		PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer4[playerid][8], 0, -90, 0, 1);

		textVelocimetroPlayer4[playerid][9] = CreatePlayerTextDraw(playerid, 580, 410.79998779297, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][9], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][9], 4, 4);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][9], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][9], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][9], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][9], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][9], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][9], true);

		textVelocimetroPlayer4[playerid][10] = CreatePlayerTextDraw(playerid, 580, 409, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][10], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][10], 4, 1);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][10], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][10], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][10], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][10], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][10], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][10], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][10], true);

		textVelocimetroPlayer4[playerid][11] = CreatePlayerTextDraw(playerid, 581.5, 410, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][11], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][11], 1, 4.5);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][11], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][11], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][11], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][11], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][11], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][11], true);

		textVelocimetroPlayer4[playerid][12] = CreatePlayerTextDraw(playerid, 585.5, 410.70001220703, "LD_SPAC:white"); // Motor
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][12], 0.60000002384186, 2);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][12], 1, 4.5);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][12], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][12], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][12], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][12], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][12], 0x00000000);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][12], TEXT_DRAW_FONT_SPRITE_DRAW);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][12], true);

		textVelocimetroPlayer4[playerid][13] = CreatePlayerTextDraw(playerid, 584, 397, "0%"); // Lataria
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][13], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][13], 0.12916499376297, 0.75);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][13], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][13], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][13], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][13], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][13], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][13], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][14] = CreatePlayerTextDraw(playerid, 630, 369, "Nenhum"); // Nome do veículo
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][14], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][14], 0.1416649967432, 0.85000002384186);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][14], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][14], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][14], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][14], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][14], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][14], TEXT_DRAW_ALIGN_RIGHT);

		textVelocimetroPlayer4[playerid][15] = CreatePlayerTextDraw(playerid, 615, 390, "0"); // Velocimetro
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][15], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][15], 0.3499990105629, 1.5999970436096);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][15], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][15], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][15], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][15], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][15], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][15], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][16] = CreatePlayerTextDraw(playerid, 542, 357, "previwer"); // Modelo do veículo
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][16], true);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][16], 0x00000000);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][16], 49, 61);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][16], 0.60000002384186, 2);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][16], 0xFFFFFFFF);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][16], true);
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][16], TEXT_DRAW_FONT_MODEL_PREVIEW);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][16], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][16], 0);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][16], TEXT_DRAW_ALIGN_LEFT);
		PlayerTextDrawSetPreviewModel(playerid, textVelocimetroPlayer4[playerid][16], 400);
		PlayerTextDrawSetPreviewRot(playerid, textVelocimetroPlayer4[playerid][16], -10, 0, -20, 1);

		textVelocimetroPlayer4[playerid][17] = CreatePlayerTextDraw(playerid, 625, 422.5, "0%"); // Quantidade de Gasolina
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][17], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][17], 0.12899500131607, 0.75);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][17], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][17], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][17], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][17], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][17], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][17], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][18] = CreatePlayerTextDraw(playerid, 614, 412, "Blindagem: 0%"); // Quantidade de Blindagem
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][18], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][18], 0.095830000936985, 0.69999802112579);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][18], 0xFFFFFF68);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][18], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][18], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][18], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][18], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][18], TEXT_DRAW_ALIGN_CENTRE);

		textVelocimetroPlayer4[playerid][19] = CreatePlayerTextDraw(playerid, 558, 426.5, "~n~"); // Barra de Gasolina
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][19], TEXT_DRAW_FONT_1);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][19], 0.57499998807907, 0);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][19], -1);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][19], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][19], 1);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][19], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][19], true);
		PlayerTextDrawUseBox(playerid, textVelocimetroPlayer4[playerid][19], true);
		PlayerTextDrawBoxColour(playerid, textVelocimetroPlayer4[playerid][19], 0xFFFFFFFF);
		PlayerTextDrawTextSize(playerid, textVelocimetroPlayer4[playerid][19], 614, 17.5);

		textVelocimetroPlayer4[playerid][20] = CreatePlayerTextDraw(playerid, 614.804, 380.810, "00000000"); // Milhagem
		PlayerTextDrawFont(playerid, textVelocimetroPlayer4[playerid][20], TEXT_DRAW_FONT_2);
		PlayerTextDrawLetterSize(playerid, textVelocimetroPlayer4[playerid][20], 0.12916499376297, 0.75);
		PlayerTextDrawColour(playerid, textVelocimetroPlayer4[playerid][20], 0xFFFFFFFF);
		PlayerTextDrawSetShadow(playerid, textVelocimetroPlayer4[playerid][20], false);
		PlayerTextDrawSetOutline(playerid, textVelocimetroPlayer4[playerid][20], 0);
		PlayerTextDrawBackgroundColour(playerid, textVelocimetroPlayer4[playerid][20], 255);
		PlayerTextDrawSetProportional(playerid, textVelocimetroPlayer4[playerid][20], true);
		PlayerTextDrawAlignment(playerid, textVelocimetroPlayer4[playerid][20], TEXT_DRAW_ALIGN_CENTRE);
	}

	Loop:i(0, 21)
		PlayerTextDrawShow(playerid, textVelocimetroPlayer4[playerid][i]);

	return 1;
}

stock DestroyVelocimetro4(playerid)
{

	if(!GetPVarInt(playerid, "IsVelocimetro4"))
		return false;

	DeletePVar(playerid, "IsVelocimetro4");

	Loop:i(0, 21)
		PlayerTextDrawDestroy(playerid, textVelocimetroPlayer4[playerid][i]);

    return 1;
}