new PlayerText:invBoxPlayer[MAX_PLAYERS][3];				// Convertido para destroyer
new PlayerText:invTextPlayer[MAX_PLAYERS][18];				// Convertido para destroyer
new PlayerText:invPage[MAX_PLAYERS][6];						// Convertido para destroyer
new PlayerText:invLoading[MAX_PLAYERS][8];					// Convertido para destroyer
new PlayerText:invPreview[MAX_PLAYERS][20];					// Convertido para destroyer
new PlayerText:invName[MAX_PLAYERS][20];					// Convertido para destroyer
new PlayerText:invMenu[MAX_PLAYERS][15];                   	// Convertido para destroyer
new PlayerText:invUser[MAX_PLAYERS][34];					// Convertido para destroyer
new PlayerText:invUserAccessories[MAX_PLAYERS][8];          // Convertido para destroyer
new PlayerText:invBotoes[MAX_PLAYERS][4];          			// Convertido para destroyer

#define INVALID_ITEM_ID		19479
#define MAX_SLOTS_INV       80

enum enum_InventarioInfo
{
	invSlot,    // Padrï¿½o: INVALID_ITEM_ID
	invUnit     // Padrï¿½o: 0
}

new InventarioInfo[MAX_PLAYERS][enum_InventarioInfo][MAX_SLOTS_INV],
    ItemSelecionado[MAX_PLAYERS];

enum enum_ModeloInventario
{
	invModel,
	invColor,
	invTransparency
}
new ModeloInventario[MAX_PLAYERS][enum_ModeloInventario];

new PlayerSelecionado[MAX_PLAYERS];
new NickSelecionado[MAX_PLAYERS][MAX_PLAYER_NAME];

new InventarioPagina[MAX_PLAYERS];
new InventarioAberto[MAX_PLAYERS];

new InventarioPages[MAX_PLAYERS];
new InventarioItems[MAX_PLAYERS];

new BoxAberto[MAX_PLAYERS];
new Float:DataPos[MAX_PLAYERS][3];

new MovendoInv[MAX_PLAYERS];
new CombinandoInv[MAX_PLAYERS];
new Escolhendo_Tipos:EscolhendoItem[MAX_PLAYERS];

enum Escolhendo_Tipos
{
 	ESCOLHENDO_NULL,
	ESCOLHENDO_BAU,
    ESCOLHENDO_LOJA,
    ESCOLHENDO_MALA
}

new ListaVeiculosCAIXA[] =
{
	400, 402, 403, 409,
	411, 413, 415, 417,
	418, 419, 420, 422,
	424, 426, 429, 431,
	434, 437, 438, 439,
	441, 443, 444, 445,
	448, 451, 457, 458,
	461, 462, 463, 464,
	465, 466, 468, 469,
	470, 471, 473, 474,
	475, 477, 480, 481,
	483, 486, 487, 488,
	494, 495, 496, 500,
	501, 502, 503, 504,
	506, 509, 510, 514,
	515, 521, 522, 525,
	526, 531, 533, 535,
	539, 541, 542, 543,
	545, 554, 556, 557,
	559, 560, 562, 564,
	565, 568, 571, 572,
	573, 575, 576, 578,
	579, 580, 581, 586,
	587, 588, 589, 594,
	596, 597, 598, 599,
	600, 602, 603
};

// Bolinhas do loading

new Float:invLoading_Pos[8][2] =
{
	{241.000, 395.000},
	{246.000, 397.000},
	{248.000, 402.000},
	{246.000, 407.000},
	{241.000, 409.000},
	{236.000, 407.000},
	{234.000, 402.000},
	{236.000, 397.000}
};

// Posiï¿½ï¿½o dos quadradados e textos

new Float:invPreview_Pos[20][4] =
{
// 	Box						 Text
	{205.000000, 147.000000, 206.000000, 194.000000},
	{257.000000, 147.000000, 258.000000, 194.000000},
	{309.000000, 147.000000, 310.000000, 194.000000},
	{361.000000, 147.000000, 362.000000, 194.000000},
	{413.000000, 147.000000, 414.000000, 194.000000},
	
	{205.000000, 202.000000, 206.000000, 249.000000},
	{257.000000, 202.000000, 258.000000, 249.000000},
	{309.000000, 202.000000, 310.000000, 249.000000},
	{361.000000, 202.000000, 362.000000, 249.000000},
	{413.000000, 202.000000, 414.000000, 249.000000},
	
	{205.000000, 257.000000, 206.000000, 304.000000},
	{257.000000, 257.000000, 258.000000, 304.000000},
	{309.000000, 257.000000, 310.000000, 304.000000},
	{361.000000, 257.000000, 362.000000, 304.000000},
	{413.000000, 257.000000, 414.000000, 304.000000},
	
	{205.000000, 312.000000, 206.000000, 359.000000},
	{257.000000, 312.000000, 258.000000, 359.000000},
	{309.000000, 312.000000, 310.000000, 359.000000},
	{361.000000, 312.000000, 362.000000, 359.000000},
	{413.000000, 312.000000, 414.000000, 359.000000}
};

new Float:invPreview_Pos_2[15][4] =
{
// 	Box						 Text
	{35.000000, 142.000000, 36.000000, 213.000000},
	{119.000000, 142.000000, 120.000000, 213.000000},
	{203.000000, 142.000000, 204.000000, 213.000000},
	{287.000000, 142.000000, 288.000000, 213.000000},
	{371.000000, 142.000000, 372.000000, 213.000000},

	{35.000000, 222.000000, 36.000000, 293.000000},
	{119.000000, 222.000000, 120.000000, 293.000000},
	{203.000000, 222.000000, 204.000000, 293.000000},
	{287.000000, 222.000000, 288.000000, 293.000000},
	{371.000000, 222.000000, 372.000000, 293.000000},

	{35.000000, 302.000000, 36.000000, 373.000000},
	{119.000000, 302.000000, 120.000000, 373.000000},
	{203.000000, 302.000000, 204.000000, 373.000000},
	{287.000000, 302.000000, 288.000000, 373.000000},
	{371.000000, 302.000000, 372.000000, 373.000000}
};

// Cores do inventï¿½rio

