#include <amxmodx>
#include <amxmisc>
#include <fakemeta>
#include <hamsandwich>
#include <reapi>
#include <xs>
#include <cstrike>
#include <fun>
#include <NavigationSystem>
#include <valo_core>
#include <valo_bots>

#define VERSION "1.0"
#define AUTHOR "Jenessee"
native is_in_viewcone(entity, const Float:origin[3], use3d = 0);
enum 
{
	TEAM_UNASSIGNEDS = 0,
	TEAM_ATTACKERS,
	TEAM_DEFENDERS,
	TEAM_SPECTATORS
}
enum 
{
	TASK_CONFIG_MENU = 1366,
	TASK_BARRIER_LINES = 2732,
	TASK_PLAYER_IMMORTAL = 4098,
	TASK_REMOVE_ENTITY = 5464,
	TASK_ORB_COOLDOWN = 6830,
	TASK_PLAYER_REGENERATION = 8196,
	TASK_PLAYER_REGENERATION_END = 9562,
	TASK_PLAYER_SPEED_END = 10928,
	TASK_DAMAGEHUD = 12294,
	TASK_ROUND_STATES = 13660,
	TASK_WEAPON = 15026,
	TASK_WEAPON_UPGRADE = 16392,
	TASK_VIEWSPRITE = 17758,
	TASK_PLAYER_PUSH = 19124,
	TASK_PLAYER_DASH = 20490,
	TASK_BOMB = 21856,
	TASK_LEERBLIND = 23222,
	TASK_BOTDEATH = 24588,
	TASK_BOT_SEARCHENEMY = 25954,
	TASK_BOT_FIRE = 27320,
	TASK_FIX_ORIGIN = 28686
}
new Array:Array_playerATTACKERS;
new Array:Array_playerCONNECTED;
new Array:Array_playerDEFENDERS;
new Array:botFollowPoint;
new Array:botFollowPoint2[MAX_PLAYERS + 1];
new const szBotNames[][] = 
{
	"BOT", // 0
	"By Jenessee", // 1
	"Valorant", // 2
	"HackAfterBan", // 3
	"No1Knows", // 4
	"PlayAfterEat", // 5
	"DontBeToxic", // 6
	"Skynet", // 7
	"FirstDeadMan", // 8
	"CSBEST" // 9
};
new bool:bRealBot[MAX_PLAYERS+1];
new maxBOT;
new Array:playerBOT;
new totalBOT;
new botEnemy[MAX_PLAYERS+1] = { NULLENT, ... };
new Array:playerEnemy[MAX_PLAYERS+1];
new totalMyEnemy[MAX_PLAYERS+1];
new Float:vBotAngle[MAX_PLAYERS+1][3];
new Float:vBotTargetOrigin[MAX_PLAYERS+1][3];
new bool:bBotDucking[MAX_PLAYERS+1];
new bool:bBotJumping[MAX_PLAYERS+1];
new Float:vLastRandom[MAX_PLAYERS + 1][3];
new Forward_ServerFrame;



public plugin_init()
{
	register_plugin("Valorant TDM - Bots", VERSION, AUTHOR);

	Link_Shared();

	playerBOT = ArrayCreate(1, 1);
	for(new clientIndex = 1; clientIndex <= MAX_PLAYERS; clientIndex++)
	{
		botFollowPoint2[clientIndex] = ArrayCreate(1, 1);
		playerEnemy[clientIndex] = ArrayCreate(1, 1);
	}

	maxBOT = sizeof(szBotNames);
	if(ArraySize(botFollowPoint)) set_task(0.3, "Check_TotalBots", _, _, _, "b");
}

public plugin_natives()
{
	register_native("valo_is_real_bot", "_n_is_real_bot");
}
public bool:_n_is_real_bot() return bool:bRealBot[get_param(1)];

public valo_player_spawn_post(const clientIndex)
{
	remove_task(clientIndex+TASK_BOTDEATH, 1);
	remove_task(clientIndex+TASK_BOT_SEARCHENEMY, 1);
	remove_task(clientIndex+TASK_BOT_FIRE, 1);

	Reset_Player(clientIndex);

	new params[1]; params[0] = clientIndex;
	set_task(0.1, "Task_Check_Player", clientIndex+TASK_BOT_SEARCHENEMY, params, sizeof(params));
}

