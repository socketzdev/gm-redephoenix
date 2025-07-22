new Text:invTrade[6];

new PlayerText:invTradePlayer[MAX_PLAYERS][6];
new PlayerText:invTradeBox[MAX_PLAYERS][16];

// Variï¿½veis do Trade

enum enum_TradeInfo
{
	bool:tAberto,
	bool:tPronto,

	tID,

	bool:tEnviandoSolicitacao,
	tDelay,

	tGrana,
	tMoedas,
	tOuros,

	tItens[4],
	tUnidades[4],

	tVendedor,
	tComprador,

	tTempo
}
new TradeInfo[MAX_PLAYERS][enum_TradeInfo],
	aguardarTrade[MAX_PLAYERS];

// Stocks

stock IniciarTrade(playerid)
{
	if(!MenuSistema[sistema_trade][msStatus])
		return SendMensagemErro(playerid, "O Trade de Itens está desativado, consulte usando: (/menusistema).");

    if(EscolhendoItem[playerid] != ESCOLHENDO_NULL)
        return SendMensagemErro(playerid, "Você não pode usar essa opção agora.");

	if(TradeInfo[playerid][tDelay]-gettime() > 0)
	    return SendClientMessage(playerid, 0xB4B5B7FF, "Você organizou seu inventário ou clicou em Trade/Vender a pouco tempo, aguarde %d segundos!", TradeInfo[playerid][tDelay]-gettime());

	if(TradeInfo[playerid][tAberto] || TradeInfo[playerid][tEnviandoSolicitacao])
		return SendClientMessage(playerid, COR_LIGHTRED, "Erro: {FFFFFF}Você já enviou/recebeu uma solicitação ou já está negociando com: %s!", PlayerName(TradeInfo[playerid][tID]));

	if(PlayerInfo[playerid][pConnectTime] < 5)
		return SendClientMessage(playerid, COR_AMARELO, "Você ou o negociador precisa ter no minímo 5 Horas Jogas para negociar via Trade!");

    new Float:Pos[3], PorPerto;
    GetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]);

	TradeInfo[playerid][tDelay] = gettime()+4;
    MEGAString[0] = EOS;

    foreach(new i: Player)
	{
 		if(!CheckConnect(i))
		 	continue;

		if(!IsPlayerInRangeOfPoint(i, 10.0, Pos[0], Pos[1], Pos[2]) || GetPlayerVirtualWorld(i) != GetPlayerVirtualWorld(playerid) || GetPlayerInterior(i) != GetPlayerInterior(playerid) || PlayerInfo[i][pJailed] != 0 || i == playerid || TVInfo[i][tvMonitorando])
			continue;

		format(MEGAString, sizeof MEGAString,  "%s%s[ID: %d]\n", MEGAString, PlayerName(i), i);
    	LoopShow[playerid][PorPerto] = i, PorPerto++;
	}

	if(PorPerto)
	{
    	ShowPlayerDialog(playerid, DIALOG_NEGOCIANDO, DIALOG_STYLE_LIST, "Clique no Jogador que deseja negociar:", MEGAString, "Negociar", "Cancelar");
        FecharInventario(playerid);
	}
	else
	{
	    ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, "ALERTA", "\
	    {FA8072}** não há nenhum jogador próximo a Você para poder abrir o TRADE!\n\n\n\
		{FA8072}OBS: {C0C0C0}Utilize o trade quando for negociar com jogadores itens, propriedades, moedas vip e etc, pois\n\
		é um sistema totalmente seguro e impedirá que você seja enganado.\n\n\
		{87CEFA}O Trade é um recurso que permite os jogadores a trocarem de itens.\n\n\
		{FFFFFF}A Troca só é feita após ambos os jogadores pressionarem em '{228B22}Pronto{FFFFFF}'(Confirmação).\n\
		Quando um dos negociantes clicarem em 'Pronto{FFFFFF}', não haverá a possibilidade de nenhum\n\
		mais adicionar ou remover o itens do TRADE, apenas aceitar para trocar ou recusar para\n\
		cancelar o TRADE. TORNANDO O SISTEMA TOTALMENTE SEGURO CONTRA CALOTES.\n\n\
		Os itens que forem adicionado ao trade, ficará visível por 'imagem';\n\
		No canto direito, ficará os itens que você quer trocar, e no canto esquerdo o do jogador que você\n\
		tiver negociando.\n\n\
		{FA8072}ATENÇÃO: {C0C0C0}Quando estiver fazendo TRADE com alguém, só clique em '{228B22}Pronto{C0C0C0}' quando certificar que o negociante\n\
		adicionou no painel o item que você deseja, pois caso os dois cliquem em 'Pronto', a troca será feita e não\n\
		haverá mais forma de desfazer.", "Fechar", "");
	}
	return 1;
}