new InvColor[][3] =
{
	// Secundaria // Primaria // Seila
	{0x444444FF, 0xBFB356FF, 0x444444FF},
	{0x444444FF, 0x1c1f21FF, 0x444444FF},
	{0x444444FF, 0x555555FF, 0x444444FF},
	{0x444444FF, 0x2a313eFF, 0x444444FF},
	{0x444444FF, 0xBF566BFF, 0x444444FF},
	{0x444444FF, 0xBF5670FF, 0x444444FF},
	{0x444444FF, 0xBF5676FF, 0x444444FF},
	{0x444444FF, 0xBF567BFF, 0x444444FF},
	{0x444444FF, 0xBF5680FF, 0x444444FF},
	{0x444444FF, 0xBF5685FF, 0x444444FF},
	{0x444444FF, 0xBF568BFF, 0x444444FF},
	{0x444444FF, 0xBF5690FF, 0x444444FF},
	{0x444444FF, 0xBF5695FF, 0x444444FF},
	{0x444444FF, 0xBF569AFF, 0x444444FF},
	{0x444444FF, 0xBF56A0FF, 0x444444FF},
	{0x444444FF, 0xBF56A5FF, 0x444444FF},
	{0x444444FF, 0xBF56AAFF, 0x444444FF},
	{0x444444FF, 0xBF56AFFF, 0x444444FF},
	{0x444444FF, 0xBF56B5FF, 0x444444FF},
	{0x444444FF, 0xBF56BAFF, 0x444444FF},
	{0x444444FF, 0xBF56BFFF, 0x444444FF},
	{0x444444FF, 0xBA56BFFF, 0x444444FF},
	{0x444444FF, 0xB556BFFF, 0x444444FF},
	{0x444444FF, 0xAF56BFFF, 0x444444FF},
	{0x444444FF, 0xAA56BFFF, 0x444444FF},
	{0x444444FF, 0xA556BFFF, 0x444444FF},
	{0x444444FF, 0xA056BFFF, 0x444444FF},
	{0x444444FF, 0x9A56BFFF, 0x444444FF},
	{0x444444FF, 0x9556BFFF, 0x444444FF},
	{0x444444FF, 0x9056BFFF, 0x444444FF},
	{0x444444FF, 0x8B56BFFF, 0x444444FF},
	{0x444444FF, 0x8556BFFF, 0x444444FF},
	{0x444444FF, 0x8056BFFF, 0x444444FF},
	{0x444444FF, 0x7B56BFFF, 0x444444FF},
	{0x444444FF, 0x7656BFFF, 0x444444FF},
	{0x444444FF, 0x7056BFFF, 0x444444FF},
	{0x444444FF, 0x6B56BFFF, 0x444444FF},
	{0x444444FF, 0x6656BFFF, 0x444444FF},
	{0x444444FF, 0x6156BFFF, 0x444444FF},
	{0x444444FF, 0x5B56BFFF, 0x444444FF},
	{0x444444FF, 0x5656BFFF, 0x444444FF},
	{0x444444FF, 0x565BBFFF, 0x444444FF},
	{0x444444FF, 0x5661BFFF, 0x444444FF},
	{0x444444FF, 0x5666BFFF, 0x444444FF},
	{0x444444FF, 0x566BBFFF, 0x444444FF},
	{0x444444FF, 0x5670BFFF, 0x444444FF},
	{0x444444FF, 0x5676BFFF, 0x444444FF},
	{0x444444FF, 0x567BBFFF, 0x444444FF},
	{0x444444FF, 0x5680BFFF, 0x444444FF},
	{0x444444FF, 0x5685BFFF, 0x444444FF},
	{0x444444FF, 0x568BBFFF, 0x444444FF},
	{0x444444FF, 0x5690BFFF, 0x444444FF},
	{0x444444FF, 0x5695BFFF, 0x444444FF},
	{0x444444FF, 0x569ABFFF, 0x444444FF},
	{0x444444FF, 0x56A0BFFF, 0x444444FF},
	{0x444444FF, 0x56A5BFFF, 0x444444FF},
	{0x444444FF, 0x56AABFFF, 0x444444FF},
	{0x444444FF, 0x56AFBFFF, 0x444444FF},
	{0x444444FF, 0x56B5BFFF, 0x444444FF},
	{0x444444FF, 0x56BABFFF, 0x444444FF},
	{0x444444FF, 0x56BFBFFF, 0x444444FF},
	{0x444444FF, 0x56BFBAFF, 0x444444FF},
	{0x444444FF, 0x56BFB5FF, 0x444444FF},
	{0x444444FF, 0x56BFAFFF, 0x444444FF},
	{0x444444FF, 0x56BFAAFF, 0x444444FF},
	{0x444444FF, 0x56BFA5FF, 0x444444FF},
	{0x444444FF, 0x56BFA0FF, 0x444444FF},
	{0x444444FF, 0x56BF9AFF, 0x444444FF},
	{0x444444FF, 0x56BF95FF, 0x444444FF},
	{0x444444FF, 0x56BF90FF, 0x444444FF},
	{0x444444FF, 0x56BF8BFF, 0x444444FF},
	{0x444444FF, 0x56BF85FF, 0x444444FF},
	{0x444444FF, 0x56BF80FF, 0x444444FF},
	{0x444444FF, 0x56BF7BFF, 0x444444FF},
	{0x444444FF, 0x56BF76FF, 0x444444FF},
	{0x444444FF, 0x56BF70FF, 0x444444FF},
	{0x444444FF, 0x56BF6BFF, 0x444444FF},
	{0x444444FF, 0x56BF66FF, 0x444444FF},
	{0x444444FF, 0x56BF61FF, 0x444444FF},
	{0x444444FF, 0x56BF5BFF, 0x444444FF},
	{0x444444FF, 0x56BF56FF, 0x444444FF},
	{0x444444FF, 0x5BBF56FF, 0x444444FF},
	{0x444444FF, 0x61BF56FF, 0x444444FF},
	{0x444444FF, 0x66BF56FF, 0x444444FF},
	{0x444444FF, 0x6BBF56FF, 0x444444FF},
	{0x444444FF, 0x70BF56FF, 0x444444FF},
	{0x444444FF, 0x76BF56FF, 0x444444FF},
	{0x444444FF, 0x7BBF56FF, 0x444444FF},
	{0x444444FF, 0x80BF56FF, 0x444444FF},
	{0x444444FF, 0x85BF56FF, 0x444444FF},
	{0x444444FF, 0x8BBF56FF, 0x444444FF},
	{0x444444FF, 0x90BF56FF, 0x444444FF},
	{0x444444FF, 0x95BF56FF, 0x444444FF},
	{0x444444FF, 0x9ABF56FF, 0x444444FF},
	{0x444444FF, 0xA0BF56FF, 0x444444FF},
	{0x444444FF, 0xA5BF56FF, 0x444444FF},
	{0x444444FF, 0xAABF56FF, 0x444444FF},
	{0x444444FF, 0xAFBF56FF, 0x444444FF},
	{0x444444FF, 0xB5BF56FF, 0x444444FF},
	{0x444444FF, 0xBABF56FF, 0x444444FF},
	{0x444444FF, 0xBFBF56FF, 0x444444FF},
	{0x444444FF, 0xBFBA56FF, 0x444444FF},
	{0x444444FF, 0xBFB556FF, 0x444444FF},
	{0x444444FF, 0xBFAF56FF, 0x444444FF},
	{0x444444FF, 0xBFAA56FF, 0x444444FF},
	{0x444444FF, 0xBFA556FF, 0x444444FF},
	{0x444444FF, 0xBFA056FF, 0x444444FF},
	{0x444444FF, 0xBF9A56FF, 0x444444FF},
	{0x444444FF, 0xBF9556FF, 0x444444FF},
	{0x444444FF, 0xBF9056FF, 0x444444FF},
	{0x444444FF, 0xBF8B56FF, 0x444444FF},
	{0x444444FF, 0xBF8556FF, 0x444444FF},
	{0x444444FF, 0xBF8056FF, 0x444444FF},
	{0x444444FF, 0xBF7B56FF, 0x444444FF},
	{0x444444FF, 0xBF7656FF, 0x444444FF},
	{0x444444FF, 0xBF7056FF, 0x444444FF},
	{0x444444FF, 0xBF6B56FF, 0x444444FF},
	{0x444444FF, 0xBF6656FF, 0x444444FF},
	{0x444444FF, 0xBF6156FF, 0x444444FF},
    {0x444444FF, 0xBF5656FF, 0x444444FF}, // Acaba aqui
    {0x1C1F21FF, 0x1C1F21FF, 0x555555FF}, // Dark
    {0x2A313EFF, 0xE70707FF, 0x942424FF}  // Padrão
};

new InvBaseColor[][3] =
{
    {0x00000033, 0x00000033, 0x00000033},
    {0x111111FF, 0x333333FF, 0x1A1A1AFF}
};

//------------------------------------------------------------------------------

