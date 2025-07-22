new bool:celularAberto[MAX_PLAYERS],
    bool:chamadaAberta[MAX_PLAYERS],
    bool:dynamicCriado[MAX_PLAYERS],
    numeroChamada[MAX_PLAYERS][7],
    tempoDynamicIsland[MAX_PLAYERS] = -1,
    PlayerText:dynamicGrande[MAX_PLAYERS] = PlayerText:INVALID_TEXT_DRAW,
    bool:contatosAberto[MAX_PLAYERS],
    contatoSelecionado[MAX_PLAYERS][7],
    bool:vendoContato[MAX_PLAYERS],
    aguardarFoto[MAX_PLAYERS],
    contatoAtual[MAX_PLAYERS],
    bool:exibindoNotificacoes[MAX_PLAYERS];

// Textdraws

new Text:textCelular[28];
new PlayerText:textDynamicIsland[MAX_PLAYERS][19];
new PlayerText:textNotificacoesQuantidade[MAX_PLAYERS][2];
new PlayerText:textContatos[MAX_PLAYERS][8];

new
    PlayerText:textContatosLista_Foto[MAX_PLAYERS][7],
    PlayerText:textContatosLista_Nome[MAX_PLAYERS][7],
    PlayerText:textContatosLista_Numero[MAX_PLAYERS][7],
    PlayerText:textContatosLista_Status[MAX_PLAYERS][7];

new
    PlayerText:textShowContact[MAX_PLAYERS][29],
    PlayerText:textLigacao[MAX_PLAYERS][21],
    PlayerText:dynamicLigacao[MAX_PLAYERS][8];

stock criarCelularTextdraw()
{
    textCelular[0] = TextDrawCreate(395.000000, 191.000000, "ld_poke:cdback");
    TextDrawTextSize(textCelular[0], 88.000000, 121.000000);
    TextDrawAlignment(textCelular[0], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[0], 168430335);
    TextDrawSetShadow(textCelular[0], false);
    TextDrawBackgroundColour(textCelular[0], 255);
    TextDrawFont(textCelular[0], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[0], false);

    textCelular[1] = TextDrawCreate(395.000000, 292.000000, "ld_poke:cdback");
    TextDrawTextSize(textCelular[1], 88.000000, 121.000000);
    TextDrawAlignment(textCelular[1], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[1], 255);
    TextDrawSetShadow(textCelular[1], false);
    TextDrawBackgroundColour(textCelular[1], 255);
    TextDrawFont(textCelular[1], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[1], false);

    textCelular[2] = TextDrawCreate(396.000000, 192.000000, "ld_poke:cdback");
    TextDrawTextSize(textCelular[2], 86.000000, 121.000000);
    TextDrawAlignment(textCelular[2], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[2], 252645919);
    TextDrawSetShadow(textCelular[2], false);
    TextDrawBackgroundColour(textCelular[2], 255);
    TextDrawFont(textCelular[2], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[2], false);

    textCelular[3] = TextDrawCreate(396.000000, 290.489990, "ld_poke:cdback");
    TextDrawTextSize(textCelular[3], 86.000000, 121.000000);
    TextDrawAlignment(textCelular[3], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[3], 252645375);
    TextDrawSetShadow(textCelular[3], false);
    TextDrawBackgroundColour(textCelular[3], 255);
    TextDrawFont(textCelular[3], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[3], false);

    textCelular[4] = TextDrawCreate(397.000000, 192.490005, "ld_poke:cdback");
    TextDrawTextSize(textCelular[4], 83.800003, 131.000000);
    TextDrawAlignment(textCelular[4], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[4], 255);
    TextDrawSetShadow(textCelular[4], false);
    TextDrawBackgroundColour(textCelular[4], 255);
    TextDrawFont(textCelular[4], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[4], false);

    textCelular[5] = TextDrawCreate(396.899993, 193.399536, "vehicle:vehicleenvmap128");
    TextDrawTextSize(textCelular[5], 84.000000, 218.000000);
    TextDrawAlignment(textCelular[5], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[5], -1378294017);
    TextDrawSetShadow(textCelular[5], false);
    TextDrawBackgroundColour(textCelular[5], 255);
    TextDrawFont(textCelular[5], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[5], false);

    // ---------------------------------------------------------------------------------------------------

    textCelular[6] = TextDrawCreate(399.666748, 373.763183, "box");
    TextDrawLetterSize(textCelular[6], 0.000000, 1.933331);
    TextDrawTextSize(textCelular[6], 478.000000, 0.000000);
    TextDrawAlignment(textCelular[6], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[6], 0);
    TextDrawUseBox(textCelular[6], true);
    TextDrawBoxColour(textCelular[6], 589505380);
    TextDrawSetShadow(textCelular[6], false);
    TextDrawBackgroundColour(textCelular[6], 255);
    TextDrawFont(textCelular[6], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[6], true);

    textCelular[7] = TextDrawCreate(401.666625, 376.392730, "box_telefone");
    TextDrawLetterSize(textCelular[7], 0.000000, 1.399999);
    TextDrawTextSize(textCelular[7], 411.999938, 10.000000);
    TextDrawAlignment(textCelular[7], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[7], -1);
    TextDrawUseBox(textCelular[7], true);
    TextDrawBoxColour(textCelular[7], 939349759);
    TextDrawSetShadow(textCelular[7], false);
    TextDrawBackgroundColour(textCelular[7], 255);
    TextDrawFont(textCelular[7], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[7], true);
    TextDrawSetSelectable(textCelular[7], true);

    textCelular[8] = TextDrawCreate(420.367767, 376.392730, "box_contatos");
    TextDrawLetterSize(textCelular[8], 0.000000, 1.399999);
    TextDrawTextSize(textCelular[8], 430.701080, 10.000000);
    TextDrawAlignment(textCelular[8], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[8], -1);
    TextDrawUseBox(textCelular[8], true);
    TextDrawBoxColour(textCelular[8], -656871937);
    TextDrawSetShadow(textCelular[8], false);
    TextDrawBackgroundColour(textCelular[8], 255);
    TextDrawFont(textCelular[8], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[8], true);
    TextDrawSetSelectable(textCelular[8], true);

    textCelular[9] = TextDrawCreate(441.269042, 376.392730, "box_mensagens");
    TextDrawLetterSize(textCelular[9], 0.000000, 1.399999);
    TextDrawTextSize(textCelular[9], 451.602355, 10.000000);
    TextDrawAlignment(textCelular[9], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[9], -1);
    TextDrawUseBox(textCelular[9], true);
    TextDrawBoxColour(textCelular[9], 413136895);
    TextDrawSetShadow(textCelular[9], false);
    TextDrawBackgroundColour(textCelular[9], 255);
    TextDrawFont(textCelular[9], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[9], true);
    TextDrawSetSelectable(textCelular[9], true);

    textCelular[10] = TextDrawCreate(462.770355, 376.392730, "box_wave");
    TextDrawLetterSize(textCelular[10], 0.000000, 1.399999);
    TextDrawTextSize(textCelular[10], 473.103668, 10.000000);
    TextDrawAlignment(textCelular[10], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[10], -1);
    TextDrawUseBox(textCelular[10], true);
    TextDrawBoxColour(textCelular[10], -2131758593);
    TextDrawSetShadow(textCelular[10], false);
    TextDrawBackgroundColour(textCelular[10], 255);
    TextDrawFont(textCelular[10], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[10], true);
    TextDrawSetSelectable(textCelular[10], true);

    textCelular[11] = TextDrawCreate(404.566802, 366.581451, "c");
    TextDrawLetterSize(textCelular[11], 0.250333, 2.838218);
    TextDrawAlignment(textCelular[11], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[11], -1);
    TextDrawSetShadow(textCelular[11], 2);
    TextDrawSetOutline(textCelular[11], 1);
    TextDrawFont(textCelular[11], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[11], true);

    textCelular[12] = TextDrawCreate(416.499969, 373.259490, "ld_beat:chit");
    TextDrawTextSize(textCelular[12], 18.000000, 20.000000);
    TextDrawAlignment(textCelular[12], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[12], -1415463681);
    TextDrawSetShadow(textCelular[12], false);
    TextDrawBackgroundColour(textCelular[12], 255);
    TextDrawFont(textCelular[12], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[12], false);

    textCelular[13] = TextDrawCreate(417.499633, 373.496215, "ld_beat:chit");
    TextDrawTextSize(textCelular[13], 16.000000, 19.000000);
    TextDrawAlignment(textCelular[13], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[13], -656872193);
    TextDrawSetShadow(textCelular[13], false);
    TextDrawBackgroundColour(textCelular[13], 255);
    TextDrawFont(textCelular[13], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[13], false);

    textCelular[14] = TextDrawCreate(419.533294, 382.652313, "ld_beat:chit");
    TextDrawTextSize(textCelular[14], 12.000000, 8.000000);
    TextDrawAlignment(textCelular[14], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[14], -1415463681);
    TextDrawSetShadow(textCelular[14], false);
    TextDrawBackgroundColour(textCelular[14], 255);
    TextDrawFont(textCelular[14], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[14], false);

    textCelular[15] = TextDrawCreate(421.633453, 376.737243, "ld_beat:chit");
    TextDrawTextSize(textCelular[15], 8.000000, 8.000000);
    TextDrawAlignment(textCelular[15], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[15], -1415463681);
    TextDrawSetShadow(textCelular[15], false);
    TextDrawBackgroundColour(textCelular[15], 255);
    TextDrawFont(textCelular[15], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[15], false);

    textCelular[16] = TextDrawCreate(445.066894, 371.877624, "/");
    TextDrawLetterSize(textCelular[16], 0.398999, 1.840592);
    TextDrawAlignment(textCelular[16], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[16], 413136895);
    TextDrawSetShadow(textCelular[16], false);
    TextDrawBackgroundColour(textCelular[16], 255);
    TextDrawFont(textCelular[16], TEXT_DRAW_FONT_2);
    TextDrawSetProportional(textCelular[16], true);

    textCelular[17] = TextDrawCreate(440.200317, 379.959197, "/");
    TextDrawLetterSize(textCelular[17], 0.364665, 1.193480);
    TextDrawAlignment(textCelular[17], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[17], 413136895);
    TextDrawSetShadow(textCelular[17], false);
    TextDrawBackgroundColour(textCelular[17], 255);
    TextDrawFont(textCelular[17], TEXT_DRAW_FONT_2);
    TextDrawSetProportional(textCelular[17], true);

    textCelular[18] = TextDrawCreate(441.933380, 378.237213, "box");
    TextDrawLetterSize(textCelular[18], 0.507332, 1.014219);
    TextDrawTextSize(textCelular[18], 450.799987, 0.000000);
    TextDrawAlignment(textCelular[18], TEXT_DRAW_ALIGN_LEFT);
    TextDrawUseBox(textCelular[18], true);
    TextDrawBoxColour(textCelular[18], -1);
    TextDrawSetShadow(textCelular[18], false);
    TextDrawColour(textCelular[18], 0);
    TextDrawBackgroundColour(textCelular[18], 255);
    TextDrawFont(textCelular[18], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[18], true);

    textCelular[19] = TextDrawCreate(441.166870, 371.877624, "\\");
    TextDrawLetterSize(textCelular[19], 0.398999, 1.840592);
    TextDrawAlignment(textCelular[19], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[19], 413136895);
    TextDrawSetShadow(textCelular[19], false);
    TextDrawBackgroundColour(textCelular[19], 255);
    TextDrawFont(textCelular[19], TEXT_DRAW_FONT_2);
    TextDrawSetProportional(textCelular[19], true);

    textCelular[20] = TextDrawCreate(446.600708, 379.959197, "\\");
    TextDrawLetterSize(textCelular[20], 0.364665, 1.193480);
    TextDrawAlignment(textCelular[20], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[20], 413136895);
    TextDrawSetShadow(textCelular[20], false);
    TextDrawBackgroundColour(textCelular[20], 255);
    TextDrawFont(textCelular[20], TEXT_DRAW_FONT_2);
    TextDrawSetProportional(textCelular[20], true);

    textCelular[21] = TextDrawCreate(461.966552, 374.637084, "hud:radar_impound");
    TextDrawTextSize(textCelular[21], 12.000000, 14.000000);
    TextDrawAlignment(textCelular[21], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[21], -1);
    TextDrawSetShadow(textCelular[21], false);
    TextDrawBackgroundColour(textCelular[21], 255);
    TextDrawFont(textCelular[21], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[21], false);

    textCelular[22] = TextDrawCreate(401.666595, 355.000000, "box_blaze");
    TextDrawLetterSize(textCelular[22], 0.000000, 1.399999);
    TextDrawTextSize(textCelular[22], 411.999908, 0.000000);
    TextDrawAlignment(textCelular[22], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[22], -1);
    TextDrawUseBox(textCelular[22], true);
    TextDrawBoxColour(textCelular[22], -248754945);
    TextDrawSetShadow(textCelular[22], false);
    TextDrawBackgroundColour(textCelular[22], 255);
    TextDrawFont(textCelular[22], TEXT_DRAW_FONT_1);
    TextDrawSetProportional(textCelular[22], true);
    TextDrawSetSelectable(textCelular[22], true);

    textCelular[23] = TextDrawCreate(398.432983, 352.159881, "ld_beat:chit");
    TextDrawTextSize(textCelular[23], 17.000000, 19.000000);
    TextDrawAlignment(textCelular[23], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[23], 253305855);
    TextDrawSetShadow(textCelular[23], false);
    TextDrawBackgroundColour(textCelular[23], 255);
    TextDrawFont(textCelular[23], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[23], false);

    textCelular[24] = TextDrawCreate(404.866424, 356.278472, "ld_beat:chit");
    TextDrawTextSize(textCelular[24], 4.000000, 5.000000);
    TextDrawAlignment(textCelular[24], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[24], -248754945);
    TextDrawSetShadow(textCelular[24], false);
    TextDrawBackgroundColour(textCelular[24], 255);
    TextDrawFont(textCelular[24], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[24], false);

    textCelular[25] = TextDrawCreate(408.066619, 359.378662, "ld_beat:chit");
    TextDrawTextSize(textCelular[25], 4.000000, 5.000000);
    TextDrawAlignment(textCelular[25], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[25], -248754945);
    TextDrawSetShadow(textCelular[25], false);
    TextDrawBackgroundColour(textCelular[25], 255);
    TextDrawFont(textCelular[25], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[25], false);

    textCelular[26] = TextDrawCreate(401.766235, 359.478668, "ld_beat:chit");
    TextDrawTextSize(textCelular[26], 4.000000, 5.000000);
    TextDrawAlignment(textCelular[26], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[26], -248754945);
    TextDrawSetShadow(textCelular[26], false);
    TextDrawBackgroundColour(textCelular[26], 255);
    TextDrawFont(textCelular[26], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[26], false);

    textCelular[27] = TextDrawCreate(404.999725, 362.508453, "ld_beat:chit");
    TextDrawTextSize(textCelular[27], 4.000000, 5.000000);
    TextDrawAlignment(textCelular[27], TEXT_DRAW_ALIGN_LEFT);
    TextDrawColour(textCelular[27], -248754945);
    TextDrawSetShadow(textCelular[27], false);
    TextDrawBackgroundColour(textCelular[27], 255);
    TextDrawFont(textCelular[27], TEXT_DRAW_FONT_SPRITE_DRAW);
    TextDrawSetProportional(textCelular[27], false);
    return 1;
}