stock FecharTrade(playerid)
{
	if(CheckConnect(TradeInfo[playerid][tID]))
	{
        CancelSelectTextDraw(TradeInfo[playerid][tID]);

		TradeInfo[TradeInfo[playerid][tID]][tAberto] = false;
		TradeInfo[TradeInfo[playerid][tID]][tPronto] = false;
		TradeInfo[TradeInfo[playerid][tID]][tEnviandoSolicitacao] = false;
		TradeInfo[TradeInfo[playerid][tID]][tDelay] = 0;

		GivePlayerMoneyEx(TradeInfo[playerid][tID], TradeInfo[TradeInfo[playerid][tID]][tGrana]), TradeInfo[TradeInfo[playerid][tID]][tGrana] = 0;
		GivePlayerMoedas(TradeInfo[playerid][tID], TradeInfo[TradeInfo[playerid][tID]][tMoedas]), TradeInfo[TradeInfo[playerid][tID]][tMoedas] = 0;
		PlayerInfo[TradeInfo[playerid][tID]][pOuros] += TradeInfo[TradeInfo[playerid][tID]][tOuros], TradeInfo[TradeInfo[playerid][tID]][tOuros] = 0;

		Loop:i(0, 6)
            TextDrawHideForPlayer(TradeInfo[playerid][tID], invTrade[i]);

        Loop:i(0, 4)
        {
	 		if(TradeInfo[TradeInfo[playerid][tID]][tItens][i] != INVALID_ITEM_ID)
	 		{
	   			AddItem(TradeInfo[playerid][tID], TradeInfo[TradeInfo[playerid][tID]][tItens][i], TradeInfo[TradeInfo[playerid][tID]][tUnidades][i]);
	   			TradeInfo[TradeInfo[playerid][tID]][tItens][i] = INVALID_ITEM_ID, TradeInfo[TradeInfo[playerid][tID]][tUnidades][i] = 0;
			}
		}

		if(PlayerVelocimetro[TradeInfo[playerid][tID]])
		{
			if(ConfigInfo[TradeInfo[playerid][tID]][cVelocimetro] == 1)
			{
			    Loop:i(0, 6)
			    {
					if(i < 4)
			        	TextDrawShowForPlayer(TradeInfo[playerid][tID], textVelocimetro3[i]);
			    	PlayerTextDrawShow(TradeInfo[playerid][tID], textVelocimetroPlayer3[TradeInfo[playerid][tID]][i]);
				}
			}
		 	else if(ConfigInfo[TradeInfo[playerid][tID]][cVelocimetro] == 3)
		 	{
		 	    Loop:i(0, 6)
	 				PlayerTextDrawShow(TradeInfo[playerid][tID], textVelocimetroPlayer2[TradeInfo[playerid][tID]][i]);
			}
		}

	    HideVisualTrade(TradeInfo[playerid][tID]);
		OnPlayerSave(TradeInfo[playerid][tID]), SalvarInventario(TradeInfo[playerid][tID]);

		TradeInfo[TradeInfo[playerid][tID]][tVendedor] = INVALID_PLAYER_ID;
		TradeInfo[TradeInfo[playerid][tID]][tComprador] = INVALID_PLAYER_ID;

		TradeInfo[TradeInfo[playerid][tID]][tID] = INVALID_PLAYER_ID;
	}
	if(CheckConnect(playerid))
	{
	    CancelSelectTextDraw(playerid);

		TradeInfo[playerid][tAberto] = false;
		TradeInfo[playerid][tPronto] = false;
		TradeInfo[playerid][tEnviandoSolicitacao] = false;
		TradeInfo[playerid][tDelay] = 0;

		GivePlayerMoneyEx(playerid, TradeInfo[playerid][tGrana]), TradeInfo[playerid][tGrana] = 0;
		GivePlayerMoedas(playerid, TradeInfo[playerid][tMoedas]), TradeInfo[playerid][tMoedas] = 0;
		PlayerInfo[playerid][pOuros] += TradeInfo[playerid][tOuros], TradeInfo[playerid][tOuros] = 0;

		Loop:i(0, 6)
            TextDrawHideForPlayer(playerid, invTrade[i]);

        Loop:i(0, 4)
        {
			if(TradeInfo[playerid][tItens][i] != INVALID_ITEM_ID)
			{
			  	AddItem(playerid, TradeInfo[playerid][tItens][i], TradeInfo[playerid][tUnidades][i]);
	  			TradeInfo[playerid][tItens][i] = INVALID_ITEM_ID, TradeInfo[playerid][tUnidades][i] = 0;
			}
		}

		if(PlayerVelocimetro[playerid])
		{
			if(ConfigInfo[playerid][cVelocimetro] == 1)
			{
			    Loop:i(0, 6)
			    {
					if(i < 4)
			        	TextDrawShowForPlayer(playerid, textVelocimetro3[i]);
			    	PlayerTextDrawShow(playerid, textVelocimetroPlayer3[playerid][i]);
				}
			}
		 	else if(ConfigInfo[playerid][cVelocimetro] == 3)
		 	{
		 	    Loop:i(0, 6)
	 				PlayerTextDrawShow(playerid, textVelocimetroPlayer2[playerid][i]);
			}
		}

		HideVisualTrade(playerid);
		OnPlayerSave(playerid), SalvarInventario(playerid);

		TradeInfo[playerid][tVendedor] = INVALID_PLAYER_ID;
		TradeInfo[playerid][tComprador] = INVALID_PLAYER_ID;

		TradeInfo[playerid][tID] = INVALID_PLAYER_ID;
	}
	return 1;
}

stock AdicionarItemTrade(playerid)
{
    if(TradeInfo[TradeInfo[playerid][tID]][tPronto])
        return SendClientMessage(playerid, COR_SERVER, "Você não pode adicionar itens pois %s já confirmou, clique em 'Pronto' para finalizar a troca ou pressione 'ESC' para cancelar!", PlayerName(TradeInfo[playerid][tID]));

    if(TradeInfo[playerid][tPronto])
        return SendClientMessage(playerid, COR_SERVER, "Você não pode adicionar mais item pois você já confirmou!");

    ShowPlayerDialog(playerid, DIALOG_TRADE, DIALOG_STYLE_LIST, "{6E6E6E}Trade > {FFFFFF}Adicionar Item", "\
	{6E6E6E}Adicionar {FFFFFF}Item\n\
	{6E6E6E}Adicionar {FFFFFF}Dinheiro\n\
	{6E6E6E}Adicionar {FFFFFF}Moedas VIP\n\
	{6E6E6E}Adicionar {FFFFFF}Ouros\n\
	{6E6E6E}Adicionar {FFFFFF}Casa\n\
	{6E6E6E}Adicionar {FFFFFF}Empresa\n\
	{6E6E6E}Adicionar {FFFFFF}Fazenda", "Selecionar", "Sair");
	return 1;
}

stock ResetarTrade(playerid)
{
    if(TradeInfo[TradeInfo[playerid][tID]][tPronto])
        return SendClientMessage(playerid, COR_SERVER, "Você não pode adicionar itens pois %s já confirmou, clique em 'Pronto' para finalizar a troca ou pressione 'ESC' para cancelar!", PlayerName(TradeInfo[playerid][tID]));

    if(TradeInfo[playerid][tPronto])
        return SendClientMessage(playerid, COR_SERVER, "Você não pode adicionar mais item pois Você já confirmou!");

	GivePlayerMoneyEx(playerid, TradeInfo[playerid][tGrana]);
	TradeInfo[playerid][tGrana] = 0;

	GivePlayerMoedas(playerid, TradeInfo[playerid][tMoedas]);
	TradeInfo[playerid][tMoedas] = 0;

	PlayerInfo[playerid][pOuros] += TradeInfo[playerid][tOuros];
	TradeInfo[playerid][tOuros] = 0;

	Loop:i(0, 16)
	{
	    if(i < 8)
	    {
	        PlayerTextDrawHide(playerid, invTradeBox[playerid][i]);
	    }
	    if(i >= 8)
	    {
	    	PlayerTextDrawHide(TradeInfo[playerid][tID], invTradeBox[TradeInfo[playerid][tID]][i]);
		}
	    if(i < 4)
		{
  		    if(TradeInfo[playerid][tItens][i] == INVALID_ITEM_ID)
  		        continue;

	        AddItem(playerid, TradeInfo[playerid][tItens][i], TradeInfo[playerid][tUnidades][i]);

			TradeInfo[playerid][tItens][i] = INVALID_ITEM_ID;
			TradeInfo[playerid][tUnidades][i] = 0;
		}
	}

	PlayerTextDrawSetString(playerid, invTradePlayer[playerid][3], "Moedas VIP: 0~n~Dinheiro: 0~n~Ouros: 0");
	PlayerTextDrawSetString(TradeInfo[playerid][tID], invTradePlayer[TradeInfo[playerid][tID]][5], "Moedas VIP: 0~n~Dinheiro: 0~n~Ouros: 0");

	ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, " ", "\
	{ff6347}Alerta: {848484}Você resetou seu Trade de Item.\n\
	Os itens, dinheiro, Moedas e Ouros retornaram!", "Fechar", "");
	return 1;
}