stock CreatePlayerInventory(playerid)
{
	if(GetPVarInt(playerid, "isInventoryHudVisible"))
		return false;

	SetPVarInt(playerid, "isInventoryHudVisible", true);

    new
		color = ModeloInventario[playerid][invColor], color_2 = InvColor[color][1],
		base = ModeloInventario[playerid][invTransparency], base_1 = InvBaseColor[base][0];

	switch(ModeloInventario[playerid][invModel])
	{
	    case 0:
	    {
			invTextPlayer[playerid][0] = CreatePlayerTextDraw(playerid, 468.000000, 404.700012, "invbox");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][0], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][0], 0.000000, -31.739000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][0], 200.000000, 0.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][0], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][0], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][0], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][0], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][0], 51);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][0], base_1);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][0], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][0], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][0], false);

			invTextPlayer[playerid][1] = CreatePlayerTextDraw(playerid, 205.000000, 124.000000, fmat_return("Inventario de: %s", PlayerName(playerid)));
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][1], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][1], 0.192000, 1.350000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][1], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][1], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][1], true);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][1], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][1], -741092353);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][1], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][1], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][1], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][1], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][1], false);

			invTextPlayer[playerid][2] = CreatePlayerTextDraw(playerid, 468.000000, 145.000000, "invline");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][2], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][2], 0.000000, -0.789009);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][2], 200.000000, 0.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][2], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][2], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][2], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][2], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][2], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][2], color_2);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][2], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][2], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][2], false);

			invTextPlayer[playerid][3] = CreatePlayerTextDraw(playerid, 204.000000, 383.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][3], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][3], 42.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][3], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][3], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][3], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][3], color_2);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][3], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][3], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][3], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][3], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][3], true);

			invTextPlayer[playerid][4] = CreatePlayerTextDraw(playerid, 237.000000, 387.000000, "TRADE");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][4], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][4], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][4], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][4], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][4], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][4], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][4], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][4], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][4], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][4], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][4], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][4], false);

			invTextPlayer[playerid][5] = CreatePlayerTextDraw(playerid, 422.000000, 383.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][5], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][5], 42.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][5], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][5], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][5], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][5], color_2);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][5], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][5], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][5], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][5], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][5], true);

			invTextPlayer[playerid][6] = CreatePlayerTextDraw(playerid, 458.000000, 387.000000, "FECHAR");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][6], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][6], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][6], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][6], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][6], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][6], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][6], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][6], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][6], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][6], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][6], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][6], false);

			invTextPlayer[playerid][7] = CreatePlayerTextDraw(playerid, 317.000000, 383.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][7], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][7], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][7], 42.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][7], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][7], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][7], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][7], color_2);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][7], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][7], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][7], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][7], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][7], true);

			invTextPlayer[playerid][8] = CreatePlayerTextDraw(playerid, 357.000000, 387.000000, "ORGANIZAR");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][8], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][8], 0.167499, 1.006592);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][8], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][8], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][8], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][8], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][8], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][8], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][8], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][8], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][8], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][8], false);

			invTextPlayer[playerid][9] = CreatePlayerTextDraw(playerid, 445.000000, 120.000000, "LD_BEAT:chit");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][9], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][9], 17.000000, 19.666666);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][9], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][9], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][9], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][9], 51);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][9], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][9], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][9], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][9], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][9], true);

			invTextPlayer[playerid][10] = CreatePlayerTextDraw(playerid, 456.000000, 124.699996, "C");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][10], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][10], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][10], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][10], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][10], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][10], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][10], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][10], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][10], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][10], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][10], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][10], false);

			invTextPlayer[playerid][11] = CreatePlayerTextDraw(playerid, 430.000000, 120.000000, "LD_BEAT:chit");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][11], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][11], 17.000000, 19.666666);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][11], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][11], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][11], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][11], 51);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][11], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][11], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][11], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][11], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][11], true);

			invTextPlayer[playerid][12] = CreatePlayerTextDraw(playerid, 441.000000, 124.699996, "D");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][12], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][12], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][12], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][12], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][12], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][12], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][12], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][12], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][12], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][12], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][12], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][12], false);

			invTextPlayer[playerid][13] = CreatePlayerTextDraw(playerid, 205.000000, 373.000000, "~h~");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][13], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][13], 0.645833, 0.200000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][13], 245.000000, 20.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][13], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][13], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][13], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][13], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][13], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][13], 286331391);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][13], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][13], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][13], false);

			invTextPlayer[playerid][14] = CreatePlayerTextDraw(playerid, 206.000000, 374.000000, "~h~");    // Barra de Progresso (verificar se o inventï¿½rio estï¿½ cheio)
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][14], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][14], 0.633333, 0.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][14], 244.000000, 11.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][14], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][14], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][14], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][14], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][14], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][14], color_2);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][14], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][14], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][14], false);

			invTextPlayer[playerid][15] = CreatePlayerTextDraw(playerid, 226.000000, 369.000000, "100%");   // Total que o inventï¿½rio estï¿½ cheio
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][15], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][15], 0.146166, 0.800000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][15], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][15], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][15], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][15], TEXT_DRAW_ALIGN_CENTRE);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][15], -741092353);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][15], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][15], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][15], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][15], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][15], false);

			/*invTextPlayer[playerid][16] = CreatePlayerTextDraw(playerid, 415.000000, 120.000000, "LD_BEAT:chit");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][16], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][16], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][16], 17.000000, 19.666666);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][16], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][16], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][16], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][16], 51);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][16], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][16], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][16], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][16], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][16], true);

			invTextPlayer[playerid][17] = CreatePlayerTextDraw(playerid, 426.000000, 124.699996, "P");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][17], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][17], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][17], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][17], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][17], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][17], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][17], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][17], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][17], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][17], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][17], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][17], false);*/

			invBotoes[playerid][0] = CreatePlayerTextDraw(playerid, 292.000000, 383.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invBotoes[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][0], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][0], 23.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][0], 1);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][0], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][0], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][0], color_2);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][0], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][0], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][0], true);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][0], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][0], true);

			invBotoes[playerid][1] = CreatePlayerTextDraw(playerid, 312.000000, 387.000000, "<<<");
			PlayerTextDrawFont(playerid, invBotoes[playerid][1], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][1], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][1], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][1], 0);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][1], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][1], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][1], -1);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][1], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][1], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][1], false);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][1], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][1], false);

			invBotoes[playerid][2] = CreatePlayerTextDraw(playerid, 361.000000, 383.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invBotoes[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][2], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][2], 23.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][2], 1);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][2], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][2], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][2], color_2);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][2], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][2], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][2], true);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][2], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][2], true);

			invBotoes[playerid][3] = CreatePlayerTextDraw(playerid, 382.000000, 387.000000, ">>>");
			PlayerTextDrawFont(playerid, invBotoes[playerid][3], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][3], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][3], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][3], 0);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][3], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][3], TEXT_DRAW_ALIGN_RIGHT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][3], -1);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][3], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][3], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][3], false);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][3], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][3], false);

			Loop:i(0, 4)
			{
				invPage[playerid][i] = CreatePlayerTextDraw(playerid, 318.000000 + (10.0 * i), 369.000000, "LD_BEAT:chit");
				PlayerTextDrawFont(playerid, invPage[playerid][i], TEXT_DRAW_FONT_SPRITE_DRAW);
				PlayerTextDrawLetterSize(playerid, invPage[playerid][i], 0.600000, 2.000000);
				PlayerTextDrawTextSize(playerid, invPage[playerid][i], 8.500000, 9.833333);
				PlayerTextDrawSetOutline(playerid, invPage[playerid][i], 1);
				PlayerTextDrawSetShadow(playerid, invPage[playerid][i], false);
				PlayerTextDrawAlignment(playerid, invPage[playerid][i], TEXT_DRAW_ALIGN_LEFT);
				PlayerTextDrawColour(playerid, invPage[playerid][i], (InventarioPagina[playerid]) == i + 1 ? color_2 : 0x333333FF);
				PlayerTextDrawBackgroundColour(playerid, invPage[playerid][i], 255);
				PlayerTextDrawBoxColour(playerid, invPage[playerid][i], 50);
				PlayerTextDrawUseBox(playerid, invPage[playerid][i], true);
				PlayerTextDrawSetProportional(playerid, invPage[playerid][i], true);
				PlayerTextDrawSetSelectable(playerid, invPage[playerid][i], (InventarioPagina[playerid]) == i + 1 ? false : true);
			}
			
			InventarioPages[playerid] = 4;
			InventarioItems[playerid] = 20;
		}
		case 1:
		{
			invTextPlayer[playerid][0] = CreatePlayerTextDraw(playerid, 460.799987, 404.700012, "invbox");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][0], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][0], 0.000000, -31.739000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][0], 27.600000, 0.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][0], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][0], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][0], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][0], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][0], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][0], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][0], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][0], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][0], false);

			invTextPlayer[playerid][1] = CreatePlayerTextDraw(playerid, 35.000000, 125.000000, fmat_return("Inventario de: %s", PlayerName(playerid)));
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][1], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][1], 0.192000, 1.350000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][1], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][1], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][1], true);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][1], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][1], -741092353);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][1], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][1], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][1], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][1], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][1], false);

			invTextPlayer[playerid][2] = CreatePlayerTextDraw(playerid, 460.799987, 142.000000, "invline");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][2], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][2], 0.000000, -0.539008);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][2], 27.500000, 0.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][2], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][2], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][2], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][2], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][2], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][2], color_2);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][2], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][2], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][2], false);

			invTextPlayer[playerid][3] = CreatePlayerTextDraw(playerid, 323.000000, 384.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][3], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][3], 41.500000, 15.500000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][3], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][3], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][3], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][3], color_2);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][3], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][3], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][3], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][3], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][3], true);

			invTextPlayer[playerid][4] = CreatePlayerTextDraw(playerid, 333.000000, 387.000000, "TRADE");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][4], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][4], 0.159999, 1.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][4], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][4], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][4], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][4], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][4], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][4], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][4], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][4], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][4], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][4], false);

			invTextPlayer[playerid][5] = CreatePlayerTextDraw(playerid, 413.000000, 384.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][5], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][5], 41.500000, 15.500000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][5], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][5], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][5], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][5], color_2);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][5], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][5], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][5], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][5], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][5], true);

			invTextPlayer[playerid][6] = CreatePlayerTextDraw(playerid, 421.000000, 387.000000, "FECHAR");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][6], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][6], 0.159999, 1.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][6], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][6], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][6], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][6], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][6], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][6], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][6], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][6], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][6], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][6], false);

			invTextPlayer[playerid][7] = CreatePlayerTextDraw(playerid, 368.000000, 384.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][7], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][7], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][7], 41.500000, 15.500000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][7], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][7], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][7], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][7], color_2);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][7], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][7], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][7], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][7], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][7], true);

			invTextPlayer[playerid][8] = CreatePlayerTextDraw(playerid, 370.000000, 387.000000, "ORGANIZAR");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][8], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][8], 0.159999, 1.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][8], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][8], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][8], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][8], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][8], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][8], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][8], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][8], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][8], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][8], false);

			invTextPlayer[playerid][9] = CreatePlayerTextDraw(playerid, 440.000000, 120.000000, "LD_BEAT:chit");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][9], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][9], 17.000000, 19.666666);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][9], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][9], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][9], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][9], 51);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][9], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][9], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][9], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][9], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][9], true);

			invTextPlayer[playerid][10] = CreatePlayerTextDraw(playerid, 446.000000, 124.699996, "C");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][10], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][10], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][10], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][10], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][10], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][10], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][10], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][10], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][10], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][10], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][10], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][10], false);

			invTextPlayer[playerid][11] = CreatePlayerTextDraw(playerid, 425.000000, 120.000000, "LD_BEAT:chit");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][11], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][11], 17.000000, 19.666666);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][11], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][11], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][11], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][11], 51);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][11], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][11], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][11], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][11], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][11], true);

			invTextPlayer[playerid][12] = CreatePlayerTextDraw(playerid, 431.000000, 124.699996, "D");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][12], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][12], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][12], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][12], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][12], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][12], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][12], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][12], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][12], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][12], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][12], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][12], false);

			invTextPlayer[playerid][13] = CreatePlayerTextDraw(playerid, 45.000000, 390.000000, "~h~");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][13], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][13], 0.645833, 0.200000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][13], 105.500000, 20.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][13], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][13], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][13], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][13], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][13], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][13], 286331391);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][13], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][13], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][13], false);

			invTextPlayer[playerid][14] = CreatePlayerTextDraw(playerid, 46.000000, 390.799987, "~h~");	// Barra de Progresso (verificar se o inventï¿½rio estï¿½ cheio)
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][14], TEXT_DRAW_FONT_1);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][14], 0.633333, 0.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][14], 104.500000, 20.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][14], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][14], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][14], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][14], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][14], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][14], color_2);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][14], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][14], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][14], false);

			invTextPlayer[playerid][15] = CreatePlayerTextDraw(playerid, 76.000000, 386.000000, "100.00%");	// Total que o inventï¿½rio estï¿½ cheio
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][15], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][15], 0.146165, 0.800000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][15], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][15], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][15], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][15], TEXT_DRAW_ALIGN_CENTRE);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][15], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][15], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][15], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][15], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][15], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][15], false);

			/*invTextPlayer[playerid][16] = CreatePlayerTextDraw(playerid, 410.000000, 120.000000, "LD_BEAT:chit");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][16], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][16], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][16], 17.000000, 19.666666);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][16], 1);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][16], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][16], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][16], 51);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][16], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][16], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][16], true);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][16], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][16], true);

			invTextPlayer[playerid][17] = CreatePlayerTextDraw(playerid, 416.000000, 124.699996, "G");
			PlayerTextDrawFont(playerid, invTextPlayer[playerid][17], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invTextPlayer[playerid][17], 0.188333, 1.056591);
			PlayerTextDrawTextSize(playerid, invTextPlayer[playerid][17], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invTextPlayer[playerid][17], 0);
			PlayerTextDrawSetShadow(playerid, invTextPlayer[playerid][17], false);
			PlayerTextDrawAlignment(playerid, invTextPlayer[playerid][17], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invTextPlayer[playerid][17], -1);
			PlayerTextDrawBackgroundColour(playerid, invTextPlayer[playerid][17], 255);
			PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][17], 50);
			PlayerTextDrawUseBox(playerid, invTextPlayer[playerid][17], false);
			PlayerTextDrawSetProportional(playerid, invTextPlayer[playerid][17], true);
			PlayerTextDrawSetSelectable(playerid, invTextPlayer[playerid][17], false);*/

			invBotoes[playerid][0] = CreatePlayerTextDraw(playerid, 200.000000, 386.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invBotoes[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][0], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][0], 18.500000, 13.500000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][0], 1);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][0], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][0], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][0], color_2);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][0], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][0], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][0], true);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][0], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][0], true);

			invBotoes[playerid][1] = CreatePlayerTextDraw(playerid, 202.000000, 388.000000, "<<<");
			PlayerTextDrawFont(playerid, invBotoes[playerid][1], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][1], 0.159997, 1.000000);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][1], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][1], 0);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][1], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][1], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][1], -1);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][1], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][1], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][1], false);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][1], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][1], false);

			invBotoes[playerid][2] = CreatePlayerTextDraw(playerid, 272.905, 386.000000, "LD_SPAC:white");
			PlayerTextDrawFont(playerid, invBotoes[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][2], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][2], 18.500000, 13.500000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][2], 1);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][2], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][2], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][2], color_2);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][2], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][2], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][2], true);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][2], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][2], true);

			invBotoes[playerid][3] = CreatePlayerTextDraw(playerid, 274.804, 388.000000, ">>>");
			PlayerTextDrawFont(playerid, invBotoes[playerid][3], TEXT_DRAW_FONT_2);
			PlayerTextDrawLetterSize(playerid, invBotoes[playerid][3], 0.159997, 1.000000);
			PlayerTextDrawTextSize(playerid, invBotoes[playerid][3], 400.000000, 17.000000);
			PlayerTextDrawSetOutline(playerid, invBotoes[playerid][3], 0);
			PlayerTextDrawSetShadow(playerid, invBotoes[playerid][3], false);
			PlayerTextDrawAlignment(playerid, invBotoes[playerid][3], TEXT_DRAW_ALIGN_LEFT);
			PlayerTextDrawColour(playerid, invBotoes[playerid][3], -1);
			PlayerTextDrawBackgroundColour(playerid, invBotoes[playerid][3], 255);
			PlayerTextDrawBoxColour(playerid, invBotoes[playerid][3], 50);
			PlayerTextDrawUseBox(playerid, invBotoes[playerid][3], false);
			PlayerTextDrawSetProportional(playerid, invBotoes[playerid][3], true);
			PlayerTextDrawSetSelectable(playerid, invBotoes[playerid][3], false);

			Loop:i(0, 6)
			{
				invPage[playerid][i] = CreatePlayerTextDraw(playerid, 220.000000 + (10.0 * i), 386.000000, "LD_BEAT:chit");
				PlayerTextDrawFont(playerid, invPage[playerid][i], TEXT_DRAW_FONT_SPRITE_DRAW);
				PlayerTextDrawLetterSize(playerid, invPage[playerid][i], 0.600000, 2.000000);
				PlayerTextDrawTextSize(playerid, invPage[playerid][i], 10.500000, 12.500000);
				PlayerTextDrawSetOutline(playerid, invPage[playerid][i], 0);
				PlayerTextDrawSetShadow(playerid, invPage[playerid][i], false);
				PlayerTextDrawAlignment(playerid, invPage[playerid][i], TEXT_DRAW_ALIGN_LEFT);
				PlayerTextDrawColour(playerid, invPage[playerid][i], (InventarioPagina[playerid]) == i + 1 ? color_2 : 0x333333FF);
				PlayerTextDrawBackgroundColour(playerid, invPage[playerid][i], 255);
				PlayerTextDrawBoxColour(playerid, invPage[playerid][i], 50);
				PlayerTextDrawUseBox(playerid, invPage[playerid][i], false);
				PlayerTextDrawSetProportional(playerid, invPage[playerid][i], true);
				PlayerTextDrawSetSelectable(playerid, invPage[playerid][i], (InventarioPagina[playerid]) == i + 1 ? false : true);
			}

			InventarioPages[playerid] = 5;
			InventarioItems[playerid] = 15;
		}
	}
	return 1;
}