//////////////////////////////////////////////////////////

new PlayerText:textChamada[MAX_PLAYERS][20];

stock abrirChamada(playerid, fecharpadrao = true)
{
    if(!CheckConnect(playerid))
        return 0;

    if(!celularAberto[playerid] || chamadaAberta[playerid])
        return 0;

    chamadaAberta[playerid] = true;
    numeroChamada[playerid][0] = EOS;

    // Fechar uns aplicativos primeiro

    if(fecharpadrao)
    {
        Loop:i(6, sizeof(textCelular))
            TextDrawHideForPlayer(playerid, textCelular[i]);
    }

    // DYNAMIC

    if(dynamicCriado[playerid])
    {
        Loop:i(0, 19)
            PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][i]);
    }

    // Outros

    textChamada[playerid][0] = CreatePlayerTextDraw(playerid, 398.268, 195.209, "bg_call");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][0], 0x141919FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][0], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][0], 0.5, 23.5);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][0], 480.0, 0);
    PlayerTextDrawColour(playerid, textChamada[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, textChamada[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][0], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][0], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][0], 0x00000000);

    textChamada[playerid][1] = CreatePlayerTextDraw(playerid, 429, 332, "___0~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][1], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][1], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][1], 449, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][1], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][1], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][1], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][1], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][1], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][1], 0x00000000);

    textChamada[playerid][2] = CreatePlayerTextDraw(playerid, 403, 260.20001220703, "___1~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][2], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][2], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][2], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][2], 423, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][2], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][2], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][2], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][2], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][2], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][2], 0x00000000);

    textChamada[playerid][3] = CreatePlayerTextDraw(playerid, 429, 260.20001220703, "___2~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][3], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][3], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][3], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][3], 449, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][3], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][3], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][3], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][3], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][3], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][3], 0x00000000);

    textChamada[playerid][4] = CreatePlayerTextDraw(playerid, 455, 260.20001220703, "___3~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][4], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][4], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][4], 474, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][4], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][4], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][4], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][4], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][4], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][4], 0x00000000);

    textChamada[playerid][5] = CreatePlayerTextDraw(playerid, 403, 284.50003051758, "___4~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][5], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][5], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][5], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][5], 423, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][5], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][5], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][5], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][5], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][5], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][5], 0x00000000);

    textChamada[playerid][6] = CreatePlayerTextDraw(playerid, 429, 284.50003051758, "___5~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][6], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][6], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][6], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][6], 449, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][6], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][6], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][6], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][6], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][6], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][6], 0x00000000);

    textChamada[playerid][7] = CreatePlayerTextDraw(playerid, 455, 284.50003051758, "___6~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][7], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][7], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][7], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][7], 474, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][7], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][7], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][7], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][7], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][7], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][7], 0x00000000);

    textChamada[playerid][8] = CreatePlayerTextDraw(playerid, 403, 308.49996948242, "___7~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][8], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][8], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][8], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][8], 423, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][8], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][8], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][8], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][8], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][8], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][8], 0x00000000);

    textChamada[playerid][9] = CreatePlayerTextDraw(playerid, 429, 308.49996948242, "___8~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][9], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][9], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][9], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][9], 449, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][9], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][9], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][9], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][9], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][9], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][9], 0x00000000);

    textChamada[playerid][10] = CreatePlayerTextDraw(playerid, 455, 308.49996948242, "___9~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][10], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][10], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][10], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][10], 474, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][10], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][10], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][10], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][10], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][10], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][10], 0x00000000);

    textChamada[playerid][11] = CreatePlayerTextDraw(playerid, 455, 332, "____X~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][11], 0x000000FF);
    PlayerTextDrawFont(playerid, textChamada[playerid][11], TEXT_DRAW_FONT_2);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][11], 0.15999700129032, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][11], 474, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][11], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][11], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][11], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][11], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][11], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][11], 0x00000000);

    textChamada[playerid][12] = CreatePlayerTextDraw(playerid, 438.49987792969, 271.30001831055, "ABC~n~_~n~_~n~_~n~_~n~JKL~n~_~n~_~n~_~n~_~n~TUV~n~_~n~_~n~_~n~_~n~.");
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][12], 0.095996998250484, 0.52999800443649);
    PlayerTextDrawAlignment(playerid, textChamada[playerid][12], TEXT_DRAW_ALIGN_CENTRE);
    PlayerTextDrawColour(playerid, textChamada[playerid][12], 0xFFFFFF64);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][12], true);
    PlayerTextDrawFont(playerid, textChamada[playerid][12], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][12], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][12], 0x00000000);

    textChamada[playerid][13] = CreatePlayerTextDraw(playerid, 464.49987792969, 271.30001831055, "DEF~n~_~n~_~n~_~n~_~n~MNO~n~_~n~_~n~_~n~_~n~WXYZ~n~_~n~_~n~_~n~_~n~APAGAR");
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][13], 0.095996998250484, 0.52999800443649);
    PlayerTextDrawAlignment(playerid, textChamada[playerid][13], TEXT_DRAW_ALIGN_CENTRE);
    PlayerTextDrawColour(playerid, textChamada[playerid][13], 0xFFFFFF64);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][13], true);
    PlayerTextDrawFont(playerid, textChamada[playerid][13], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][13], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][13], 0x00000000);

    textChamada[playerid][14] = CreatePlayerTextDraw(playerid, 412.49987792969, 271.30001831055, "_~n~_~n~_~n~_~n~_~n~GHI~n~_~n~_~n~_~n~_~n~PQRS");
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][14], 0.095996998250484, 0.52999800443649);
    PlayerTextDrawAlignment(playerid, textChamada[playerid][14], TEXT_DRAW_ALIGN_CENTRE);
    PlayerTextDrawColour(playerid, textChamada[playerid][14], 0xFFFFFF64);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][14], true);
    PlayerTextDrawFont(playerid, textChamada[playerid][14], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][14], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][14], 0x00000000);

    textChamada[playerid][15] = CreatePlayerTextDraw(playerid, 475.49987792969, 231.30001831055, "0"); // O n�mero em si
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][15], 0.24599699676037, 1.3299980163574);
    PlayerTextDrawAlignment(playerid, textChamada[playerid][15], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawColour(playerid, textChamada[playerid][15], 0xFFFFFFB9);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][15], true);
    PlayerTextDrawFont(playerid, textChamada[playerid][15], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][15], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][15], 0x00000000);

    textChamada[playerid][16] = CreatePlayerTextDraw(playerid, 426.49987792969, 360.20001220703, "_~n~___CHAMAR~n~_");
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][16], 0x32C84BFF);
    PlayerTextDrawFont(playerid, textChamada[playerid][16], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][16], 0.11499699950218, 0.58999800682068);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][16], 452.2001953125, 17);
    PlayerTextDrawColour(playerid, textChamada[playerid][16], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][16], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][16], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][16], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][16], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][16], 0x00000000);

    textChamada[playerid][17] = CreatePlayerTextDraw(playerid, 475.49987792969, 243.30001831055, "DESCONHECIDO"); // O nome do n�mero
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][17], 0.095996998250484, 0.69999700784683);
    PlayerTextDrawAlignment(playerid, textChamada[playerid][17], TEXT_DRAW_ALIGN_RIGHT);
    PlayerTextDrawColour(playerid, textChamada[playerid][17], 0xFFFFFF32);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][17], true);
    PlayerTextDrawFont(playerid, textChamada[playerid][17], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][17], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][17], 0x00000000);

    textChamada[playerid][18] = CreatePlayerTextDraw(playerid, 403, 332, "_~n~_"); // +
    PlayerTextDrawBoxColour(playerid, textChamada[playerid][18], 0x2D2D2DFF);
    PlayerTextDrawFont(playerid, textChamada[playerid][18], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][18], 0.16999900341034, 0.91999900341034);
    PlayerTextDrawTextSize(playerid, textChamada[playerid][18], 423, 15);
    PlayerTextDrawColour(playerid, textChamada[playerid][18], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][18], true);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][18], true);
    PlayerTextDrawUseBox(playerid, textChamada[playerid][18], true);
    PlayerTextDrawSetSelectable(playerid, textChamada[playerid][18], true);

    textChamada[playerid][19] = CreatePlayerTextDraw(playerid, 409.09875488281, 333.80017089844, "+");
    PlayerTextDrawLetterSize(playerid, textChamada[playerid][19], 0.27999898791313, 1.3299980163574);
    PlayerTextDrawAlignment(playerid, textChamada[playerid][19], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textChamada[playerid][19], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textChamada[playerid][19], true);
    PlayerTextDrawFont(playerid, textChamada[playerid][19], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textChamada[playerid][19], true);
    PlayerTextDrawBackgroundColour(playerid, textChamada[playerid][19], 0x00000000);

    //

    Loop:i(0, 20)
        PlayerTextDrawShow(playerid, textChamada[playerid][i]);

    recriarDynamicIsland(playerid);
    return 1;
}