public valo_player_killed(victim, attacker, bool:headshot)
{
	remove_task(victim+TASK_BOTDEATH, 1);
	remove_task(victim+TASK_BOT_SEARCHENEMY, 1);
	remove_task(victim+TASK_BOT_FIRE, 1);

	Reset_Player(victim);
}

// a blinded bot loses its target (was the bot part of Task_UnBlind)
public valo_blind_ended(const clientIndex)
{
	if(!is_user_bot(clientIndex))
		return;

		if(bRealBot[clientIndex])
		{
			remove_task(clientIndex+TASK_BOT_FIRE, 1);

			new enemyIndex = botEnemy[clientIndex];
			botEnemy[clientIndex] = NULLENT;
			if(enemyIndex != NULLENT)
			{
				new iArrayID;
				if((iArrayID = ArrayFindValue(playerEnemy[enemyIndex], clientIndex)) != -1)
				{
					ArrayDeleteItem(playerEnemy[enemyIndex], iArrayID);
					totalMyEnemy[enemyIndex]--;
				}	
			}
		}
		rg_reset_maxspeed(clientIndex);
	
}

public client_disconnected(clientIndex)
{
	if(!is_user_connected(clientIndex))
		return;

	remove_task(clientIndex+TASK_BOTDEATH, 1);
	remove_task(clientIndex+TASK_BOT_SEARCHENEMY, 1);
	remove_task(clientIndex+TASK_BOT_FIRE, 1);

	Reset_Player(clientIndex);
if(bRealBot[clientIndex])
	{
		bRealBot[clientIndex] = false;

		new iArrayID;
		if((iArrayID = ArrayFindValue(playerBOT, clientIndex)) != -1)
		{
			ArrayDeleteItem(playerBOT, iArrayID);
			if(--totalBOT <= 0)
			{
				unregister_forward(FM_StartFrame, Forward_ServerFrame, true);
			}
		}
	}
}


public AddBot()
{
	if((totalBOT+1) > maxBOT)
		return false;

	new szName[32]; copy(szName, charsmax(szName), szBotNames[totalBOT]);
	new clientIndex = engfunc(EngFunc_CreateFakeClient, szName);
	if (pev_valid(clientIndex))
	{	
		if(ArrayFindValue(playerBOT, clientIndex) == -1)
		{
			ArrayPushCell(playerBOT, clientIndex);
			if(++totalBOT == 1)
			{
				Forward_ServerFrame = register_forward(FM_StartFrame, "Server_Frame", true);
			}
		}

		bRealBot[clientIndex] = true;
		bBotDucking[clientIndex] = false;
		bBotJumping[clientIndex] = false;
		botEnemy[clientIndex] = NULLENT;

		engfunc(EngFunc_FreeEntPrivateData, clientIndex);
		dllfunc(MetaFunc_CallGameEntity, "player", clientIndex);
		set_user_info(clientIndex, "rate", "3500");
		set_user_info(clientIndex, "cl_updaterate", "25");
		set_user_info(clientIndex, "cl_lw", "1");
		set_user_info(clientIndex, "cl_lc", "1");
		set_user_info(clientIndex, "cl_dlmax", "128");
		set_user_info(clientIndex, "cl_righthand", "1");
		set_user_info(clientIndex, "_vgui_menus", "0");
		set_user_info(clientIndex, "_ah", "0");
		set_user_info(clientIndex, "dm", "0");
		set_user_info(clientIndex, "tracker", "0");
		set_user_info(clientIndex, "friends", "0");
		set_user_info(clientIndex, "*bot", "1");
		set_entvar(clientIndex, var_flags, get_entvar(clientIndex, var_flags) | FL_FAKECLIENT);
		set_entvar(clientIndex, var_colormap, clientIndex);
		
		new szMessage[32];
		dllfunc(DLLFunc_ClientConnect, clientIndex, szName, "127.0.0.1", szMessage);
		dllfunc(DLLFunc_ClientPutInServer, clientIndex);
		engfunc(EngFunc_RunPlayerMove, clientIndex, Float:{0.0,0.0,0.0}, 0.0, 0.0, 0.0, 0, 0, 76);
		rg_round_respawn(clientIndex);
		return true;
	}

	return false;
}

