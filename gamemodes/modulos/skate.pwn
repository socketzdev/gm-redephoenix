#include <YSI_Coding\y_hooks>

#define MODE_SKATE (0)        // 0 - medium speed | 1 - fast speed
#define TYPE_SKATE (0)        // 0 - the skate is placed on the right arm | 1 - the skate is placed in the back
#define INDEX_SKATE (9)       //is the slot that used SetPlayerAttachedObject
//------- Sistema de Skate ---------
enum skInfo
{
    SkateObject,

    bool:SkateAtivado,
    bool:SkateUsando,

    Float:SkateVelocidade,
    Float:SkateVelocidadeMax,
    Float:SkatePos[6],
    SkateReset
}
new SkateInfo[MAX_PLAYERS][skInfo];
#define MAX_SPEED           18

stock GetXYInFrontOfDObjectOnSB(playerid, object, &Float:x, &Float:y, Float:distance)
{
    new
            Float:angle, Float:b;
    GetObjectPos(object, x, y, b);
    GetPlayerFacingAngle(playerid, angle);
    x += (distance * floatsin(-angle + 270.0, degrees));
    y += (distance * floatcos(-angle + 270.0, degrees));
}

stock GetXYInFrontOfPlayerOnSB(playerid, &Float:x, &Float:y, Float:distance)
{
    new
            Float:angle;
    GetPlayerPos(playerid, x, y, angle);
    GetPlayerFacingAngle(playerid, angle);
    x += (distance * floatsin(-angle + 270.0, degrees));
    y += (distance * floatcos(-angle + 270.0, degrees));
}

//STOCKS
stock UsarSkate(playerid)
{
   if(SkateInfo[playerid][SkateVelocidadeMax] < 5 || SkateInfo[playerid][SkateVelocidadeMax] > MAX_SPEED)
   SkateInfo[playerid][SkateVelocidadeMax] = 10.0;

   SkateInfo[playerid][SkateUsando] = true;
   SkateInfo[playerid][SkateAtivado] = false;
   SkateInfo[playerid][SkateReset] = 0;

   SetPlayerAttachedObject(playerid, 8, 19878, 6, -0.064998, 0.070996, 0.000000, 96.599975, 0.000000, 100.299995);
   SendClientMessage(playerid, COR_OBS, "{00AAFF}[SKATE] {aaacae}Mantenha o botão de {FFFFFF}MIRAR {aaacae}pressionado para se mover e aumentar a velocidade!");
   return 0;
}


