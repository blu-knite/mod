#include <amxmodx>
#include <amxmisc>
#include <fakemeta>
#include <hamsandwich>
#include <reapi>
#include <xs>
#include <cstrike>
#include <fun>
#include <valo_core>
#include <valo_agents>

#define PLUGIN "Valorant TDM"
#define VERSION "1.0"
#define AUTHOR "Jenessee"
new const Skill_Resources[][] = 
{
	"Jenessee_Valorant/skill/jett_dash_back.wav", // 0
	"Jenessee_Valorant/skill/jett_dash_forward.wav", // 1

	"models/Jenessee_Valorant/skills/jett_dash_animation.mdl", // 2

	"Jenessee_Valorant/skill/ult_ready.wav", // 3

	"models/Jenessee_Valorant/skills/w_raze_bomb.mdl", // 4

	"Jenessee_Valorant/skill/raze_bomb_beep_1.wav", // 5
	"Jenessee_Valorant/skill/raze_bomb_pre_explode.wav", // 6
	"Jenessee_Valorant/skill/raze_bomb_first_explode.wav", // 7
	"models/Jenessee_Valorant/skills/raze_bomb_first_explosion.mdl", // 8
	"Jenessee_Valorant/skill/raze_bomb_beep_2.wav", // 9

	"Jenessee_Valorant/skill/raze_bomb_mini_exp1.wav", // 10
	"Jenessee_Valorant/skill/raze_bomb_mini_exp2.wav", // 11
	"Jenessee_Valorant/skill/raze_bomb_mini_exp3.wav", // 12
	"models/Jenessee_Valorant/skills/raze_bomb_second_explosion.mdl", // 13

	"sprites/Jenessee_Valorant/reyna_leer_start.spr", // 14
	"sprites/Jenessee_Valorant/reyna_leer.spr", // 15
	"models/Jenessee_Valorant/skills/reyna_leer_helper.mdl", // 16

	"models/Jenessee_Valorant/skills/w_raze_bomb_small.mdl", // 17
	"models/Jenessee_Valorant/skills/sky.mdl", // 18
	"Jenessee_Valorant/skill/reyna_leer_blind_start.wav", // 19
	"Jenessee_Valorant/skill/reyna_leer_blind_end.wav", // 20
	"models/Jenessee_Valorant/skills/reyna_eye_projectile.mdl", // 21
	"Jenessee_Valorant/skill/reyna_leer_projectile_ally.wav", // 22
	"Jenessee_Valorant/skill/reyna_leer_projectile_enemy.wav", // 23
	"Jenessee_Valorant/skill/reyna_eyeform_ally.wav", // 24
	"Jenessee_Valorant/skill/reyna_eyeform_enemy.wav", // 25
	"Jenessee_Valorant/skill/reyna_leer_removed.wav", // 26
	"models/Jenessee_Valorant/skills/reyna_leer_explo.mdl", // 27

	"models/Jenessee_Valorant/skills/w_deadlock_barrier.mdl", // 28
	"models/Jenessee_Valorant/skills/deadlock_revive_effect.mdl", // 29
	"models/Jenessee_Valorant/skills/deadlock_revive.mdl", // 30

	"Jenessee_Valorant/skill/deadlock_barrier_projectile.wav", // 31
	"Jenessee_Valorant/skill/deadlock_barrier_active2.wav", // 32
	"Jenessee_Valorant/skill/deadlock_barrier_idle.wav", // 33 // 21 saniye
	"Jenessee_Valorant/skill/deadlock_barrier_removed.wav", // 34
	"Jenessee_Valorant/skill/player_revive.wav", // 35
	"models/Jenessee_Valorant/skills/w_deadlock_barrier2.mdl", // 36
	"models/Jenessee_Valorant/skills/deadlock_barrier_explode.mdl", // 37
	"Jenessee_Valorant/skill/reyna_leer_bullet_hit.wav", // 38
	"models/Jenessee_Valorant/skills/reyna_eye_blind.mdl", // 39

	"models/Jenessee_Valorant/skills/fade_prowler.mdl", // 40
	"models/Jenessee_Valorant/skills/fade_prowler_death.mdl", // 41
	"models/Jenessee_Valorant/skills/fade_prowler_hit.mdl", // 42

	"Jenessee_Valorant/skill/fade_wolf_move_normal1.wav", // 43
	"Jenessee_Valorant/skill/fade_wolf_move_normal2.wav", // 44
	"Jenessee_Valorant/skill/fade_wolf_move_normal3.wav", // 45
	"Jenessee_Valorant/skill/fade_wolf_move_normal4.wav", // 46

	"Jenessee_Valorant/skill/fade_wolf_found_enemy.wav", // 47
	"Jenessee_Valorant/skill/fade_wolf_found_enemy2.wav", // 48

	"Jenessee_Valorant/skill/fade_wolf_follow_enemy.wav", // 49
	"Jenessee_Valorant/skill/fade_wolf_follow_enemy2.wav", // 50
	"Jenessee_Valorant/skill/fade_wolf_follow_enemy3.wav", // 51

	"Jenessee_Valorant/skill/fade_wolf_death.wav", // 52
	"Jenessee_Valorant/skill/fade_wolf_timeout.wav", // 53

	"Jenessee_Valorant/skill/fade_wolf_bite.wav", // 54
	"Jenessee_Valorant/skill/fade_wolf_bite_confirmed.wav", // 55

	"Jenessee_Valorant/skill/fade_wolf_bullet_hit.wav", // 56
	"valorant_jett_dash" // 57
};
new const Head_Damage_Take[][] = 
{
	"Jenessee_Valorant/take_head_damage1.wav",
	"Jenessee_Valorant/take_head_damage2.wav",
	"Jenessee_Valorant/take_head_damage3.wav"
};
new const Head_Damage_Victim[][] = 
{
	"Jenessee_Valorant/head_damage1.wav",
	"Jenessee_Valorant/head_damage2.wav",
	"Jenessee_Valorant/head_damage3.wav"
};
new const Body_Damage_Take[][] = 
{
	"Jenessee_Valorant/body3.wav"
};
new const Body_Damage_Victim[][] = 
{
	"Jenessee_Valorant/body1.wav",
	"Jenessee_Valorant/body2.wav"
};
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
const EntVars:var_bombtype = var_iuser2;
new const agentSelectSOUND[64] =;
new Array:Array_playerCONNECTED;
new playerNextAgent[MAX_PLAYERS + 1] = { NULLENT, ... };
new Float:playerQuoteDelay[MAX_PLAYERS + 1];
new agentSelectMENU;
new szLOGNAME[64];
new agentPAGE[MAX_PLAYERS + 1];
new Float:fSkillDelay[MAX_PLAYERS+1];


