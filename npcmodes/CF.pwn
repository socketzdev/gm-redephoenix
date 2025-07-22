#include a_npc.inc // a_npc

// main

main() {}

// Quando o NPC enviar algum texto no servidor

public OnClientMessage(color, text[])
{
    if(strcmp(text, "Casa da Moeda!", true) == 0)
    {
    	StartRecordingPlayback(PLAYER_RECORDING_TYPE_DRIVER, "CF");
	}
    else if(strcmp(text, "Banco Central de Las Venturas!", true) == 0)
    {
    	StartRecordingPlayback(PLAYER_RECORDING_TYPE_DRIVER, "BV");
	}
	else if(strcmp(text, "Terminei!", true) == 0)
	{
	    StopRecordingPlayback();
	}
	return 1;
}