stock GuardarSkate(playerid)
{
    if(SkateInfo[playerid][SkateUsando])
    {
        SkateInfo[playerid][SkateUsando] = false;
        SkateInfo[playerid][SkateAtivado] = false;

        if(IsPlayerAttachedObjectSlotUsed(playerid, 8))
        RemovePlayerAttachedObject(playerid, 8);
        if(SkateInfo[playerid][SkateObject] != -1)
        DestroyObject(SkateInfo[playerid][SkateObject]), SkateInfo[playerid][SkateObject] = -1;
        SkateInfo[playerid][SkateReset] = 0;
    }
    else
	{
		SendClientMessage(playerid, COR_OBS, "Voce nao esta usando um skate.");
	}
    return true;
}
CMD:velocidadeskate(params[], playerid)
{
    // Verifica se o jogador está usando o skate e se está ativado
    if (!SkateInfo[playerid][SkateUsando] || !SkateInfo[playerid][SkateAtivado])
        return SendClientMessage(playerid, COR_OBS, "Você não está andando de skate.");

    // Verifica se o parâmetro foi passado corretamente
    new velocidade;
    if (sscanf(params, "d", velocidade)) // Se não passar parâmetro, envia o formato
    {
        new mensagem[64];
        format(mensagem, sizeof(mensagem), "/velocidadeskate [5 - %d]", MAX_SPEED);
        return SendClientMessage(playerid, COR_OBS, mensagem); // Envia a mensagem explicando o formato
    }

    // Verifica se a velocidade está dentro do intervalo permitido (5 - MAX_SPEED)
    if (velocidade < 5 || velocidade > MAX_SPEED)
    {
        new mensagem[64];
        format(mensagem, sizeof(mensagem), "/velocidadeskate [5 - %d]", MAX_SPEED);
        return SendClientMessage(playerid, COR_OBS, mensagem); // Envia a mensagem com o intervalo
    }

    // Atualiza a velocidade máxima do skate
    SkateInfo[playerid][SkateVelocidadeMax] = velocidade;

    // Envia mensagem de confirmação
    new mensagem[64];
    format(mensagem, sizeof(mensagem), "* Você alterou a velocidade do skate para %d.0", velocidade);
    SendClientMessage(playerid, COR_OBS, mensagem);

    return true;
}
CMD:guardarskate(playerid)
{
    	if(!IsPlayerInAnyVehicle(playerid))
        {
     		if(SkateInfo[playerid][SkateUsando])
            	GuardarSkate(playerid);
    		else
    			SendClientMessage(playerid,COR_OBS,"ERRO: {ffffff}Você não está usando o seu skate.");
    	}
        else
        	SendClientMessage(playerid,COR_OBS,"ERRO: {ffffff}Você não pode guardar o skate dentro de um veí­culo.");
		return 1;
}
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if (newkeys & 128)  // Verifica se a tecla de ação foi pressionada
    {
        if (SkateInfo[playerid][SkateUsando] && !SkateInfo[playerid][SkateAtivado])
        {
            if (SkateInfo[playerid][SkateReset] - gettime() > 0)
                return SendClientMessage(playerid, COR_OBS, "Aguarde alguns segundos para poder usar o skate novamente.");

            new Float:X, Float:Y, Float:Z, Float:newX, Float:newY, Float:newZ;
            GetPlayerPos(playerid, X, Y, Z);  // Posição atual do jogador

            // Obtém a posição à frente do jogador
            GetXYInFrontOfPlayerOnSB(playerid, newX, newY, 2.0);

            // Usa o mesmo processo do primeiro código para calcular a altura (newZ)
            if (!CA_FindZ_For2DCoord(newX, newY, newZ)) 
                newZ = Z; // Usa Z atual como fallback se a altura não for encontrada

            // Corrige a altura para ficar mais próximo do chão
            newZ -= 0.90;  // Ajuste menor para deixar mais próximo do solo

            // Cria o objeto do skate
            SkateInfo[playerid][SkateObject] = CreateObject(19878, newX, newY, newZ, 0.0, 0.0, 180.0, 300.0);

            // Armazena a posição e inicializa dados
            SkateInfo[playerid][SkatePos][0] = newX;
            SkateInfo[playerid][SkatePos][1] = newY;
            SkateInfo[playerid][SkatePos][2] = newZ;  // Guarda a altura fixa do skate
            SkateInfo[playerid][SkateVelocidade] = 0.0;

            // Atualiza a posição do jogador no skate
            SetPlayerPos(playerid, newX, newY, newZ + 1.01); // 1.0 acima do solo para o jogador

            // Aplica animação
            ApplyAnimation(playerid, "PED", "STAND_IDLE", 4.1, true, false, false, true, false, true);
            SkateInfo[playerid][SkateAtivado] = true;
        
            if (IsPlayerAttachedObjectSlotUsed(playerid, 8))
                RemovePlayerAttachedObject(playerid, 8);
        }
    }
    else if (oldkeys & 128)  // Quando o jogador solta o botão (128)
    {
        if (SkateInfo[playerid][SkateAtivado])
        {
            // Para a animação de skate
            ClearAnimations(playerid);

            // Obter a posição do jogador para reposicionar o skate
            new Float:X, Float:Y, Float:Z;
            GetPlayerPos(playerid, X, Y, Z);  // Posição atual do jogador

            // Desanexa o skate e coloca de volta nas mãos do jogador
            SetPlayerAttachedObject(playerid, 8, 19878, 6, -0.055999, 0.013000, 0.000000, -84.099983, 0.000000, -106.099998, 1.000000, 1.000000, 1.000000);

            // Para a movimentação do skate
            SkateInfo[playerid][SkateAtivado] = false;
            SkateInfo[playerid][SkateVelocidade] = 0.0;

            // Destruir o objeto do skate que ficou no chão
            DestroyObject(SkateInfo[playerid][SkateObject]);  // Destrói o objeto do skate

            // Move o skate para a posição inicial do jogador (ou qualquer outra posição desejada)
            MoveObject(SkateInfo[playerid][SkateObject], X, Y, Z, 0.5, 0.0, 0.0, 0.0);  // Move de volta para o jogador
            SendClientMessage(playerid, COR_OBS, "{00AAFF}[SKATE] {aaacae}Mantenha o botão de {FFFFFF}MIRAR {aaacae}pressionado para se mover e aumentar a velocidade!");
            SendClientMessage(playerid, COR_OBS, "{aaacae}Você precisa estar parado! OBS: {FFFFFF}Matenha o botão 'DIREITO DO MOUSE' pressionado e direcione para onde desejar.");
        }
    }
    return 1;
}

