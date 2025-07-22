#if 	chat_voz == 1

#include                "sampvoice.inc"


new SV_LSTREAM:lstream[MAX_PLAYERS] = { SV_NULL, ... }; // Vari�vel do Chat Local


/*
    O public OnPlayerActivationKeyPress e OnPlayerActivationKeyRelease
    s�o necess�rios para redirecionar o tr�fego de �udio do player para o
    fluxos correspondentes quando as teclas correspondentes s�o pressionadas.
*/

public SV_VOID:OnPlayerActivationKeyPress(SV_UINT:playerid, SV_UINT:keyid)
{
    // Anexe o player ao stream local como alto-falante se a tecla 'B' for pressionada
    if (keyid == 0x42 && lstream[playerid])
    {
    	if(CheckConnect(playerid))
    		SvAttachSpeakerToStream(lstream[playerid], playerid);
    }
}

public SV_VOID:OnPlayerActivationKeyRelease(SV_UINT:playerid, SV_UINT:keyid)
{
    // Desconecte o player do stream local se a tecla 'B' for liberada
    if (keyid == 0x42 && lstream[playerid]) SvDetachSpeakerFromStream(lstream[playerid], playerid);
}


#endif