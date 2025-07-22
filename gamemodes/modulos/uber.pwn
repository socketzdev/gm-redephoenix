new bool:telaUber[MAX_PLAYERS],
	destinoUber[MAX_PLAYERS];

////////////////////////////////////////////////////////////////////////////////

new Text:textUber_Base[2];

stock criarUber_Base()
{
	textUber_Base[0] = TextDrawCreate(250.000000, 150.000000, "box");
	TextDrawLetterSize(textUber_Base[0], 0.000000, 21.299999);
	TextDrawTextSize(textUber_Base[0], 379.333374, 0.000000);
	TextDrawAlignment(textUber_Base[0], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Base[0], -1);
	TextDrawUseBox(textUber_Base[0], true);
	TextDrawBoxColour(textUber_Base[0], -1);
	TextDrawSetShadow(textUber_Base[0], false);
	TextDrawBackgroundColour(textUber_Base[0], 255);
	TextDrawFont(textUber_Base[0], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Base[0], true);

	textUber_Base[1] = TextDrawCreate(249.699981, 132.998962, "_Uber");
	TextDrawLetterSize(textUber_Base[1], 0.276666, 1.550219);
	TextDrawTextSize(textUber_Base[1], 379.699981, 0.000000);
	TextDrawAlignment(textUber_Base[1], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Base[1], -1);
	TextDrawUseBox(textUber_Base[1], true);
	TextDrawBoxColour(textUber_Base[1], 255);
	TextDrawSetShadow(textUber_Base[1], false);
	TextDrawBackgroundColour(textUber_Base[1], 255);
	TextDrawFont(textUber_Base[1], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Base[1], true);
}

// ----------- Menu ao solicitar -----------------------------------------------

new Text:textUber_Pedir[15];