public Check_TotalBots()
{
	if(ArraySize(Array_playerCONNECTED))
	{
		server_cmd("sys_ticrate 4000");
	}

	new totalPlayer;
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, clientIndex; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);

		if(is_user_bot(clientIndex))
			continue;

		totalPlayer++;
	}

	new forceBOT;
	switch(totalPlayer)
	{
		case 0: forceBOT = 0;
		case 1: forceBOT = 7;
		case 2: forceBOT = 6;
		case 3: forceBOT = 5;
		case 4: forceBOT = 4;
		case 5: forceBOT = 3;
		case 6: forceBOT = 2;
		case 7: forceBOT = 1;
	}

	if(totalBOT > forceBOT) 
	{
		if(totalBOT > 0)
		{
			new szName[32]

			for(new arrayIndex = totalBOT-1, botIndex; arrayIndex >= 0; arrayIndex--)
			{
				botIndex = ArrayGetCell(playerBOT, arrayIndex);

				get_entvar(botIndex, var_netname, szName, charsmax(szName));
				server_cmd("kick ^"%s^"", szName);

				break;
			}
		}
	} else if(totalBOT < forceBOT) {
		AddBot();
	}
}

public Server_Frame() 
{
	static arrayIndex, clientIndex, Float:msecval, msec; 
	global_get(glb_frametime, msecval);
	msec = floatround(msecval * 1000.0);

	for(arrayIndex = totalBOT-1; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(playerBOT, arrayIndex);
		
		if(get_entvar(clientIndex, var_movetype) == MOVETYPE_FLY) bBotJumping[clientIndex] = true;
		
		if(!get_member_game(m_bFreezePeriod) && !(get_entvar(clientIndex, var_flags) & FL_FROZEN) && botEnemy[clientIndex] != NULLENT && valo_get_current_weapon(clientIndex) != NULLENT && !valo_is_blind(clientIndex)) 
		{
			if((get_entvar(valo_get_current_weapon(clientIndex), var_impulse) == 0 && get_member(clientIndex, m_flNextAttack) != -1.0) || (!task_exists(clientIndex+TASK_BOT_FIRE, 1) && get_member(valo_get_current_weapon(clientIndex), m_Weapon_iClip)))
			{
				engfunc(EngFunc_RunPlayerMove, clientIndex, vBotAngle[clientIndex], 0.0, 0.0, 0.0, bBotJumping[clientIndex] ? IN_JUMP | IN_ATTACK : bBotDucking[clientIndex] ? IN_DUCK | IN_ATTACK : IN_ATTACK, 0, msec);
			} else {
				engfunc(EngFunc_RunPlayerMove, clientIndex, vBotAngle[clientIndex], !task_exists(clientIndex+TASK_BOT_FIRE, 1) && !get_member_game(m_bFreezePeriod) && !(get_entvar(clientIndex, var_flags) & FL_FROZEN) && !valo_is_blind(clientIndex) ? get_entvar(clientIndex, var_maxspeed) : 0.0, 0.0, 0.0, bBotJumping[clientIndex] ? IN_JUMP : bBotDucking[clientIndex] ? IN_DUCK : 0, 0, msec);
			}
		} else engfunc(EngFunc_RunPlayerMove, clientIndex, vBotAngle[clientIndex], !task_exists(clientIndex+TASK_BOT_FIRE, 1) && !get_member_game(m_bFreezePeriod) && !(get_entvar(clientIndex, var_flags) & FL_FROZEN) && !valo_is_blind(clientIndex) ? get_entvar(clientIndex, var_maxspeed) : 0.0, 0.0, 0.0, bBotJumping[clientIndex] ? IN_JUMP : bBotDucking[clientIndex] ? IN_DUCK : 0, 0, msec);
	
		if(is_user_alive(clientIndex) && !get_member_game(m_bFreezePeriod) && !(get_entvar(clientIndex, var_flags) & FL_FROZEN)) 
		{	
			Think_Bot(clientIndex);
		} 

		if(bBotJumping[clientIndex])
		{
			bBotJumping[clientIndex] = false;
		} 
	}
}