#define MAX_AGENTS 16

enum _:AgentData
{
	AG_NAME[32], AG_MODEL[32], AG_SKILLNAME[32], AG_SPRITE[32], AG_VIEWMODEL[64], AG_PMODEL[64], AG_ANIM[32],
	AG_COOLDOWN, AG_SPEED, AG_BODY
}

new g_Agents[MAX_AGENTS][AgentData], g_AgentCount;
new Array:g_Quotes[MAX_AGENTS][QUOTE_TYPES];
new Array:g_EmptyArray, bool:g_EmptyArrayMade;
new Trie:g_AgentPref;
new g_DeployAnim;
new g_fwDeploy, g_fwButton, g_fwThrown, g_fwGrenadeThink, g_fwSelected, g_fwRet;

public plugin_init()
{
	register_plugin("Valorant TDM - Agents", VERSION, AUTHOR); // Source - Janesse
	register_dictionary("valorant_tdm.txt");

	g_AgentPref = TrieCreate();

	g_fwDeploy       = CreateMultiForward("valo_skill_deploy", ET_IGNORE, FP_CELL, FP_CELL, FP_CELL);
	g_fwButton       = CreateMultiForward("valo_skill_button", ET_STOP, FP_CELL, FP_CELL, FP_CELL, FP_CELL);
	g_fwThrown       = CreateMultiForward("valo_skill_thrown", ET_IGNORE, FP_CELL, FP_CELL, FP_CELL, FP_ARRAY);
	g_fwGrenadeThink = CreateMultiForward("valo_grenade_think", ET_STOP, FP_CELL, FP_CELL);
	g_fwSelected     = CreateMultiForward("valo_agent_selected", ET_IGNORE, FP_CELL, FP_CELL);

	register_forward(FM_EmitSound, "OnEmitSound");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");

	RegisterHookChain(RG_CBasePlayerWeapon_DefaultDeploy, "OnDefaultDeploy", false);
	RegisterHookChain(RG_CBasePlayerWeapon_DefaultDeploy, "OnDefaultDeploy_Post", true);
	RegisterHookChain(RG_ThrowHeGrenade, "OnThrowHeGrenade_Post", .post = true);
	RegisterHookChain(RG_CBasePlayer_UseEmpty, "triggerAbility", true);
	RegisterHam(Ham_Think, "grenade", "OnThinkGrenade");

	register_clcmd("radio3", "Hook_C_Skill");
	register_clcmd("say /agent", "CMD_Agent");
	register_clcmd("say /ajan", "CMD_Agent");
	register_clcmd("say /karakter", "CMD_Agent");
	register_clcmd("say /yetenekler", "CMD_Agent");

	for(new index = 0; index < g_AgentCount; index++)
		register_clcmd(fmt("Jenessee_Valorant/weapons/%s", g_Agents[index][AG_SPRITE]), "Hook_C_Skill");

	set_task(1.0, "Task_Cooldowns", .flags = "b");
}

public plugin_precache()
{
	precache_sound(Skill_Resources[3]);
	if(strlen(agentSelectSOUND)) precache_sound(agentSelectSOUND);
	for(new index = 0; index < sizeof(Body_Damage_Take); index++) precache_sound(Body_Damage_Take[index]);
	for(new index = 0; index < sizeof(Body_Damage_Victim); index++) precache_sound(Body_Damage_Victim[index]);
	for(new index = 0; index < sizeof(Head_Damage_Take); index++) precache_sound(Head_Damage_Take[index]);
	for(new index = 0; index < sizeof(Head_Damage_Victim); index++) precache_sound(Head_Damage_Victim[index]);
}

public plugin_cfg()
{
	Link_Shared();
	Create_Agent_Menu();
}