stock DestroyPlayerInventory(playerid)
{
	if(!GetPVarInt(playerid, "isInventoryHudVisible"))
		return false;

	DeletePVar(playerid, "isInventoryHudVisible");

	switch(ModeloInventario[playerid][invModel])
	{
	    case 0:
	    {
			Loop:i(0, 18)
			{
			    if(i < InventarioPages[playerid])
			    {
			        PlayerTextDrawDestroy(playerid, invPage[playerid][i]);
				}
			    if(i < 4)
			    {
			        PlayerTextDrawDestroy(playerid, invBotoes[playerid][i]);
				}
				
				PlayerTextDrawDestroy(playerid, invTextPlayer[playerid][i]);
			}
		}
	    case 1:
	    {
			Loop:i(0, 18)
			{
			    if(i < InventarioPages[playerid])
			    {
			        PlayerTextDrawDestroy(playerid, invPage[playerid][i]);
				}
			    if(i < 4)
			    {
			        PlayerTextDrawDestroy(playerid, invBotoes[playerid][i]);
				}
				
				PlayerTextDrawDestroy(playerid, invTextPlayer[playerid][i]);
			}
		}
	}
	return 1;
}

//------------------------------------------------------------------------------

stock CreateInventoryPreviewPlayer(playerid)
{
	if(GetPVarInt(playerid, "isInventoryPreviewHudVisible"))
		return false;

	SetPVarInt(playerid, "isInventoryPreviewHudVisible", true);

    new base = ModeloInventario[playerid][invTransparency], base_2 = InvBaseColor[base][1];

	switch(ModeloInventario[playerid][invModel])
	{
	    case 0:
	    {
			Loop:i(0, 20)
			{
				invPreview[playerid][i] = CreatePlayerTextDraw(playerid, invPreview_Pos[i][0], invPreview_Pos[i][1], "playeritem");
				PlayerTextDrawFont(playerid, invPreview[playerid][i], TEXT_DRAW_FONT_MODEL_PREVIEW);
				PlayerTextDrawLetterSize(playerid, invPreview[playerid][i], 0.600000, 2.000000);
				PlayerTextDrawTextSize(playerid, invPreview[playerid][i], 50.699996, 53.647003);
				PlayerTextDrawSetOutline(playerid, invPreview[playerid][i], 1);
				PlayerTextDrawSetShadow(playerid, invPreview[playerid][i], false);
				PlayerTextDrawAlignment(playerid, invPreview[playerid][i], TEXT_DRAW_ALIGN_LEFT);
				PlayerTextDrawColour(playerid, invPreview[playerid][i], -1431655681);
				PlayerTextDrawBackgroundColour(playerid, invPreview[playerid][i], base_2);
				PlayerTextDrawBoxColour(playerid, invPreview[playerid][i], 0x00000033);
				PlayerTextDrawUseBox(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetProportional(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetSelectable(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetPreviewModel(playerid, invPreview[playerid][i], 19479);
				PlayerTextDrawSetPreviewRot(playerid, invPreview[playerid][i], -16.000, 0.000, -55.000, 1.000);

				invName[playerid][i] = CreatePlayerTextDraw(playerid, invPreview_Pos[i][2], invPreview_Pos[i][3], "itemname");
				PlayerTextDrawFont(playerid, invName[playerid][i], TEXT_DRAW_FONT_2);
				PlayerTextDrawLetterSize(playerid, invName[playerid][i], 0.100, 0.600); // 0.126498, 0.625000
				PlayerTextDrawTextSize(playerid, invName[playerid][i], 1280.000000, 1280.000000);
				PlayerTextDrawSetOutline(playerid, invName[playerid][i], 0);
				PlayerTextDrawSetShadow(playerid, invName[playerid][i], false);
				PlayerTextDrawAlignment(playerid, invName[playerid][i], TEXT_DRAW_ALIGN_LEFT);
				PlayerTextDrawColour(playerid, invName[playerid][i], 0xAAAAAAFF);
				PlayerTextDrawBackgroundColour(playerid, invName[playerid][i], -86);
				PlayerTextDrawBoxColour(playerid, invName[playerid][i], 50);
				PlayerTextDrawUseBox(playerid, invName[playerid][i], false);
				PlayerTextDrawSetProportional(playerid, invName[playerid][i], true);
				PlayerTextDrawSetSelectable(playerid, invName[playerid][i], false);
			}
		}
	    case 1:
	    {
			Loop:i(0, 15)
			{
				invPreview[playerid][i] = CreatePlayerTextDraw(playerid, invPreview_Pos_2[i][0], invPreview_Pos_2[i][1], "New Textdraw");
				PlayerTextDrawLetterSize(playerid, invPreview[playerid][i], 0.450, 1.600);
				PlayerTextDrawTextSize(playerid, invPreview[playerid][i], 83.200, 79.147);
				PlayerTextDrawColour(playerid, invPreview[playerid][i], -1);
				PlayerTextDrawSetShadow(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetOutline(playerid, invPreview[playerid][i], 0);
				PlayerTextDrawBackgroundColour(playerid, invPreview[playerid][i], 0x00000033);
				PlayerTextDrawFont(playerid, invPreview[playerid][i], TEXT_DRAW_FONT_MODEL_PREVIEW);
				PlayerTextDrawSetProportional(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetShadow(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetSelectable(playerid, invPreview[playerid][i], true);
				PlayerTextDrawSetPreviewModel(playerid, invPreview[playerid][i], 19479);
				PlayerTextDrawSetPreviewRot(playerid, invPreview[playerid][i], -16.000, 0.000, -55.000, 1.000);

				invName[playerid][i] = CreatePlayerTextDraw(playerid, invPreview_Pos_2[i][2], invPreview_Pos_2[i][3], "Skin 29 ~b~~h~1");
				PlayerTextDrawAlignment(playerid, invName[playerid][i], TEXT_DRAW_ALIGN_LEFT);
				PlayerTextDrawBackgroundColour(playerid, invName[playerid][i], 255);
				PlayerTextDrawFont(playerid, invName[playerid][i], TEXT_DRAW_FONT_1);
				PlayerTextDrawLetterSize(playerid, invName[playerid][i], 0.230, 0.800);
				PlayerTextDrawColour(playerid, invName[playerid][i], 0xFFFFFFAA);
				PlayerTextDrawBoxColour(playerid, invName[playerid][i], 0x80808080);
				PlayerTextDrawSetOutline(playerid, invName[playerid][i], 0);
				PlayerTextDrawSetProportional(playerid, invName[playerid][i], true);
				PlayerTextDrawSetShadow(playerid, invName[playerid][i], false);
				PlayerTextDrawSetSelectable(playerid, invName[playerid][i], false);
			}
		}
	}
	return 1;
}

stock DestroyInventoryPreviewPlayer(playerid)
{
	if(!GetPVarInt(playerid, "isInventoryPreviewHudVisible"))
		return false;

	DeletePVar(playerid, "isInventoryPreviewHudVisible");

 	Loop:i(0, InventarioItems[playerid])
	{
 		PlayerTextDrawDestroy(playerid, invPreview[playerid][i]);
 		PlayerTextDrawDestroy(playerid, invName[playerid][i]);
	}
	return 1;
}

//------------------------------------------------------------------------------

stock CreateInventoryPreviewUser(playerid)
{
	if(GetPVarInt(playerid, "isInventoryUserHudVisible"))
		return false;

	SetPVarInt(playerid, "isInventoryUserHudVisible", true);

    new
		color = ModeloInventario[playerid][invColor],
		color_1 = InvColor[color][0], color_2 = InvColor[color][1],
		base = ModeloInventario[playerid][invTransparency], base_1 = InvBaseColor[base][0];

	invUser[playerid][0] = CreatePlayerTextDraw(playerid, 195.000000, 404.700012, "userbox");
	PlayerTextDrawFont(playerid, invUser[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][0], 0.000000, -31.739000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][0], 27.600000, 0.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][0], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][0], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][0], base_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][0], false);

	invUser[playerid][1] = CreatePlayerTextDraw(playerid, 195.000000, 145.000000, "userline");
	PlayerTextDrawFont(playerid, invUser[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][1], 0.000000, -0.789009);
	PlayerTextDrawTextSize(playerid, invUser[playerid][1], 28.000000, 0.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][1], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][1], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][1], color_2);
	PlayerTextDrawUseBox(playerid, invUser[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][1], false);

	invUser[playerid][2] = CreatePlayerTextDraw(playerid, 33.000000, 123.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][2], 37.533893, 14.599998);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][2], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][2], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][2], true);

	invUser[playerid][3] = CreatePlayerTextDraw(playerid, 65.000000, 125.000000, "AJUDA");
	PlayerTextDrawFont(playerid, invUser[playerid][3], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][3], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][3], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][3], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][3], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][3], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][3], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][3], false);

	invUser[playerid][4] = CreatePlayerTextDraw(playerid, 74.000000, 123.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][4], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][4], 37.533893, 14.599998);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][4], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][4], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][4], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][4], true);

	invUser[playerid][5] = CreatePlayerTextDraw(playerid, 107.654, 125.000000, "RELATO");
	PlayerTextDrawFont(playerid, invUser[playerid][5], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][5], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][5], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][5], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][5], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][5], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][5], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][5], false);

	invUser[playerid][6] = CreatePlayerTextDraw(playerid, 114.000000, 123.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][6], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][6], 37.533893, 14.599998);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][6], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][6], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][6], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][6], true);

	invUser[playerid][7] = CreatePlayerTextDraw(playerid, 140.000000, 125.000000, "GPS");
	PlayerTextDrawFont(playerid, invUser[playerid][7], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][7], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][7], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][7], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][7], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][7], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][7], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][7], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][7], false);

	invUser[playerid][8] = CreatePlayerTextDraw(playerid, 154.000000, 123.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][8], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][8], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][8], 37.533893, 14.599998);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][8], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][8], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][8], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][8], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][8], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][8], true);

	invUser[playerid][9] = CreatePlayerTextDraw(playerid, 182.000000, 125.000000, "RANK");
	PlayerTextDrawFont(playerid, invUser[playerid][9], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][9], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][9], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][9], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][9], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][9], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][9], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][9], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][9], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][9], false);

	invUser[playerid][10] = CreatePlayerTextDraw(playerid, 2.000000, 143.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUser[playerid][10], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][10], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][10], 95.572662, 102.200004);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][10], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][10], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][10], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][10], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][10], 858993408);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][10], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][10], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][10], false);
	PlayerTextDrawSetPreviewModel(playerid, invUser[playerid][10], 153);
	PlayerTextDrawSetPreviewRot(playerid, invUser[playerid][10], 0.000000, 0.000000, 0.000000, 1.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUser[playerid][10], 1, 1);

	invUser[playerid][11] = CreatePlayerTextDraw(playerid, 63.000000, 219.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUser[playerid][11], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][11], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][11], 17.000000, 19.666666);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][11], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][11], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][11], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][11], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][11], 858993663);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][11], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][11], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][11], false);
	PlayerTextDrawSetPreviewModel(playerid, invUser[playerid][11], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUser[playerid][11], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUser[playerid][11], 1, 1);

	invUser[playerid][12] = CreatePlayerTextDraw(playerid, 71.000000, 240.000000, "_"); // ID da Skin
	PlayerTextDrawFont(playerid, invUser[playerid][12], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][12], 0.104629, 0.586995);
	PlayerTextDrawTextSize(playerid, invUser[playerid][12], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][12], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][12], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][12], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invUser[playerid][12], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][12], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][12], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][12], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][12], false);

	invUser[playerid][13] = CreatePlayerTextDraw(playerid, 42.000000, 186.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUser[playerid][13], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][13], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][13], 16.376846, 15.353293);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][13], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][13], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][13], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][13], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][13], 0);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][13], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][13], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][13], true);
	PlayerTextDrawSetPreviewModel(playerid, invUser[playerid][13], 1314);
	PlayerTextDrawSetPreviewRot(playerid, invUser[playerid][13], 0.000000, 0.000000, 0.000000, 0.721063);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUser[playerid][13], 1, 1);

	invUser[playerid][14] = CreatePlayerTextDraw(playerid, 80.000000, 203.000000, "Colete: 100");
	PlayerTextDrawFont(playerid, invUser[playerid][14], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][14], 0.125554, 0.704394);
	PlayerTextDrawTextSize(playerid, invUser[playerid][14], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][14], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][14], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][14], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][14], -1431655681);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][14], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][14], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][14], false);

	invUser[playerid][15] = CreatePlayerTextDraw(playerid, 80.000000, 210.000000, "Vida: 100");
	PlayerTextDrawFont(playerid, invUser[playerid][15], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][15], 0.125554, 0.704394);
	PlayerTextDrawTextSize(playerid, invUser[playerid][15], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][15], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][15], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][15], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][15], -852217089);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][15], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][15], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][15], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][15], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][15], false);

	invUser[playerid][16] = CreatePlayerTextDraw(playerid, 33.000000, 259.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][16], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][16], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][16], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][16], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][16], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][16], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][16], color_1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][16], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][16], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][16], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][16], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][16], true);

	invUser[playerid][17] = CreatePlayerTextDraw(playerid, 78.000000, 269.000000, "MENU");
	PlayerTextDrawFont(playerid, invUser[playerid][17], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][17], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][17], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][17], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][17], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][17], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][17], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][17], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][17], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][17], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][17], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][17], false);

	invUser[playerid][18] = CreatePlayerTextDraw(playerid, 115.000000, 259.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][18], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][18], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][18], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][18], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][18], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][18], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][18], color_1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][18], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][18], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][18], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][18], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][18], true);

	invUser[playerid][19] = CreatePlayerTextDraw(playerid, 183.000000, 269.000000, "CONFIGURACOES");
	PlayerTextDrawFont(playerid, invUser[playerid][19], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][19], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][19], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][19], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][19], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][19], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][19], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][19], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][19], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][19], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][19], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][19], false);

	invUser[playerid][20] = CreatePlayerTextDraw(playerid, 33.000000, 295.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][20], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][20], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][20], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][20], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][20], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][20], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][20], color_1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][20], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][20], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][20], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][20], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][20], true);

	invUser[playerid][21] = CreatePlayerTextDraw(playerid, 87.000000, 305.000000, "VEICULOS");
	PlayerTextDrawFont(playerid, invUser[playerid][21], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][21], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][21], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][21], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][21], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][21], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][21], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][21], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][21], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][21], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][21], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][21], false);

	invUser[playerid][22] = CreatePlayerTextDraw(playerid, 115.000000, 295.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][22], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][22], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][22], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][22], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][22], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][22], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][22], color_1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][22], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][22], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][22], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][22], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][22], true);

	invUser[playerid][23] = CreatePlayerTextDraw(playerid, 172.000000, 305.000000, "NEGOCIOS");
	PlayerTextDrawFont(playerid, invUser[playerid][23], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][23], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][23], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][23], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][23], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][23], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][23], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][23], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][23], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][23], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][23], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][23], false);

	invUser[playerid][24] = CreatePlayerTextDraw(playerid, 33.000000, 331.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][24], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][24], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][24], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][24], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][24], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][24], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][24], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][24], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][24], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][24], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][24], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][24], true);

	invUser[playerid][25] = CreatePlayerTextDraw(playerid, 87.000000, 341.000000, "LOJA VIP");
	PlayerTextDrawFont(playerid, invUser[playerid][25], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][25], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][25], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][25], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][25], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][25], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][25], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][25], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][25], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][25], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][25], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][25], false);

	invUser[playerid][26] = CreatePlayerTextDraw(playerid, 115.000000, 331.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][26], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][26], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][26], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][26], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][26], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][26], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][26], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][26], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][26], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][26], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][26], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][26], true);

	invUser[playerid][27] = CreatePlayerTextDraw(playerid, 168.000000, 341.000000, "FAMILIA");
	PlayerTextDrawFont(playerid, invUser[playerid][27], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][27], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][27], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][27], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][27], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][27], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][27], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][27], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][27], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][27], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][27], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][27], false);

	invUser[playerid][28] = CreatePlayerTextDraw(playerid, 33.000000, 367.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][28], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][28], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][28], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][28], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][28], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][28], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][28], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][28], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][28], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][28], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][28], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][28], true);

	invUser[playerid][29] = CreatePlayerTextDraw(playerid, 84.000000, 377.000000, "TITULOS");
	PlayerTextDrawFont(playerid, invUser[playerid][29], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][29], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][29], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][29], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][29], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][29], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][29], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][29], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][29], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][29], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][29], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][29], false);

	invUser[playerid][30] = CreatePlayerTextDraw(playerid, 115.000000, 367.000000, "LD_SPAC:white");
	PlayerTextDrawFont(playerid, invUser[playerid][30], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][30], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][30], 75.050857, 30.950008);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][30], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][30], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][30], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][30], color_2);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][30], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][30], color_1);
	PlayerTextDrawUseBox(playerid, invUser[playerid][30], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][30], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][30], true);

	invUser[playerid][31] = CreatePlayerTextDraw(playerid, 176.000000, 377.000000, "CONQUISTAS");
	PlayerTextDrawFont(playerid, invUser[playerid][31], TEXT_DRAW_FONT_2);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][31], 0.188333, 1.056591);
	PlayerTextDrawTextSize(playerid, invUser[playerid][31], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][31], 0);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][31], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][31], TEXT_DRAW_ALIGN_RIGHT);
	PlayerTextDrawColour(playerid, invUser[playerid][31], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][31], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][31], 50);
	PlayerTextDrawUseBox(playerid, invUser[playerid][31], false);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][31], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][31], false);

	invUser[playerid][32] = CreatePlayerTextDraw(playerid, 118.000000, 396.000000, "~h~");
	PlayerTextDrawFont(playerid, invUser[playerid][32], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][32], 0.000000, -0.103299);
	PlayerTextDrawTextSize(playerid, invUser[playerid][32], 187.500000, 20.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][32], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][32], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][32], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][32], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][32], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][32], 286331391);
	PlayerTextDrawUseBox(playerid, invUser[playerid][32], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][32], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][32], false);

    new Float:Calculo = (118.500000 + ((68.5 * getPlayerAchievementsCount(playerid)) / 31));

	invUser[playerid][33] = CreatePlayerTextDraw(playerid, 118.500000, 396.700012, "~h~");
	PlayerTextDrawFont(playerid, invUser[playerid][33], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invUser[playerid][33], 0.000000, -0.250000);
	PlayerTextDrawTextSize(playerid, invUser[playerid][33], Calculo, 187.000000);
	PlayerTextDrawSetOutline(playerid, invUser[playerid][33], 1);
	PlayerTextDrawSetShadow(playerid, invUser[playerid][33], false);
	PlayerTextDrawAlignment(playerid, invUser[playerid][33], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUser[playerid][33], -1);
	PlayerTextDrawBackgroundColour(playerid, invUser[playerid][33], 255);
	PlayerTextDrawBoxColour(playerid, invUser[playerid][33], color_2);
	PlayerTextDrawUseBox(playerid, invUser[playerid][33], true);
	PlayerTextDrawSetProportional(playerid, invUser[playerid][33], true);
	PlayerTextDrawSetSelectable(playerid, invUser[playerid][33], false);
	
	// Acessï¿½rios --------------------------------------------------------------
	
	invUserAccessories[playerid][0] = CreatePlayerTextDraw(playerid, 87.000000, 150.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][0], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][0], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][0], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][0], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][0], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][0], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][0], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][0], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][0], 1, 1);

	invUserAccessories[playerid][1] = CreatePlayerTextDraw(playerid, 121.000000, 150.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][1], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][1], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][1], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][1], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][1], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][1], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][1], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][1], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][1], 1, 1);

	invUserAccessories[playerid][2] = CreatePlayerTextDraw(playerid, 155.000000, 150.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][2], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][2], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][2], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][2], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][2], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][2], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][2], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][2], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][2], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][2], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][2], 1, 1);

	invUserAccessories[playerid][3] = CreatePlayerTextDraw(playerid, 87.000000, 185.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][3], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][3], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][3], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][3], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][3], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][3], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][3], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][3], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][3], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][3], 1, 1);

	invUserAccessories[playerid][4] = CreatePlayerTextDraw(playerid, 121.000000, 185.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][4], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][4], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][4], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][4], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][4], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][4], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][4], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][4], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][4], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][4], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][4], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][4], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][4], 1, 1);

	invUserAccessories[playerid][5] = CreatePlayerTextDraw(playerid, 155.000000, 185.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][5], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][5], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][5], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][5], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][5], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][5], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][5], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][5], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][5], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][5], 1, 1);

	invUserAccessories[playerid][6] = CreatePlayerTextDraw(playerid, 105.000000, 220.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][6], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][6], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][6], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][6], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][6], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][6], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][6], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][6], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][6], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][6], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][6], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][6], 1, 1);

	invUserAccessories[playerid][7] = CreatePlayerTextDraw(playerid, 139.000000, 220.000000, "TextDraw");
	PlayerTextDrawFont(playerid, invUserAccessories[playerid][7], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawLetterSize(playerid, invUserAccessories[playerid][7], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invUserAccessories[playerid][7], 31.699996, 33.647003);
	PlayerTextDrawSetOutline(playerid, invUserAccessories[playerid][7], 1);
	PlayerTextDrawSetShadow(playerid, invUserAccessories[playerid][7], false);
	PlayerTextDrawAlignment(playerid, invUserAccessories[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invUserAccessories[playerid][7], -1);
	PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][7], 0x00000033);
	PlayerTextDrawBoxColour(playerid, invUserAccessories[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, invUserAccessories[playerid][7], true);
	PlayerTextDrawSetProportional(playerid, invUserAccessories[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, invUserAccessories[playerid][7], true);
	PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][7], 1649);
	PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][7], 0.000000, 0.000000, 90.000000, 2.000000);
	PlayerTextDrawSetPreviewVehicleColours(playerid, invUserAccessories[playerid][7], 1, 1);
	return 1;
}