stock recriarDynamicIsland(playerid)
{
    dynamicCriado[playerid] = true;

    textDynamicIsland[playerid][0] = CreatePlayerTextDraw(playerid, 423.766632, 195.637084, "ld_pool:ball");
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][0], 5.000000, 7.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][0], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][0], 255);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][0], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][0], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][0], false);

    textDynamicIsland[playerid][1] = CreatePlayerTextDraw(playerid, 446.466461, 184.736984, ".");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][1], 0.523998, 2.132888);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][1], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][1], 589505535);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][1], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][1], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][1], true);

    textDynamicIsland[playerid][2] = CreatePlayerTextDraw(playerid, 447.334869, 195.722259, "ld_pool:ball");
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][2], 6.000000, 7.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][2], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][2], 255);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][2], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][2], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][2], false);

    textDynamicIsland[playerid][3] = CreatePlayerTextDraw(playerid, 447.599731, 190.544403, ".");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][3], 0.302332, 1.245182);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][3], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][3], 41215);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][3], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][3], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][3], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][3], true);

    textDynamicIsland[playerid][4] = CreatePlayerTextDraw(playerid, 427.566986, 197.277709, "divisor");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][4], 0.644667, 0.442667);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][4], 449.499969, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][4], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][4], true);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][4], 0);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][4], 255);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][4], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][4], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][4], true);

    textDynamicIsland[playerid][5] = CreatePlayerTextDraw(playerid, 427.733612, 199.237014, "divisor");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][5], 0.595332, -0.038518);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][5], 440.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][5], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][5], true);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][5], 0);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][5], 589505535);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][5], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][5], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][5], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][5], true);

    textDynamicIsland[playerid][6] = CreatePlayerTextDraw(playerid, 424.366546, 188.140716, ".");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][6], 0.414999, 1.614369);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][6], -137.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][6], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][6], 589505535);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][6], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][6], 589505535);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][6], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][6], true);

    textDynamicIsland[playerid][7] = CreatePlayerTextDraw(playerid, 438.567382, 189.240798, ".");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][7], 0.398665, 1.440147);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][7], -137.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][7], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][7], 589505535);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][7], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][7], 589505535);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][7], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][7], true);

    textDynamicIsland[playerid][8] = CreatePlayerTextDraw(playerid, 423.366973, 405.196, "p"); // barra
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][8], 0.586000, -0.212740);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][8], 455.300140, 7.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][8], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][8], true);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][8], 0);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][8], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][8], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][8], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][8], true);
    PlayerTextDrawSetSelectable(playerid, textDynamicIsland[playerid][8], true);

    textDynamicIsland[playerid][9] = CreatePlayerTextDraw(playerid, 404.066711, 196.522186, fmat_return("%02d:%02d", ClockTime[tHour], ClockTime[tMinute]));
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][9], 0.124999, 0.575407);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][9], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][9], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][9], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][9], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][9], true);

    textDynamicIsland[playerid][10] = CreatePlayerTextDraw(playerid, 460.801269, 204.118530, "barrinha");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][10], 0.000000, -0.999997);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][10], 459.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][10], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][10], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][10], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][10], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][10], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][10], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][10], true);

    textDynamicIsland[playerid][11] = CreatePlayerTextDraw(playerid, 459.401184, 204.118530, "barrinha");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][11], 0.000000, -0.907666);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][11], 457.699981, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][11], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][11], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][11], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][11], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][11], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][11], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][11], true);

    textDynamicIsland[playerid][12] = CreatePlayerTextDraw(playerid, 458.101104, 204.118530, "barrinha");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][12], 0.000000, -0.780667);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][12], 456.399902, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][12], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][12], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][12], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][12], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][12], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][12], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][12], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][12], true);

    textDynamicIsland[playerid][13] = CreatePlayerTextDraw(playerid, 456.700958, 204.118530, "barrinha");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][13], 0.000000, -0.725000);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][13], 455.010437, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][13], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][13], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][13], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][13], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][13], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][13], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][13], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][13], true);

    textDynamicIsland[playerid][14] = CreatePlayerTextDraw(playerid, 466.001586, 204.118530, "wifi");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][14], 0.000000, -0.525002);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][14], 465.400024, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][14], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][14], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][14], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][14], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][14], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][14], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][14], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][14], true);

    textDynamicIsland[playerid][15] = CreatePlayerTextDraw(playerid, 465.201538, 202.318420, "wifi");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][15], 0.000000, -0.558335);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][15], 466.199951, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][15], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][15], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][15], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][15], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][15], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][15], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][15], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][15], true);

    textDynamicIsland[playerid][16] = CreatePlayerTextDraw(playerid, 464.201477, 200.018280, "wifi");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][16], 0.000000, -0.558335);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][16], 467.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][16], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][16], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][16], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][16], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][16], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][16], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][16], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][16], true);

    textDynamicIsland[playerid][17] = CreatePlayerTextDraw(playerid, 471.868133, 199.603469, "bateria");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][17], 0.000000, 0.008329);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][17], 476.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][17], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][17], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][17], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][17], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][17], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][17], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][17], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][17], true);

    textDynamicIsland[playerid][18] = CreatePlayerTextDraw(playerid, 479.101409, 200.418319, "bateria");
    PlayerTextDrawLetterSize(playerid, textDynamicIsland[playerid][18], 0.000000, -0.191668);
    PlayerTextDrawTextSize(playerid, textDynamicIsland[playerid][18], 477.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, textDynamicIsland[playerid][18], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textDynamicIsland[playerid][18], -1);
    PlayerTextDrawUseBox(playerid, textDynamicIsland[playerid][18], true);
    PlayerTextDrawBoxColour(playerid, textDynamicIsland[playerid][18], -1);
    PlayerTextDrawSetShadow(playerid, textDynamicIsland[playerid][18], false);
    PlayerTextDrawBackgroundColour(playerid, textDynamicIsland[playerid][18], 255);
    PlayerTextDrawFont(playerid, textDynamicIsland[playerid][18], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textDynamicIsland[playerid][18], true);

    Loop:i(0, 19)
        PlayerTextDrawShow(playerid, textDynamicIsland[playerid][i]);
    return 1;
}

// Sistema de contatos

new salvarPagina[MAX_PLAYERS],
    paginaRows[MAX_PLAYERS],
    paginaMin[MAX_PLAYERS],
    paginaMax[MAX_PLAYERS];

new const listaImagens[][8] =
{
    {"10ls"},
    {"10ls2"},
    {"10ls3"},
    {"10ls4"},
    {"10ls5"},
    {"10og"},
    {"10weed"},
    {"11dice"},
    {"11dice2"},
    {"11ggift"},
    {"11grov2"},
    {"11grov3"},
    {"11grove"},
    {"11jail"},
    {"12angel"},
    {"12bndit"},
    {"12cross"},
    {"12dager"},
    {"12maybr"},
    {"12myfac"},
    {"4rip"},
    {"4spider"},
    {"4weed"},
    {"5cross"},
    {"5cross2"},
    {"5cross3"},
    {"5gun"},
    {"6africa"},
    {"6aztec"},
    {"6clown"},
    {"6crown"},
    {"7cross"},
    {"7cross2"},
    {"7cross3"},
    {"7mary"},
    {"8gun"},
    {"8poker"},
    {"8sa"},
    {"8sa2"},
    {"8sa3"},
    {"8santos"},
    {"8westsd"},
    {"9bullt"},
    {"9crown"},
    {"9gun"},
    {"9gun2"},
    {"9homby"},
    {"9rasta"}
};