public plugin_natives()
{
	register_native("valo_register_agent", "_n_register_agent");
	register_native("valo_register_quote", "_n_register_quote");
	register_native("valo_play_quote", "_n_play_quote");
	register_native("valo_agent_count", "_n_agent_count");
	register_native("valo_set_deploy_anim", "_n_set_deploy_anim");
	register_native("valo_skill_set_apply", "_n_skill_apply");
	register_native("valo_skill_set_idle", "_n_skill_idle");
	register_native("valo_open_agent_menu", "_n_open_menu");
	register_native("valo_get_agent_sprite", "_n_get_sprite");
}

/* ------------------------------------------------ natives */
public _n_register_agent()
{
	new id = g_AgentCount;
	if(id >= MAX_AGENTS) return -1;

	get_string(1, g_Agents[id][AG_NAME], 31);
	get_string(2, g_Agents[id][AG_MODEL], 31);
	get_string(3, g_Agents[id][AG_SKILLNAME], 31);
	get_string(4, g_Agents[id][AG_SPRITE], 31);
	get_string(5, g_Agents[id][AG_VIEWMODEL], 63);
	get_string(6, g_Agents[id][AG_PMODEL], 63);
	get_string(7, g_Agents[id][AG_ANIM], 31);
	g_Agents[id][AG_COOLDOWN] = get_param(8);
	g_Agents[id][AG_SPEED] = get_param(9);
	g_Agents[id][AG_BODY] = get_param(10);

	for(new type = 0; type < QUOTE_TYPES; type++) g_Quotes[id][type] = ArrayCreate(128, 1);
	valo_set_agent_body(id, g_Agents[id][AG_BODY]);

	precache_model(fmt("models/player/%s/%s.mdl", g_Agents[id][AG_MODEL], g_Agents[id][AG_MODEL]));
	UTIL_PrecacheWeaponList(g_Agents[id][AG_SPRITE]);
	if(strlen(g_Agents[id][AG_VIEWMODEL]))
	{
		precache_model(fmt("models/Jenessee_Valorant/skills/%s.mdl", g_Agents[id][AG_VIEWMODEL]));
		UTIL_PrecacheSoundsFromModel(fmt("models/Jenessee_Valorant/skills/%s.mdl", g_Agents[id][AG_VIEWMODEL]));
	}
	if(strlen(g_Agents[id][AG_PMODEL]))
		precache_model(fmt("models/Jenessee_Valorant/skills/%s.mdl", g_Agents[id][AG_PMODEL]));

	g_AgentCount++;
	return id;
}

public _n_register_quote()
{
	new agent = get_param(1), type = get_param(2), path[128];
	if(agent < 0 || agent >= g_AgentCount || type < 0 || type >= QUOTE_TYPES) return 0;
	get_string(3, path, charsmax(path));
	precache_sound(path);
	ArrayPushString(g_Quotes[agent][type], path);
	return 1;
}

public _n_play_quote() { Character_Quote(get_param(1), get_param(2)); return 1; }
public _n_agent_count() return g_AgentCount;
public _n_set_deploy_anim() { g_DeployAnim = get_param(1); return 1; }
public _n_open_menu() { Agent_Select_Menu(get_param(1)); return 1; }
public _n_get_sprite()
{
	new agent = get_param(1);
	if(agent < 0 || agent >= g_AgentCount) return 0;
	return set_string(2, g_Agents[agent][AG_SPRITE], get_param(3));
}

public _n_skill_apply()
{
	new weaponEntity = get_param(1), params[1]; params[0] = weaponEntity;
	set_task(get_param_f(2), "Task_Skill_Apply_Button", weaponEntity+TASK_WEAPON, params, sizeof(params));
	return 1;
}
public _n_skill_idle()
{
	new weaponEntity = get_param(1), params[1]; params[0] = weaponEntity;
	set_task(get_param_f(2), "Task_Skill_Idle", weaponEntity+TASK_WEAPON, params, sizeof(params));
	return 1;
}

Array:GetQuotes(const clientIndex, const type)
{
	new agent = valo_get_user_agent(clientIndex);
	if(agent < 0 || agent >= g_AgentCount)
	{
		if(!g_EmptyArrayMade) { g_EmptyArray = ArrayCreate(1, 1); g_EmptyArrayMade = true; }
		return g_EmptyArray;
	}
	return g_Quotes[agent][type];
}

/* ------------------------------------------------ core forwards */
public valo_player_spawn_post(const clientIndex)
{
	playerQuoteDelay[clientIndex] = 0.0;
	Load_Player_Agent(clientIndex);
}

public valo_player_team_changed(const clientIndex)
{
	if(is_user_alive(clientIndex)) Load_Player_Agent(clientIndex);
}

public valo_round_start()
{
	new players[MAX_PLAYERS], num; get_players(players, num, "a");
	for(new i = 0, clientIndex, weaponEntity; i < num; i++)
	{
		clientIndex = players[i];
		if(valo_get_user_agent(clientIndex) < 0) continue;

		if(!valo_get_user_cooldown(clientIndex))
		{
			valo_set_user_cooldown(clientIndex, g_Agents[valo_get_user_agent(clientIndex)][AG_COOLDOWN]);

			rg_set_user_bpammo(clientIndex, WEAPON_HEGRENADE, 0);
			weaponEntity = valo_get_current_weapon(clientIndex);
			if(weaponEntity != NULLENT && get_entvar(weaponEntity, var_impulse) == 0) 
			{
				ExecuteHamB(Ham_Weapon_RetireWeapon, weaponEntity);
			}
			rg_remove_items_by_slot(clientIndex, GRENADE_SLOT);
			valo_set_last_weapon(clientIndex, NULLENT);
		}
	}
}