public Think_Bot(const clientIndex)
{
	new Float:origin[3]; get_entvar(clientIndex, var_origin, origin);
	new iNodeOrigin = NavBox_GetNode(origin);
	if (iNodeOrigin < 0)		// The map has no nav nodes
	{
		return
	}
	new Float:goal[3]; goal = vBotTargetOrigin[clientIndex];
	new iNodeGoal = NavBox_GetNodeNearest(goal);
	static Float:vOldOrigin[MAX_PLAYERS + 1][3];

	if (iNodeOrigin == iNodeGoal || (floatpower(floatpower(vOldOrigin[clientIndex][0]-origin[0], 2.0)+floatpower(vOldOrigin[clientIndex][1]-origin[1], 2.0), 0.5) < 0.1 && botEnemy[clientIndex] == NULLENT))	
	{
		new Float:vVelocity[3]; get_entvar(clientIndex, var_velocity, vVelocity);
		if(vector_length(vVelocity) < 10.0)
		{
			vOldOrigin[clientIndex] = origin;

			if(ArraySize(botFollowPoint2[clientIndex]) == ArraySize(botFollowPoint))
			{
				ArrayClear(botFollowPoint2[clientIndex]);
			}
			new arrayIndex, Float:vTarget[3];
			while(arrayIndex > -1)
			{
				arrayIndex = random_num(0, ArraySize(botFollowPoint)-1)
				if(ArrayFindValue(botFollowPoint2[clientIndex], arrayIndex) == -1)
				{
					ArrayGetArray(botFollowPoint, arrayIndex, vTarget, 3);
					ArrayPushCell(botFollowPoint2[clientIndex], arrayIndex);
					vBotTargetOrigin[clientIndex] = vTarget;
					break;
				}
			}
			goal = vBotTargetOrigin[clientIndex];
			iNodeGoal = NavBox_GetNodeNearest(goal);
		}
	}
	vOldOrigin[clientIndex] = origin;

	new iWaypointFinal
	new Array:arrayWaypoint = NavSys_Pathfinding(iNodeOrigin, iNodeGoal, iWaypointFinal, 0);
	if (iWaypointFinal < 0) iWaypointFinal = NavSys_GetWaypointFinal(arrayWaypoint, goal);

	new waypoint[7]
	NavSys_GetWaypointSecond(arrayWaypoint, iWaypointFinal, waypoint)	// If the NPC is not at the starting point, use "NavSys_GetWaypointPathInfo" to find the next waypoint
	
	new iNodeCurrent = waypoint[4]
	new iNodeNext = waypoint[0]
	new iPath = waypoint[6]
	new PathFlags:flags, Float:height, Float:dest[3]
	NavNode_GetPathCoord2(iNodeCurrent, iNodeNext, iPath, flags, height, dest)	// "NavNode_GetPathCoord" or "NavNode_GetPathCoord2" will tell you more about the current path
	
	ArrayDestroy(arrayWaypoint)

	if (flags & PF_CrouchRun) bBotDucking[clientIndex] = true;
	else bBotDucking[clientIndex] = false;	

	if(botEnemy[clientIndex] != NULLENT)
	{
		get_entvar(botEnemy[clientIndex], var_origin, dest);
		if(get_entvar(clientIndex, var_button) & IN_ATTACK)
		{
			vLastRandom[clientIndex] = dest;
			vLastRandom[clientIndex][0] += random_float(-20.0, 20.0);
			vLastRandom[clientIndex][1] += random_float(-20.0, 20.0);
			vLastRandom[clientIndex][2] += random_float(-20.0, 20.0);	
		}
	} else {
		if(get_entvar(clientIndex, var_flags) & FL_ONGROUND)
		{
			if (height > 0.0 && GetZDistance(origin, dest) > 18.0) 
			{
				set_member(clientIndex, m_flVelocityModifier, 1.0);
				new Float:vVelocity[3]; get_entvar(clientIndex, var_velocity, vVelocity);
				vVelocity[2] = bBotDucking[clientIndex] ? 420.0 : 360.0;
				set_entvar(clientIndex, var_velocity, vVelocity);
				rg_set_animation(clientIndex, PLAYER_JUMP);
			} 
		} 
	}

	if(!valo_is_blind(clientIndex))
	{	
		new Float:vVector[3];
		xs_vec_sub(origin, dest, vVector);
		xs_vec_normalize(vVector, vVector);
		vector_to_angle(vVector, vBotAngle[clientIndex]);
		vBotAngle[clientIndex][1] -= 180.0;

		new Float:ViewAngle[3]; ViewAngle = vBotAngle[clientIndex];
		ViewAngle[0] *= -1.0;
		set_pev(clientIndex, pev_angles, ViewAngle);
		set_pev(clientIndex, pev_v_angle, vBotAngle[clientIndex]);
	}
}