stock ConfirmarTrade(playerid, pergunta = true)
{
	if(!CheckConnect(TradeInfo[playerid][tID]))
		return FecharTrade(playerid), SendMensagemErro(playerid, "O jogador com quem você estava negociando não está mais on-line.");

	new
		giveid = TradeInfo[playerid][tID];

    if(TradeInfo[giveid][tPronto])
    {
		if(pergunta)
		{
			if(TradeInfo[giveid][tMoedas] < 1)
			{
				ShowPlayerDialog(playerid, DIALOG_ROUBO_TRADE, DIALOG_STYLE_INPUT, "Proteção do Trade", "\
				{00FF00}O negociante já clicou em Confirmar.\n\n\
				{FFFFFF}Você clicou em confirmar, porém o jogador não colocou nenhuma quantia de\n\
				Moedas VIP no trade, Você realmente deseja fazer a troca?\n\n\
				{6E6E6E}Caso deseja, digite a palavra 'sim' embaixo.", "Confirmar", "Cancelar");
				return 1;
			}
		}

        format(MEGAString, sizeof MEGAString, "\
		{FFFFFF}Informações completa da negociação abaixo:\n\n\
		{00AAFF}%s Recebeu de %s (ITENS):\n", PlayerName(giveid), PlayerName(playerid));

		Loop:i(0, 4)
		{
		    if(TradeInfo[playerid][tItens][i] == INVALID_ITEM_ID)
		        continue;

	        if(TradeInfo[playerid][tItens][i] == 1272)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Casa {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pHousekey]);
			else if(TradeInfo[playerid][tItens][i] == 1273)
	        {
	            if(PlayerInfo[playerid][pBizkey] >= 100)
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pBizkey]-100);
 				else
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pBizkey]);
			}
	        else if(TradeInfo[playerid][tItens][i] == 1580)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Fazenda {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pFazkey]);
			else
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}%s {848484}(Unidades: %s)\n", MEGAString, NomeItemID(TradeInfo[playerid][tItens][i]), ConvertMoney(TradeInfo[playerid][tUnidades][i]));
		}

	    format(MEGAString, sizeof MEGAString, "%s\n\n{00AAFF}%s Recebeu de %s (ITENS):\n", MEGAString, PlayerName(playerid), PlayerName(giveid));

		Loop:i(0, 4)
		{
		    if(TradeInfo[giveid][tItens][i] == INVALID_ITEM_ID)
		        continue;

	        if(TradeInfo[giveid][tItens][i] == 1272)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Casa {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pHousekey]);
	        else if(TradeInfo[giveid][tItens][i] == 1273)
	        {
	            if(PlayerInfo[giveid][pBizkey] >= 100)
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pBizkey]-100);
 				else
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pBizkey]);
			}
	        else if(TradeInfo[giveid][tItens][i] == 1580)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Fazenda {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pFazkey]);
			else
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}%s {848484}(Unidades: %s)\n", MEGAString, NomeItemID(TradeInfo[giveid][tItens][i]), ConvertMoney(TradeInfo[giveid][tUnidades][i]));
		}

	   	format(MEGAString, sizeof MEGAString, "\
		%s\n\n\
		{00AAFF}%s Recebeu de %s (Valores):\n\
		{FFFFFF}Dinheiro: {00AAFF}%s\n\
		{FFFFFF}Moedas VIP: {00AAFF}%s\n\
		{FFFFFF}Ouros: {00AAFF}%s\n\n\
		{00AAFF}%s Recebeu de %s (Valores):\n\
		{FFFFFF}Dinheiro: {00AAFF}%s\n\
		{FFFFFF}Moedas VIP: {00AAFF}%s\n\
		{FFFFFF}Ouros: {00AAFF}%s\n\n",
		MEGAString,
		PlayerName(giveid), PlayerName(playerid),
		ConvertMoney(TradeInfo[playerid][tGrana]), ConvertMoney(TradeInfo[playerid][tMoedas]), ConvertMoney(TradeInfo[playerid][tOuros]),
		PlayerName(playerid), PlayerName(giveid),
		ConvertMoney(TradeInfo[giveid][tGrana]), ConvertMoney(TradeInfo[giveid][tMoedas]), ConvertMoney(TradeInfo[giveid][tOuros]));

		ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, "Registro da Negociação", MEGAString, "Fechar", "");

		//

        format(MEGAString, sizeof MEGAString, "\
		{FFFFFF}Informações completa da negociação abaixo:\n\n\
		{00AAFF}%s Recebeu de %s (ITENS):\n", PlayerName(playerid), PlayerName(giveid));

        EscreverLog("Trade", "%s Recebeu de %s (ITENS):", PlayerName(playerid), PlayerName(giveid));

		Loop:i(0, 4)
		{
		    if(TradeInfo[giveid][tItens][i] == INVALID_ITEM_ID)
		        continue;

	        if(TradeInfo[giveid][tItens][i] == 1272)
	        {
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Casa {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pHousekey]);
                EscreverLog("Trade", "Casa (ID: %d)", PlayerInfo[giveid][pHousekey]);
			}
	        else if(TradeInfo[giveid][tItens][i] == 1273)
	        {
	            if(PlayerInfo[giveid][pBizkey] >= 100)
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pBizkey]-100);
				else
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pBizkey]);
                EscreverLog("Trade", "Empresa (ID: %d)", PlayerInfo[giveid][pBizkey]);
			}
	        else if(TradeInfo[giveid][tItens][i] == 1580)
	        {
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Fazenda {848484}(ID: %d)\n", MEGAString, PlayerInfo[giveid][pFazkey]);
                EscreverLog("Trade", "Fazenda (ID: %d)", PlayerInfo[giveid][pFazkey]);
			}
			else
			{
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}%s {848484}(Unidades: %s)\n", MEGAString, NomeItemID(TradeInfo[giveid][tItens][i]), ConvertMoney(TradeInfo[giveid][tUnidades][i]));
                EscreverLog("Trade", "%s (Unidades: %s)", NomeItemID(TradeInfo[giveid][tItens][i]), ConvertMoney(TradeInfo[giveid][tUnidades][i]));
			}
		}

	    format(MEGAString, sizeof MEGAString, "\
		%s\n\n\
		{00AAFF}%s Recebeu de %s (ITENS):\n",
		MEGAString,
		PlayerName(giveid), PlayerName(playerid));
        EscreverLog("Trade", "%s Recebeu de %s (ITENS):", PlayerName(giveid), PlayerName(playerid));

		Loop:i(0, 4)
		{
		    if(TradeInfo[playerid][tItens][i] == INVALID_ITEM_ID)
		        continue;

	        if(TradeInfo[playerid][tItens][i] == 1272)
	        {
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Casa {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pHousekey]);
                EscreverLog("Trade", "Casa (ID: %d)", PlayerInfo[playerid][pHousekey]);
			}
	        else if(TradeInfo[playerid][tItens][i] == 1273)
	        {
	            if(PlayerInfo[playerid][pBizkey] >= 100)
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pBizkey]-100);
				else
					format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pBizkey]);
                EscreverLog("Trade", "Empresa (ID: %d)", PlayerInfo[playerid][pBizkey]);
			}
	        else if(TradeInfo[playerid][tItens][i] == 1580)
	        {
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Fazenda {848484}(ID: %d)\n", MEGAString, PlayerInfo[playerid][pFazkey]);
                EscreverLog("Trade", "Fazenda (ID: %d)", PlayerInfo[playerid][pFazkey]);
			}
			else
			{
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}%s {848484}(Unidades: %s)\n", MEGAString, NomeItemID(TradeInfo[playerid][tItens][i]), ConvertMoney(TradeInfo[playerid][tUnidades][i]));
                EscreverLog("Trade", "%s (Unidades: %s)", NomeItemID(TradeInfo[playerid][tItens][i]), ConvertMoney(TradeInfo[playerid][tUnidades][i]));
			}
		}

	    format(MEGAString, sizeof MEGAString, "\
		%s\n\n\
		{00AAFF}%s Recebeu de %s (Valores):\n\
		{FFFFFF}Dinheiro: {00AAFF}%s\n\
		{FFFFFF}Moedas VIP: {00AAFF}%s\n\
		{FFFFFF}Ouros: {00AAFF}%s\n\n\
		{00AAFF}%s Recebeu de %s (Valores):\n\
		{FFFFFF}Dinheiro: {00AAFF}%s\n\
		{FFFFFF}Moedas VIP: {00AAFF}%s\n\
		{FFFFFF}Ouros: {00AAFF}%s",
		MEGAString,
		PlayerName(playerid), PlayerName(giveid),
		ConvertMoney(TradeInfo[giveid][tGrana]), ConvertMoney(TradeInfo[giveid][tMoedas]), ConvertMoney(TradeInfo[giveid][tOuros]),
		PlayerName(giveid), PlayerName(playerid),
		ConvertMoney(TradeInfo[playerid][tGrana]), ConvertMoney(TradeInfo[playerid][tMoedas]), ConvertMoney(TradeInfo[playerid][tOuros]));

		ShowPlayerDialog(giveid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, "Registro da Negociação", MEGAString, "Fechar", "");

		// Logs

		EscreverLog("Trade", "%s Recebeu de %s (Valores):", PlayerName(playerid), PlayerName(giveid));

		EscreverLog("Trade", "Dinheiro: %s(Anterior: %s - Atual: %s) | Moedas VIP: %s(Anterior: %s - Atual: %s) | Ouros: %s(Anterior: %d - Atual: %d)",
		ConvertMoney(TradeInfo[giveid][tGrana]), ConvertMoney(GetPlayerMoneyEx(playerid)), ConvertMoney(GetPlayerMoneyEx(playerid) + TradeInfo[giveid][tGrana]),
		ConvertMoney(TradeInfo[giveid][tMoedas]), ConvertMoney(PlayerInfo[playerid][pMoedas]), ConvertMoney(PlayerInfo[playerid][pMoedas] + TradeInfo[giveid][tMoedas]),
		ConvertMoney(TradeInfo[giveid][tOuros]), PlayerInfo[playerid][pOuros], (PlayerInfo[playerid][pOuros] + TradeInfo[giveid][tOuros]));

		EscreverLog("Trade", "%s Recebeu de %s (Valores):", PlayerName(giveid), PlayerName(playerid));

		EscreverLog("Trade", "Dinheiro: %s(Anterior: %s - Atual: %s) | Moedas VIP: %s(Anterior: %s - Atual: %s) | Ouros: %s(Anterior: %d - Atual: %d)",
		ConvertMoney(TradeInfo[playerid][tGrana]), ConvertMoney(GetPlayerMoneyEx(giveid)), ConvertMoney(GetPlayerMoneyEx(giveid) + TradeInfo[playerid][tGrana]),
		ConvertMoney(TradeInfo[playerid][tMoedas]), ConvertMoney(PlayerInfo[giveid][pMoedas]), ConvertMoney(PlayerInfo[giveid][pMoedas] + TradeInfo[playerid][tMoedas]),
		ConvertMoney(TradeInfo[playerid][tOuros]), PlayerInfo[giveid][pOuros], (PlayerInfo[giveid][pOuros] + TradeInfo[playerid][tOuros]));

		// Logs por player

		new
			vendedor = TradeInfo[playerid][tVendedor],
			comprador = TradeInfo[playerid][tComprador];

		mysql_format(MySQL, MEGAString, sizeof MEGAString, "INSERT INTO `log_trade`(`trade_timestamp`, `trade_data`, `trade_vendedor`, `trade_comprador`, `dinheiro_vendedor`, `moedas_vendedor`, `ouros_vendedor`, `dinheiro_comprador`, `moedas_comprador`, `ouros_comprador`, `inv_slot_vendedor`, `inv_unit_vendedor`, `inv_slot_comprador`, `inv_unit_comprador`) \
			VALUES (%d, '%e', '%e', '%e', %d, %d, %d, %d, %d, %d, '%d, %d, %d, %d', '%d, %d, %d, %d', '%d, %d, %d, %d', '%d, %d, %d, %d')",

			gettime(),

			ConverterUnix(gettime()),

			PlayerName(vendedor), PlayerName(comprador),

			TradeInfo[vendedor][tGrana], TradeInfo[vendedor][tMoedas], TradeInfo[vendedor][tOuros],
			TradeInfo[comprador][tGrana], TradeInfo[comprador][tMoedas], TradeInfo[comprador][tOuros],

			TradeInfo[vendedor][tItens][0], TradeInfo[vendedor][tItens][1], TradeInfo[vendedor][tItens][2], TradeInfo[vendedor][tItens][3],
			TradeInfo[vendedor][tUnidades][0], TradeInfo[vendedor][tUnidades][1], TradeInfo[vendedor][tUnidades][2], TradeInfo[vendedor][tUnidades][3],

			TradeInfo[comprador][tItens][0], TradeInfo[comprador][tItens][1], TradeInfo[comprador][tItens][2], TradeInfo[comprador][tItens][3],
			TradeInfo[comprador][tUnidades][0], TradeInfo[comprador][tUnidades][1], TradeInfo[comprador][tUnidades][2], TradeInfo[comprador][tUnidades][3]);

		mysql_tquery(MySQL, MEGAString);


		// Valores

		GivePlayerMoneyEx(playerid, TradeInfo[giveid][tGrana]), TradeInfo[giveid][tGrana] = 0;
		GivePlayerMoneyEx(giveid, TradeInfo[playerid][tGrana]), TradeInfo[playerid][tGrana] = 0;

		GivePlayerMoedas(playerid, TradeInfo[giveid][tMoedas]), TradeInfo[giveid][tMoedas] = 0;
		GivePlayerMoedas(giveid, TradeInfo[playerid][tMoedas]), TradeInfo[playerid][tMoedas] = 0;

		PlayerInfo[playerid][pOuros] += TradeInfo[giveid][tOuros], TradeInfo[giveid][tOuros] = 0;
		PlayerInfo[giveid][pOuros] += TradeInfo[playerid][tOuros], TradeInfo[playerid][tOuros] = 0;

		// Itens

		Loop:i(0, 4)
		{
			if(TradeInfo[playerid][tItens][i] == 1272)
			{
			    if(PlayerInfo[playerid][pHousekey] == 999)
			        continue;

			    new house_id = PlayerInfo[playerid][pHousekey];
			    if(CasaInfo[house_id][hCofre] > 0)
			    {
			        GivePlayerMoneyEx(playerid, CasaInfo[house_id][hCofre]);
			        CasaInfo[house_id][hCofre] = 0;
				}

				format(CasaInfo[house_id][hDono], MAX_PLAYER_NAME, PlayerName(giveid));

				PlayerInfo[giveid][pHousekey] = house_id;
				PlayerInfo[playerid][pHousekey] = 999;

				SalvarCasa(house_id);
				AtualizarCasa(house_id);
			}
			else if(TradeInfo[playerid][tItens][i] == 1273)
   			{
   			    if(PlayerInfo[playerid][pBizkey] == 255)
   			        continue;

			    new biz_id = PlayerInfo[playerid][pBizkey];
				if(biz_id >= 100)
				{
				    biz_id -= 100;

    				if(SEmpresaInfo[biz_id][sbCofre] > 0)
				    {
				        GivePlayerMoneyEx(playerid, SEmpresaInfo[biz_id][sbCofre]);
				        SEmpresaInfo[biz_id][sbCofre] = 0;
					}

    				format(SEmpresaInfo[biz_id][sbDono], MAX_PLAYER_NAME, PlayerName(giveid));

    				PlayerInfo[giveid][pBizkey] = biz_id + 100;
    				PlayerInfo[playerid][pBizkey] = 255;

					SalvarSEmpresa(biz_id);
  					AtualizarSEmpresa(biz_id);
				}
				else
				{
				    if(EmpresaInfo[biz_id][bCofre] > 0)
				    {
				        GivePlayerMoneyEx(playerid, EmpresaInfo[biz_id][bCofre]);
				        EmpresaInfo[biz_id][bCofre] = 0;
					}

    				format(EmpresaInfo[biz_id][bDono], MAX_PLAYER_NAME, PlayerName(giveid));

    				PlayerInfo[giveid][pBizkey] = biz_id;
    				PlayerInfo[playerid][pBizkey] = 255;

					SalvarEmpresa(biz_id);
  					AtualizarEmpresa(biz_id);
				}
			}
			else if(TradeInfo[playerid][tItens][i] == 1580)
   			{
   			    if(PlayerInfo[playerid][pFazkey] == 255)
   			        continue;

			    new farm_id = PlayerInfo[playerid][pFazkey];
			    if(FazendaInfo[farm_id][fCofre] > 0)
			    {
			        GivePlayerMoneyEx(playerid, FazendaInfo[farm_id][fCofre]);
			        FazendaInfo[farm_id][fCofre] = 0;
				}

				format(FazendaInfo[farm_id][fDono], MAX_PLAYER_NAME, PlayerName(giveid));

				PlayerInfo[giveid][pFazkey] = farm_id;
				PlayerInfo[playerid][pFazkey] = 255;

				SalvarFazenda(farm_id);
 				AtualizarFazenda(farm_id);
			}

			if(TradeInfo[giveid][tItens][i] == 1272)
			{
			    if(PlayerInfo[giveid][pHousekey] == 999)
			        continue;

			    new house_id = PlayerInfo[giveid][pHousekey];
			    if(CasaInfo[house_id][hCofre] > 0)
			    {
			        GivePlayerMoneyEx(giveid, CasaInfo[house_id][hCofre]);
			        CasaInfo[house_id][hCofre] = 0;
				}

				format(CasaInfo[house_id][hDono], MAX_PLAYER_NAME, PlayerName(playerid));

				PlayerInfo[playerid][pHousekey] = house_id;
				PlayerInfo[giveid][pHousekey] = 999;

				SalvarCasa(house_id);
				AtualizarCasa(house_id);
			}
			else if(TradeInfo[giveid][tItens][i] == 1273)
   			{
   			    if(PlayerInfo[giveid][pBizkey] == 255)
   			        continue;

			    new biz_id = PlayerInfo[giveid][pBizkey];
				if(biz_id >= 100)
				{
				    biz_id -= 100;

    				if(SEmpresaInfo[biz_id][sbCofre] > 0)
				    {
				        GivePlayerMoneyEx(giveid, SEmpresaInfo[biz_id][sbCofre]);
				        SEmpresaInfo[biz_id][sbCofre] = 0;
					}

    				format(SEmpresaInfo[biz_id][sbDono], MAX_PLAYER_NAME, PlayerName(playerid));

    				PlayerInfo[playerid][pBizkey] = biz_id + 100;
    				PlayerInfo[giveid][pBizkey] = 255;

					SalvarSEmpresa(biz_id);
  					AtualizarSEmpresa(biz_id);
				}
				else
				{
				    if(EmpresaInfo[biz_id][bCofre] > 0)
				    {
				        GivePlayerMoneyEx(giveid, EmpresaInfo[biz_id][bCofre]);
				        EmpresaInfo[biz_id][bCofre] = 0;
					}

    				format(EmpresaInfo[biz_id][bDono], MAX_PLAYER_NAME, PlayerName(playerid));

    				PlayerInfo[playerid][pBizkey] = biz_id;
    				PlayerInfo[giveid][pBizkey] = 255;

					SalvarEmpresa(biz_id);
  					AtualizarEmpresa(biz_id);
				}
			}
			else if(TradeInfo[giveid][tItens][i] == 1580)
   			{
   			    if(PlayerInfo[giveid][pFazkey] == 255)
   			        continue;

			    new farm_id = PlayerInfo[giveid][pFazkey];
			    if(FazendaInfo[farm_id][fCofre] > 0)
			    {
			        GivePlayerMoneyEx(giveid, FazendaInfo[farm_id][fCofre]);
			        FazendaInfo[farm_id][fCofre] = 0;
				}

				format(FazendaInfo[farm_id][fDono], MAX_PLAYER_NAME, PlayerName(playerid));

				PlayerInfo[playerid][pFazkey] = farm_id;
				PlayerInfo[giveid][pFazkey] = 255;

				SalvarFazenda(farm_id);
 				AtualizarFazenda(farm_id);
			}

			// Verificar nick brilhoso

			if(TradeInfo[playerid][tItens][i] == 1952 && StatusNickBrilhoso[playerid] == true)
			{
			    StatusNickBrilhoso[playerid] = false;
			}

			if(TradeInfo[giveid][tItens][i] == 1952 && StatusNickBrilhoso[giveid] == true)
			{
			    StatusNickBrilhoso[giveid] = false;
			}

			// Retirar itens do trade

		    if(TradeInfo[giveid][tItens][i] != INVALID_ITEM_ID && TradeInfo[giveid][tItens][i] != 1272 && TradeInfo[giveid][tItens][i] != 1273 && TradeInfo[giveid][tItens][i] != 1580)
		    {
		        AddItem(playerid, TradeInfo[giveid][tItens][i], TradeInfo[giveid][tUnidades][i]);

				TradeInfo[giveid][tItens][i] = INVALID_ITEM_ID;
				TradeInfo[giveid][tUnidades][i] = 0;
			}
			if(TradeInfo[playerid][tItens][i] != INVALID_ITEM_ID && TradeInfo[playerid][tItens][i] != 1272 && TradeInfo[playerid][tItens][i] != 1273 && TradeInfo[playerid][tItens][i] != 1580)
			{
		        AddItem(giveid, TradeInfo[playerid][tItens][i], TradeInfo[playerid][tUnidades][i]);

				TradeInfo[playerid][tItens][i] = INVALID_ITEM_ID;
				TradeInfo[playerid][tUnidades][i] = 0;
			}
		}

		// Zerar trade
		FecharTrade(playerid);
    }
    else if(TradeInfo[playerid][tPronto])
    {
    	if(aguardarTrade[playerid]-gettime() > 0)
    		return SendClientMessage(playerid, COR_GRAD1, "Você não pode retirar o PRONTO antes de %d segundos.", aguardarTrade[playerid]-gettime());

        PlayerTextDrawBoxColour(playerid, invTradePlayer[playerid][0], 0x008B003A);
        PlayerTextDrawColour(playerid, invTradePlayer[playerid][0], 0xFFFFFF68);

        PlayerTextDrawShow(playerid, invTradePlayer[playerid][0]);
        PlayerTextDrawSetString(TradeInfo[playerid][tID], invTradePlayer[TradeInfo[playerid][tID]][1], "Adicionando Item ...");

        TradeInfo[playerid][tPronto] = false;
        SendClientMessage(playerid, COR_AMARELO, "* Você retornou a confirmação, agora poderá editar novamente seu Trade!");
    }
    else if(!TradeInfo[playerid][tPronto])
    {
    	aguardarTrade[playerid] = gettime()+60;

        PlayerTextDrawBoxColour(playerid, invTradePlayer[playerid][0], 0x01DFD7FF);
        PlayerTextDrawColour(playerid, invTradePlayer[playerid][0], 0xFFFFFFFF);

        PlayerTextDrawShow(playerid, invTradePlayer[playerid][0]);
        PlayerTextDrawSetString(TradeInfo[playerid][tID], invTradePlayer[TradeInfo[playerid][tID]][1], "Confirmou!");

        TradeInfo[playerid][tPronto] = true;
        SendClientMessage(playerid, COR_AMARELO, "* Você confirmou, agora aguarde (%s) confirmar também para que a troca seja efetuada!", PlayerName(TradeInfo[playerid][tID]));
    }
	return 1;
}