stock DestroyInventoryPreviewUser(playerid)
{
	if(!GetPVarInt(playerid, "isInventoryUserHudVisible"))
		return false;

	DeletePVar(playerid, "isInventoryUserHudVisible");

 	Loop:i(0, 34)
	{
	    if(i < 8)
	    {
	        PlayerTextDrawDestroy(playerid, invUserAccessories[playerid][i]);
	    }
	    
 		PlayerTextDrawDestroy(playerid, invUser[playerid][i]);
	}
	return 1;
}

//------------------------------------------------------------------------------

stock CreatePlayerInvBox(playerid)
{
	if(GetPVarInt(playerid, "isInventoryBoxHudVisible"))
		return 0;

	SetPVarInt(playerid, "isInventoryBoxHudVisible", 1);

	invBoxPlayer[playerid][0] = CreatePlayerTextDraw(playerid, 470.000, 123.000, "~n~");
	PlayerTextDrawLetterSize(playerid, invBoxPlayer[playerid][0], -0.090, 22.200);
	PlayerTextDrawTextSize(playerid, invBoxPlayer[playerid][0], 597.000, 21.000);
	PlayerTextDrawAlignment(playerid, invBoxPlayer[playerid][0], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawColour(playerid, invBoxPlayer[playerid][0], 0xFFFFFFFF);
	PlayerTextDrawUseBox(playerid, invBoxPlayer[playerid][0], true);
	PlayerTextDrawBoxColour(playerid, invBoxPlayer[playerid][0], 0x00000033);
	PlayerTextDrawSetShadow(playerid, invBoxPlayer[playerid][0], true);
	PlayerTextDrawSetOutline(playerid, invBoxPlayer[playerid][0], 0);
	PlayerTextDrawBackgroundColour(playerid, invBoxPlayer[playerid][0], 0x000000FF);
	PlayerTextDrawFont(playerid, invBoxPlayer[playerid][0], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetProportional(playerid, invBoxPlayer[playerid][0], true);

	invBoxPlayer[playerid][1] = CreatePlayerTextDraw(playerid, 471.000, 132.000, "~n~");
	PlayerTextDrawLetterSize(playerid, invBoxPlayer[playerid][1], 0.500, 1.000);
	PlayerTextDrawTextSize(playerid, invBoxPlayer[playerid][1], 125.000, 118.000);
	PlayerTextDrawAlignment(playerid, invBoxPlayer[playerid][1], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawColour(playerid, invBoxPlayer[playerid][1], 0xC8C8C8C8);
	PlayerTextDrawUseBox(playerid, invBoxPlayer[playerid][1], true);
	PlayerTextDrawBoxColour(playerid, invBoxPlayer[playerid][1], 0x00000032);
	PlayerTextDrawSetShadow(playerid, invBoxPlayer[playerid][1], true);
	PlayerTextDrawSetOutline(playerid, invBoxPlayer[playerid][1], 0);
	PlayerTextDrawBackgroundColour(playerid, invBoxPlayer[playerid][1], 0x00000032);
	PlayerTextDrawFont(playerid, invBoxPlayer[playerid][1], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetProportional(playerid, invBoxPlayer[playerid][1], true);
	PlayerTextDrawSetPreviewModel(playerid, invBoxPlayer[playerid][1], 19479);
	PlayerTextDrawSetPreviewRot(playerid, invBoxPlayer[playerid][1], DataPos[playerid][0], DataPos[playerid][1], DataPos[playerid][2], 1.000);

	invBoxPlayer[playerid][2] = CreatePlayerTextDraw(playerid, 471.000, 269.000, "Item: Nenhum~n~Unidades: 0");
	PlayerTextDrawLetterSize(playerid, invBoxPlayer[playerid][2], 0.160, 0.900);
	PlayerTextDrawAlignment(playerid, invBoxPlayer[playerid][2], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawColour(playerid, invBoxPlayer[playerid][2], 0xFFFFFF32);
	PlayerTextDrawSetShadow(playerid, invBoxPlayer[playerid][2], false);
	PlayerTextDrawSetOutline(playerid, invBoxPlayer[playerid][2], 0);
	PlayerTextDrawBackgroundColour(playerid, invBoxPlayer[playerid][2], 0x000000FF);
	PlayerTextDrawFont(playerid, invBoxPlayer[playerid][2], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetProportional(playerid, invBoxPlayer[playerid][2], true);
	return 1;
}

stock DestroyPlayerInvBox(playerid)
{
	if(!GetPVarInt(playerid, "isInventoryBoxHudVisible"))
		return false;

	DeletePVar(playerid, "isInventoryBoxHudVisible");

 	Loop:i(0, 3)
 		PlayerTextDrawDestroy(playerid, invBoxPlayer[playerid][i]);
	return 1;
}

//------------------------------------------------------------------------------

stock CreateInventoryBoxPlayer(playerid, index)
{
	if(GetPVarInt(playerid, "isInventoryBox2HudVisible") || index >= InventarioItems[playerid])
		return false;

	SetPVarInt(playerid, "isInventoryBox2HudVisible", 1);

	new Float:X, Float:Y;
    PlayerTextDrawGetPos(playerid, invPreview[playerid][index], X, Y);
    
	invMenu[playerid][0] = CreatePlayerTextDraw(playerid,  X - 13.8125, Y + 12.75, "particle:shad_bike");
	PlayerTextDrawFont(playerid, invMenu[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][0], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][0], 10.625000, 91.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][0], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][0], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][0], 112);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][0], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][0], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][0], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][0], false);

	invMenu[playerid][1] = CreatePlayerTextDraw(playerid, X + 28.6875, Y + 12.75, "particle:shad_bike");
	PlayerTextDrawFont(playerid, invMenu[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][1], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][1], 10.625000, 91.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][1], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][1], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][1], 112);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][1], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][1], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][1], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][1], false);

	invMenu[playerid][2] = CreatePlayerTextDraw(playerid, X + 35.299987, Y + 14.25, "usebox");
	PlayerTextDrawFont(playerid, invMenu[playerid][2], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][2], 0.000000, 9.579825);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][2], X - 10, 38.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][2], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][2], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][2], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][2], -1);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][2], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][2], 170);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][2], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][2], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][2], false);

	invMenu[playerid][3] = CreatePlayerTextDraw(playerid, X - 7.25, Y + 14, "LD_SPAC:WHITE");
	PlayerTextDrawFont(playerid, invMenu[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][3], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][3], 40.000000, 13.333333);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][3], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][3], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][3], 858993663);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][3], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][3], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][3], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][3], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][3], true);

	invMenu[playerid][4] = CreatePlayerTextDraw(playerid, X + 12.75, Y + 16.572998, "USAR");
	PlayerTextDrawFont(playerid, invMenu[playerid][4], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][4], 0.159033, 0.818732);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][4], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][4], 0);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][4], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][4], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invMenu[playerid][4], -858993409);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][4], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][4], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][4], false);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][4], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][4], false);

	invMenu[playerid][5] = CreatePlayerTextDraw(playerid, X - 7.25, Y + 28.583344, "LD_SPAC:WHITE");
	PlayerTextDrawFont(playerid, invMenu[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][5], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][5], 40.000000, 13.333333);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][5], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][5], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][5], 858993663);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][5], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][5], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][5], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][5], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][5], true);

	invMenu[playerid][6] = CreatePlayerTextDraw(playerid,  X + 12.75, Y + 31.156342, "JUNTAR");
	PlayerTextDrawFont(playerid, invMenu[playerid][6], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][6], 0.159033, 0.818732);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][6], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][6], 0);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][6], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][6], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invMenu[playerid][6], -858993409);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][6], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][6], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][6], false);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][6], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][6], false);

	invMenu[playerid][7] = CreatePlayerTextDraw(playerid, X - 7.25, Y + 43.166657, "LD_SPAC:WHITE");
	PlayerTextDrawFont(playerid, invMenu[playerid][7], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][7], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][7], 40.000000, 13.333333);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][7], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][7], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][7], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][7], 858993663);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][7], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][7], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][7], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][7], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][7], true);

	invMenu[playerid][8] = CreatePlayerTextDraw(playerid, X + 12.75, Y + 45.739655, "MOVER");
	PlayerTextDrawFont(playerid, invMenu[playerid][8], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][8], 0.159033, 0.818732);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][8], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][8], 0);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][8], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][8], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invMenu[playerid][8], -858993409);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][8], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][8], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][8], false);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][8], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][8], false);

	invMenu[playerid][9] = CreatePlayerTextDraw(playerid, X - 7.25, Y + 57.75, "LD_SPAC:WHITE");
	PlayerTextDrawFont(playerid, invMenu[playerid][9], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][9], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][9], 40.000000, 13.333333);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][9], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][9], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][9], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][9], 858993663);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][9], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][9], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][9], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][9], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][9], true);

	invMenu[playerid][10] = CreatePlayerTextDraw(playerid, X + 12.75, Y + 60.322998, "SEPARAR");
	PlayerTextDrawFont(playerid, invMenu[playerid][10], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][10], 0.159033, 0.818732);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][10], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][10], 0);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][10], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][10], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invMenu[playerid][10], -858993409);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][10], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][10], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][10], false);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][10], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][10], false);

	invMenu[playerid][11] = CreatePlayerTextDraw(playerid, X - 7.25, Y + 72.333343, "LD_SPAC:WHITE");
	PlayerTextDrawFont(playerid, invMenu[playerid][11], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][11], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][11], 40.000000, 13.333333);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][11], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][11], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][11], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][11], 858993663);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][11], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][11], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][11], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][11], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][11], true);

	invMenu[playerid][12] = CreatePlayerTextDraw(playerid, X + 12.75, Y + 74.906341, "DROPAR");
	PlayerTextDrawFont(playerid, invMenu[playerid][12], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][12], 0.159033, 0.818732);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][12], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][12], 0);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][12], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][12], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invMenu[playerid][12], -858993409);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][12], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][12], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][12], false);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][12], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][12], false);

	invMenu[playerid][13] = CreatePlayerTextDraw(playerid, X - 7.25, Y + 86.916686, "LD_SPAC:WHITE");
	PlayerTextDrawFont(playerid, invMenu[playerid][13], TEXT_DRAW_FONT_SPRITE_DRAW);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][13], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][13], 40.000000, 13.333333);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][13], 1);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][13], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][13], TEXT_DRAW_ALIGN_LEFT);
	PlayerTextDrawColour(playerid, invMenu[playerid][13], -1539424513);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][13], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][13], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][13], true);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][13], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][13], true);

	invMenu[playerid][14] = CreatePlayerTextDraw(playerid, X + 12.75, Y + 89.489684, "FECHAR");
	PlayerTextDrawFont(playerid, invMenu[playerid][14], TEXT_DRAW_FONT_1);
	PlayerTextDrawLetterSize(playerid, invMenu[playerid][14], 0.159033, 0.818732);
	PlayerTextDrawTextSize(playerid, invMenu[playerid][14], 400.000000, 17.000000);
	PlayerTextDrawSetOutline(playerid, invMenu[playerid][14], 0);
	PlayerTextDrawSetShadow(playerid, invMenu[playerid][14], false);
	PlayerTextDrawAlignment(playerid, invMenu[playerid][14], TEXT_DRAW_ALIGN_CENTRE);
	PlayerTextDrawColour(playerid, invMenu[playerid][14], -858993409);
	PlayerTextDrawBackgroundColour(playerid, invMenu[playerid][14], 255);
	PlayerTextDrawBoxColour(playerid, invMenu[playerid][14], 50);
	PlayerTextDrawUseBox(playerid, invMenu[playerid][14], false);
	PlayerTextDrawSetProportional(playerid, invMenu[playerid][14], true);
	PlayerTextDrawSetSelectable(playerid, invMenu[playerid][14], false);

 	Loop:i(0, 15)
 		PlayerTextDrawShow(playerid, invMenu[playerid][i]);
	return 1;
}