public Task_Cooldowns()
{
	new players[MAX_PLAYERS], num; get_players(players, num, "a");
	for(new i = 0, clientIndex; i < num; i++)
	{
		clientIndex = players[i];
		if(valo_get_user_agent(clientIndex) < 0) continue;

		if(is_user_bot(clientIndex) && random_num(0, 10) == 6)
		{
			if(!valo_get_user_cooldown(clientIndex))
			{
				Hook_C_Skill(clientIndex);
			}
		}
		if(valo_get_user_cooldown(clientIndex) && !get_member_game(m_bFreezePeriod))
		{
			valo_get_user_cooldown(clientIndex)--;
			if(!valo_get_user_cooldown(clientIndex))
			{
				Character_Quote(clientIndex, QUOTE_ULTREADY);
				fSkillDelay[clientIndex] = get_gametime() + 0.01;

				rh_emit_sound(clientIndex, clientIndex, CHAN_STATIC, Skill_Resources[3], 0.6, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);

				rg_remove_items_by_slot(clientIndex, GRENADE_SLOT);
				new weaponEntity = rg_give_custom_item(clientIndex, "weapon_hegrenade", GT_APPEND);
				if(weaponEntity != NULLENT)
				{
					if(valo_get_current_weapon(clientIndex) == weaponEntity)
					{
						if(valo_can_switch_weapon(clientIndex)) 
						{
							engclient_cmd(clientIndex, "weapon_knife");
						}
					}

					remove_task(weaponEntity+TASK_WEAPON, 1);

					valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s", g_Agents[valo_get_user_agent(clientIndex)][AG_SPRITE]), false);
					
					rg_set_iteminfo(weaponEntity, ItemInfo_pszName, fmt("Jenessee_Valorant/weapons/%s", g_Agents[valo_get_user_agent(clientIndex)][AG_SPRITE]));
					set_entvar(weaponEntity, var_netname, fmt("%L", LANG_PLAYER, g_Agents[valo_get_user_agent(clientIndex)][AG_SKILLNAME]));
				}
			}
		}

		
	}
}

public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1))
		remove_task(entityIndex+TASK_WEAPON);
}

public client_putinserver(clientIndex)
{
	playerNextAgent[clientIndex] = g_AgentCount > 0 ? random(g_AgentCount) : 0;
	if(!is_user_bot(clientIndex))
	{
		new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
		if(TrieKeyExists(g_AgentPref, steamID)) TrieGetCell(g_AgentPref, steamID, playerNextAgent[clientIndex]);
	}
	agentPAGE[clientIndex] = (playerNextAgent[clientIndex]) <= 6 ? 0 : ((playerNextAgent[clientIndex]) / 7);
}

public client_disconnected(clientIndex)
{
	if(!is_user_bot(clientIndex))
	{
		new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
		TrieSetCell(g_AgentPref, steamID, playerNextAgent[clientIndex]);
	}
}

public triggerAbility(id)
{
	// template hook from the original plugin skeleton (RG_CBasePlayer_UseEmpty): intentionally empty
}

Load_Player_Agent(const clientIndex)
{
	new agent = playerNextAgent[clientIndex];
	if(agent < 0 || agent >= g_AgentCount)
		return;

	new Float:Mins[3] = { -16.0, -16.0, -36.0 };
	new Float:Maxs[3] = { 16.0, 16.0, 72.0 };

	engfunc(EngFunc_SetSize, clientIndex, Mins, Maxs);
	set_entvar(clientIndex, var_mins, Mins);
	set_entvar(clientIndex, var_maxs, Maxs);
	set_entvar(clientIndex, var_absmin, Mins);
	set_entvar(clientIndex, var_absmax, Maxs);

	rg_set_user_model(clientIndex, g_Agents[agent][AG_MODEL], true);

	rg_remove_items_by_slot(clientIndex, GRENADE_SLOT);
	if(!valo_get_user_cooldown(clientIndex) && !get_member_game(m_bFreezePeriod))
	{
		fSkillDelay[clientIndex] = get_gametime() + 0.01;

		new weaponEntity = rg_give_custom_item(clientIndex, "weapon_hegrenade", GT_APPEND);
		if(weaponEntity != NULLENT)
		{
			remove_task(weaponEntity+TASK_WEAPON, 1);

			valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s", g_Agents[agent][AG_SPRITE]), false);
			rg_set_iteminfo(weaponEntity, ItemInfo_pszName, fmt("Jenessee_Valorant/weapons/%s", g_Agents[agent][AG_SPRITE]));
			set_entvar(weaponEntity, var_netname, fmt("%L", LANG_PLAYER, g_Agents[agent][AG_SKILLNAME]));
		}
	} else {
		valo_change_weaponlist(clientIndex, 0, fmt("Jenessee_Valorant/weapons/%s", g_Agents[agent][AG_SPRITE]), false);
	}

	valo_set_user_agent(clientIndex, agent);
}