stock criarTextCalling(playerid, fecharpadrao = true)
{
    if(!celularAberto[playerid] || contatosAberto[playerid])
        return 0;

    contatosAberto[playerid] = true;

    // Fechar uns aplicativos primeiro

    if(fecharpadrao)
    {
        Loop:i(6, sizeof(textCelular))
            TextDrawHideForPlayer(playerid, textCelular[i]);
    }

    // dynamic island

    if(dynamicCriado[playerid])
    {
        Loop:i(0, 19)
            PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][i]);
    }

    // Outros

    textContatos[playerid][0] = CreatePlayerTextDraw(playerid, 396.899993, 193.399536, "vehicle:vehicleenvmap128");
    PlayerTextDrawTextSize(playerid, textContatos[playerid][0], 84.000000, 218.000000);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][0], TEXT_DRAW_ALIGN_LEFT);
    PlayerTextDrawColour(playerid, textContatos[playerid][0], 0x000000FF);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][0], false);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][0], 255);
    PlayerTextDrawFont(playerid, textContatos[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][0], false);

    textContatos[playerid][1] = CreatePlayerTextDraw(playerid, 399, 205, "SEUS CONTATOS");
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][1], 0.15099899470806, 0.87000000476837);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatos[playerid][1], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][1], true);
    PlayerTextDrawFont(playerid, textContatos[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][1], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][1], 0x00000000);

    textContatos[playerid][2] = CreatePlayerTextDraw(playerid, 400.29992675781, 218.50015258789, "searchbar");
    PlayerTextDrawBoxColour(playerid, textContatos[playerid][2], 0xFFFFFF32);
    PlayerTextDrawFont(playerid, textContatos[playerid][2], TEXT_DRAW_FONT_1);
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][2], 0.5, 1.0399990081787);
    PlayerTextDrawTextSize(playerid, textContatos[playerid][2], 409.39965820313, 0);
    PlayerTextDrawColour(playerid, textContatos[playerid][2], 0x00000000);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][2], true);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][2], true);
    PlayerTextDrawUseBox(playerid, textContatos[playerid][2], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][2], 0x00000000);

    textContatos[playerid][3] = CreatePlayerTextDraw(playerid, 400.90002441406, 217.19989013672, "+");
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][3], 0.28099998831749, 1.2699990272522);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][3], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatos[playerid][3], 0xFFFFFF55);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][3], true);
    PlayerTextDrawFont(playerid, textContatos[playerid][3], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][3], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][3], 0x00000000);

    textContatos[playerid][4] = CreatePlayerTextDraw(playerid, 413.19995117188, 219.29995727539, "ADICIONAR CONTATO");
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][4], 0.10400000214577, 0.75);
    PlayerTextDrawTextSize(playerid, textContatos[playerid][4], 478.39990234375, 12);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatos[playerid][4], 0xFFFFFF55);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][4], true);
    PlayerTextDrawFont(playerid, textContatos[playerid][4], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][4], true);
    PlayerTextDrawSetSelectable(playerid, textContatos[playerid][4], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][4], 0x00000000);

    textContatos[playerid][5] = CreatePlayerTextDraw(playerid, 399.19995117188, 371.49996948242, "<");
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][5], 0.2509999871254, 1.6699999570847);
    PlayerTextDrawTextSize(playerid, textContatos[playerid][5], 415.39990234375, 12);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatos[playerid][5], 0xFFFFFF55);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][5], true);
    PlayerTextDrawFont(playerid, textContatos[playerid][5], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][5], true);
    PlayerTextDrawSetSelectable(playerid, textContatos[playerid][5], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][5], 0x00000000);

    textContatos[playerid][6] = CreatePlayerTextDraw(playerid, 472.60009765625, 371.49996948242, ">");
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][6], 0.2509999871254, 1.6699999570847);
    PlayerTextDrawTextSize(playerid, textContatos[playerid][6], 483.39990234375, 12);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][6], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatos[playerid][6], 0xFFFFFF55);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][6], true);
    PlayerTextDrawFont(playerid, textContatos[playerid][6], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][6], true);
    PlayerTextDrawSetSelectable(playerid, textContatos[playerid][6], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][6], 0x00000000);

    textContatos[playerid][7] = CreatePlayerTextDraw(playerid, 439, 375.10000610352, "1-5");  // p�ginas
    PlayerTextDrawLetterSize(playerid, textContatos[playerid][7], 0.16099999845028, 0.97000002861023);
    PlayerTextDrawTextSize(playerid, textContatos[playerid][7], 0, 58);
    PlayerTextDrawAlignment(playerid, textContatos[playerid][7], TEXT_DRAW_ALIGN_CENTRE);
    PlayerTextDrawColour(playerid, textContatos[playerid][7], 0xFFFFFF55);
    PlayerTextDrawSetShadow(playerid, textContatos[playerid][7], true);
    PlayerTextDrawFont(playerid, textContatos[playerid][7], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatos[playerid][7], true);
    PlayerTextDrawBoxColour(playerid, textContatos[playerid][7], 0x0A0A0AFF);
    PlayerTextDrawUseBox(playerid, textContatos[playerid][7], true);
    PlayerTextDrawBackgroundColour(playerid, textContatos[playerid][7], 0x00000000);

    // ---

    textContatosLista_Foto[playerid][0] = CreatePlayerTextDraw(playerid, 399, 235, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][0], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][0], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][0], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][0], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][0], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][0], false);

    textContatosLista_Foto[playerid][1] = CreatePlayerTextDraw(playerid, 399, 254, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][1], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][1], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][1], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][1], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][1], false);

    textContatosLista_Foto[playerid][2] = CreatePlayerTextDraw(playerid, 399, 273, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][2], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][2], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][2], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][2], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][2], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][2], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][2], false);

    textContatosLista_Foto[playerid][3] = CreatePlayerTextDraw(playerid, 399, 292, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][3], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][3], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][3], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][3], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][3], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][3], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][3], false);

    textContatosLista_Foto[playerid][4] = CreatePlayerTextDraw(playerid, 399, 311, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][4], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][4], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][4], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][4], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][4], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][4], false);

    textContatosLista_Foto[playerid][5] = CreatePlayerTextDraw(playerid, 399, 330, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][5], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][5], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][5], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][5], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][5], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][5], false);

    textContatosLista_Foto[playerid][6] = CreatePlayerTextDraw(playerid, 399, 349, "ld_tatt:8sa2");
    PlayerTextDrawTextSize(playerid, textContatosLista_Foto[playerid][6], 12, 15);
    PlayerTextDrawAlignment(playerid, textContatosLista_Foto[playerid][6], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Foto[playerid][6], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Foto[playerid][6], false);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Foto[playerid][6], 255);
    PlayerTextDrawFont(playerid, textContatosLista_Foto[playerid][6], TEXT_DRAW_FONT_SPRITE_DRAW);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Foto[playerid][6], false);

    textContatosLista_Nome[playerid][0] = CreatePlayerTextDraw(playerid, 413.19995117188, 236.59997558594, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][0], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][0], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][0], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][0], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][0], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][0], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][0], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][0], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][0], 0x00000000);

    textContatosLista_Nome[playerid][1] = CreatePlayerTextDraw(playerid, 413.19995117188, 255.49996948242, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][1], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][1], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][1], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][1], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][1], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][1], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][1], 0x00000000);

    textContatosLista_Nome[playerid][2] = CreatePlayerTextDraw(playerid, 413.19995117188, 274.39996337891, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][2], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][2], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][2], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][2], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][2], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][2], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][2], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][2], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][2], 0x00000000);

    textContatosLista_Nome[playerid][3] = CreatePlayerTextDraw(playerid, 413.19995117188, 293.29998779297, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][3], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][3], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][3], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][3], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][3], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][3], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][3], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][3], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][3], 0x00000000);

    textContatosLista_Nome[playerid][4] = CreatePlayerTextDraw(playerid, 413.19995117188, 312.19998168945, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][4], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][4], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][4], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][4], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][4], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][4], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][4], 0x00000000);

    textContatosLista_Nome[playerid][5] = CreatePlayerTextDraw(playerid, 413.19995117188, 331.09997558594, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][5], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][5], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][5], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][5], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][5], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][5], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][5], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][5], 0x00000000);

    textContatosLista_Nome[playerid][6] = CreatePlayerTextDraw(playerid, 413.19995117188, 349.99996948242, "NOME");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Nome[playerid][6], 0.11100000143051, 0.56999897956848);
    PlayerTextDrawTextSize(playerid, textContatosLista_Nome[playerid][6], 480, 12);
    PlayerTextDrawAlignment(playerid, textContatosLista_Nome[playerid][6], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Nome[playerid][6], 0xFFFFFFFF);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Nome[playerid][6], true);
    PlayerTextDrawFont(playerid, textContatosLista_Nome[playerid][6], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Nome[playerid][6], true);
    PlayerTextDrawSetSelectable(playerid, textContatosLista_Nome[playerid][6], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Nome[playerid][6], 0x00000000);

    textContatosLista_Numero[playerid][0] = CreatePlayerTextDraw(playerid, 413.19995117188, 240.89999389648, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][0], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][0], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][0], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][0], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][0], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][0], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][0], 0x00000000);

    textContatosLista_Numero[playerid][1] = CreatePlayerTextDraw(playerid, 413.19995117188, 259.79998779297, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][1], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][1], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][1], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][1], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][1], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][1], 0x00000000);

    textContatosLista_Numero[playerid][2] = CreatePlayerTextDraw(playerid, 413.19995117188, 278.69998168945, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][2], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][2], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][2], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][2], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][2], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][2], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][2], 0x00000000);

    textContatosLista_Numero[playerid][3] = CreatePlayerTextDraw(playerid, 413.19995117188, 297.59997558594, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][3], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][3], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][3], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][3], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][3], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][3], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][3], 0x00000000);

    textContatosLista_Numero[playerid][4] = CreatePlayerTextDraw(playerid, 413.19995117188, 316.5, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][4], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][4], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][4], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][4], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][4], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][4], 0x00000000);

    textContatosLista_Numero[playerid][5] = CreatePlayerTextDraw(playerid, 413.19995117188, 335.39999389648, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][5], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][5], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][5], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][5], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][5], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][5], 0x00000000);

    textContatosLista_Numero[playerid][6] = CreatePlayerTextDraw(playerid, 413.19995117188, 354.29998779297, "000-000");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Numero[playerid][6], 0.10400000214577, 0.81999999284744);
    PlayerTextDrawAlignment(playerid, textContatosLista_Numero[playerid][6], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Numero[playerid][6], 0xFFFFFF4B);
    PlayerTextDrawSetShadow(playerid, textContatosLista_Numero[playerid][6], true);
    PlayerTextDrawFont(playerid, textContatosLista_Numero[playerid][6], TEXT_DRAW_FONT_2);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Numero[playerid][6], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Numero[playerid][6], 0x00000000);

    textContatosLista_Status[playerid][0] = CreatePlayerTextDraw(playerid, 475.19995117188, 229.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][0], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][0], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][0], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][0], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][0], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][0], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][0], 0x00000000);

    textContatosLista_Status[playerid][1] = CreatePlayerTextDraw(playerid, 475.19995117188, 248.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][1], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][1], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][1], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][1], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][1], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][1], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][1], 0x00000000);

    textContatosLista_Status[playerid][2] = CreatePlayerTextDraw(playerid, 475.19995117188, 267.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][2], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][2], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][2], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][2], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][2], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][2], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][2], 0x00000000);

    textContatosLista_Status[playerid][3] = CreatePlayerTextDraw(playerid, 475.19995117188, 286.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][3], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][3], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][3], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][3], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][3], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][3], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][3], 0x00000000);

    textContatosLista_Status[playerid][4] = CreatePlayerTextDraw(playerid, 475.19995117188, 305.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][4], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][4], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][4], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][4], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][4], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][4], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][4], 0x00000000);

    textContatosLista_Status[playerid][5] = CreatePlayerTextDraw(playerid, 475.19995117188, 324.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][5], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][5], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][5], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][5], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][5], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][5], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][5], 0x00000000);

    textContatosLista_Status[playerid][6] = CreatePlayerTextDraw(playerid, 475.19995117188, 343.89999389648, ".");
    PlayerTextDrawLetterSize(playerid, textContatosLista_Status[playerid][6], 0.3740000128746, 1.8199989795685);
    PlayerTextDrawAlignment(playerid, textContatosLista_Status[playerid][6], TEXT_DRAW_ALIGN_NONE);
    PlayerTextDrawColour(playerid, textContatosLista_Status[playerid][6], 0xFFFFFF32); // offline (FFFFFF32) - online (32C332FF)
    PlayerTextDrawSetShadow(playerid, textContatosLista_Status[playerid][6], true);
    PlayerTextDrawFont(playerid, textContatosLista_Status[playerid][6], TEXT_DRAW_FONT_1);
    PlayerTextDrawSetProportional(playerid, textContatosLista_Status[playerid][6], true);
    PlayerTextDrawBackgroundColour(playerid, textContatosLista_Status[playerid][6], 0x00000000);

    // Mostrar os contatos

    Loop:i(0, 8)
        PlayerTextDrawShow(playerid, textContatos[playerid][i]);

    // MySQL

    paginaMin[playerid] = 0;
    paginaMax[playerid] = 7;

    new
        Query[77];

    mysql_format(MySQL, Query, sizeof Query, "SELECT `contato_id` FROM `contatos` WHERE `contato_owner_id` = %d;", PlayerInfo[playerid][pID]);
    mysql_tquery(MySQL, Query, "pesquisarContatos", "i", playerid);

    // ... recriar o dynamic island

    recriarDynamicIsland(playerid);
    return 1;
}