stock criarUber_Pedir()
{
	textUber_Pedir[0] = TextDrawCreate(247.666656, 151.562942, "ld_beat:chit");
	TextDrawTextSize(textUber_Pedir[0], 35.000000, 35.000000);
	TextDrawAlignment(textUber_Pedir[0], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[0], -1347440641);
	TextDrawSetShadow(textUber_Pedir[0], false);
	TextDrawBackgroundColour(textUber_Pedir[0], 255);
	TextDrawFont(textUber_Pedir[0], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[0], false);

	textUber_Pedir[1] = TextDrawCreate(264.267425, 159.496643, "box");
	TextDrawLetterSize(textUber_Pedir[1], 0.000000, 2.133332);
	TextDrawTextSize(textUber_Pedir[1], 367.000000, 0.000000);
	TextDrawAlignment(textUber_Pedir[1], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[1], -1);
	TextDrawUseBox(textUber_Pedir[1], true);
	TextDrawBoxColour(textUber_Pedir[1], -1347440641);
	TextDrawSetShadow(textUber_Pedir[1], false);
	TextDrawBackgroundColour(textUber_Pedir[1], 255);
	TextDrawFont(textUber_Pedir[1], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[1], true);

	textUber_Pedir[2] = TextDrawCreate(347.772766, 151.662948, "ld_beat:chit");
	TextDrawTextSize(textUber_Pedir[2], 35.000000, 35.000000);
	TextDrawAlignment(textUber_Pedir[2], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[2], -1347440641);
	TextDrawSetShadow(textUber_Pedir[2], false);
	TextDrawBackgroundColour(textUber_Pedir[2], 255);
	TextDrawFont(textUber_Pedir[2], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[2], false);

	textUber_Pedir[3] = TextDrawCreate(257.999938, 162.466659, "HUD:radar_qmark");
	TextDrawTextSize(textUber_Pedir[3], 11.000000, 13.000000);
	TextDrawAlignment(textUber_Pedir[3], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[3], -1);
	TextDrawSetShadow(textUber_Pedir[3], false);
	TextDrawBackgroundColour(textUber_Pedir[3], 255);
	TextDrawFont(textUber_Pedir[3], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[3], false);
	TextDrawSetSelectable(textUber_Pedir[3], true);

	textUber_Pedir[4] = TextDrawCreate(273.999938, 163.866653, "Para_onde?");
	TextDrawLetterSize(textUber_Pedir[4], 0.233000, 1.064888);
	TextDrawAlignment(textUber_Pedir[4], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[4], 1852731135);
	TextDrawSetShadow(textUber_Pedir[4], false);
	TextDrawBackgroundColour(textUber_Pedir[4], 255);
	TextDrawFont(textUber_Pedir[4], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[4], true);

	textUber_Pedir[5] = TextDrawCreate(258.000000, 195.000000, "HUD:radar_Flag");
	TextDrawTextSize(textUber_Pedir[5], 11.000000, 13.000000);
	TextDrawAlignment(textUber_Pedir[5], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[5], -1);
	TextDrawSetShadow(textUber_Pedir[5], false);
	TextDrawBackgroundColour(textUber_Pedir[5], 255);
	TextDrawFont(textUber_Pedir[5], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[5], false);
	TextDrawSetSelectable(textUber_Pedir[5], true);

	textUber_Pedir[6] = TextDrawCreate(255.000000, 214.000000, "box");
	TextDrawLetterSize(textUber_Pedir[6], 0.000000, -0.300000);
	TextDrawTextSize(textUber_Pedir[6], 374.333374, 0.000000);
	TextDrawAlignment(textUber_Pedir[6], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[6], -1);
	TextDrawUseBox(textUber_Pedir[6], true);
	TextDrawBoxColour(textUber_Pedir[6], 1852731135);
	TextDrawSetShadow(textUber_Pedir[6], false);
	TextDrawBackgroundColour(textUber_Pedir[6], -86);
	TextDrawFont(textUber_Pedir[6], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[6], true);

	textUber_Pedir[7] = TextDrawCreate(258.000000, 220.000000, "HUD:radar_Flag");
	TextDrawTextSize(textUber_Pedir[7], 11.000000, 13.000000);
	TextDrawAlignment(textUber_Pedir[7], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[7], -1);
	TextDrawSetShadow(textUber_Pedir[7], false);
	TextDrawBackgroundColour(textUber_Pedir[7], 255);
	TextDrawFont(textUber_Pedir[7], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[7], false);
	TextDrawSetSelectable(textUber_Pedir[7], true);

	textUber_Pedir[8] = TextDrawCreate(255.000000, 239.000000, "box");
	TextDrawLetterSize(textUber_Pedir[8], 0.000000, -0.300000);
	TextDrawTextSize(textUber_Pedir[8], 374.333374, 0.000000);
	TextDrawAlignment(textUber_Pedir[8], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[8], -1);
	TextDrawUseBox(textUber_Pedir[8], true);
	TextDrawBoxColour(textUber_Pedir[8], 1852731135);
	TextDrawSetShadow(textUber_Pedir[8], false);
	TextDrawBackgroundColour(textUber_Pedir[8], -86);
	TextDrawFont(textUber_Pedir[8], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[8], true);

	textUber_Pedir[9] = TextDrawCreate(258.000000, 245.000000, "HUD:radar_Flag");
	TextDrawTextSize(textUber_Pedir[9], 11.000000, 13.000000);
	TextDrawAlignment(textUber_Pedir[9], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[9], -1);
	TextDrawSetShadow(textUber_Pedir[9], false);
	TextDrawBackgroundColour(textUber_Pedir[9], 255);
	TextDrawFont(textUber_Pedir[9], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[9], false);
	TextDrawSetSelectable(textUber_Pedir[9], true);

	textUber_Pedir[10] = TextDrawCreate(255.000000, 265.000000, "box");
	TextDrawLetterSize(textUber_Pedir[10], 0.000000, -0.300000);
	TextDrawTextSize(textUber_Pedir[10], 374.333374, 0.000000);
	TextDrawAlignment(textUber_Pedir[10], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[10], -1);
	TextDrawUseBox(textUber_Pedir[10], true);
	TextDrawBoxColour(textUber_Pedir[10], 1852731135);
	TextDrawSetShadow(textUber_Pedir[10], false);
	TextDrawBackgroundColour(textUber_Pedir[10], -86);
	TextDrawFont(textUber_Pedir[10], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[10], true);

	textUber_Pedir[11] = TextDrawCreate(253.999954, 267.155456, "Sua_localizacao");
	TextDrawLetterSize(textUber_Pedir[11], 0.218000, 1.118814);
	TextDrawAlignment(textUber_Pedir[11], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[11], 170);
	TextDrawSetShadow(textUber_Pedir[11], false);
	TextDrawBackgroundColour(textUber_Pedir[11], 255);
	TextDrawFont(textUber_Pedir[11], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[11], true);

	textUber_Pedir[12] = TextDrawCreate(356.666595, 329.222351, "HUD:radar_impound");
	TextDrawTextSize(textUber_Pedir[12], 8.000000, 9.000000);
	TextDrawAlignment(textUber_Pedir[12], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[12], -1);
	TextDrawSetShadow(textUber_Pedir[12], false);
	TextDrawBackgroundColour(textUber_Pedir[12], 255);
	TextDrawFont(textUber_Pedir[12], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Pedir[12], false);

	textUber_Pedir[13] = TextDrawCreate(367.000000, 329.377777, "1-4");
	TextDrawLetterSize(textUber_Pedir[13], 0.183666, 0.986074);
	TextDrawAlignment(textUber_Pedir[13], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[13], -2139062017);
	TextDrawSetShadow(textUber_Pedir[13], false);
	TextDrawBackgroundColour(textUber_Pedir[13], 255);
	TextDrawFont(textUber_Pedir[13], TEXT_DRAW_FONT_2);
	TextDrawSetProportional(textUber_Pedir[13], true);

	textUber_Pedir[14] = TextDrawCreate(351.266540, 330.629821, "box");
	TextDrawLetterSize(textUber_Pedir[14], 0.000000, 0.866666);
	TextDrawTextSize(textUber_Pedir[14], 349.600036, 0.000000);
	TextDrawAlignment(textUber_Pedir[14], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Pedir[14], -1);
	TextDrawUseBox(textUber_Pedir[14], true);
	TextDrawBoxColour(textUber_Pedir[14], -2139062017);
	TextDrawSetShadow(textUber_Pedir[14], false);
	TextDrawBackgroundColour(textUber_Pedir[14], 255);
	TextDrawFont(textUber_Pedir[14], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Pedir[14], true);
}