stock DestroyInventoryBoxPlayer(playerid)
{
	if(!GetPVarInt(playerid, "isInventoryBox2HudVisible"))
		return false;

	DeletePVar(playerid, "isInventoryBox2HudVisible");
	
 	Loop:i(0, 15)
 		PlayerTextDrawDestroy(playerid, invMenu[playerid][i]);
	return 1;
}

//------------------------------------------------------------------------------

stock GetInvPageIndex(playerid)
{
    new inv_index;

	switch(ModeloInventario[playerid][invModel])
	{
	    case 0:
	    {
			switch(InventarioPagina[playerid])
			{
			    case 1: inv_index = 0;
			    case 2: inv_index = 20;
			    case 3: inv_index = 40;
			    case 4: inv_index = 60;
			}
	    }
	    case 1:
	    {
			switch(InventarioPagina[playerid])
			{
			    case 1: inv_index = 0;
			    case 2: inv_index = 15;
			    case 3: inv_index = 30;
			    case 4: inv_index = 45;
			    case 5: inv_index = 60;
			}
	    }
	}
	return inv_index;
}

stock UpdateAccessorySlot(playerid, slot)
{
    if(AcessorioInfo[playerid][slot][accID] == 0)
    {
        PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][slot], 1649);
        PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][slot], 0.0, 0.0, 90.0, 2.0);
    }
    else
    {
        PlayerTextDrawSetPreviewModel(playerid, invUserAccessories[playerid][slot], AcessorioInfo[playerid][slot][accModelid]);
        PlayerTextDrawSetPreviewRot(playerid, invUserAccessories[playerid][slot], -16.000, 0.000, -55.000, 1.000);

        if(AcessorioInfo[playerid][slot][accHidden])
        {
            PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][slot], 0x00000033);
        }
        else
        {
            PlayerTextDrawBackgroundColour(playerid, invUserAccessories[playerid][slot], 858993663);
        }
    }
    
    PlayerTextDrawShow(playerid, invUserAccessories[playerid][slot]);
	return 1;
}