/* ------------------------------------------------ skill weapon dispatch */
public OnDefaultDeploy(const weaponEntity, const szViewModel[], const szWeaponModel[], const iAnim, const szAnimExt[], const skiplocal)
{
	new clientIndex = get_member(weaponEntity, m_pPlayer);

	new lastWeapon = valo_get_last_weapon(clientIndex);
	if(lastWeapon != NULLENT) remove_task(lastWeapon+TASK_WEAPON);
	remove_task(weaponEntity+TASK_WEAPON, 1);

	if(get_entvar(weaponEntity, var_impulse) != 0) return;
	if(get_member(weaponEntity, m_iId) != WEAPON_HEGRENADE) return;

	new agent = valo_get_user_agent(clientIndex);
	if(agent < 0 || agent >= g_AgentCount) return;
	if(fSkillDelay[clientIndex] > get_gametime()) return;

	if(strlen(g_Agents[agent][AG_VIEWMODEL]))
	{
		set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/skills/%s.mdl", g_Agents[agent][AG_VIEWMODEL]));
		SetHookChainArg(2, ATYPE_STRING, fmt("models/Jenessee_Valorant/skills/%s.mdl", g_Agents[agent][AG_VIEWMODEL]));
	}

	if(strlen(g_Agents[agent][AG_PMODEL]))
		SetHookChainArg(3, ATYPE_STRING, fmt("models/Jenessee_Valorant/skills/%s.mdl", g_Agents[agent][AG_PMODEL]));
	else
		SetHookChainArg(3, ATYPE_STRING, "");

	if(strlen(g_Agents[agent][AG_ANIM]))
		SetHookChainArg(5, ATYPE_STRING, g_Agents[agent][AG_ANIM]);

	valo_set_weapon_speed(clientIndex, float(g_Agents[agent][AG_SPEED]));

	g_DeployAnim = iAnim;
	ExecuteForward(g_fwDeploy, g_fwRet, clientIndex, agent, weaponEntity);   // the agent plugin runs its skill code here
	SetHookChainArg(4, ATYPE_INTEGER, g_DeployAnim);
}

public OnDefaultDeploy_Post(const weaponEntity, const szViewModel[], const szWeaponModel[], const iAnim, const szAnimExt[], const skiplocal)
{
	new clientIndex = get_member(weaponEntity, m_pPlayer), Impulse = get_entvar(weaponEntity, var_impulse);
	if(Impulse != 0) return;
		
		if(get_member(weaponEntity, m_iId) == WEAPON_HEGRENADE && valo_get_user_agent(clientIndex) != NULLENT)
		{
			if(fSkillDelay[clientIndex] <= get_gametime())
			{
				switch(valo_get_user_agent(clientIndex))
				{
					case AGENT_RAZE:
					{	
						set_member(clientIndex, m_flNextAttack, 9999.0);
						set_pdata_float(weaponEntity, 48, get_gametime() + 4.5, 4);
					}
					case AGENT_DEADLOCK:
					{	
						set_member(clientIndex, m_flNextAttack, 9999.0);
						set_pdata_float(weaponEntity, 48, get_gametime() + 2.0, 4);
					}
				}
			} else {
				engclient_cmd(clientIndex, "weapon_knife");
			}
		}

		rg_reset_maxspeed(clientIndex);
		return;
	
}

public Think_Skill_Buttons(const weaponEntity)
{
	new clientIndex = get_entvar(weaponEntity, var_owner);
	if(clientIndex <= 0 || clientIndex > MAX_PLAYERS || valo_get_current_weapon(clientIndex) != weaponEntity)
		return;

	new Button = get_entvar(clientIndex, var_button), Float:Time = get_gametime();
	if(!valo_is_in_base(clientIndex))
	{
		ExecuteForward(g_fwButton, g_fwRet, clientIndex, valo_get_user_agent(clientIndex), weaponEntity, Button);
		if(g_fwRet == PLUGIN_HANDLED) return;     // skill fired: stop thinking (same as the original `return;`)
	}

	set_pdata_float(weaponEntity, 48, Time, 4);
	set_entvar(weaponEntity, var_nextthink, Time);
}

public OnThrowHeGrenade_Post(const clientIndex, Float:vecSrc[3], Float:vecVelocity[3], Float:fTime, team, usEvent)
{
	new agent = valo_get_user_agent(clientIndex);
	if(agent < 0) return;

	new grenadeEntity = GetHookChainReturn(ATYPE_INTEGER);
	if(is_nullent(grenadeEntity)) return;

	set_entvar(grenadeEntity, var_bombtype, agent);
	ExecuteForward(g_fwThrown, g_fwRet, clientIndex, agent, grenadeEntity, PrepareArray(vecVelocity, 3, 1));
}

public OnThinkGrenade(entityIndex)
{
	if(is_nullent(entityIndex))
		return HAM_IGNORED;

	ExecuteForward(g_fwGrenadeThink, g_fwRet, entityIndex, get_entvar(entityIndex, var_bombtype));
	return (g_fwRet == PLUGIN_HANDLED) ? HAM_SUPERCEDE : HAM_IGNORED;
}