// ----------- Menu ao aguardar ------------------------------------------------

new Text:textUber_Aguardar; // N�o esquecer de adicionar o bot�o: 'Cancelar uber'

stock criarUber_Aguardar()
{
	textUber_Aguardar = TextDrawCreate(314.333312, 224.429611, "Procurando_um~n~_motorista ...");
	TextDrawLetterSize(textUber_Aguardar, 0.400000, 1.600000);
	TextDrawTextSize(textUber_Aguardar, 0.000000, -18.000000);
	TextDrawAlignment(textUber_Aguardar, TEXT_DRAW_ALIGN_CENTRE);
	TextDrawColour(textUber_Aguardar, 255);
	TextDrawSetShadow(textUber_Aguardar, false);
	TextDrawBackgroundColour(textUber_Aguardar, 255);
	TextDrawFont(textUber_Aguardar, TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Aguardar, true);
}

// ----------- Menu do Uber vindo ----------------------------------------------

new Text:textUber_Aceito[2];

stock criarUber_Aceito()
{
	textUber_Aceito[0] = TextDrawCreate(254.666656, 265.340789, "ld_pool:ball");
	TextDrawTextSize(textUber_Aceito[0], 28.000000, 29.000000);
	TextDrawAlignment(textUber_Aceito[0], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Aceito[0], -2139062017);
	TextDrawSetShadow(textUber_Aceito[0], false);
	TextDrawBackgroundColour(textUber_Aceito[0], 255);
	TextDrawFont(textUber_Aceito[0], TEXT_DRAW_FONT_SPRITE_DRAW);
	TextDrawSetProportional(textUber_Aceito[0], false);

	textUber_Aceito[1] = TextDrawCreate(252.333312, 155.570327, "box");
	TextDrawLetterSize(textUber_Aceito[1], 0.000000, 10.133334);
	TextDrawTextSize(textUber_Aceito[1], 377.000000, 0.000000);
	TextDrawAlignment(textUber_Aceito[1], TEXT_DRAW_ALIGN_LEFT);
	TextDrawColour(textUber_Aceito[1], -1);
	TextDrawUseBox(textUber_Aceito[1], true);
	TextDrawBoxColour(textUber_Aceito[1], -1347440726);
	TextDrawSetShadow(textUber_Aceito[1], false);
	TextDrawBackgroundColour(textUber_Aceito[1], 255);
	TextDrawFont(textUber_Aceito[1], TEXT_DRAW_FONT_1);
	TextDrawSetProportional(textUber_Aceito[1], true);
}