RP::verContato(playerid)
{
    if(!celularAberto[playerid] || vendoContato[playerid])
        return 0;

    if(cache_num_rows())
    {
        vendoContato[playerid] = true;

        // mysql

        new
            icone, nome[MAX_PLAYER_NAME], numero[7];

        cache_get_value_int(0, "contato_icone", icone);
        cache_get_value(0, "contato_nome", nome, sizeof nome);
        cache_get_value(0, "contato_numero", numero, sizeof numero);

        // Fechar os contatos primeiro

        Loop:i(0, 8)
            PlayerTextDrawDestroy(playerid, textContatos[playerid][i]);

        Loop:i(0, 7)
        {
            PlayerTextDrawDestroy(playerid, textContatosLista_Foto[playerid][i]);
            PlayerTextDrawDestroy(playerid, textContatosLista_Nome[playerid][i]);
            PlayerTextDrawDestroy(playerid, textContatosLista_Numero[playerid][i]);
            PlayerTextDrawDestroy(playerid, textContatosLista_Status[playerid][i]);
        }

        contatosAberto[playerid] = false;

        // dynamic island

        if(dynamicCriado[playerid])
        {
            Loop:i(0, 19)
                PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][i]);
        }

        // Outros

        textShowContact[playerid][0] = CreatePlayerTextDraw(playerid, 396.899993, 193.399536, "vehicle:vehicleenvmap128");
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][0], 84.000000, 218.000000);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][0], TEXT_DRAW_ALIGN_LEFT);
        PlayerTextDrawColour(playerid, textShowContact[playerid][0], 0x000000FF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][0], false);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][0], 255);
        PlayerTextDrawFont(playerid, textShowContact[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][0], false);

        textShowContact[playerid][1] = CreatePlayerTextDraw(playerid, 428.50012207031, 219, fmat_return("LD_TATT:%s", listaImagens[icone])); // icone
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][1], 22, 26);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][1], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][1], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][1], false);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][1], 255);
        PlayerTextDrawFont(playerid, textShowContact[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][1], false);

        textShowContact[playerid][2] = CreatePlayerTextDraw(playerid, 439.50012207031, 251.89999389648, nome);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][2], 0.12399800121784, 0.61999797821045);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][2], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][2], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][2], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][2], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][2], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][2], 0x00000000);

        textShowContact[playerid][3] = CreatePlayerTextDraw(playerid, 439.19995117188, 207.69998168945, IsContatoOnline(strval(numero)) ? "ONLINE" : "OFFLINE");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][3], 0.1059990003705, 0.56999802589417);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][3], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][3], IsContatoOnline(strval(numero)) ? 0x11BB11FF : 0x646464FF); // online (11BB11FF) - offline (646464FF)
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][3], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][3], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][3], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][3], 0x00000000);

        textShowContact[playerid][4] = CreatePlayerTextDraw(playerid, 398.70007324219, 272.60009765625, "BG");
        PlayerTextDrawBoxColour(playerid, textShowContact[playerid][4], 0x141419FF);
        PlayerTextDrawFont(playerid, textShowContact[playerid][4], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][4], 0.5, 2.5799980163574);
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][4], 479.09973144531, 0);
        PlayerTextDrawColour(playerid, textShowContact[playerid][4], 0);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][4], true);
        PlayerTextDrawUseBox(playerid, textShowContact[playerid][4], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][4], 0x00000000);

        textShowContact[playerid][5] = CreatePlayerTextDraw(playerid, 406.10021972656, 276.60009765625, "_"); // ligar
        PlayerTextDrawBoxColour(playerid, textShowContact[playerid][5], 0x32B932FF);
        PlayerTextDrawFont(playerid, textShowContact[playerid][5], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][5], 0.5, 1.1799980401993);
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][5], 416.09973144531, 18);
        PlayerTextDrawColour(playerid, textShowContact[playerid][5], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][5], true);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][5], true);
        PlayerTextDrawSetSelectable(playerid, textShowContact[playerid][5], true);
        PlayerTextDrawUseBox(playerid, textShowContact[playerid][5], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][5], 0x00000000);

        textShowContact[playerid][6] = CreatePlayerTextDraw(playerid, 407.7998046875, 277.10012817383, "C");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][6], 0.14000000059605, 0.9799969792366);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][6], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][6], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][6], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][6], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][6], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][6], 0x00000000);

        textShowContact[playerid][7] = CreatePlayerTextDraw(playerid, 408.60034179688, 271.89993286133, ".");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][7], 0.27500000596046, 1.1799980401993);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][7], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][7], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][7], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][7], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][7], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][7], 0x00000000);

        textShowContact[playerid][8] = CreatePlayerTextDraw(playerid, 408.60034179688, 275.79992675781, ".");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][8], 0.27500000596046, 1.1799980401993);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][8], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][8], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][8], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][8], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][8], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][8], 0x00000000);

        textShowContact[playerid][9] = CreatePlayerTextDraw(playerid, 424.09997558594, 276.60009765625, "_"); // sms
        PlayerTextDrawBoxColour(playerid, textShowContact[playerid][9], 0x4B4B4BFF);
        PlayerTextDrawFont(playerid, textShowContact[playerid][9], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][9], 0.5, 1.1799980401993);
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][9], 433.599609375, 18);
        PlayerTextDrawColour(playerid, textShowContact[playerid][9], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][9], true);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][9], true);
        PlayerTextDrawSetSelectable(playerid, textShowContact[playerid][9], true);
        PlayerTextDrawUseBox(playerid, textShowContact[playerid][9], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][9], 0x00000000);

        textShowContact[playerid][10] = CreatePlayerTextDraw(playerid, 426.69982910156, 280.50009155273, "_");
        PlayerTextDrawBoxColour(playerid, textShowContact[playerid][10], 0x96969BFF);
        PlayerTextDrawFont(playerid, textShowContact[playerid][10], TEXT_DRAW_FONT_2);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][10], 0.48500001430511, 0.26999801397324);
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][10], 430.99975585938, 0);
        PlayerTextDrawColour(playerid, textShowContact[playerid][10], 0x00000064);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][10], true);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][10], true);
        PlayerTextDrawUseBox(playerid, textShowContact[playerid][10], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][10], 0x00000000);

        textShowContact[playerid][11] = CreatePlayerTextDraw(playerid, 422.60034179688, 275.10000610352, "\\");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][11], 0.4919990003109, 0.98999798297882);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][11], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][11], 0x4B4B4BFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][11], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][11], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][11], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][11], 0x00000000);

        textShowContact[playerid][12] = CreatePlayerTextDraw(playerid, 426.80029296875, 275.10000610352, "/");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][12], 0.4919990003109, 0.98999798297882);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][12], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][12], 0x4B4B4BFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][12], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][12], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][12], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][12], 0x00000000);

        textShowContact[playerid][13] = CreatePlayerTextDraw(playerid, 422.20043945313, 279.00006103516, "/");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][13], 0.43799901008606, 0.98999798297882);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][13], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][13], 0x4B4B4BFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][13], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][13], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][13], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][13], 0x00000000);

        textShowContact[playerid][14] = CreatePlayerTextDraw(playerid, 428.20068359375, 279.00006103516, "\\");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][14], 0.43799901008606, 0.98999798297882);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][14], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][14], 0x4B4B4BFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][14], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][14], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][14], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][14], 0x00000000);

        textShowContact[playerid][15] = CreatePlayerTextDraw(playerid, 441.39990234375, 276.60009765625, "_"); // editar icone
        PlayerTextDrawBoxColour(playerid, textShowContact[playerid][15], 0x0064FFFF);
        PlayerTextDrawFont(playerid, textShowContact[playerid][15], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][15], 0.5, 1.1799980401993);
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][15], 451.599609375, 18);
        PlayerTextDrawColour(playerid, textShowContact[playerid][15], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][15], true);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][15], true);
        PlayerTextDrawSetSelectable(playerid, textShowContact[playerid][15], true);
        PlayerTextDrawUseBox(playerid, textShowContact[playerid][15], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][15], 0x00000000);

        textShowContact[playerid][16] = CreatePlayerTextDraw(playerid, 459.99975585938, 276.60009765625, "_"); // lixeira
        PlayerTextDrawBoxColour(playerid, textShowContact[playerid][16], 0xFF6464FF);
        PlayerTextDrawFont(playerid, textShowContact[playerid][16], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][16], 0.5, 1.1799980401993);
        PlayerTextDrawTextSize(playerid, textShowContact[playerid][16], 470.29968261719, 18);
        PlayerTextDrawColour(playerid, textShowContact[playerid][16], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][16], true);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][16], true);
        PlayerTextDrawSetSelectable(playerid, textShowContact[playerid][16], true);
        PlayerTextDrawUseBox(playerid, textShowContact[playerid][16], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][16], 0x00000000);

        textShowContact[playerid][17] = CreatePlayerTextDraw(playerid, 442, 274.60009765625, "O");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][17], 0.33700001239777, 1.4499980211258);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][17], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][17], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][17], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][17], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][17], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][17], 0x00000000);

        textShowContact[playerid][18] = CreatePlayerTextDraw(playerid, 443.40014648438, 286.00030517578, "V");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][18], 0.1329990029335, -0.50999802350998);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][18], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][18], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][18], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][18], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][18], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][18], 0x00000000);

        textShowContact[playerid][19] = CreatePlayerTextDraw(playerid, 445.29992675781, 285.10025024414, "V");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][19], 0.17700000107288, -0.61000001430511);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][19], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][19], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][19], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][19], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][19], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][19], 0x00000000);

        textShowContact[playerid][20] = CreatePlayerTextDraw(playerid, 444.39965820313, 275.80004882813, ".");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][20], 0.12099900096655, 0.68999797105789);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][20], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][20], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][20], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][20], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][20], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][20], 0x00000000);

        textShowContact[playerid][21] = CreatePlayerTextDraw(playerid, 462.39965820313, 276.10006713867, "O");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][21], 0.1870000064373, 1.2499990463257);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][21], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][21], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][21], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][21], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][21], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][21], 0x00000000);

        textShowContact[playerid][22] = CreatePlayerTextDraw(playerid, 463.09973144531, 279.30014038086, "i");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][22], 0.19900000095367, 0.5999990105629);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][22], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][22], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][22], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][22], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][22], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][22], 0x00000000);

        textShowContact[playerid][23] = CreatePlayerTextDraw(playerid, 462.39965820313, 271.40002441406, "-");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][23], 0.40699800848961, 1.3499979972839);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][23], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][23], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][23], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][23], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][23], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][23], 0x00000000);

        textShowContact[playerid][24] = CreatePlayerTextDraw(playerid, 464.19970703125, 279.30014038086, "i");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][24], 0.19900000095367, 0.5999990105629);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][24], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][24], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][24], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][24], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][24], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][24], 0x00000000);

        textShowContact[playerid][25] = CreatePlayerTextDraw(playerid, 405.866, 290.40002441406, "LIGAR_______MSG________FOTO________LIXO");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][25], 0.093998000025749, 0.65999698638916);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][25], TEXT_DRAW_ALIGN_LEFT);
        PlayerTextDrawColour(playerid, textShowContact[playerid][25], 0xFFFFFF4B);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][25], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][25], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][25], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][25], 0x00000000);

        textShowContact[playerid][26] = CreatePlayerTextDraw(playerid, 400.00073242188, 309.59997558594, "CELULAR");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][26], 0.093998000025749, 0.65999698638916);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][26], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][26], 0xFFFFFF2D);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][26], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][26], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][26], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][26], 0x00000000);

        textShowContact[playerid][27] = CreatePlayerTextDraw(playerid, 400.00073242188, 315.69998168945, fmat_return("%s", convertContact(numero)));
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][27], 0.14499700069427, 0.88999801874161);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][27], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][27], 0xFFFFFFB9);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][27], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][27], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][27], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][27], 0x00000000);

        textShowContact[playerid][28] = CreatePlayerTextDraw(playerid, 411.80078125, 276.69998168945, ">>");
        PlayerTextDrawLetterSize(playerid, textShowContact[playerid][28], 0.063997998833656, 1.1099970340729);
        PlayerTextDrawAlignment(playerid, textShowContact[playerid][28], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textShowContact[playerid][28], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textShowContact[playerid][28], true);
        PlayerTextDrawFont(playerid, textShowContact[playerid][28], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textShowContact[playerid][28], true);
        PlayerTextDrawBackgroundColour(playerid, textShowContact[playerid][28], 0x00000000);

        format(numeroChamada[playerid], 7, numero);

        // Mostrar os contatos

        Loop:i(0, 29)
            PlayerTextDrawShow(playerid, textShowContact[playerid][i]);

        // ... recriar o dynamic island

        recriarDynamicIsland(playerid);
    }
    else
        SendMensagemErro(playerid, "Houve um erro ao exibir este contato, tente novamente.");
    return 1;
}