Float:GetZDistance(const Float:vOrigin1[3], const Float:vOrigin2[3])
{
	return floatabs(vOrigin1[2] - vOrigin2[2]);
}

public Task_Check_Player(params[], taskid)
{
	new clientIndex = params[0]; 
	if(bRealBot[clientIndex])
	{
		ArrayClear(botFollowPoint2[clientIndex]);
		new Float:vTarget[3]; ArrayGetArray(botFollowPoint, random_num(0, ArraySize(botFollowPoint)-1), vTarget, 3);
		vBotTargetOrigin[clientIndex] = vTarget;
		new param[1]; param[0] = clientIndex;
		set_task(0.2, "Task_Bot_SearchEnemy", clientIndex+TASK_BOT_SEARCHENEMY, param, sizeof(param));
	}
}

public Search_Enemy(const clientIndex)
{
	new Float:vOrigin[3], Float:vVictimOrigin[3], enemyIndex = NULLENT; get_entvar(clientIndex, var_origin, vOrigin);
	new arrayIndex = valo_get_user_team(clientIndex) == TEAM_ATTACKERS ? ArraySize(Array_playerDEFENDERS)-1 : valo_get_user_team(clientIndex) == TEAM_DEFENDERS ? ArraySize(Array_playerATTACKERS)-1 : -1;
	for(new playerIndex, Float:fMinDistance = -1.0, Float:fDistance; arrayIndex >= 0; arrayIndex--)
	{
		playerIndex = ArrayGetCell(valo_get_user_team(clientIndex) == TEAM_ATTACKERS ? Array_playerDEFENDERS : Array_playerATTACKERS, arrayIndex);

		/*if(totalEnemy != NULLENT)
		{
			if(totalEnemy < totalMyEnemy[playerIndex])
				continue;
		}*/

		get_entvar(playerIndex, var_origin, vVictimOrigin);
		fDistance = get_distance_f(vOrigin, vVictimOrigin)
		if(fMinDistance != -1.0)
		{
			if(fDistance >= fMinDistance)
				continue;
		}
		if(!CanSee3(clientIndex, playerIndex))
			continue;
		if(!is_in_viewcone(clientIndex, vVictimOrigin, 1))
			continue;

		fMinDistance = fDistance;
		//totalEnemy = totalMyEnemy[playerIndex];
		enemyIndex = playerIndex;
	}

	return enemyIndex;
}

public Reset_Player(const clientIndex)
{
	if(bRealBot[clientIndex]) Reset_Player_Enemy(clientIndex);
	else Reset_Bot_Enemy(clientIndex);
}

public Reset_Player_Enemy(const clientIndex)
{
	bBotDucking[clientIndex] = false;
	bBotJumping[clientIndex] = false;

	new enemyIndex = botEnemy[clientIndex];
	botEnemy[clientIndex] = NULLENT;
	if(enemyIndex != NULLENT)
	{
		new iArrayID;
		if((iArrayID = ArrayFindValue(playerEnemy[enemyIndex], clientIndex)) != -1)
		{
			ArrayDeleteItem(playerEnemy[enemyIndex], iArrayID);
			totalMyEnemy[enemyIndex]--;
		}	
	}
}

public Reset_Bot_Enemy(const clientIndex)
{
	for(new arrayIndex = totalMyEnemy[clientIndex]-1, botIndex; arrayIndex >= 0; arrayIndex--)
	{
		botIndex = ArrayGetCell(playerEnemy[clientIndex], arrayIndex);

		if(botEnemy[botIndex] == clientIndex)
		{
			ArrayDeleteItem(playerEnemy[clientIndex], arrayIndex);
			totalMyEnemy[clientIndex]--;

			botEnemy[botIndex] = NULLENT;
		}
	}

	ArrayClear(playerEnemy[clientIndex]);
	totalMyEnemy[clientIndex] = 0;
}