// ------------------------------------------------------------------------------------------------ PLAYER TEXT DRAW ----------------------------------------------------------------------------------------------------------------------------------------//

// ----------- Base ------------------------------------------------------------

new PlayerText:textUberPlayer_Botao[MAX_PLAYERS];

stock criarUberPlayer_Botao(playerid)
{
	textUberPlayer_Botao[playerid] = CreatePlayerTextDraw(playerid, 251.999984, 330.207458, "CONFIRMAR_UBER");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Botao[playerid], 0.180000, 1.100000);
	PlayerTextDrawTextSize(playerid, textUberPlayer_Botao[playerid], 314.000000, 10.000000);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Botao[playerid], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Botao[playerid], -1);
	PlayerTextDrawUseBox(playerid, textUberPlayer_Botao[playerid], true);
	PlayerTextDrawBoxColour(playerid, textUberPlayer_Botao[playerid], 255);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Botao[playerid], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Botao[playerid], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Botao[playerid], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Botao[playerid], true);
	PlayerTextDrawSetSelectable(playerid, textUberPlayer_Botao[playerid], true);
}

// ----------- Menu ao solicitar -----------------------------------------------

new Float:playerUber[MAX_PLAYERS][3][3],
	PlayerText:textUberPlayer_Pedir[MAX_PLAYERS][9];

stock criarUberPlayer_Pedir(playerid)
{
	textUberPlayer_Pedir[playerid][0] = CreatePlayerTextDraw(playerid, 275.000000, 192.000000, "Destino");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][0], 0.233000, 1.064888);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][0], 1852731135);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][0], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][0], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][0], true);

	textUberPlayer_Pedir[playerid][1] = CreatePlayerTextDraw(playerid, 274.000000, 200.000000, "Descricao");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][1], 0.200000, 0.899999);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][1], -1347440641);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][1], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][1], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][1], true);

	textUberPlayer_Pedir[playerid][2] = CreatePlayerTextDraw(playerid, 275.000000, 217.000000, "Destino");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][2], 0.233000, 1.064888);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][2], 1852731135);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][2], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][2], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][2], true);

	textUberPlayer_Pedir[playerid][3] = CreatePlayerTextDraw(playerid, 274.000000, 225.000000, "Descricao");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][3], 0.200000, 0.899999);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][3], -1347440641);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][3], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][3], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][3], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][3], true);

	textUberPlayer_Pedir[playerid][4] = CreatePlayerTextDraw(playerid, 275.000000, 242.000000, "Destino");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][4], 0.233000, 1.064888);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][4], 1852731135);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][4], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][4], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][4], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][4], true);

	textUberPlayer_Pedir[playerid][5] = CreatePlayerTextDraw(playerid, 274.000000, 250.000000, "Descricao");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][5], 0.200000, 0.899999);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][5], -1347440641);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][5], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][5], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][5], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][5], true);

	// Localiza��o do jogador

	textUberPlayer_Pedir[playerid][6] = CreatePlayerTextDraw(playerid, 315.000000, 288.000000, "Las_Venturas");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][6], 0.389666, 2.164146);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][6], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][6], 170);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][6], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][6], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][6], TEXT_DRAW_FONT_3);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][6], true);

	textUberPlayer_Pedir[playerid][7] = CreatePlayerTextDraw(playerid, 315.733184, 307.760375, "Bairro");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][7], 0.189999, 1.100000);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][7], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][7], 170);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][7], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][7], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][7], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][7], true);

	// Ap�s escolher o destino aparecer - juntamente com o bot�o

	textUberPlayer_Pedir[playerid][8] = CreatePlayerTextDraw(playerid, 317.000000, 330.207336, "R$10.000");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Pedir[playerid][8], 0.187666, 0.961185);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Pedir[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Pedir[playerid][8], -2139062017);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Pedir[playerid][8], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Pedir[playerid][8], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Pedir[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Pedir[playerid][8], true);
}