// Comandos

CMD:logstrade(playerid)
{
	new Query[223];


	mysql_format(MySQL, Query, sizeof Query, "SELECT `trade_id`, `trade_data`, `trade_vendedor`, `trade_comprador` FROM `log_trade` WHERE `trade_vendedor` = '%e' OR `trade_comprador` = '%e' ORDER BY `trade_id` DESC LIMIT 25;", PlayerName(playerid), PlayerName(playerid));
	mysql_tquery(MySQL, Query, "queryLogsTrade", "d", playerid);
	return 1;
}

CMD:verlogstrade(playerid, const params[])
{
	if(CheckAdmin(playerid, 3))
		return 1;

	new nick[24];
	if(sscanf(params, "s[24]", nick))
		return SendMensagemErro(playerid, "/verlogstrade [Nome_Sobrenome]");

	new Query[223];

	mysql_format(MySQL, Query, sizeof Query, "SELECT `trade_id`, `trade_data`, `trade_vendedor`, `trade_comprador` FROM `log_trade` WHERE `trade_vendedor` = '%e' OR `trade_comprador` = '%e' ORDER BY `trade_id` DESC LIMIT 25;", nick, nick);
	mysql_tquery(MySQL, Query, "queryLogsTrade", "d", playerid);
	return 1;
}