/* ------------------------------------------------ agent menu */
public CMD_Agent(const clientIndex)
{
	Agent_Select_Menu(clientIndex);
}

public Agent_Select_Menu(const clientIndex)
{
	menu_setprop(agentSelectMENU, MPROP_TITLE, fmt("%L", clientIndex, "AGENT_MENUTITLE"));
	menu_setprop(agentSelectMENU, MPROP_BACKNAME, fmt("\w%L", clientIndex, "BACK_MENU"));
	menu_setprop(agentSelectMENU, MPROP_NEXTNAME, fmt("\w%L", clientIndex, "NEXT_MENU"));
	menu_setprop(agentSelectMENU, MPROP_EXITNAME, fmt("\w%L", clientIndex, "EXIT_MENU"));
	menu_display(clientIndex, agentSelectMENU, agentPAGE[clientIndex]);
	return PLUGIN_HANDLED;
}

Create_Agent_Menu()
{
	new szMenuTitle[64]; formatex(szMenuTitle, charsmax(szMenuTitle), "%L", LANG_PLAYER, "AGENT_MENUTITLE");
	agentSelectMENU = menu_create(szMenuTitle, "MenuHandle_Agent");
	new callBack = menu_makecallback("MenuCallback_Agent");
	for(new index = 0; index < g_AgentCount; index++)
		menu_additem(agentSelectMENU, g_Agents[index][AG_NAME], fmt("%i", index), _, callBack);
}

public MenuCallback_Agent(const clientIndex, const iMenu, const Item)
{
	new szInfo[12];
	menu_item_getinfo(iMenu, Item, _, szInfo, charsmax(szInfo), _, _, _);

	new agentCode = str_to_num(szInfo);
	if(agentCode == playerNextAgent[clientIndex])
	{
		menu_item_setname(iMenu, Item, fmt("\d%s %L", g_Agents[agentCode][AG_NAME], clientIndex, g_Agents[agentCode][AG_SKILLNAME]));
		return ITEM_ENABLED;
	}

	menu_item_setname(iMenu, Item, fmt("%s \y%L", g_Agents[agentCode][AG_NAME], clientIndex, g_Agents[agentCode][AG_SKILLNAME]));
	return ITEM_ENABLED;
}

public MenuHandle_Agent(const clientIndex, const iMenu, const agentCode)
{
	if(agentCode == MENU_EXIT) return;
	if(agentCode < 0 || agentCode >= g_AgentCount) return;
	if(playerNextAgent[clientIndex] == agentCode) return;

	playerNextAgent[clientIndex] = agentCode;
	agentPAGE[clientIndex] = agentCode <= 6 ? 0 : (agentCode / 7);

	Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, "AGENT_SELECTED", g_Agents[agentCode][AG_NAME]);

	if(is_user_alive(clientIndex))
	{
		if(strlen(agentSelectSOUND))
			rh_emit_sound(clientIndex, clientIndex, CHAN_STATIC, agentSelectSOUND, 0.6, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);

		if(ArraySize(g_Quotes[agentCode][QUOTE_SELECTED]))
		{
			new szSound[128]; ArrayGetString(g_Quotes[agentCode][QUOTE_SELECTED], 0, szSound, charsmax(szSound));
			rh_emit_sound(clientIndex, clientIndex, CHAN_VOICE, szSound, 0.75, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}

		if(valo_is_in_base(clientIndex))
		{
			Load_Player_Agent(clientIndex);

			new weaponEntity = valo_get_current_weapon(clientIndex);
			if(weaponEntity != NULLENT)
				ExecuteHamB(Ham_Item_Deploy, weaponEntity);
		}
	}

	ExecuteForward(g_fwSelected, g_fwRet, clientIndex, agentCode);
}


public Hook_C_Skill(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) 
	{
		if(valo_is_in_base(clientIndex) && valo_get_user_agent(clientIndex) == AGENT_JETT)
			return PLUGIN_HANDLED;

		if(valo_get_user_cooldown(clientIndex))
		{
			Character_Quote(clientIndex, QUOTE_CANTUSE);
		}
		
		engclient_cmd(clientIndex, "weapon_hegrenade");
	}
	return PLUGIN_HANDLED;
}