// ----------- Menu ao Aguardar ------------------------------------------------

new PlayerText:textUberPlayer_Aguardar[MAX_PLAYERS][8];

stock criarUberPlayer_Agu(playerid)
{
	textUberPlayer_Aguardar[playerid][0] = CreatePlayerTextDraw(playerid, 314.999908, 328.962890, "LighTz_-_1.000_viagens");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][0], 0.180666, 0.911407);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][0], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][0], -1378294017);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][0], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][0], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][0], true);

	textUberPlayer_Aguardar[playerid][1] = CreatePlayerTextDraw(playerid, 328.666687, 291.214843, "DET-0000");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][1], 0.305333, 1.330370);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][1], 255);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][1], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][1], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][1], true);

	textUberPlayer_Aguardar[playerid][2] = CreatePlayerTextDraw(playerid, 377.266723, 302.559234, "Subaru");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][2], 0.255999, 1.044148);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][2], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][2], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][2], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][2], true);

	textUberPlayer_Aguardar[playerid][3] = CreatePlayerTextDraw(playerid, 243.000061, 228.837036, "Imagem do veiculo");
	PlayerTextDrawTextSize(playerid, textUberPlayer_Aguardar[playerid][3], 90.000000, 90.000000);
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][3], 0.5000, 1.0000);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][3], -1);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][3], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][3], 0x00000000);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][3], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][3], false);
	PlayerTextDrawSetPreviewModel(playerid, textUberPlayer_Aguardar[playerid][3], 560);
	PlayerTextDrawSetPreviewRot(playerid, textUberPlayer_Aguardar[playerid][3], -16.000000, 0.000000, 40.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, textUberPlayer_Aguardar[playerid][3], 1, 1);

	textUberPlayer_Aguardar[playerid][4] = CreatePlayerTextDraw(playerid, 242.000137, 257.874145, "Imagem da skin");
	PlayerTextDrawTextSize(playerid, textUberPlayer_Aguardar[playerid][4], 52.000000, 44.000000);
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][4], 0.5000, 1.0000);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][4], -1);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][4], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][4], 0x00000000);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][4], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][4], false);
	PlayerTextDrawSetPreviewModel(playerid, textUberPlayer_Aguardar[playerid][4], 240);
	PlayerTextDrawSetPreviewRot(playerid, textUberPlayer_Aguardar[playerid][4], 0.000000, 0.000000, 0.000000, 1.000000);

	textUberPlayer_Aguardar[playerid][5] = CreatePlayerTextDraw(playerid, 311.999969, 226.918518, "1123.0m_de_distancia");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][5], 0.213333, 1.023407);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][5], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][5], 255);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][5], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][5], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][5], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][5], true);

	textUberPlayer_Aguardar[playerid][6] = CreatePlayerTextDraw(playerid, 313.333221, 172.992599, "LOS_SANTOS");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][6], 0.417666, 1.873778);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][6], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][6], 255);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][6], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][6], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][6], TEXT_DRAW_FONT_3);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][6], true);

	textUberPlayer_Aguardar[playerid][7] = CreatePlayerTextDraw(playerid, 314.333312, 200.785232, "Groove_Street");
	PlayerTextDrawLetterSize(playerid, textUberPlayer_Aguardar[playerid][7], 0.276666, 1.409186);
	PlayerTextDrawAlignment(playerid, textUberPlayer_Aguardar[playerid][7], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, textUberPlayer_Aguardar[playerid][7], 255);
	PlayerTextDrawSetShadow(playerid, textUberPlayer_Aguardar[playerid][7], false);
	PlayerTextDrawBackgroundColour(playerid, textUberPlayer_Aguardar[playerid][7], 255);
	PlayerTextDrawFont(playerid, textUberPlayer_Aguardar[playerid][7], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetProportional(playerid, textUberPlayer_Aguardar[playerid][7], true);
}