stock ChangeInvColor(playerid, color)
{
	if(!InventarioAberto[playerid])
	    return 0;

    new color_1 = InvColor[color][0], color_2 = InvColor[color][1];

	PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][2], color_2);
	PlayerTextDrawColour(playerid, invTextPlayer[playerid][3], color_2);
	PlayerTextDrawColour(playerid, invTextPlayer[playerid][5], color_2);
	PlayerTextDrawColour(playerid, invTextPlayer[playerid][7], color_2);
	PlayerTextDrawBoxColour(playerid, invTextPlayer[playerid][14], color_2);
	PlayerTextDrawShow(playerid, invTextPlayer[playerid][2]);
	PlayerTextDrawShow(playerid, invTextPlayer[playerid][3]);
	PlayerTextDrawShow(playerid, invTextPlayer[playerid][5]);
	PlayerTextDrawShow(playerid, invTextPlayer[playerid][7]);
	PlayerTextDrawShow(playerid, invTextPlayer[playerid][14]);

	PlayerTextDrawColour(playerid, invBotoes[playerid][0], color_2);
	PlayerTextDrawColour(playerid, invBotoes[playerid][2], color_2);
	PlayerTextDrawShow(playerid, invBotoes[playerid][0]);
	PlayerTextDrawShow(playerid, invBotoes[playerid][2]);
	
	PlayerTextDrawColour(playerid, invPage[playerid][InventarioPagina[playerid] - 1], color_2);
	PlayerTextDrawShow(playerid, invPage[playerid][InventarioPagina[playerid] - 1]);

	if(GetPVarInt(playerid, "isInventoryUserHudVisible"))
	{
		PlayerTextDrawBoxColour(playerid, invUser[playerid][1], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][2], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][4], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][6], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][8], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][16], color_1);
		PlayerTextDrawColour(playerid, invUser[playerid][18], color_1);
		PlayerTextDrawColour(playerid, invUser[playerid][20], color_1);
		PlayerTextDrawColour(playerid, invUser[playerid][22], color_1);
		PlayerTextDrawColour(playerid, invUser[playerid][24], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][26], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][28], color_2);
		PlayerTextDrawColour(playerid, invUser[playerid][30], color_2);
		PlayerTextDrawBoxColour(playerid, invUser[playerid][33], color_2);

		PlayerTextDrawShow(playerid, invUser[playerid][1]);
		PlayerTextDrawShow(playerid, invUser[playerid][2]);
		PlayerTextDrawShow(playerid, invUser[playerid][4]);
		PlayerTextDrawShow(playerid, invUser[playerid][6]);
		PlayerTextDrawShow(playerid, invUser[playerid][8]);
		PlayerTextDrawShow(playerid, invUser[playerid][16]);
		PlayerTextDrawShow(playerid, invUser[playerid][18]);
		PlayerTextDrawShow(playerid, invUser[playerid][20]);
		PlayerTextDrawShow(playerid, invUser[playerid][22]);
		PlayerTextDrawShow(playerid, invUser[playerid][24]);
		PlayerTextDrawShow(playerid, invUser[playerid][26]);
		PlayerTextDrawShow(playerid, invUser[playerid][28]);
		PlayerTextDrawShow(playerid, invUser[playerid][30]);
		PlayerTextDrawShow(playerid, invUser[playerid][33]);
	}
	return 1;
}