Character_Quote(const clientIndex, const QuoteType)
{
	Log("%s/Character_Quote", PLUGIN);

	new szSound[128];
	switch(QuoteType)
	{
		case QUOTE_KILL_HEADSHOT:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_KILL_HEADSHOT)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_KILL_HEADSHOT), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_KILL_HEADSHOT))-1), szSound, charsmax(szSound));
				playerQuoteDelay[clientIndex] = get_gametime() + 2.0;
			}
		}
		case QUOTE_KILL:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_KILL)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_KILL), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_KILL))-1), szSound, charsmax(szSound));
				playerQuoteDelay[clientIndex] = get_gametime() + 2.0;
			}
		}
		case QUOTE_3KILL:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_3KILL)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_3KILL), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_3KILL))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_4KILL:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_4KILL)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_4KILL), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_4KILL))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_5KILL:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_5KILL)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_5KILL), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_5KILL))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_ACE:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_ACE)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_ACE), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_ACE))-1), szSound, charsmax(szSound));
				playerQuoteDelay[clientIndex] = get_gametime() + 5.0;
			}
		}
		case QUOTE_PAIN_HEAD:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_PAIN_HEAD)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_PAIN_HEAD), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_PAIN_HEAD))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_PAIN:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_PAIN)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_PAIN), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_PAIN))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_ALMOST_WIN:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_ALMOST_WIN)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_ALMOST_WIN), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_ALMOST_WIN))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_HEALING:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_HEALING)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_HEALING), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_HEALING))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_WIN:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_WIN)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_WIN), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_WIN))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_CANTUSE:
		{
			static Float:antiFlood[MAX_PLAYERS + 1];
			if(playerQuoteDelay[clientIndex] <= get_gametime() && antiFlood[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_CANTUSE)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_CANTUSE), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_CANTUSE))-1), szSound, charsmax(szSound));
				antiFlood[clientIndex] = get_gametime() + 2.0;
			}
		}
		case QUOTE_ULTREADY:
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_ULTREADY)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_ULTREADY), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_ULTREADY))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_SKILL1:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_SKILL1)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_SKILL1), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_SKILL1))-1), szSound, charsmax(szSound));
			}
		}
		case QUOTE_SKILL2:
		{
			if(playerQuoteDelay[clientIndex] <= get_gametime() && ArraySize(GetQuotes(clientIndex, QUOTE_SKILL2)))
			{
				ArrayGetString(GetQuotes(clientIndex, QUOTE_SKILL2), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_SKILL2))-1), szSound, charsmax(szSound));
				playerQuoteDelay[clientIndex] = get_gametime() + 2.0;
			}
		}
	}

	if(!strlen(szSound))
		return;

	if(QuoteType == QUOTE_5KILL) 
	{
		valo_send_audio(0, szSound);
	} else if(QuoteType == QUOTE_SKILL1) {
		for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
		{
			playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
			if(valo_get_user_team(playerIndex) != valo_get_user_team(clientIndex))
				continue;

			rh_emit_sound(clientIndex, playerIndex, CHAN_VOICE, szSound, 0.75, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
	} else {
		rh_emit_sound(clientIndex, clientIndex, CHAN_VOICE, szSound, 0.75, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	}
}

public OnEmitSound(const clientIndex, const channel, const sample[], const Float:volume, const Float:attn, const flags, const pitch)
{
	if(clientIndex > 0 && clientIndex <= MAX_PLAYERS)
	{
		Log("%s/OnEmitSound", PLUGIN);

		if (sample[7] == 'b' && sample[8] == 'h' && sample[9] == 'i' && sample[10] == 't')
		{
			Character_Quote(clientIndex, QUOTE_PAIN);

			static Float:delaysound;
			if(delaysound <= get_gametime())
			{
				rh_emit_sound(clientIndex, clientIndex, CHAN_STATIC, Body_Damage_Take[random_num(0, sizeof(Body_Damage_Take)-1)], 0.4, attn, flags, pitch, SND_EMIT2_NOPAS);
				if(valo_get_last_attacker(clientIndex) != NULLENT && is_user_connected(valo_get_last_attacker(clientIndex)))
				{
					rh_emit_sound(clientIndex, valo_get_last_attacker(clientIndex), CHAN_STATIC, Body_Damage_Victim[random_num(0, sizeof(Body_Damage_Victim)-1)], 0.6, ATTN_NONE, flags, pitch, SND_EMIT2_NOPAS);
				}
				delaysound = get_gametime() + 0.1;
			}
			return FMRES_SUPERCEDE;
		}	

		if(sample[7] == 'h' && sample[8] == 'e' && sample[9] == 'a' && sample[10] == 'd')
		{
			Character_Quote(clientIndex, QUOTE_PAIN_HEAD);

			static Float:delaysound;
			if(delaysound <= get_gametime())
			{
				rh_emit_sound(clientIndex, clientIndex, CHAN_STATIC, Head_Damage_Take[random_num(0, sizeof(Head_Damage_Take)-1)], 1.0, attn, flags, pitch, SND_EMIT2_NOPAS);
				if(valo_get_last_attacker(clientIndex) != NULLENT && is_user_connected(valo_get_last_attacker(clientIndex)))
				{
					rh_emit_sound(clientIndex, valo_get_last_attacker(clientIndex), CHAN_STATIC, Head_Damage_Victim[random_num(0, sizeof(Head_Damage_Victim)-1)], 0.6, ATTN_NONE, flags, pitch, SND_EMIT2_NOPAS);
				}
				delaysound = get_gametime() + 0.1;
			}
			return FMRES_SUPERCEDE;
		}

		if (sample[7] == 'd' && ((sample[8] == 'i' && sample[9] == 'e') || (sample[8] == 'e' && sample[9] == 'a')))
		{
			if(ArraySize(GetQuotes(clientIndex, QUOTE_DEATH)))
			{
				new szSound[128]; ArrayGetString(GetQuotes(clientIndex, QUOTE_DEATH), random_num(0, ArraySize(GetQuotes(clientIndex, QUOTE_DEATH))-1), szSound, charsmax(szSound));
				rh_emit_sound(clientIndex, 0, channel, szSound, volume, attn, flags, pitch, SND_EMIT2_NOPAS);
				return FMRES_SUPERCEDE;
			}
		}	

		if(sample[14] == 'd' && sample[15] == 'e' && sample[16] == 'p' || contain(sample, "wpn_denyselect")) 
		{
			return FMRES_SUPERCEDE;
		}
	}	

	return FMRES_IGNORED;
}

public Task_Skill_Apply_Button(params[], taskid)
{
	new weaponEntity = params[0];

	set_member(weaponEntity, m_flStartThrow, get_gametime());
	set_member(weaponEntity, m_flReleaseThrow, 0.0);
	
	SetThink(weaponEntity, "Think_Skill_Buttons");
	set_entvar(weaponEntity, var_nextthink, get_gametime()); 
}

public Task_Skill_Idle(params[], taskid)
{
	new weaponEntity = params[0];

	new clientIndex = get_member(weaponEntity, m_pPlayer);
	switch(valo_get_user_agent(clientIndex))
	{
		case AGENT_DEADLOCK: valo_send_weapon_anim(clientIndex, 0);
		case AGENT_FADE: valo_send_weapon_anim(clientIndex, 0);
		case AGENT_RAZE: valo_send_weapon_anim(clientIndex, 0);
		case AGENT_REYNA: valo_send_weapon_anim(clientIndex, 1);
	}
}


public Color_Chat(const clientIndex, const print_team, const message[], any:...)
{
	static szMessage[256]; vformat(szMessage, charsmax(szMessage), message, 4);

	replace_all(szMessage, charsmax(szMessage), "!g", "^x04");
	replace_all(szMessage, charsmax(szMessage), "!n", "^x01");
	replace_all(szMessage, charsmax(szMessage), "!t", "^x03");

	client_print_color(clientIndex, print_team, szMessage);
}


public Log(const log[], any:...)
{
	#if defined DEBUG
	new logMESSAGE[128]; vformat(logMESSAGE, charsmax(logMESSAGE), log, 2);
	client_print(0, print_console, "Log: %s", logMESSAGE);
	
	static logLine;
	new Url[256]; get_configsdir(Url, charsmax(Url));
	format(Url, charsmax(Url), "%s/Log/%s.txt", Url, szLOGNAME);
	write_file(Url, logMESSAGE, logLine);
	logLine++;
	#endif
}


UTIL_PrecacheSoundsFromModel(const szModelPath[])
{
	new pFile;
	if (!(pFile = fopen(szModelPath, "rt")))
		return;
	
	new szSoundPath[64];
	new iNumSeq, iSeqIndex;
	new iEvent, iNumEvents, iEventIndex;
	
	fseek(pFile, 164, SEEK_SET);
	fread(pFile, iNumSeq, BLOCK_INT);
	fread(pFile, iSeqIndex, BLOCK_INT);
	
	for(new i = 0; i < iNumSeq; i++)
	{
		fseek(pFile, iSeqIndex + 48 + 176 * i, SEEK_SET);
		fread(pFile, iNumEvents, BLOCK_INT);
		fread(pFile, iEventIndex, BLOCK_INT);
		fseek(pFile, iEventIndex + 176 * i, SEEK_SET);
		
		for(new k = 0; k < iNumEvents; k++)
		{
			fseek(pFile, iEventIndex + 4 + 76 * k, SEEK_SET);
			fread(pFile, iEvent, BLOCK_INT);
			fseek(pFile, 4, SEEK_CUR);
			
			if(iEvent != 5004)
				continue;
			
			fread_blocks(pFile, szSoundPath, 64, BLOCK_CHAR);
			
			if (strlen(szSoundPath))
			{
				strtolower(szSoundPath);
				format(szSoundPath, charsmax(szSoundPath), "sound/%s", szSoundPath);
				if(file_exists(szSoundPath)) engfunc(EngFunc_PrecacheGeneric, szSoundPath);
			}
		}
	}
	
	fclose(pFile);
}


stock UTIL_PrecacheWeaponList( const szWeaponList[ ] )
{
	new szBuffer[196], pFile;

	format(szBuffer, charsmax(szBuffer), "sprites/Jenessee_Valorant/weapons/%s.txt", szWeaponList);
	engfunc(EngFunc_PrecacheGeneric, szBuffer);

	if (!(pFile = fopen( szBuffer, "rb")))
		return;

	new szSprName[128], iPos;
	while (!feof(pFile)) 
	{
		fgets(pFile, szBuffer, charsmax(szBuffer));
		trim(szBuffer);

		if (!strlen(szBuffer)) 
			continue;

		if ((iPos = containi(szBuffer, "640")) == -1)
			continue;
				
		format(szBuffer, charsmax(szBuffer), "%s", szBuffer[iPos + 3]);		
		trim(szBuffer);

		strtok(szBuffer, szSprName, charsmax(szSprName), szBuffer, charsmax(szBuffer), ' ', 1);
		trim(szSprName);

		formatex(szBuffer, charsmax(szBuffer), "sprites/%s.spr", szSprName);
		engfunc(EngFunc_PrecacheGeneric, szBuffer);
	}

	fclose(pFile);
}


stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

stock Link_Shared()
{
	Array_playerCONNECTED = valo_array_connected();
}
