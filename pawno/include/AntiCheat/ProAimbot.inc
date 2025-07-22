new AvisosProAim[MAX_PLAYERS];
#if !defined BULLET_HIT_TYPE
	#define BULLET_HIT_TYPE: _:
#endif
public OnPlayerWeaponShot(playerid, weaponid, BULLET_HIT_TYPE:hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
	if(hittype == BULLET_HIT_TYPE_PLAYER)
   	{
		if(hitid != INVALID_PLAYER_ID)
		{
			if(!IsPlayerConnected(hitid))
				return 0;
		}

        if(!( -1000.0 <= fX <= 1000.0 ) || !( -1000.0 <= fY <= 1000.0 ) || !( -1000.0 <= fZ <= 1000.0 ))
        {
        	format(stringPCMD, sizeof stringPCMD, "Anti-Cheat: %s[%d] foi acusado de estar usando hack de crash e foi kickado automaticamente.", PlayerName(playerid), playerid);
        	ABroadCast(COR_LIGHTRED, stringPCMD), EscreverLog_MySQL("TAntiXiter", stringPCMD);
        	Kick(playerid);
			return 0;
        }

		new Float:fOrigin[3], Float:fHitPos[3], Float:dist, Float:dist2;
		GetPlayerLastShotVectors(playerid, fOrigin[0], fOrigin[1], fOrigin[2], fHitPos[0], fHitPos[1], fHitPos[2]);

		dist = GetPlayerDistanceFromPoint(hitid, fHitPos[0], fHitPos[1], fHitPos[2]);
        dist2 = GetPlayerDistanceFromPoint(playerid, fHitPos[0], fHitPos[1], fHitPos[2]);

	    if(dist2 < 4.0 && dist >= 30.0 && dist < 300.0 && GetPlayerSurfingVehicleID(playerid) == INVALID_VEHICLE_ID && GetPlayerState(hitid) == PLAYER_STATE_ONFOOT)
	    {
			if((PlayerInfo[playerid][pAdmin] > 0 && PlayerInfo[playerid][pAdmin] < 1340 && AdminTrabalhando[playerid]) || PlayerInfo[playerid][pAdmin] >= 1340 || (PlayerInfo[playerid][pHelper] > 0 && HelperTrabalhando[playerid]))
			    return 0;

			if(AvisosProAim[playerid] > 5)
			{
	        	format(stringPCMD, sizeof stringPCMD, "Anti-Cheat: %s[%d] estava usando ProAim e foi kickado automaticamente. (Arma: %s | Distância: %.0f | PL: %f)!", PlayerName(playerid), playerid, Nomesdasarmas[GetPlayerWeapon(playerid)], dist, NetStats_PacketLossPercent(playerid));
	        	SendClientMessageToAll(COR_LIGHTRED, stringPCMD);

				EscreverLog_MySQL("TAntiXiter", stringPCMD);
	        	AvisosProAim[playerid] = 0;
	        	
	        	Kick(playerid);
			}
			else
			{
	        	format(stringPCMD, sizeof stringPCMD, "Anti-Cheat: %s[%d] pode estar usando ProAim (Arma: %s | Distância: %.0f | PL: %f)!", PlayerName(playerid), playerid, Nomesdasarmas[GetPlayerWeapon(playerid)], dist, NetStats_PacketLossPercent(playerid));
	        	ABroadCast(COR_LIGHTRED, stringPCMD, .salvarlog = false);

				EscreverLog_MySQL("TAntiXiter", stringPCMD);
				AvisosProAim[playerid]++;
			}
	    }
	}
	#if defined ysac_OnPlayerWeaponShot
		return ysac_OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ);
	#else
		return 1;
	#endif
}
#if defined _ALS_OnPlayerWeaponShot
	#undef OnPlayerWeaponShot
#else
	#define _ALS_OnPlayerWeaponShot
#endif
 
#define OnPlayerWeaponShot ysac_OnPlayerWeaponShot
#if defined ysac_OnPlayerWeaponShot
	forward ysac_OnPlayerWeaponShot(playerid, weaponid, BULLET_HIT_TYPE:hittype, hitid, Float:fX, Float:fY, Float:fZ);
#endif