// stock

stock convertContact(const string[])
{
    new cel[8];

    format(cel, 8, string);

    if(strlen(cel) > 3)
        strins(cel, "-", 3);

    return cel;
}

stock IsValidContato(const name[])
{
    new
        i, len = strlen(name);

    if(len < 3 || len > 23)
        return 0;

    while(i < len)
    {
        switch(name[i])
        {
            case ' ', 'a'..'z', 'A'..'Z', '0'..'9', '_':
                i++;

            default:
                return 0;
        }
    }
    return 1;
}

stock IsContatoOnline(numero)
{
    foreach(new i: PlayerLogged)
    {
        if(PlayerInfo[i][pNumber] == numero)
            return 1;
    }
    return 0;
}

stock ligarCelular(playerid, const numero[])
{
    if(PlayerMutado[playerid])
        return SendMensagemErro(playerid, "Você não pode realizar ligações pois foi calado.");

    if(PlayerInfo[playerid][pConnectTime] <  1)
        return SendMensagemErro(playerid, "Você precisa possui no mínimo 1+ horas jogadas para efetuar ligações!");

    if(PlayerInfo[playerid][pNumber] == 0)
        return SendMensagemErro(playerid, "Você não possui um Celular, compre na 24/7, use: /gps para localizar!");

    if(PlayerInfo[playerid][pJailed] != 0)
        return SendMensagemErro(playerid, "Você não pode fazer ligações estando preso.");

    if(PlayerInfo[playerid][pCreditos] < 2)
        return SendMensagemErro(playerid, "Você não possui no mínimo R$2 de Créditos, compre na 24/7, use: /gps para localizar!");

    if(Mobile[playerid] != INVALID_PLAYER_ID)
        return SendMensagemErro(playerid, "Você ja está em uma ligação, desligue primeiro antes de ligar novamente, use: /des!");

    new
        phonenumb = strval(numero);

    if(phonenumb == 0)
        return SendMensagemErro(playerid, "Você inseriu um Número Inválido!");

    if(phonenumb == PlayerInfo[playerid][pNumber])
        return SendMensagemErro(playerid, "Você não pode ligar para si mesmo!");

    foreach(new i: PlayerLogged)
    {
        if(PlayerInfo[i][pNumber] != phonenumb)
            continue;

        if(PlayerInfo[i][pJailed] != 0)
            return SendMensagemErro(playerid, "O jogador que você tentou ligar está preso, ele não pode receber ligações!");

        if(Sequestrado[i])
            return SendMensagemErro(playerid, "O jogador que você tentou ligar está calado ou sequestrado, ele não pode receber ligações!");

        if(PhoneOnline[i] > 0)
        {
            SendClientMessage(i, COR_AMARELO, "* [Celular] %s tentou ligar para você!", PlayerName(playerid));
            SendMensagemErro(playerid, "O celular chamado está fora da área de cobertura ou está desligado!");
            return 1;
        }

        if(Mobile[i] != INVALID_PLAYER_ID)
        {
            SendClientMessage(i, COR_AMARELO, "* [Celular] %s tentou ligar para você!", PlayerName(playerid));
            SendMensagemErro(playerid, "Este jogador já está em uma ligação!");
            return 1;
        }

        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_USECELLPHONE);
        SetPlayerAttachedObject(playerid, 9, 18870, 2, 0.033999, 0.015000, -0.112999, -2.000003, -1.100000, 38.400005, 1.000000, 1.000000, 1.000000);

        Mobile[playerid] = i;
        SendClientMessage(i, COR_AMARELO, "* [Ligação] %s está ligando para o seu celular, para atender digite: (/at).", PlayerName(playerid));

        format(stringPCMD, 79, "* [Ligação] %s pegou o seu celular e efetua uma ligação.", PlayerName(playerid));
        MensagemPerto(playerid, 30.0, COR_ROXO, stringPCMD, .ignorecolor = true);
        SendClientMessage(playerid, COR_BALLAS, "[Ligação]: Pressione na Tecla 'T' para falar no CHAT ou digite /des para desligar!");

        // ... sound

        new Float:pos[3];
        GetPlayerPos(i, pos[0], pos[1], pos[2]);

        PlayerPlaySound(playerid, 39052, 0.0, 0.0, 10.0);
        PlaySoundForPlayersInRange(20804, 30.0, pos[0], pos[1], pos[2]);

        // outros

        GameTextForPlayer(playerid, "~r~-R$2 de Créditos", 5000, 1);
        PlayerInfo[playerid][pCreditos] -= 2;

        CellTime[playerid] = 1;

        GiveSEmpresaMoney(2, 500);
        DepositarOrgGrana(7, 500);

        CancelSelectTextDraw(playerid);

        // dynamic island

        if(dynamicCriado[playerid])
        {
            Loop:list(0, 19)
                PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][list]);
        }

        // Crias as textdraw

        new icone;

        mysql_format(MySQL, MEGAString, sizeof MEGAString, "SELECT `contato_icone` FROM `contatos` WHERE `contato_owner_id` = %d AND `contato_numero` = '%e';", PlayerInfo[playerid][pID], numero);
        mysql_query(MySQL, MEGAString);

        if(cache_num_rows())
        {
            cache_get_value_int(0, "contato_icone", icone);
        }

        //

        textLigacao[playerid][0] = CreatePlayerTextDraw(playerid, 396.899993, 193.399536, "vehicle:vehicleenvmap128");
        PlayerTextDrawTextSize(playerid, textLigacao[playerid][0], 84.000000, 218.000000);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][0], TEXT_DRAW_ALIGN_LEFT);
        PlayerTextDrawColour(playerid, textLigacao[playerid][0], 0x000000FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][0], false);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][0], 255);
        PlayerTextDrawFont(playerid, textLigacao[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][0], false);

        textLigacao[playerid][1] = CreatePlayerTextDraw(playerid, 426.39990234375, 237.69998168945, fmat_return("LD_TATT:%s", listaImagens[icone])); // icone
        PlayerTextDrawTextSize(playerid, textLigacao[playerid][1], 27, 29);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][1], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][1], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][1], false);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][1], 255);
        PlayerTextDrawFont(playerid, textLigacao[playerid][1], TEXT_DRAW_FONT_SPRITE_DRAW);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][1], false);

        textLigacao[playerid][2] = CreatePlayerTextDraw(playerid, 440, 207, "_~n~~w~~h~chamando...~n~_");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][2], 0.10400000214577, 0.66000002622604);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][2], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][2], 0x55FF55FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][2], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][2], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][2], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][2], 0x00000000);

        textLigacao[playerid][3] = CreatePlayerTextDraw(playerid, 440, 276, fmat_return("%s", PlayerName(i)));
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][3], 0.12899899482727, 0.66999900341034);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][3], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][3], 0xFFFFFFFF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][3], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][3], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][3], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][3], 0x00000000);

        textLigacao[playerid][4] = CreatePlayerTextDraw(playerid, 440.30017089844, 349.69998168945, "N");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][4], 0.19299900531769, 0.91999900341034);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][4], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][4], 0x000000FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][4], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][4], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][4], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][4], 0x00000000);

        textLigacao[playerid][5] = CreatePlayerTextDraw(playerid, 440, 282.79998779297, fmat_return("%s", convertContact(numero)));
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][5], 0.0979989990592, 0.77999901771545);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][5], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][5], 0xFFFFFF46);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][5], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][5], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][5], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][5], 0x00000000);

        textLigacao[playerid][6] = CreatePlayerTextDraw(playerid, 440.20043945313, 367.00012207031, "desligar");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][6], 0.096997998654842, 0.66999697685242);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][6], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][6], 0xFFFFFF32);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][6], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][6], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][6], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][6], 0x00000000);

        textLigacao[playerid][7] = CreatePlayerTextDraw(playerid, 433.99975585938, 348.89999389648, "bgbutton");
        PlayerTextDrawBoxColour(playerid, textLigacao[playerid][7], 0xFF3232FF);
        PlayerTextDrawFont(playerid, textLigacao[playerid][7], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][7], 0.40999901294708, 1.25);
        PlayerTextDrawTextSize(playerid, textLigacao[playerid][7], 446.19970703125, 22);
        PlayerTextDrawColour(playerid, textLigacao[playerid][7], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][7], true);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][7], true);
        PlayerTextDrawUseBox(playerid, textLigacao[playerid][7], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][7], 0x00000000);

        // Mostrar os contatos

        Loop:list(0, 8)
            PlayerTextDrawShow(playerid, textLigacao[playerid][list]);

        // ... recriar o dynamic island

        recriarDynamicIsland(playerid);

        // Caso celular do oponente estiver ligado

        if(celularAberto[i])
        {
            // dynamic island

            if(dynamicCriado[i])
            {
                Loop:list(0, 19)
                {
                    if(list == 1 || list == 3 || list == 8)
                        continue;

                    PlayerTextDrawHide(i, textDynamicIsland[i][list]);
                }
            }

            // MySQL

            mysql_format(MySQL, MEGAString, sizeof MEGAString, "SELECT `contato_icone` FROM `contatos` WHERE `contato_owner_id` = %d AND `contato_numero` = '%d';", PlayerInfo[i][pID], PlayerInfo[playerid][pNumber]);
            mysql_query(MySQL, MEGAString);

            if(cache_num_rows())
            {
                cache_get_value_int(0, "contato_icone", icone);
            }

            //

            dynamicLigacao[i][0] = CreatePlayerTextDraw(i, 400.167999, 196.563995, "box");
            PlayerTextDrawLetterSize(i, dynamicLigacao[i][0], 0.194333, 2.330370);
            PlayerTextDrawTextSize(i, dynamicLigacao[i][0], 478.000000, 15.000000);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][0], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][0], 0x00000000);
            PlayerTextDrawUseBox(i, dynamicLigacao[i][0], true);
            PlayerTextDrawBoxColour(i, dynamicLigacao[i][0], 255);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][0], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][0], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][0], TEXT_DRAW_FONT_1);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][0], true);

            dynamicLigacao[i][1] = CreatePlayerTextDraw(i, 401.466522, 200.340927, fmat_return("LD_TATT:%s", listaImagens[icone]));
            PlayerTextDrawTextSize(i, dynamicLigacao[i][1], 12.000000, 14.000000);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][1], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][1], -1);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][1], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][1], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][1], TEXT_DRAW_FONT_SPRITE_DRAW);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][1], false);

            dynamicLigacao[i][2] = CreatePlayerTextDraw(i, 415.299957, 205.174118, EncurtarTexto(15, PlayerName(playerid)));
            PlayerTextDrawLetterSize(i, dynamicLigacao[i][2], 0.111000, 0.569998);
            PlayerTextDrawTextSize(i, dynamicLigacao[i][2], 203.000000, 0.000000);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][2], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][2], -1);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][2], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][2], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][2], TEXT_DRAW_FONT_1);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][2], true);

            dynamicLigacao[i][3] = CreatePlayerTextDraw(i, 415.066619, 200.073806, "Ligacao");
            PlayerTextDrawLetterSize(i, dynamicLigacao[i][3], 0.111000, 0.569998);
            PlayerTextDrawTextSize(i, dynamicLigacao[i][3], 203.000000, 0.000000);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][3], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][3], 1499027967);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][3], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][3], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][3], TEXT_DRAW_FONT_1);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][3], true);

            dynamicLigacao[i][4] = CreatePlayerTextDraw(i, 461.433410, 198.211227, "ld_beat:chit"); // Aceitar
            PlayerTextDrawTextSize(i, dynamicLigacao[i][4], 16.000000, 18.000000);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][4], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][4], 159645439);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][4], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][4], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][4], TEXT_DRAW_FONT_SPRITE_DRAW);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][4], false);
            PlayerTextDrawSetSelectable(i, dynamicLigacao[i][4], true);

            dynamicLigacao[i][5] = CreatePlayerTextDraw(i, 448.232604, 198.211227, "ld_beat:chit"); // Fechar
            PlayerTextDrawTextSize(i, dynamicLigacao[i][5], 16.000000, 18.000000);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][5], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][5], -12240385);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][5], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][5], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][5], TEXT_DRAW_FONT_SPRITE_DRAW);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][5], false);
            PlayerTextDrawSetSelectable(i, dynamicLigacao[i][5], true);

            dynamicLigacao[i][6] = CreatePlayerTextDraw(i, 453.733306, 203.129669, "X");
            PlayerTextDrawLetterSize(i, dynamicLigacao[i][6], 0.199333, 0.807703);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][6], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][6], -1);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][6], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][6], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][6], TEXT_DRAW_FONT_1);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][6], true);

            dynamicLigacao[i][7] = CreatePlayerTextDraw(i, 466.834167, 203.129669, "C");
            PlayerTextDrawLetterSize(i, dynamicLigacao[i][7], 0.216333, 0.861630);
            PlayerTextDrawAlignment(i, dynamicLigacao[i][7], TEXT_DRAW_ALIGN_LEFT);
            PlayerTextDrawColour(i, dynamicLigacao[i][7], -1);
            PlayerTextDrawSetShadow(i, dynamicLigacao[i][7], false);
            PlayerTextDrawBackgroundColour(i, dynamicLigacao[i][7], 255);
            PlayerTextDrawFont(i, dynamicLigacao[i][7], TEXT_DRAW_FONT_1);
            PlayerTextDrawSetProportional(i, dynamicLigacao[i][7], true);

            Loop:list(0, 8)
                PlayerTextDrawShow(i, dynamicLigacao[i][list]);
        }

        // Ap�s liga��o ... ----------------------------------------------------------------------------------------------------

        textLigacao[playerid][8] = CreatePlayerTextDraw(playerid, 428.40014648438, 205.80010986328, "C");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][8], 0.082998000085354, 0.91999900341034);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][8], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][8], 0x00FF00FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][8], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][8], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][8], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][8], 0x00000000);

        textLigacao[playerid][9] = CreatePlayerTextDraw(playerid, 429.2001953125, 205.9001159668, ".");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][9], 0.20299899578094, 0.91999900341034);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][9], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][9], 0x00FF00FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][9], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][9], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][9], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][9], 0x00000000);

        textLigacao[playerid][10] = CreatePlayerTextDraw(playerid, 429.2001953125, 202.3000793457, ".");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][10], 0.20299899578094, 0.91999900341034);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][10], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][10], 0x00FF00FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][10], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][10], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][10], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][10], 0x00000000);

        textLigacao[playerid][11] = CreatePlayerTextDraw(playerid, 414.2001953125, 313.3000793457, "u");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][11], 0.28299900889397, 0.61999797821045);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][11], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][11], 0xFFFFFF55);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][11], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][11], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][11], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][11], 0x00000000);

        textLigacao[playerid][12] = CreatePlayerTextDraw(playerid, 414.2001953125, 321.40008544922, "T");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][12], 0.18299899995327, -0.47999900579453);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][12], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][12], 0xFFFFFF55);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][12], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][12], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][12], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][12], 0x00000000);

        textLigacao[playerid][13] = CreatePlayerTextDraw(playerid, 414.2001953125, 313.3000793457, "u");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][13], 0.28299900889397, 0.61999797821045);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][13], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][13], 0xFFFFFF55);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][13], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][13], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][13], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][13], 0x00000000);

        textLigacao[playerid][14] = CreatePlayerTextDraw(playerid, 414.39990234375, 312.20013427734, "bar");
        PlayerTextDrawBoxColour(playerid, textLigacao[playerid][14], 0xFFFFFF55);
        PlayerTextDrawFont(playerid, textLigacao[playerid][14], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][14], 0.5, 0.27999800443649);
        PlayerTextDrawTextSize(playerid, textLigacao[playerid][14], 413.90002441406, 0);
        PlayerTextDrawColour(playerid, textLigacao[playerid][14], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][14], true);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][14], true);
        PlayerTextDrawUseBox(playerid, textLigacao[playerid][14], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][14], 0x00000000);

        textLigacao[playerid][15] = CreatePlayerTextDraw(playerid, 409.90002441406, 308.50009155273, "\\");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][15], 0.58300000429153, 1.3199980258942);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][15], TEXT_DRAW_ALIGN_NONE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][15], 0xFF3232FF);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][15], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][15], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][15], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][15], 0x00000000);

        textLigacao[playerid][16] = CreatePlayerTextDraw(playerid, 414.50012207031, 321.9001159668, "MUDO");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][16], 0.094999000430107, 0.57999902963638);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][16], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][16], 0xFFFFFF32);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][16], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][16], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][16], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][16], 0x00000000);

        textLigacao[playerid][17] = CreatePlayerTextDraw(playerid, 462.29992675781, 315.2001953125, "bar");
        PlayerTextDrawBoxColour(playerid, textLigacao[playerid][17], 0x555555FF);
        PlayerTextDrawFont(playerid, textLigacao[playerid][17], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][17], 0.5, 0);
        PlayerTextDrawTextSize(playerid, textLigacao[playerid][17], 461.90002441406, -3);
        PlayerTextDrawColour(playerid, textLigacao[playerid][17], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][17], true);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][17], true);
        PlayerTextDrawUseBox(playerid, textLigacao[playerid][17], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][17], 0x00000000);

        textLigacao[playerid][18] = CreatePlayerTextDraw(playerid, 464.19995117188, 313.20025634766, "bar");
        PlayerTextDrawBoxColour(playerid, textLigacao[playerid][18], 0x555555FF);
        PlayerTextDrawFont(playerid, textLigacao[playerid][18], TEXT_DRAW_FONT_1);
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][18], 0.5, 0.44999900460243);
        PlayerTextDrawTextSize(playerid, textLigacao[playerid][18], 463.49987792969, -3);
        PlayerTextDrawColour(playerid, textLigacao[playerid][18], 0x00000000);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][18], true);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][18], true);
        PlayerTextDrawUseBox(playerid, textLigacao[playerid][18], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][18], 0x00000000);

        textLigacao[playerid][19] = CreatePlayerTextDraw(playerid, 467.80029296875, 311.9001159668, "X");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][19], 0.16500000655651, 0.70999902486801);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][19], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][19], 0xFFFFFF55);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][19], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][19], TEXT_DRAW_FONT_1);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][19], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][19], 0x00000000);

        textLigacao[playerid][20] = CreatePlayerTextDraw(playerid, 463.80004882813, 321.9001159668, "AUDIO");
        PlayerTextDrawLetterSize(playerid, textLigacao[playerid][20], 0.094999000430107, 0.57999902963638);
        PlayerTextDrawAlignment(playerid, textLigacao[playerid][20], TEXT_DRAW_ALIGN_CENTRE);
        PlayerTextDrawColour(playerid, textLigacao[playerid][20], 0xFFFFFF32);
        PlayerTextDrawSetShadow(playerid, textLigacao[playerid][20], true);
        PlayerTextDrawFont(playerid, textLigacao[playerid][20], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textLigacao[playerid][20], true);
        PlayerTextDrawBackgroundColour(playerid, textLigacao[playerid][20], 0x00000000);
        return 5;
    }

    SendMensagemErro(playerid, "O número chamado está ocupado, tente novamente mais tarde!");
    return 1;
}