public Task_Bot_SearchEnemy(params[], taskid)
{
	new clientIndex = params[0]; 
	new param[1]; param[0] = clientIndex;
	new enemyBot = Search_Enemy(clientIndex);
	if(enemyBot != NULLENT)
	{
		new enemyIndex = botEnemy[clientIndex];
		if(enemyIndex != NULLENT)
		{
			new iArrayID;
			if((iArrayID = ArrayFindValue(playerEnemy[enemyIndex], clientIndex)) != -1)
			{
				ArrayDeleteItem(playerEnemy[enemyIndex], iArrayID);
				totalMyEnemy[enemyIndex]--;
			}	
		}

		if(botEnemy[clientIndex] != enemyBot)
		{
			remove_task(clientIndex+TASK_BOT_FIRE, 1);
			set_task(random_float(0.4, 1.5), "Task_Bot_Fire", clientIndex+TASK_BOT_FIRE, param, sizeof(param));
		}
		botEnemy[clientIndex] = enemyBot;

		ArrayPushCell(playerEnemy[enemyBot], clientIndex);
		totalMyEnemy[enemyBot]++;

		remove_task(clientIndex+TASK_BOTDEATH, 1);
		remove_task(clientIndex+TASK_BOT_SEARCHENEMY, 1);
	} else {
		remove_task(clientIndex+TASK_BOT_FIRE, 1);

		new enemyIndex = botEnemy[clientIndex];
		botEnemy[clientIndex] = NULLENT;
		if(enemyIndex != NULLENT)
		{
			new iArrayID;
			if((iArrayID = ArrayFindValue(playerEnemy[enemyIndex], clientIndex)) != -1)
			{
				ArrayDeleteItem(playerEnemy[enemyIndex], iArrayID);
				totalMyEnemy[enemyIndex]--;
			}	
		}
	}

	set_task(0.1, "Task_Bot_SearchEnemy", clientIndex+TASK_BOT_SEARCHENEMY, param, sizeof(param));
}

public Task_Bot_Fire(params[], taskid)
{
	
}

bool:CanSee3(const clientIndex, const targetIndex)
{
	static flags; flags = get_entvar(clientIndex, var_flags);
	if (flags & EF_NODRAW || flags & FL_NOTARGET)
	{
		return false;
	}

	static Float:lookerOrig[3];
	static Float:targetBaseOrig[3];
	static Float:targetOrig[3];
	static Float:temp[3];

	get_entvar(clientIndex, var_origin, lookerOrig);
	get_entvar(clientIndex, var_view_ofs, temp);
	xs_vec_add(lookerOrig, temp, lookerOrig);

	get_entvar(targetIndex, var_origin, targetBaseOrig);
	get_entvar(targetIndex, var_view_ofs, temp);
	xs_vec_add(targetBaseOrig, temp, targetOrig);

	engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, DONT_IGNORE_MONSTERS, clientIndex, 0);
	if (get_tr2(0, TraceResult:TR_InOpen) && get_tr2(0, TraceResult:TR_InWater))
	{
		return false;
	} 
	else 
	{
		static Float:flFraction;
		get_tr2(0, TraceResult:TR_flFraction, flFraction);
		if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
		{
			return true;
		}
		else
		{
			targetOrig = targetBaseOrig;
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, DONT_IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}
			else
			{
				targetOrig = targetBaseOrig;
				targetOrig[2] -= 17.0;
				engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, DONT_IGNORE_MONSTERS, clientIndex, 0); 
				get_tr2(0, TraceResult:TR_flFraction, flFraction);
				if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
				{
					return true;
				}
			}
		}
	}
	return false;
}

stock Link_Shared()
{
	Array_playerATTACKERS = valo_array_attackers();
	Array_playerCONNECTED = valo_array_connected();
	Array_playerDEFENDERS = valo_array_defenders();
	botFollowPoint = valo_array_botfollow();
}