stock UpdateInvSkin(playerid)
{
	if(!GetPVarInt(playerid, "isInventoryUserHudVisible"))
	    return 0;

	new skin = GetPlayerSkin(playerid);
	
    PlayerTextDrawSetPreviewModel(playerid, invUser[playerid][10], skin);
    PlayerTextDrawShow(playerid, invUser[playerid][10]);
    
    if(skin == 23 || skin == 41 || skin == 289)
    {
        PlayerTextDrawSetPreviewModel(playerid, invUser[playerid][11], 1649);
        PlayerTextDrawSetPreviewRot(playerid, invUser[playerid][11], 0.000000, 0.000000, 90.000000, 2.000000);
        PlayerTextDrawSetSelectable(playerid, invUser[playerid][11], false);

        PlayerTextDrawSetString(playerid, invUser[playerid][12], "_");
    }
    else
     {
        PlayerTextDrawSetPreviewModel(playerid, invUser[playerid][11], 2386);
        PlayerTextDrawSetPreviewRot(playerid, invUser[playerid][11], 346.0, 0.0, 129.0, 0.900000);
        PlayerTextDrawSetSelectable(playerid, invUser[playerid][11], true);

        PlayerTextDrawSetString(playerid, invUser[playerid][12], fmat_return("ID: %d", skin));
    }

	if(ItemSelecionado[playerid] != -1 && (InventarioInfo[playerid][invSlot][ItemSelecionado[playerid]] > -1 && InventarioInfo[playerid][invSlot][ItemSelecionado[playerid]] < 312))
	{
	    PlayerTextDrawBackgroundColour(playerid, invUser[playerid][11], 0xD57272FF);
	}
	else
	{
	    PlayerTextDrawBackgroundColour(playerid, invUser[playerid][11], 0x333333FF);
	}
	
    PlayerTextDrawShow(playerid, invUser[playerid][11]);
    return 1;
}

stock TurnInventoryPage(playerid, bool:next)
{
	new color = InvColor[ModeloInventario[playerid][invColor]][1];

    PlayerTextDrawSetSelectable(playerid, invPage[playerid][InventarioPagina[playerid] - 1], true);
	PlayerTextDrawColour(playerid, invPage[playerid][InventarioPagina[playerid] - 1], 0x333333FF);
    PlayerTextDrawShow(playerid, invPage[playerid][InventarioPagina[playerid] - 1]);

    if(next)
		++InventarioPagina[playerid];
	else
		--InventarioPagina[playerid];
    AtualizarInventario(playerid);

    PlayerTextDrawSetSelectable(playerid, invPage[playerid][InventarioPagina[playerid] - 1], false);
	PlayerTextDrawColour(playerid, invPage[playerid][InventarioPagina[playerid] - 1], color);
    PlayerTextDrawShow(playerid, invPage[playerid][InventarioPagina[playerid] - 1]);

    PlayerPlaySound(playerid, 6801, 0.0, 0.0, 0.0);
	return 1;
}

stock GetVehicleFromInventoryColor(playerid)
{
	return ConfigInfo[playerid][cInventarioCor] == 0 ? -1 : ConfigInfo[playerid][cInventarioCor];
}

stock IsInventoryVehicle(vehicleid)
{
	if((vehicleid > 399 && vehicleid < 612) || (vehicleid > 611 && vehicleid < 824))
	    return 1;

	return 0;
}

Float:AtualizarPos(item, position)
{
	if(position == POS_X)                                                                      		// Posiï¿½ï¿½o X
	{
		if(item > -1 && item < 312) return -16.000; 												// Skins
		else if((item > 399 && item < 612) || (item > 611 && item < 824)) return -6.000;   			// Veï¿½culos de inventï¿½rio
		else if(item == 1654 || item == 19273 || item == 1252 || item == 1073) return -16.000;		// Itens derivados
		else if(item == 370 || item == 2226) return -6.000;                                         // Itens derivados
		else if(item == 980) return -10.000;                                                        // Portï¿½o
		else if(item == 330) return -16.000;                                                        // Radinho
		else if(item > 1852 && item < 1857) return 90.000;                                          // Fichas
		else return -16.000;                                                                        // Outro
	}
	else if(position == POS_Y)                                                                      // Posiï¿½ï¿½o Y
	{
	    return 0.000;                                                                               // Todos
	}
	else if(position == POS_Z)                                                                      // Posiï¿½ï¿½o Z
	{
	    if(item > -1 && item < 312) return -5.000;          										// Skins
		else if((item > 399 && item < 612) || (item > 611 && item < 824)) return -25.000;    		// Veï¿½culos de inventï¿½rio
		else if(item == 370) return -5.000;                 										// JetPack
		else if(item == 2226) return 180.000;               										// Rï¿½dio Portï¿½til
		else if(item == 1654) return 181.000;               										// Dinamite
		else if(item == 19273) return 176.000;              										// Decodificador
		else if(item == 1252) return -3.000;                										// CB
		else if(item == 1073) return 85.000;                										// Estepe
		else if(item == 980) return -0.000;                 										// Portï¿½o
		else if(item == 330) return 5.000;                                                          // Radinho
 		else if(item > 1852 && item < 1857) return 0.000;                                           // Fichas
		else return -55.000;                                										// Outro
	}
	else if(position == POS_ZOOM)                           										// Zoom
	{
	    if(item > -1 && item < 312) return 1.000;          											// Skins
		else if((item > 399 && item < 612) || (item > 611 && item < 824)) return 0.850;     		// Veï¿½culos de inventï¿½rio
		else if(item == 370) return 1.600;                 											// JetPack
		else if(item == 2226) return 1.000;               											// Rï¿½dio Portï¿½til
		else if(item == 1654) return 0.900;               											// Dinamite
		else if(item == 1073) return 1.000;                											// Estepe
		else if(item == 980) return 0.900;                 											// Portï¿½o
		else return 1.000;                                  										// Outro
	}
	return 0.000;
}