stock desligarCelular(playerid)
{
    if(!celularAberto[playerid])
        return 0;

    destruirNotificacoes(playerid);

    Loop:i(0, sizeof(textCelular))
        TextDrawHideForPlayer(playerid, textCelular[i]);

    celularAberto[playerid] = false;
    CancelSelectTextDraw(playerid);

    if(dynamicCriado[playerid])
    {
        Loop:i(0, 19)
            PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][i]);
    }

    // ...

    if(chamadaAberta[playerid])
    {
        Loop:i(0, 20)
            PlayerTextDrawDestroy(playerid, textChamada[playerid][i]);

        chamadaAberta[playerid] = false;
    }
    else if(vendoContato[playerid])
    {
        Loop:i(0, 29)
            PlayerTextDrawDestroy(playerid, textShowContact[playerid][i]);

        Loop:i(0, 7)
            contatoSelecionado[playerid][i] = 0;

        vendoContato[playerid] = false;
    }
    else if(contatosAberto[playerid])
    {
        Loop:i(0, 8)
            PlayerTextDrawDestroy(playerid, textContatos[playerid][i]);

        Loop:i(0, 7)
        {
            PlayerTextDrawDestroy(playerid, textContatosLista_Foto[playerid][i]);
            PlayerTextDrawDestroy(playerid, textContatosLista_Nome[playerid][i]);
            PlayerTextDrawDestroy(playerid, textContatosLista_Numero[playerid][i]);
            PlayerTextDrawDestroy(playerid, textContatosLista_Status[playerid][i]);
        }

        contatosAberto[playerid] = false;
    }
    else if(chamadaAberta[playerid])
    {
        Loop:i(0, 20)
            PlayerTextDrawDestroy(playerid, textChamada[playerid][i]);

        chamadaAberta[playerid] = false;
    }

    // ...

    if(Mobile[playerid] != INVALID_PLAYER_ID)
    {
        new caller = Mobile[playerid];
        if(CheckConnect(caller))
        {
            // Fechar as textdraw

            if(Mobile[caller] == playerid)
            {
                Loop:list(0, 21)
                {
                    PlayerTextDrawDestroy(playerid, textLigacao[playerid][list]);
                    PlayerTextDrawDestroy(caller, textLigacao[caller][list]);
                }

                Loop:i(6, sizeof(textCelular))
                    TextDrawShowForPlayer(caller, textCelular[i]);

                SelectTextDraw(caller, 0xFFFFFFFF);
            }
            else
            {
                if(celularAberto[caller])
                {
                    Loop:list(0, 8)
                        PlayerTextDrawDestroy(caller, dynamicLigacao[caller][list]);

                    Loop:i(0, 19)
                    {
                        if(i == 1 || i == 3 || i == 8)
                            continue;

                        PlayerTextDrawShow(caller, textDynamicIsland[caller][i]);
                    }
                }

                Loop:list(0, 21)
                    PlayerTextDrawDestroy(playerid, textLigacao[playerid][list]);
            }

            // ...

            SendClientMessage(caller, COR_GRAD2, "Desligaram do outro lado da linha.");
            SendClientMessage(playerid, COR_GRAD2, "Você desligou seu celular.");

            CellTime[caller] = CellTime[playerid] = 0;
            CallSeconds[caller] = CallSeconds[playerid] = 0;

            PlayerPlaySound(playerid, 6400, 0, 0, 0);
            PlayerPlaySound(caller, 6400, 0, 0, 0);

            Mobile[caller] = INVALID_PLAYER_ID;
            Mobile[playerid] = INVALID_PLAYER_ID;



            if(GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_USECELLPHONE)
            {
                SetPlayerSpecialAction(playerid, SPECIAL_ACTION_STOPUSECELLPHONE);
                RemovePlayerAttachedObject(playerid, 9);
            }

            if(GetPlayerSpecialAction(caller) == SPECIAL_ACTION_USECELLPHONE)
            {
                SetPlayerSpecialAction(caller, SPECIAL_ACTION_STOPUSECELLPHONE);
                RemovePlayerAttachedObject(caller, 9);
            }
            return 1;
        }
    }
    else
    {
        foreach(new i: PlayerLogged)
        {
            if(Mobile[i] != playerid)
                continue;

            Mobile[i] = INVALID_PLAYER_ID;
            CellTime[i] = 0;

            StopAudioStreamForPlayer(i);

            if(GetPlayerSpecialAction(i) == SPECIAL_ACTION_USECELLPHONE)
            {
                SetPlayerSpecialAction(i, SPECIAL_ACTION_STOPUSECELLPHONE);
                RemovePlayerAttachedObject(i, 9);
            }

            // ap�s ..

            Loop:list(6, sizeof(textCelular))
                TextDrawShowForPlayer(i, textCelular[list]);

            SelectTextDraw(i, 0xFFFFFFFF);

            // Apagar o dynamic island da liga��o

            Loop:list(0, 8)
                PlayerTextDrawDestroy(playerid, dynamicLigacao[playerid][list]);

            Loop:list(0, 19)
                PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][list]);

            // Destruir a liga��o

            Loop:list(0, 21)
                PlayerTextDrawDestroy(i, textLigacao[i][list]);

            // Enviar as mensagens

            SendClientMessage(playerid, COR_SERVER, "[Ligação] {FFFFFF}Você recusou a ligação de %s.", PlayerName(i));
            SendClientMessage(i, COR_SERVER, "[Ligação] {FFFFFF}%s recusou a sua ligação.", PlayerName(playerid));
            break;
        }
    }
    return 1;
}