hook OnPlayerUpdate(playerid)
{
    new keys[3];
    GetPlayerKeys(playerid, keys[0], keys[1], keys[2]);

    if (SkateInfo[playerid][SkateAtivado])
    {
        new Float:CamX, Float:CamY, Float:CamZ,
        Float:newX, Float:newY, Float:newZ;
        GetObjectPos(SkateInfo[playerid][SkateObject], SkateInfo[playerid][SkatePos][0], SkateInfo[playerid][SkatePos][1], SkateInfo[playerid][SkatePos][2]);

        if (keys[0] == 128)
        {
            // Atualiza a direção do skate com base na visão do jogador
            GetPlayerCameraFrontVector(playerid, CamX, CamY, CamZ);
            SkateInfo[playerid][SkatePos][5] = 270 - atan2(CamX, CamY);
            SetPlayerFacingAngle(playerid, 270 - atan2(CamX, CamY));
            SetObjectRot(SkateInfo[playerid][SkateObject], SkateInfo[playerid][SkatePos][3], SkateInfo[playerid][SkatePos][4], SkateInfo[playerid][SkatePos][5]);

            SkateInfo[playerid][SkateVelocidade] += 0.07;
            if (SkateInfo[playerid][SkateVelocidade] > SkateInfo[playerid][SkateVelocidadeMax])
                SkateInfo[playerid][SkateVelocidade] = SkateInfo[playerid][SkateVelocidadeMax];

            GetXYInFrontOfDObjectOnSB(playerid, SkateInfo[playerid][SkateObject], newX, newY, 2.0);
            CA_FindZ_For2DCoord(newX, newY, newZ);  // Obtenha a altura para a nova posição

            // Mantém sempre a altura fixa do skate
            newZ = SkateInfo[playerid][SkatePos][2]; // Usa a altura fixa de Z

            // Corrige a posição do skate, mantendo a altura mais baixa
            MoveObject(SkateInfo[playerid][SkateObject], newX, newY, newZ, SkateInfo[playerid][SkateVelocidade], SkateInfo[playerid][SkatePos][3], SkateInfo[playerid][SkatePos][4], SkateInfo[playerid][SkatePos][5]);

            return true;
        }
    }
    return 1;
}
hook OnPlayerDisconnect(playerid)
{
    if (SkateInfo[playerid][SkateAtivado])
    {
        // Destrói o skate quando o jogador desconectar
        DestroyObject(SkateInfo[playerid][SkateObject]);
        SkateInfo[playerid][SkateAtivado] = false;
    }
    return 1;
}