// Query

RP::queryLogsTrade(playerid)
{
    new rows, count;
    cache_get_row_count(rows);

    if(rows)
    {
    	new trade_id, trade_data[23], trade_vendedor[24], trade_comprador[24];

    	format(MEGAString, sizeof MEGAString, "#\tVendedor\tComprador\tData\n");

    	for(new index; index < rows; ++index)
        {
        	cache_get_value_int(index, "trade_id", trade_id);
        	cache_get_value(index, "trade_data", trade_data, 23);

        	cache_get_value(index, "trade_vendedor", trade_vendedor, 24);
        	cache_get_value(index, "trade_comprador", trade_comprador, 24);

        	format(MEGAString, sizeof MEGAString, "%s%02d\t%s\t%s\t%s\n", MEGAString, index, trade_vendedor, trade_comprador, trade_data);
        	LoopShow[playerid][count] = trade_id, count++;
        }

        ShowPlayerDialog(playerid, DIALOG_LOGS_TRADE, DIALOG_STYLE_TABLIST_HEADERS, fmat_return("Recibos de Trade: %d", rows), MEGAString, "Ver", "Fechar");
    }
    else
    	SendMensagemErro(playerid, "não há logs de trades para serem mostrados.");
	return 1;
}

RP::queryLogsTrade_2(playerid)
{
	if(cache_num_rows())
	{
    	new trade_id, trade_data[23], trade_vendedor[24], trade_comprador[24],
    		dinheiro_vendedor, moedas_vendedor, ouros_vendedor,
    		dinheiro_comprador, moedas_comprador, ouros_comprador,
    		invSlot_vendedor[4], invUnit_vendedor[4],
    		invSlot_comprador[4], invUnit_comprador[4];

    	cache_get_value_int(0, "trade_id", trade_id);
    	cache_get_value(0, "trade_data", trade_data, 23);

    	cache_get_value(0, "trade_vendedor", trade_vendedor, 24);
    	cache_get_value(0, "trade_comprador", trade_comprador, 24);


    	cache_get_value_int(0, "dinheiro_vendedor", dinheiro_vendedor);
    	cache_get_value_int(0, "moedas_vendedor", moedas_vendedor);
    	cache_get_value_int(0, "ouros_vendedor", ouros_vendedor);

    	cache_get_value_int(0, "dinheiro_comprador", dinheiro_comprador);
    	cache_get_value_int(0, "moedas_comprador", moedas_comprador);
    	cache_get_value_int(0, "ouros_comprador", ouros_comprador);

    	cache_get_value(0, "inv_slot_vendedor", MEGAString, sizeof MEGAString);
    	sscanf(MEGAString, "p<,>a<d>[4]", invSlot_vendedor);

    	cache_get_value(0, "inv_unit_vendedor", MEGAString, sizeof MEGAString);
    	sscanf(MEGAString, "p<,>a<d>[4]", invUnit_vendedor);

    	cache_get_value(0, "inv_slot_comprador", MEGAString, sizeof MEGAString);
    	sscanf(MEGAString, "p<,>a<d>[4]", invSlot_comprador);

    	cache_get_value(0, "inv_unit_comprador", MEGAString, sizeof MEGAString);
    	sscanf(MEGAString, "p<,>a<d>[4]", invUnit_comprador);

    	// Dialog

		format(MEGAString, sizeof MEGAString, "\
		{FFFFFF}Informações completa da negociação abaixo:\n\n\
		{DF5454}%s Recebeu de %s (ITENS):\n", trade_comprador, trade_vendedor);

		Loop:i(0, 4)
		{
		    if(invSlot_vendedor[i] == INVALID_ITEM_ID)
		        continue;

	        if(invSlot_vendedor[i] == 1272)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Casa {848484}(ID: null)\n", MEGAString);
			else if(invSlot_vendedor[i] == 1273)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: null)\n", MEGAString);
	        else if(invSlot_vendedor[i] == 1580)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Fazenda {848484}(ID: null)\n", MEGAString);
			else
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}%s {848484}(Unidades: %s)\n", MEGAString, NomeItemID(invSlot_vendedor[i]), ConvertMoney(invUnit_vendedor[i]));
		}

	    format(MEGAString, sizeof MEGAString, "%s\n\n{DF5454}%s Recebeu de %s (ITENS):\n", MEGAString, trade_vendedor, trade_comprador);

		Loop:i(0, 4)
		{
		    if(invSlot_comprador[i] == INVALID_ITEM_ID)
		        continue;

	        if(invSlot_comprador[i] == 1272)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Casa {848484}(ID: null)\n", MEGAString);
	        else if(invSlot_comprador[i] == 1273)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Empresa {848484}(ID: null)\n", MEGAString);
	        else if(invSlot_comprador[i] == 1580)
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}Fazenda {848484}(ID: null)\n", MEGAString);
			else
				format(MEGAString, sizeof MEGAString, "%s{FFFFFF}%s {848484}(Unidades: %s)\n", MEGAString, NomeItemID(invSlot_comprador[i]), ConvertMoney(invUnit_comprador[i]));
		}

	   	format(MEGAString, sizeof MEGAString, "\
		%s\n\n\
		{DF5454}%s Recebeu de %s (Valores):\n\
		{FFFFFF}Dinheiro: {DF5454}%s\n\
		{FFFFFF}Moedas VIP: {DF5454}%s\n\
		{FFFFFF}Ouros: {DF5454}%s\n\n\
		{DF5454}%s Recebeu de %s (Valores):\n\
		{FFFFFF}Dinheiro: {DF5454}%s\n\
		{FFFFFF}Moedas VIP: {DF5454}%s\n\
		{FFFFFF}Ouros: {DF5454}%s\n\n",
		MEGAString,
		trade_comprador, trade_vendedor,
		ConvertMoney(dinheiro_vendedor), ConvertMoney(moedas_vendedor), ConvertMoney(ouros_vendedor),
		trade_vendedor, trade_comprador,
		ConvertMoney(dinheiro_comprador), ConvertMoney(moedas_comprador), ConvertMoney(ouros_comprador));

		ShowPlayerDialog(playerid, DIALOG_NULL, DIALOG_STYLE_MSGBOX, "Registro da Negociação", MEGAString, "Fechar", "");
    }
	return 1;
}