stock exibirCelularNotificacoes(playerid)
{
    if(!CheckConnect(playerid))
        return 0;

    if(exibindoNotificacoes[playerid])
        return 0;

    new
        Query[85];

    mysql_format(MySQL, Query, sizeof Query, "SELECT id FROM `notificacoes` WHERE nick = '%e' AND lida = 0;", PlayerName(playerid));
    mysql_tquery(MySQL, Query, "queryExibirNotificacoesC", "d", playerid);

    return 1;
}

RP::queryExibirNotificacoesC(playerid)
{
    if(!CheckConnect(playerid))
        return 0;

    if(exibindoNotificacoes[playerid])
        return 0;

    new nao_lidas;
    cache_get_row_count(nao_lidas);

    if(nao_lidas > 0)
    {
        textNotificacoesQuantidade[playerid][0] = CreatePlayerTextDraw(playerid, 446.632843, 372.070770, "ld_beat:chit");
        PlayerTextDrawTextSize(playerid, textNotificacoesQuantidade[playerid][0], 9.000000, 10.000000);
        PlayerTextDrawAlignment(playerid, textNotificacoesQuantidade[playerid][0], TEXT_DRAW_ALIGN_LEFT);
        PlayerTextDrawColour(playerid, textNotificacoesQuantidade[playerid][0], -12240385);
        PlayerTextDrawSetShadow(playerid, textNotificacoesQuantidade[playerid][0], false);
        PlayerTextDrawBackgroundColour(playerid, textNotificacoesQuantidade[playerid][0], 255);
        PlayerTextDrawFont(playerid, textNotificacoesQuantidade[playerid][0], TEXT_DRAW_FONT_SPRITE_DRAW);
        PlayerTextDrawSetProportional(playerid, textNotificacoesQuantidade[playerid][0], false);
        PlayerTextDrawSetSelectable(playerid, textNotificacoesQuantidade[playerid][0], true);

        textNotificacoesQuantidade[playerid][1] = CreatePlayerTextDraw(playerid, 449.333282, 373.433349, fmat_return("%d", nao_lidas));
        PlayerTextDrawLetterSize(playerid, textNotificacoesQuantidade[playerid][1], 0.147333, 0.658371);
        PlayerTextDrawAlignment(playerid, textNotificacoesQuantidade[playerid][1], TEXT_DRAW_ALIGN_LEFT);
        PlayerTextDrawColour(playerid, textNotificacoesQuantidade[playerid][1], -1);
        PlayerTextDrawSetShadow(playerid, textNotificacoesQuantidade[playerid][1], false);
        PlayerTextDrawBackgroundColour(playerid, textNotificacoesQuantidade[playerid][1], 255);
        PlayerTextDrawFont(playerid, textNotificacoesQuantidade[playerid][1], TEXT_DRAW_FONT_2);
        PlayerTextDrawSetProportional(playerid, textNotificacoesQuantidade[playerid][1], true);

        Loop:list(0, 2)
            PlayerTextDrawShow(playerid, textNotificacoesQuantidade[playerid][list]);

        exibindoNotificacoes[playerid] = true;
    }
    return 1;
}

RP::destruirNotificacoes(playerid)
{
    if(!CheckConnect(playerid))
        return 0;

    if(!exibindoNotificacoes[playerid])
        return 0;

    Loop:list(0, 2)
        PlayerTextDrawDestroy(playerid, textNotificacoesQuantidade[playerid][list]);

    exibindoNotificacoes[playerid] = false;
    return 0;
}

stock abrirBlaze(playerid, fecharpadrao = true)
{
    if(!celularAberto[playerid] || blazeAberta[playerid])
        return 0;

    blazeAberta[playerid] = true;

    // Fechar uns aplicativos primeiro

    if(fecharpadrao)
    {
        Loop:i(6, sizeof(textCelular))
            TextDrawHideForPlayer(playerid, textCelular[i]);
    }

    // dynamic island

    if(dynamicCriado[playerid])
    {
        Loop:i(0, 19)
            PlayerTextDrawDestroy(playerid, textDynamicIsland[playerid][i]);
    }

    // Outros

    return 1;
}
