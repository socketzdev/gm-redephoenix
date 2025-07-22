static bool:OnFly[MAX_PLAYERS];

// prototypes
forward InitFly(playerid);									// Função chamada em OnPlayerConnect
forward bool:StartFly(playerid);							// Iniciar o voou
forward Fly(playerid);										// Timer
forward bool:StopFly(playerid);								// Parar o voou
forward static SetPlayerLookAt(playerid, Float:x, Float:y);	// Definir a posiï¿½ï¿½o do rosto do jogador

// functions
stock InitFly(playerid)
{
	OnFly[playerid] = false;
	return 1;
}

stock bool:StartFly(playerid)
{
	if(OnFly[playerid])
        return false;

    OnFly[playerid] = true;

	new Float:Pos[3];
	
	GetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]);
	SetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]+5.0);

	ApplyAnimation(playerid, "PARACHUTE", "PARA_steerR", 6.1, true, true, true, true, 0, SYNC_ALL);
	Fly(playerid);

	GameTextForPlayer(playerid, "\
	~y~MODO VOAR~n~~r~~k~~PED_FIREWEAPON~ ~w~- AUMENTA ALTURA~n~~r~RMB ~w~- REDUZ ALTURA~n~\
	~r~~k~~PED_SPRINT~ ~w~- AUMENTAR SPEED~n~\
	~r~~k~~SNEAK_ABOUT~ ~w~- REDUZ SPEED", 10000, 3);
	return true;
}

public Fly(playerid)
{
	if(!IsPlayerConnected(playerid))
		return 1;

	new KEY:k, KEY:ud, KEY:lr;
	GetPlayerKeys(playerid, k, ud, lr);
	
	new Float:v_x, Float:v_y, Float:v_z,
		Float:x, Float:y, Float:z;
		
	if(ud < KEY:0)				// frente
	{
		GetPlayerCameraFrontVector(playerid, x, y, z);
		
		v_x = x+0.1;
		v_y = y+0.1;
	}
	
	if(k & KEY:128)				// baixo
		v_z = -0.2;
	else if(k & KEY_FIRE)	// acima
		v_z = 0.2;
		
	if(k & KEY_WALK)		// lento
	{
		v_x /= 5.0;
		v_y /= 5.0;
		v_z /= 5.0;
	}
	if(k & KEY_SPRINT)		// velocidade
	{
		v_x *= 4.0;
		v_y *= 4.0;
		v_z *= 4.0;
	}
	
	if(v_z == 0.0)
		v_z = 0.025;
	SetPlayerVelocity(playerid, v_x, v_y, v_z);
	
	if(v_x == 0 && v_y == 0)
	{
		if(GetPlayerAnimationIndex(playerid) == 959)
			ApplyAnimation(playerid, "PARACHUTE", "PARA_steerR", 6.1, true, true, true, true, 0 , SYNC_ALL);
	}
	else
	{
		GetPlayerCameraFrontVector(playerid, v_x, v_y, v_z);
		GetPlayerCameraPos(playerid, x, y, z);
		
		SetPlayerLookAt(playerid, v_x * 500.0 + x, v_y * 500.0 + y);
		
		if(GetPlayerAnimationIndex(playerid) != 959)
			ApplyAnimation(playerid, "PARACHUTE", "FALL_SkyDive_Accel", 6.1, true, true, true, true, 0, SYNC_ALL);
	}
	
	if(OnFly[playerid])
		SetTimerEx("Fly", 100, false, "i", playerid);
	return 1;
}

stock bool:StopFly(playerid)
{
	if(!OnFly[playerid])
        return false;

    OnFly[playerid] = false;
	new Float:x, Float:y, Float:z;
	
	GetPlayerPos(playerid, x, y, z);
	SetPlayerPos(playerid, x, y, z);
	return true;
}

static SetPlayerLookAt(playerid,Float:x,Float:y)
{
	new Float:Px, Float:Py, Float: Pa;
	GetPlayerPos(playerid, Px, Py, Pa);
	
	Pa = floatabs(atan((y-Py)/(x-Px)));
	
	if (x <= Px && y >= Py) 		Pa = floatsub(180.0, Pa);
	else if (x < Px && y < Py) 		Pa = floatadd(Pa, 180.0);
	else if (x >= Px && y <= Py)	Pa = floatsub(360.0, Pa);
	
	Pa = floatsub(Pa, 90.0);
	if(Pa >= 360.0)
		Pa = floatsub(Pa, 360.0);
		
	SetPlayerFacingAngle(playerid, Pa);
	return 1;
}
