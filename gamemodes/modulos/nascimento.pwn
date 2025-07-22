new PlayerText:textNascer[MAX_PLAYERS][23];

// Stocks

stock CreatePlayerSpawnTexts(playerid)
{
	if(GetPVarInt(playerid, "isSpawnHudVisible"))
		return false;

	SetPVarInt(playerid, "isSpawnHudVisible", true);

	textNascer[playerid][0] = CreatePlayerTextDraw(playerid, 318.000000, 151.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][0], 0.600000, 10.949999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][0], 298.500000, 249.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][0], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][0], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][0], 100);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][0], false);

	textNascer[playerid][1] = CreatePlayerTextDraw(playerid, 219.000000, 177.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][1], 0.575000, 4.849997);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][1], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][1], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][1], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][1], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][1], false);

	textNascer[playerid][2] = CreatePlayerTextDraw(playerid, 268.000000, 177.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][2], 0.575000, 4.849997);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][2], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][2], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][2], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][2], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][2], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][2], false);

	textNascer[playerid][3] = CreatePlayerTextDraw(playerid, 318.000000, 177.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][3], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][3], 0.575000, 4.849997);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][3], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][3], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][3], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][3], false);

	textNascer[playerid][4] = CreatePlayerTextDraw(playerid, 367.000000, 177.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][4], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][4], 0.575000, 4.849997);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][4], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][4], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][4], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][4], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][4], false);

	textNascer[playerid][5] = CreatePlayerTextDraw(playerid, 389.000000, 157.000000, "escolha onde vai renascer!");
	PlayerTextDrawFont(playerid, textNascer[playerid][5], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][5], 0.237500, 0.949999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][5], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][5], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][5], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][5], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textNascer[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][5], false);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][5], false);

	textNascer[playerid][6] = CreatePlayerTextDraw(playerid, 416.000000, 177.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][6], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][6], 0.575000, 4.849997);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][6], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][6], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][6], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][6], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][6], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][6], false);

	textNascer[playerid][7] = CreatePlayerTextDraw(playerid, 208.000000, 189.000000, "HUD:radar_centre");
	PlayerTextDrawFont(playerid, textNascer[playerid][7], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][7], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][7], 22.000000, 21.500000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][7], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][7], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textNascer[playerid][7], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][7], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][7], false);

	textNascer[playerid][8] = CreatePlayerTextDraw(playerid, 257.000000, 189.000000, "HUD:radar_propertyg");
	PlayerTextDrawFont(playerid, textNascer[playerid][8], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][8], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][8], 22.000000, 21.500000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][8], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][8], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textNascer[playerid][8], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][8], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][8], false);

	textNascer[playerid][9] = CreatePlayerTextDraw(playerid, 307.000000, 189.000000, "HUD:radar_propertyr");
	PlayerTextDrawFont(playerid, textNascer[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][9], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][9], 22.000000, 21.500000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][9], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][9], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][9], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textNascer[playerid][9], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][9], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][9], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][9], false);

	textNascer[playerid][10] = CreatePlayerTextDraw(playerid, 356.000000, 189.000000, "HUD:radar_locosyndicate");
	PlayerTextDrawFont(playerid, textNascer[playerid][10], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][10], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][10], 22.000000, 21.500000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][10], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][10], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][10], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textNascer[playerid][10], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][10], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][10], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][10], false);

	textNascer[playerid][11] = CreatePlayerTextDraw(playerid, 405.000000, 189.000000, "HUD:radar_modgarage");
	PlayerTextDrawFont(playerid, textNascer[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][11], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][11], 22.000000, 21.500000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][11], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][11], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][11], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textNascer[playerid][11], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][11], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][11], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][11], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][11], false);

	textNascer[playerid][12] = CreatePlayerTextDraw(playerid, 219.000000, 227.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][12], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][12], 0.575000, 1.099996);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][12], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][12], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][12], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][12], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][12], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][12], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][12], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][12], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][12], false);

	textNascer[playerid][13] = CreatePlayerTextDraw(playerid, 268.000000, 227.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][13], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][13], 0.575000, 1.099996);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][13], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][13], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][13], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][13], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][13], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][13], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][13], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][13], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][13], false);

	textNascer[playerid][14] = CreatePlayerTextDraw(playerid, 318.000000, 227.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][14], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][14], 0.575000, 1.099996);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][14], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][14], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][14], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][14], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][14], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][14], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][14], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][14], false);

	textNascer[playerid][15] = CreatePlayerTextDraw(playerid, 367.000000, 227.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][15], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][15], 0.575000, 1.099996);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][15], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][15], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][15], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][15], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][15], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][15], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][15], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][15], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][15], false);

	textNascer[playerid][16] = CreatePlayerTextDraw(playerid, 416.000000, 227.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][16], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][16], 0.575000, 1.099996);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][16], 298.500000, 41.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][16], 1);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][16], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][16], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][16], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][16], 70);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][16], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][16], false);

	textNascer[playerid][17] = CreatePlayerTextDraw(playerid, 219.000000, 228.000000, "PADRAO");
	PlayerTextDrawFont(playerid, textNascer[playerid][17], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][17], 0.191666, 0.749999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][17], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][17], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][17], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][17], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][17], -421070081);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][17], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][17], false);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][17], true);

	textNascer[playerid][18] = CreatePlayerTextDraw(playerid, 268.000000, 228.000000, "alugada");
	PlayerTextDrawFont(playerid, textNascer[playerid][18], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][18], 0.191666, 0.749999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][18], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][18], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][18], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][18], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][18], -421070081);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][18], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][18], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][18], false);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][18], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][18], true);

	textNascer[playerid][19] = CreatePlayerTextDraw(playerid, 319.000000, 228.000000, "propria");
	PlayerTextDrawFont(playerid, textNascer[playerid][19], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][19], 0.191666, 0.749999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][19], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][19], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][19], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][19], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][19], -421070081);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][19], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][19], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][19], false);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][19], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][19], true);

	textNascer[playerid][20] = CreatePlayerTextDraw(playerid, 368.000000, 228.000000, "familia");
	PlayerTextDrawFont(playerid, textNascer[playerid][20], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][20], 0.216666, 0.749999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][20], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][20], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][20], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][20], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][20], -421070081);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][20], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][20], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][20], false);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][20], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][20], true);

	textNascer[playerid][21] = CreatePlayerTextDraw(playerid, 416.000000, 228.000000, "org");
	PlayerTextDrawFont(playerid, textNascer[playerid][21], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][21], 0.200000, 0.749999);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][21], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][21], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][21], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][21], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][21], -421070081);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][21], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][21], 50);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][21], false);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][21], false);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][21], true);

	textNascer[playerid][22] = CreatePlayerTextDraw(playerid, 318.000000, 151.000000, "_");
	PlayerTextDrawFont(playerid, textNascer[playerid][22], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, textNascer[playerid][22], 0.600000, -0.000001);
	PlayerTextDrawTextSize(playerid, textNascer[playerid][22], 298.500000, 249.000000);
	PlayerTextDrawSetOutline(playerid, textNascer[playerid][22], 0);
	PlayerTextDrawSetShadow(playerid, textNascer[playerid][22], 0);
	PlayerTextDrawAlignment(playerid, textNascer[playerid][22], TEXT_DRAW_ALIGN_CENTER);
	PlayerTextDrawColour(playerid, textNascer[playerid][22], -1);
	PlayerTextDrawBackgroundColour(playerid, textNascer[playerid][22], 255);
	PlayerTextDrawBoxColour(playerid, textNascer[playerid][22], -1962934172);
	PlayerTextDrawUseBox(playerid, textNascer[playerid][22], true);
	PlayerTextDrawSetProportional(playerid, textNascer[playerid][22], true);
	PlayerTextDrawSetSelectable(playerid, textNascer[playerid][22], false);

 	Loop:i(0, 23)
 	{
 		PlayerTextDrawShow(playerid, textNascer[playerid][i]);
	}
	
	
	CancelSelectTextDraw(playerid);
	SelectTextDraw(playerid, 0xFFFFFFFF);
	return 1;
}

stock DestroyPlayerSpawnTexts(playerid)
{
	if(!GetPVarInt(playerid, "isSpawnHudVisible"))
		return false;

	DeletePVar(playerid, "isSpawnHudVisible");

 	Loop:i(0, 23)
 	{
 		PlayerTextDrawDestroy(playerid, textNascer[playerid][i]);
	}
	return 1;
}