// Visual

stock ShowVisualTrade(playerid)
{
	if(GetPVarInt(playerid, "isTradeVisible"))
		return false;

	SetPVarInt(playerid, "isTradeVisible", true);

	invTradePlayer[playerid][0] = CreatePlayerTextDraw(playerid, 300, 393, "Pronto");
	PlayerTextDrawUseBox(playerid, invTradePlayer[playerid][0], true);
	PlayerTextDrawBoxColour(playerid, invTradePlayer[playerid][0], 0x008B003A);
	PlayerTextDrawTextSize(playerid, invTradePlayer[playerid][0], 16.5, 29);
	PlayerTextDrawLetterSize(playerid, invTradePlayer[playerid][0], 0.17499800026417, 1.25);
	PlayerTextDrawColour(playerid, invTradePlayer[playerid][0], 0xFFFFFF68);
	PlayerTextDrawSetProportional(playerid, invTradePlayer[playerid][0], true);
	PlayerTextDrawFont(playerid, invTradePlayer[playerid][0], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetShadow(playerid, invTradePlayer[playerid][0], false);
	PlayerTextDrawSetSelectable(playerid, invTradePlayer[playerid][0], true);
	PlayerTextDrawAlignment(playerid, invTradePlayer[playerid][0], TEXT_DRAW_ALIGN_CENTRE);

	invTradePlayer[playerid][1] = CreatePlayerTextDraw(playerid, 405, 393, "Adicionando Item ...");
	PlayerTextDrawUseBox(playerid, invTradePlayer[playerid][1], true);
	PlayerTextDrawBoxColour(playerid, invTradePlayer[playerid][1], 0x0000003A);
	PlayerTextDrawTextSize(playerid, invTradePlayer[playerid][1], 16.5, 77.5);
	PlayerTextDrawLetterSize(playerid, invTradePlayer[playerid][1], 0.17499800026417, 1.25);
	PlayerTextDrawColour(playerid, invTradePlayer[playerid][1], 0xFFFFFF68);
	PlayerTextDrawSetProportional(playerid, invTradePlayer[playerid][1], true);
	PlayerTextDrawFont(playerid, invTradePlayer[playerid][1], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetShadow(playerid, invTradePlayer[playerid][1], false);
	PlayerTextDrawAlignment(playerid, invTradePlayer[playerid][1], TEXT_DRAW_ALIGN_CENTRE);

	invTradePlayer[playerid][2] = CreatePlayerTextDraw(playerid, 153, 188, "Itens de Meu");
	PlayerTextDrawLetterSize(playerid, invTradePlayer[playerid][2], 0.1708330065012, 0.94999802112579);
	PlayerTextDrawColour(playerid, invTradePlayer[playerid][2], 0x87CEFA7B);
	PlayerTextDrawSetProportional(playerid, invTradePlayer[playerid][2], true);
	PlayerTextDrawFont(playerid, invTradePlayer[playerid][2], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetShadow(playerid, invTradePlayer[playerid][2], false);
	PlayerTextDrawAlignment(playerid, invTradePlayer[playerid][2], TEXT_DRAW_ALIGN_LEFT);

	invTradePlayer[playerid][3] = CreatePlayerTextDraw(playerid, 153, 202, "Moedas VIP: 0~n~Dinheiro: 0~n~Ouros: 0");
	PlayerTextDrawLetterSize(playerid, invTradePlayer[playerid][3], 0.20000000298023, 0.80000001192093);
	PlayerTextDrawColour(playerid, invTradePlayer[playerid][3], 0xFFFFFF7B);
	PlayerTextDrawSetProportional(playerid, invTradePlayer[playerid][3], true);
	PlayerTextDrawFont(playerid, invTradePlayer[playerid][3], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetShadow(playerid, invTradePlayer[playerid][3], false);
	PlayerTextDrawAlignment(playerid, invTradePlayer[playerid][3], TEXT_DRAW_ALIGN_LEFT);

	invTradePlayer[playerid][4] = CreatePlayerTextDraw(playerid, 332, 188, "Itens de Amigo");
	PlayerTextDrawLetterSize(playerid, invTradePlayer[playerid][4], 0.1708330065012, 0.94999802112579);
	PlayerTextDrawColour(playerid, invTradePlayer[playerid][4], 0x87CEFA7B);
	PlayerTextDrawSetProportional(playerid, invTradePlayer[playerid][4], true);
	PlayerTextDrawFont(playerid, invTradePlayer[playerid][4], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetShadow(playerid, invTradePlayer[playerid][4], false);
	PlayerTextDrawAlignment(playerid, invTradePlayer[playerid][4], TEXT_DRAW_ALIGN_NONE);

	invTradePlayer[playerid][5] = CreatePlayerTextDraw(playerid, 332, 202, "Moedas VIP: 0~n~Dinheiro: 0~n~Ouros: 0");
	PlayerTextDrawLetterSize(playerid, invTradePlayer[playerid][5], 0.20000000298023, 0.80000001192093);
	PlayerTextDrawColour(playerid, invTradePlayer[playerid][5], 0xFFFFFF7B);
	PlayerTextDrawSetProportional(playerid, invTradePlayer[playerid][5], true);
	PlayerTextDrawFont(playerid, invTradePlayer[playerid][5], TEXT_DRAW_FONT_2);
	PlayerTextDrawSetShadow(playerid, invTradePlayer[playerid][5], false);
	PlayerTextDrawAlignment(playerid, invTradePlayer[playerid][5], TEXT_DRAW_ALIGN_NONE);

	//

	invTradeBox[playerid][0] = CreatePlayerTextDraw(playerid, 153, 225, "Previewer Item"); // Primeiro Box: Meu jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][0], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][0], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][0], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][0], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][0], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][0], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][0], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][0], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][0], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][0], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][0], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][0], -10, 0, -20, 1);

	invTradeBox[playerid][1] = CreatePlayerTextDraw(playerid, 154, 293, "Item(Quantidade)");  // Primeiro Box: Meu jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][1], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][1], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][1], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][1], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][1], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][1], TEXT_DRAW_ALIGN_NONE);

	invTradeBox[playerid][2] = CreatePlayerTextDraw(playerid, 231, 225, "Previewer Item");  // Segundo Box: Meu jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][2], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][2], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][2], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][2], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][2], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][2], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][2], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][2], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][2], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][2], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][2], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][2], -10, 0, -20, 1);

	invTradeBox[playerid][3] = CreatePlayerTextDraw(playerid, 232, 293, "Item(Quantidade)");  // Segundo Box: Meu jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][3], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][3], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][3], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][3], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][3], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][3], TEXT_DRAW_ALIGN_NONE);

	invTradeBox[playerid][4] = CreatePlayerTextDraw(playerid, 153, 306, "Previewer Item");  // Terceiro Box: Meu jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][4], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][4], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][4], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][4], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][4], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][4], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][4], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][4], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][4], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][4], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][4], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][4], -10, 0, -20, 1);

	invTradeBox[playerid][5] = CreatePlayerTextDraw(playerid, 154, 375, "Item(Quantidade)");  // Terceiro Box: Meu jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][5], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][5], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][5], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][5], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][5], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][5], TEXT_DRAW_ALIGN_NONE);

	invTradeBox[playerid][6] = CreatePlayerTextDraw(playerid, 231, 306, "Previewer Item");  // Quarto Box: Meu jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][6], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][6], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][6], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][6], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][6], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][6], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][6], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][6], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][6], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][6], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][6], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][6], -10, 0, -20, 1);

	invTradeBox[playerid][7] = CreatePlayerTextDraw(playerid, 232, 375, "Item(Quantidade)");  // Quarto Box: Meu jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][7], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][7], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][7], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][7], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][7], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][7], TEXT_DRAW_ALIGN_NONE);

	// --- //

	invTradeBox[playerid][8] = CreatePlayerTextDraw(playerid, 331, 225, "Previewer Item"); // Primeiro Box: Outro jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][8], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][8], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][8], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][8], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][8], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][8], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][8], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][8], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][8], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][8], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][8], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][8], -10, 0, -20, 1);

	invTradeBox[playerid][9] = CreatePlayerTextDraw(playerid, 332, 293, "Item(Quantidade)"); // Primeiro Box: Outro jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][9], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][9], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][9], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][9], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][9], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][9], TEXT_DRAW_ALIGN_NONE);

	invTradeBox[playerid][10] = CreatePlayerTextDraw(playerid, 409, 225, "Previewer Item"); // Segundo Box: Outro jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][10], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][10], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][10], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][10], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][10], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][10], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][10], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][10], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][10], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][10], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][10], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][10], -10, 0, -20, 1);

	invTradeBox[playerid][11] = CreatePlayerTextDraw(playerid, 410, 293, "Item(Quantidade)"); // Segundo Box: Outro jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][11], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][11], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][11], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][11], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][11], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][11], TEXT_DRAW_ALIGN_NONE);

	invTradeBox[playerid][12] = CreatePlayerTextDraw(playerid, 331, 306, "Previewer Item"); // Terceiro Box: Outro jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][12], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][12], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][12], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][12], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][12], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][12], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][12], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][12], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][12], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][12], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][12], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][12], -10, 0, -20, 1);

	invTradeBox[playerid][13] = CreatePlayerTextDraw(playerid, 332, 375, "Item(Quantidade)"); // Terceiro Box: Outro jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][13], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][13], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][13], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][13], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][13], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][13], TEXT_DRAW_ALIGN_NONE);

	invTradeBox[playerid][14] = CreatePlayerTextDraw(playerid, 409, 306, "Previewer Item"); // Quarto Box: Outro jogador
	PlayerTextDrawUseBox(playerid, invTradeBox[playerid][14], true);
	PlayerTextDrawBoxColour(playerid, invTradeBox[playerid][14], 0x000000FF);
	PlayerTextDrawTextSize(playerid, invTradeBox[playerid][14], 76, 78.5);
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][14], 0.60000002384186, 2);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][14], 0xFFFFFFFF);
	PlayerTextDrawBackgroundColour(playerid, invTradeBox[playerid][14], 0x00000031);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][14], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][14], TEXT_DRAW_FONT_MODEL_PREVIEW);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][14], true);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][14], TEXT_DRAW_ALIGN_NONE);
	PlayerTextDrawSetPreviewModel(playerid, invTradeBox[playerid][14], INVALID_ITEM_ID);
	PlayerTextDrawSetPreviewRot(playerid, invTradeBox[playerid][14], -10, 0, -20, 1);

	invTradeBox[playerid][15] = CreatePlayerTextDraw(playerid, 410, 375, "Item(Quantidade)"); // Quarto Box: Outro jogador
	PlayerTextDrawLetterSize(playerid, invTradeBox[playerid][15], 0.200, 1.000);
	PlayerTextDrawColour(playerid, invTradeBox[playerid][15], 0xFFFFFFFF);
	PlayerTextDrawSetProportional(playerid, invTradeBox[playerid][15], true);
	PlayerTextDrawFont(playerid, invTradeBox[playerid][15], TEXT_DRAW_FONT_1);
	PlayerTextDrawSetShadow(playerid, invTradeBox[playerid][15], false);
	PlayerTextDrawAlignment(playerid, invTradeBox[playerid][15], TEXT_DRAW_ALIGN_NONE);
	return 1;
}

stock HideVisualTrade(playerid)
{
	if(!GetPVarInt(playerid, "isTradeVisible"))
		return false;

	DeletePVar(playerid, "isTradeVisible");

	Loop:i(0, 16)
	{
		if(i < 6)
			PlayerTextDrawDestroy(playerid, invTradePlayer[playerid][i]);
		PlayerTextDrawDestroy(playerid, invTradeBox[playerid][i]);
	}
	return 1;
}
