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
enum weaponInfo
{
	WEAPON_NAME[32],
	WEAPON_SPRITE_NAME[32],
	WEAPON_ENTITY_NAME[32],
	WEAPON_P_MODEL[32],
	WEAPON_D_MODEL[32],
	WEAPON_PLAYER_ANIM[32],
	WEAPON_STAGE_LEVEL,
	WEAPON_AMMO,
	WEAPON_BPAMMO,
	HEADSHOT_DAMAGE,
	BODY_DAMAGE,
	LEG_DAMAGE,
	WEAPON_SPEED,
	INSPECT_ANIM,
	INSPECT_ANIM_FAST
}
enum 
{
	ASAMA_YOK = -1,
	ASAMA_1 = 0,
	ASAMA_2,
	ASAMA_3,
	ASAMA_FINAL
}
new const Weapon_Info[][weaponInfo] = 
{
	{"", "", "", "", "", 0, 0, 0, 0, 0, 0, 0, 0}, // 0
	{"", "", "", "", "", 0, 0, 0, 0, 0, 0, 0, 0}, // 1
	{"Ares", "weapon_ares", "weapon_m249", "p_ares", "d_ares", "m249", ASAMA_1, 50, 50, 72, 30, 25, 220, 10, 11}, // 2
	{"Bucky", "weapon_bucky", "weapon_m3", "p_bucky", "d_bucky", "shotgun", ASAMA_2, 5, 5, 40, 20, 17, 240, 13, 14}, // 3
	{"Bulldog", "weapon_bulldog", "weapon_aug", "p_bulldog", "d_bulldog", "rifle", ASAMA_2, 24, 24, 115, 35, 29, 240, 10, 11}, // 4
	{"Classic", "weapon_classic", "weapon_deagle", "p_classic", "", "onehanded", ASAMA_YOK, 12, 12, 78, 26, 22, 250, 7, 8}, // 5
	{"Frenzy", "weapon_frenzy", "weapon_deagle", "p_frenzy2", "", "onehanded", ASAMA_YOK, 13, 13, 78, 26, 22, 250, 7, 8}, // 6
	{"Ghost", "weapon_ghost", "weapon_deagle", "p_ghost", "", "onehanded", ASAMA_YOK, 15, 15, 105, 30, 25, 250, 7, 8}, // 7
	{"Guardian", "weapon_guardian", "weapon_galil", "p_guardian", "d_guardian", "rifle", ASAMA_2, 12, 12, 195, 65, 49, 230, 10, 11}, // 8
	{"Judge", "weapon_judge", "weapon_xm1014", "p_judge", "d_judge", "m249", ASAMA_3, 7, 7, 34, 17, 14, 230, 7, 8}, // 9
	{"Knife", "weapon_knife_base", "weapon_knife", "p_knife_base", "", "knife", ASAMA_YOK, 0, 0, 0, 75, 50, 260, 9, 10}, // 10
	{"Marshall", "weapon_marshall", "weapon_scout", "p_marshall", "d_marshall", "rifle", ASAMA_1, 5, 5, 202, 101, 85, 240, 10, 11}, // 11
	{"Odin", "weapon_odin", "weapon_m249", "p_odin", "d_odin", "m134", ASAMA_FINAL, 100, 100, 95, 38, 32, 210, 10, 11}, // 12
	{"Operator", "weapon_operator", "weapon_awp", "p_operator", "d_operator", "rifle", ASAMA_FINAL, 5, 5, 255, 150, 120, 220, 7, 8}, // 13
	{"Phantom", "weapon_phantom", "weapon_m4a1", "p_phantom", "d_phantom", "rifle", ASAMA_3, 30, 30, 156, 39, 33, 230, 10, 11}, // 14
	{"Sherrif", "weapon_sherrif", "weapon_deagle", "p_sherrif", "d_sherrif", "onehanded", ASAMA_1, 6, 6, 159, 55, 46, 250, 7, 8}, // 15
	{"Shorty", "weapon_shorty", "weapon_deagle", "p_shorty", "d_shorty", "onehanded", ASAMA_YOK, 2, 4, 22, 11, 9, 250, 7, 8}, // 16
	{"Spectre", "weapon_spectre", "weapon_p90", "p_spectre", "d_spectre", "mp5", ASAMA_2, 30, 30, 78, 26, 22, 240, 10, 11}, // 17
	{"Stinger", "weapon_stinger", "weapon_p90", "p_stinger", "d_stinger", "mp5", ASAMA_1, 20, 20, 67, 27, 22, 240, 10, 11}, // 18
	{"Vandal", "weapon_vandal", "weapon_ak47", "p_vandal", "d_vandal", "ak47", ASAMA_3, 25, 25, 160, 40, 34, 230, 10, 11} // 19
};
enum
{
	POINT_TYPE_INVISIBLE_WALL = 1,
	POINT_TYPE_ATTACKER_ENERGY_BARRIER,
	POINT_TYPE_DEFENDER_ENERGY_BARRIER,
	POINT_TYPE_WEAPON_POINT,
	POINT_TYPE_HEALTH_POINT,
	POINT_TYPE_SPEED_POINT,
	POINT_TYPE_ATTACKER_POINT,
	POINT_TYPE_DEFENDER_POINT,
	POINT_TYPE_BOT_FOLLOW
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
enum
{
	ORIENTED = 0,
	VP_PARALLEL = 2002,
	VP_PARALLEL_ORIENTED = 2003
}
enum
{
	ORBTYPE_SPEED = 0,
	ORBTYPE_HEAL,
	ORBTYPE_WEAPON
}
const EntVars:var_maxframe = var_enemy;
const EntVars:var_code = var_flTimeStepSound;
const EntVars:var_orbtype = var_iuser1;
const EntVars:var_orbweapon = var_enemy;
new const playerHealSound[64] = "Jenessee_Valorant/heal.wav"
new const orbHealIdleSound[64] = "Jenessee_Valorant/heal_orb_idle.wav"
new const orbHealTakeSound[64] =;
new const orbSpeedIdleSound[64] = "Jenessee_Valorant/weapon_idle.wav"
new const playerSpeedLoopSound[64] = "Jenessee_Valorant/speedboost_loop.wav"
new const orbSpeedStartSound[64] = "Jenessee_Valorant/speedboost_start.wav"
new const orbSpeedTakeSound[64] =;
new const orbWeaponIdleSound[64] = "Jenessee_Valorant/weapon_idle.wav"
new const orbWeaponChargeSound[64] = "Jenessee_Valorant/weapon_charge.wav"
new const orbWeaponChargedSound[64] = "Jenessee_Valorant/weapon_charged.wav"
new const orbWeaponTakeSound[64] =;
new const Float:orbCooldownHEALTH = 30.0;
new const Float:orbCooldownSPEED = 40.0;
new const Float:orbCooldownWEAPON = 20.0;
new const Float:orbActiveTIME_Heal = 5.0;
new const Float:orbActiveTIME_Speed = 5.0;
new const Float:regenerationTime = 10.0;
new const Float:speedTime = 10.0;
new const Float:regenerationDelay = 0.5;
new const Float:regenerationHeal = 15.0;
new const orbSpeedFOV = 105;
new const orbSpeedFOV2 = 120;
new const playerScreenHEAL[128] = "sprites/Jenessee_Valorant/heal_effect.spr"
new const playerScreenSPEED[128] =;
new const orbMODEL[128] = "models/Jenessee_Valorant/orb.mdl"
new const orbEFFECT[128] = "models/Jenessee_Valorant/ef_orb_effect.mdl"
new const orbGroundEFFECT[128] =;
new const orbFieldEFFECT[128] = "models/Jenessee_Valorant/speed_field_effect.mdl"
new const orbWindEFFECT[128] =;
new const playerHealEFFECT[128] = "models/Jenessee_Valorant/player_heal_effect.mdl"
new const playerSpeedEFFECT[128] =;
new const orbFireHEALTH[128] = "models/Jenessee_Valorant/ef_orb_firegreen.mdl"
new const orbFireSPEED[128] =;
new const weaponOrbBUTTON[128] =;
new Array:Array_itemANGLEY;
new Array:Array_itemORIGIN;
new Array:Array_itemTYPE;
new Array:Array_weaponOrbENTITIES;
new bool:entityWeaponORB[1366];
new Float:delayHealing[MAX_PLAYERS + 1];
new szLOGNAME[64];


new Array:g_OrbKids[1366], g_KidParent[1366];
new Float:delayHealing[MAX_PLAYERS + 1];

public plugin_init()
{
	register_plugin("Valorant TDM - Orbs", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");

	Array_weaponOrbENTITIES = ArrayCreate(1, 1);

	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
	RegisterHam(Ham_TakeDamage, "player", "Orb_TakeDamage_Post", true);
}

public plugin_precache()
{
	if(strlen(orbMODEL)) precache_model(orbMODEL);
	if(strlen(orbEFFECT)) precache_model(orbEFFECT);
	if(strlen(orbGroundEFFECT)) precache_model(orbGroundEFFECT);
	if(strlen(orbFieldEFFECT)) precache_model(orbFieldEFFECT);
	if(strlen(orbWindEFFECT)) precache_model(orbWindEFFECT);
	if(strlen(playerHealEFFECT)) precache_model(playerHealEFFECT);
	if(strlen(playerSpeedEFFECT)) precache_model(playerSpeedEFFECT);
	if(strlen(orbFireHEALTH)) precache_model(orbFireHEALTH);
	if(strlen(orbFireSPEED)) precache_model(orbFireSPEED);
	if(strlen(playerScreenHEAL)) precache_model(playerScreenHEAL);
	if(strlen(playerScreenSPEED)) precache_model(playerScreenSPEED);
	if(strlen(weaponOrbBUTTON)) precache_model(weaponOrbBUTTON);
	if(strlen(playerHealSound)) precache_sound(playerHealSound);
	if(strlen(orbHealIdleSound)) precache_sound(orbHealIdleSound);
	if(strlen(orbHealTakeSound)) precache_sound(orbHealTakeSound);
	if(strlen(orbSpeedIdleSound)) precache_sound(orbSpeedIdleSound);
	if(strlen(playerSpeedLoopSound)) precache_sound(playerSpeedLoopSound);
	if(strlen(orbSpeedStartSound)) precache_sound(orbSpeedStartSound);
	if(strlen(orbSpeedTakeSound)) precache_sound(orbSpeedTakeSound);
	if(strlen(orbWeaponIdleSound)) precache_sound(orbWeaponIdleSound);
	if(strlen(orbWeaponChargeSound)) precache_sound(orbWeaponChargeSound);
	if(strlen(orbWeaponChargedSound)) precache_sound(orbWeaponChargedSound);
	if(strlen(orbWeaponTakeSound)) precache_sound(orbWeaponTakeSound);
}

public plugin_cfg() { Link_Shared(); }

/* children bookkeeping (core keeps its own list; the orb needs to hide/show its effect models) */
Orb_AddKid(const orbEntity, const kid)
{
	if(!g_OrbKids[orbEntity]) g_OrbKids[orbEntity] = ArrayCreate(1, 1);
	if(ArrayFindValue(g_OrbKids[orbEntity], kid) == -1) ArrayPushCell(g_OrbKids[orbEntity], kid);
	g_KidParent[kid] = orbEntity;
}
Orb_KidCount(const orbEntity) return g_OrbKids[orbEntity] ? ArraySize(g_OrbKids[orbEntity]) : 0;
Orb_Kid(const orbEntity, const index) return ArrayGetCell(g_OrbKids[orbEntity], index);

public OnRemovedEntity(const entityIndex)
{
	if(entityIndex <= 0 || entityIndex >= 1366) return;

	if(task_exists(entityIndex+TASK_ORB_COOLDOWN, 1))
		remove_task(entityIndex+TASK_ORB_COOLDOWN);

	if(entityWeaponORB[entityIndex])
	{
		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_weaponOrbENTITIES, entityIndex)) != -1)
			ArrayDeleteItem(Array_weaponOrbENTITIES, arrayIndex);
		entityWeaponORB[entityIndex] = false;
	}

	new parent = g_KidParent[entityIndex];
	if(parent > 0 && g_OrbKids[parent])
	{
		new arrayIndex;
		if((arrayIndex = ArrayFindValue(g_OrbKids[parent], entityIndex)) != -1)
			ArrayDeleteItem(g_OrbKids[parent], arrayIndex);
	}
	g_KidParent[entityIndex] = 0;

	if(g_OrbKids[entityIndex])
	{
		ArrayDestroy(g_OrbKids[entityIndex]);
		g_OrbKids[entityIndex] = Invalid_Array;
	}
}

// original OnNewRound item loop, orb part only
public valo_round_new()
{
	new Float:vOrigin[3], Float:vAngle[3], pointType;
	for(new arrayIndex = ArraySize(Array_itemTYPE)-1; arrayIndex >= 0; arrayIndex--)
	{
		pointType = ArrayGetCell(Array_itemTYPE, arrayIndex);
		if(pointType != POINT_TYPE_HEALTH_POINT && pointType != POINT_TYPE_SPEED_POINT && pointType != POINT_TYPE_WEAPON_POINT)
			continue;

		ArrayGetArray(Array_itemORIGIN, arrayIndex, vOrigin, 3);
		if((vAngle[1] = float(ArrayGetCell(Array_itemANGLEY, arrayIndex))) == 1.0) vAngle[1] = 0.0;
		vAngle[1] -= 180.0;

		switch(pointType)
		{
			case POINT_TYPE_HEALTH_POINT: { if(strlen(orbMODEL)) Create_Orb(vOrigin, vAngle, Float:{-16.0, -16.0, 0.0}, Float:{16.0, 16.0, 16.0}, ORBTYPE_HEAL); }
			case POINT_TYPE_SPEED_POINT: { if(strlen(orbMODEL)) Create_Orb(vOrigin, vAngle, Float:{-16.0, -16.0, 0.0}, Float:{16.0, 16.0, 16.0}, ORBTYPE_SPEED); }
			case POINT_TYPE_WEAPON_POINT: { Create_Orb(vOrigin, vAngle, Float:{-16.0, -16.0, 0.0}, Float:{16.0, 16.0, 16.0}, ORBTYPE_WEAPON); }
		}
	}
}

// new stage: weapon orbs offer a weapon of the new stage (was the tail of Task_Stage_N)
public valo_stage_changed(const stage)
{
new Array:Array_SelectedWeapons; Array_SelectedWeapons = ArrayCreate(1, 1);
	for(new arrayIndex = ArraySize(Array_weaponOrbENTITIES)-1, orbEntity; arrayIndex >= 0; arrayIndex--)
	{
		orbEntity = ArrayGetCell(Array_weaponOrbENTITIES, arrayIndex);

		for(new index = 2; index < sizeof(Weapon_Info); index++)
		{
			if(valo_get_stage() != Weapon_Info[index][WEAPON_STAGE_LEVEL])
				continue;
			if(!strlen(Weapon_Info[index][WEAPON_D_MODEL]))
				continue;

			ArrayPushCell(Array_SelectedWeapons, index);
		}
		if(ArraySize(Array_SelectedWeapons))
		{
			new randomWeapon = ArrayGetCell(Array_SelectedWeapons, random_num(0, ArraySize(Array_SelectedWeapons)-1));
			engfunc(EngFunc_SetModel, orbEntity, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Weapon_Info[randomWeapon][WEAPON_D_MODEL]));  
			set_entvar(orbEntity, var_code, randomWeapon);
		}
		
		ArrayClear(Array_SelectedWeapons);
	}

	ArrayDestroy(Array_SelectedWeapons);

}

public valo_player_spawn_post(const clientIndex)
{
	remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION_END, 1);
	remove_task(clientIndex+TASK_PLAYER_SPEED_END, 1);
	delayHealing[clientIndex] = 0.0;
}

public valo_player_killed(victim, attacker, bool:headshot)
{
	remove_task(victim+TASK_PLAYER_REGENERATION, 1);
	remove_task(victim+TASK_PLAYER_REGENERATION_END, 1);
	remove_task(victim+TASK_PLAYER_SPEED_END, 1);
}

public client_disconnected(clientIndex)
{
	remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION_END, 1);
	remove_task(clientIndex+TASK_PLAYER_SPEED_END, 1);
}

// regeneration pauses for 2s after taking damage from an enemy (was in TakeDamage_Post)
public Orb_TakeDamage_Post(const clientIndex, const iInflictor, const attackerIndex, Float:fDamage, DamageBits)
{
	if(!is_user_connected(clientIndex) || !is_user_connected(attackerIndex) || clientIndex == attackerIndex)
		return HAM_IGNORED;
	if(get_entvar(attackerIndex, var_team) == get_entvar(clientIndex, var_team))
		return HAM_IGNORED;

	delayHealing[clientIndex] = get_gametime() + 2.0;
	return HAM_IGNORED;
}

public Think_Speed_Fov_Up(const entityIndex)
{
	new clientIndex = get_entvar(entityIndex, var_owner);
	new limit = valo_is_fov_wide(clientIndex) ? orbSpeedFOV2 : orbSpeedFOV;
	new fov = valo_get_default_fov(clientIndex) + 1;

	if(fov >= limit)
	{
		if(strlen(playerScreenSPEED)) valo_create_view_sprite(clientIndex, playerScreenSPEED, 3, 4096, 0.15, 0.0, 0.0, 1.0, 9.0, 0.075, true, clientIndex, false);
		valo_set_default_fov(clientIndex, limit);
		valo_player_fov(clientIndex, limit, false);
		valo_entity_remove(entityIndex, 0.0);
		return;
	}

	valo_set_default_fov(clientIndex, fov);
	valo_player_fov(clientIndex, fov, false);
	set_entvar(entityIndex, var_nextthink, get_gametime() + 0.025);
}

public Task_Speed_Fov_Down(const entityIndex)
{
	new clientIndex = get_entvar(entityIndex, var_owner);
	new limit = valo_is_fov_wide(clientIndex) ? 105 : 90;
	new fov = valo_get_default_fov(clientIndex) - 1;

	if(fov <= limit)
	{
		rg_reset_maxspeed(clientIndex);
		valo_set_default_fov(clientIndex, limit);
		valo_player_fov(clientIndex, limit, false);
		valo_entity_remove(entityIndex, 0.0);
		return;
	}

	valo_set_default_fov(clientIndex, fov);
	valo_player_fov(clientIndex, fov, false);
	set_entvar(entityIndex, var_nextthink, get_gametime() + 0.025);
}


Create_Orb(Float:vOrigin[3], Float:vAngle[3], const Float:vMins[3], const Float:vMaxs[3], OrbType)
{
	new orbEntity = rg_create_entity("info_target");
	if(!is_nullent(orbEntity))
	{
		if(OrbType == ORBTYPE_HEAL || OrbType == ORBTYPE_SPEED) engfunc(EngFunc_SetModel, orbEntity, orbMODEL);  
		else if(OrbType == ORBTYPE_WEAPON) {
			new Array:Array_SelectedWeapons; Array_SelectedWeapons = ArrayCreate(1, 1);

			for(new index = 2; index < sizeof(Weapon_Info); index++)
			{
				if(valo_get_stage() != Weapon_Info[index][WEAPON_STAGE_LEVEL])
					continue;
				if(!strlen(Weapon_Info[index][WEAPON_D_MODEL]))
					continue;

				ArrayPushCell(Array_SelectedWeapons, index);
			}
			if(ArraySize(Array_SelectedWeapons))
			{
				new randomWeapon = ArrayGetCell(Array_SelectedWeapons, random_num(0, ArraySize(Array_SelectedWeapons)-1));
				engfunc(EngFunc_SetModel, orbEntity, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Weapon_Info[randomWeapon][WEAPON_D_MODEL]));  
				set_entvar(orbEntity, var_code, randomWeapon);
			}

			ArrayClear(Array_SelectedWeapons);
			ArrayDestroy(Array_SelectedWeapons);
			
			vOrigin[2] += 19.0;
		}

		set_entvar(orbEntity, var_movetype, MOVETYPE_NOCLIP);
		set_entvar(orbEntity, var_solid, SOLID_TRIGGER);

		set_entvar(orbEntity, var_orbtype, OrbType);
	
		set_entvar(orbEntity, var_origin, vOrigin);
		set_entvar(orbEntity, var_angles, vAngle);

		engfunc(EngFunc_SetSize, orbEntity, vMins, vMaxs);
		set_entvar(orbEntity, var_mins, vMins); 
		set_entvar(orbEntity, var_maxs, vMaxs); 
		set_entvar(orbEntity, var_absmin, vMins);
		set_entvar(orbEntity, var_absmax, vMaxs);
		valo_entity_map(orbEntity, true);
		if(OrbType != ORBTYPE_WEAPON) 
		{
			set_entvar(orbEntity, var_renderfx, kRenderFxHologram);  
			Play_Animation(orbEntity, "idle", 1.0);
		} else {
			Play_Animation(orbEntity, "Jenessee", 1.0);

			if(ArrayFindValue(Array_weaponOrbENTITIES, orbEntity) == -1)
				ArrayPushCell(Array_weaponOrbENTITIES, orbEntity);

			entityWeaponORB[orbEntity] = true;
		}

		if(OrbType == ORBTYPE_HEAL) set_entvar(orbEntity, var_skin, 1);
	
		valo_entity_remove_on_round(orbEntity, true);
		
		SetTouch(orbEntity, "OnPlayerTouchOrb");

		valo_entity_mute(orbEntity, true);

		switch(OrbType) 
		{
			case ORBTYPE_HEAL: if(strlen(orbHealIdleSound)) rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbHealIdleSound, 0.6, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			case ORBTYPE_SPEED: if(strlen(orbSpeedIdleSound)) rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbSpeedIdleSound, 0.6, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			case ORBTYPE_WEAPON: if(strlen(orbWeaponIdleSound)) rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbWeaponIdleSound, 0.6, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
	}
	if(OrbType == ORBTYPE_WEAPON) vOrigin[2] -= 19.0;
	if(strlen(orbEFFECT))
	{
		new orbEffectENTITY = rg_create_entity("info_target");
		if(!is_nullent(orbEffectENTITY))
		{
			engfunc(EngFunc_SetModel, orbEffectENTITY, orbEFFECT);  

			set_entvar(orbEffectENTITY, var_movetype, MOVETYPE_NOCLIP);
			set_entvar(orbEffectENTITY, var_solid, SOLID_TRIGGER);

			set_entvar(orbEffectENTITY, var_origin, vOrigin);
			set_entvar(orbEffectENTITY, var_angles, vAngle);
			valo_entity_map(orbEffectENTITY, true);
			switch(OrbType) 
			{
				case ORBTYPE_HEAL: set_entvar(orbEffectENTITY, var_skin, 2);
				case ORBTYPE_SPEED: set_entvar(orbEffectENTITY, var_skin, 1);
				case ORBTYPE_WEAPON: set_entvar(orbEffectENTITY, var_skin, 0);
			}

			valo_entity_set_parent(orbEntity, orbEffectENTITY);
			Orb_AddKid(orbEntity, orbEffectENTITY);
			Play_Animation(orbEffectENTITY, "idle", 1.0);
		}

		new orbEffectENTITY2 = rg_create_entity("info_target");
		if(!is_nullent(orbEffectENTITY2))
		{
			engfunc(EngFunc_SetModel, orbEffectENTITY2, orbEFFECT);  

			set_entvar(orbEffectENTITY2, var_movetype, MOVETYPE_NOCLIP);
			set_entvar(orbEffectENTITY2, var_solid, SOLID_TRIGGER);

			set_entvar(orbEffectENTITY2, var_origin, vOrigin);
			set_entvar(orbEffectENTITY2, var_angles, vAngle);

			set_entvar(orbEffectENTITY2, var_body, 1);   

			set_entvar(orbEffectENTITY2, var_renderfx, kRenderFxHologram);  
			set_entvar(orbEffectENTITY2, var_rendermode, kRenderTransAdd);  
			set_entvar(orbEffectENTITY2, var_renderamt, 75.0);   
			valo_entity_map(orbEffectENTITY2, true);
			switch(OrbType) 
			{
				case ORBTYPE_HEAL: set_entvar(orbEffectENTITY2, var_skin, 2);
				case ORBTYPE_SPEED: set_entvar(orbEffectENTITY2, var_skin, 1);
				case ORBTYPE_WEAPON: set_entvar(orbEffectENTITY2, var_skin, 0);
			}

			valo_entity_set_parent(orbEntity, orbEffectENTITY2);
			Orb_AddKid(orbEntity, orbEffectENTITY2);
			Play_Animation(orbEffectENTITY2, "idle", 1.0);
		}
	}
	
	if((OrbType == ORBTYPE_HEAL && strlen(orbFireHEALTH)) || (OrbType == ORBTYPE_SPEED && strlen(orbFireSPEED)) || (OrbType == ORBTYPE_WEAPON && strlen(weaponOrbBUTTON)))
	{
		vOrigin[2] += OrbType == ORBTYPE_WEAPON ? 35.0 : 6.0;
		new orbFireENTITY = valo_create_model_sprite(0, OrbType == ORBTYPE_HEAL ? orbFireHEALTH : OrbType == ORBTYPE_SPEED ? orbFireSPEED : weaponOrbBUTTON, vOrigin, OrbType == ORBTYPE_WEAPON ? 0 : VP_PARALLEL_ORIENTED, 0, OrbType != ORBTYPE_WEAPON ? 0.04 : 0.0, 0.0, 0.0, 0, 0.0, OrbType != ORBTYPE_WEAPON ? 14 : 0, OrbType != ORBTYPE_WEAPON ? true : false, false);
		if(orbFireENTITY != NULLENT)
		{
			valo_entity_map(orbFireENTITY, true);

			valo_entity_set_parent(orbEntity, orbFireENTITY);
			Orb_AddKid(orbEntity, orbFireENTITY);
			if(OrbType != ORBTYPE_WEAPON)
			{
				set_entvar(orbFireENTITY, var_renderfx, kRenderFxHologram);  
				set_entvar(orbFireENTITY, var_renderamt, 75.0);
			} else {
				set_entvar(orbFireENTITY, var_renderfx, kRenderFxHologram);  
				set_entvar(orbFireENTITY, var_scale, 0.075);  
			}
		}
	}	
}

public OnPlayerTouchOrb(const orbEntity, const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;
	
	new orbType = get_entvar(orbEntity, var_orbtype);
	switch(orbType)
	{
		case ORBTYPE_HEAL:
		{
			if(get_entvar(clientIndex, var_max_health) <= get_entvar(clientIndex, var_health))
				return;
			
			Log("%s/OnPlayerTouchOrb Heal", PLUGIN);

			if(strlen(orbHealTakeSound))
			{
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_IDLE, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbHealTakeSound, 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}

			remove_task(orbEntity+TASK_ORB_COOLDOWN);
			new params[1]; params[0] = orbEntity;
			if(orbCooldownHEALTH > 0.0) set_task(orbCooldownHEALTH, "Task_Orb_Cooldown_End", orbEntity+TASK_ORB_COOLDOWN, params, sizeof(params));
			set_entvar(orbEntity, var_effects, get_entvar(orbEntity, var_effects) | EF_NODRAW);
		}
		case ORBTYPE_SPEED:
		{
			if(strlen(orbSpeedTakeSound))
			{
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_IDLE, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, "common/null.wav", 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				rh_emit_sound(orbEntity, 0, CHAN_STATIC, orbSpeedTakeSound, 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}

			Log("%s/OnPlayerTouchOrb Speed", PLUGIN);

			remove_task(orbEntity+TASK_ORB_COOLDOWN);
			new params[1]; params[0] = orbEntity;
			if(orbCooldownSPEED > 0.0) set_task(orbCooldownSPEED, "Task_Orb_Cooldown_End", orbEntity+TASK_ORB_COOLDOWN, params, sizeof(params));

			if(strlen(playerSpeedLoopSound)) 
			{
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, playerSpeedLoopSound, VOL_NORM, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				set_task(orbActiveTIME_Speed, "Task_Orb_StopSound", orbEntity+TASK_ORB_COOLDOWN, params, sizeof(params));
			}
			set_entvar(orbEntity, var_effects, get_entvar(orbEntity, var_effects) | EF_NODRAW);
		}
		case ORBTYPE_WEAPON:
		{
			if(!(get_entvar(clientIndex, var_button) & IN_USE))
				return;

			Log("%s/OnPlayerTouchOrb Weapon", PLUGIN);

			if(strlen(orbWeaponTakeSound))
			{
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_IDLE, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				rh_emit_sound(orbEntity, 0, CHAN_STATIC, orbWeaponTakeSound, 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}

			if(strlen(orbWeaponChargeSound)) 
			{
				rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbWeaponChargeSound, 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}

			new weaponID = get_entvar(orbEntity, var_code);
			set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 1);

			new Array:Array_SelectedWeapons; Array_SelectedWeapons = ArrayCreate(1, 1);
			for(new index = 2; index < sizeof(Weapon_Info); index++)
			{
				if(valo_get_stage() != Weapon_Info[index][WEAPON_STAGE_LEVEL])
					continue;
				if(!strlen(Weapon_Info[index][WEAPON_D_MODEL]))
					continue;

				ArrayPushCell(Array_SelectedWeapons, index);
			}
			if(ArraySize(Array_SelectedWeapons))
			{
				new randomWeapon = ArrayGetCell(Array_SelectedWeapons, random_num(0, ArraySize(Array_SelectedWeapons)-1));
				engfunc(EngFunc_SetModel, orbEntity, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Weapon_Info[randomWeapon][WEAPON_D_MODEL]));  
				set_entvar(orbEntity, var_code, randomWeapon);
			}

			ArrayClear(Array_SelectedWeapons);
			ArrayDestroy(Array_SelectedWeapons);

			set_entvar(orbEntity, var_renderfx, kRenderFxHologram);  
			set_entvar(orbEntity, var_rendermode, kRenderTransAdd);  
			set_entvar(orbEntity, var_renderamt, 5.0);  
			set_entvar(orbEntity, var_body, 5);  

			remove_task(orbEntity+TASK_ORB_COOLDOWN);
			if(orbCooldownWEAPON > 0.0) 
			{
				new params[1]; params[0] = orbEntity;
				set_task(orbCooldownWEAPON/5, "Task_Weapon_Orb_Effect", orbEntity+TASK_ORB_COOLDOWN, params, sizeof(params), "b");
				set_task(orbCooldownWEAPON, "Task_Orb_Cooldown_End", orbEntity+TASK_ORB_COOLDOWN, params, sizeof(params));
			}
		}
	}
	new Float:vOrigin[3]; get_entvar(orbEntity, var_origin, vOrigin);
	vOrigin[2] += 2.0;
	if((orbType == ORBTYPE_HEAL || orbType == ORBTYPE_SPEED) && strlen(orbGroundEFFECT))
	{
		new energyWAVE = valo_create_model_sprite(0, orbGroundEFFECT, vOrigin, ORIENTED, 0, 0.0, orbType == ORBTYPE_HEAL ? orbActiveTIME_Heal : orbActiveTIME_Speed, 1.0, 0, 0.0, 0, false, true);
		if(energyWAVE != NULLENT)
		{
			valo_entity_set_parent(orbEntity, energyWAVE);
			Orb_AddKid(orbEntity, energyWAVE);
			valo_entity_remove_on_round(energyWAVE, true);
			if(orbType == ORBTYPE_HEAL) set_entvar(energyWAVE, var_skin, 1); 
			set_entvar(energyWAVE, var_movetype, MOVETYPE_NOCLIP);
			set_entvar(energyWAVE, var_solid, SOLID_TRIGGER);

			set_entvar(energyWAVE, var_orbtype, orbType);
			set_entvar(energyWAVE, var_origin, vOrigin);
			static Float:vMins[3] = {-100.0, -100.0, 0.0};
			static Float:vMaxs[3]= {100.0, 100.0, 20.0};

			engfunc(EngFunc_SetSize, energyWAVE, vMins, vMaxs);
			set_entvar(energyWAVE, var_mins, vMins); 
			set_entvar(energyWAVE, var_maxs, vMaxs); 
			set_entvar(energyWAVE, var_absmin, vMins);
			set_entvar(energyWAVE, var_absmax, vMaxs);

			SetTouch(energyWAVE, "OnPlayerTouchEnergy");
		}
	}

	if((orbType == ORBTYPE_HEAL && strlen(orbWindEFFECT)) || (orbType == ORBTYPE_SPEED && strlen(orbFieldEFFECT)))
	{
		new waveEffect = valo_create_model_sprite(0, orbType == ORBTYPE_HEAL ? orbWindEFFECT : orbFieldEFFECT, vOrigin, ORIENTED, 0, 0.0, orbType == ORBTYPE_HEAL ? orbActiveTIME_Heal : orbActiveTIME_Speed, 1.0, 0, 0.0, 0, false, false);
		if(waveEffect != NULLENT)
		{
			valo_entity_set_parent(orbEntity, waveEffect);
			Orb_AddKid(orbEntity, waveEffect);
			valo_entity_remove_on_round(waveEffect, true);
		}
	}

	SetTouch(orbEntity, "");
	if(Orb_KidCount(orbEntity) > 0)
	{
		new entityMODEL[128];
		for(new arrayIndex = Orb_KidCount(orbEntity)-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = Orb_Kid(orbEntity, arrayIndex);
			get_entvar(childrenEntity, var_model, entityMODEL, charsmax(entityMODEL));

			if(equal(entityMODEL, orbEFFECT)) {
				if(orbType != ORBTYPE_WEAPON && get_entvar(childrenEntity, var_body) == 1)
				{
					set_entvar(childrenEntity, var_effects, get_entvar(childrenEntity, var_effects) | EF_NODRAW);
				}
			} else if(equal(entityMODEL, orbFireHEALTH) || equal(entityMODEL, orbFireSPEED) || equal(entityMODEL, weaponOrbBUTTON)) {
				SetThink(childrenEntity, "");
				set_entvar(childrenEntity, var_effects, get_entvar(childrenEntity, var_effects) | EF_NODRAW);
			}
		}
	}
}

public Task_Weapon_Orb_Effect(params[], taskid)
{
	new orbEntity = params[0];

	new Float:renderAMT = get_entvar(orbEntity, var_renderamt);
	set_entvar(orbEntity, var_renderamt, floatmin(255.0, renderAMT += 50.0));  

	if(get_entvar(orbEntity, var_body) > 0)
	{
		set_entvar(orbEntity, var_body, get_entvar(orbEntity, var_body) - 1);
	}
}

public Task_Orb_StopSound(params[], taskid)
{
	new orbEntity = params[0];

	rh_emit_sound(orbEntity, 0, CHAN_ITEM, playerSpeedLoopSound, 0.8, ATTN_IDLE, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
}

public Task_Orb_Cooldown_End(params[], taskid)
{
	new orbEntity = params[0];

	switch(get_entvar(orbEntity, var_orbtype)) 
	{
		case ORBTYPE_HEAL: if(strlen(orbHealIdleSound)) rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbHealIdleSound, 0.6, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		case ORBTYPE_SPEED: if(strlen(orbSpeedIdleSound)) rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbSpeedIdleSound, 0.6, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		case ORBTYPE_WEAPON: 
		{
			set_entvar(orbEntity, var_renderfx, kRenderFxNone);  
			set_entvar(orbEntity, var_rendermode, kRenderNormal);  
			set_entvar(orbEntity, var_renderamt, 255.0);  
			set_entvar(orbEntity, var_body, 0);
			if(strlen(orbWeaponChargedSound)) rh_emit_sound(orbEntity, 0, CHAN_STATIC, orbWeaponChargedSound, 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			if(strlen(orbWeaponIdleSound)) rh_emit_sound(orbEntity, 0, CHAN_ITEM, orbWeaponIdleSound, 0.6, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
	}

	SetTouch(orbEntity, "OnPlayerTouchOrb");
	set_entvar(orbEntity, var_effects, get_entvar(orbEntity, var_effects) & ~EF_NODRAW);
	if(Orb_KidCount(orbEntity) > 0)
	{
		new entityMODEL[128];
		for(new arrayIndex = Orb_KidCount(orbEntity)-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = Orb_Kid(orbEntity, arrayIndex);
			get_entvar(childrenEntity, var_model, entityMODEL, charsmax(entityMODEL));

			if(equal(entityMODEL, orbEFFECT)) {
				if(get_entvar(childrenEntity, var_body) == 1)
				{
					set_entvar(childrenEntity, var_effects, get_entvar(childrenEntity, var_effects) & ~EF_NODRAW);
				}
			} else if(equal(entityMODEL, orbFireHEALTH) || equal(entityMODEL, orbFireSPEED) || equal(entityMODEL, weaponOrbBUTTON)) {
				if(get_entvar(childrenEntity, var_maxframe))
				{
					SetThink(childrenEntity, equal(entityMODEL[strlen(entityMODEL)-4], ".spr") ? "SpriteFrame_Think" : "ModelFrame_Think");
					set_entvar(childrenEntity, var_nextthink, get_gametime());
				}
				set_entvar(childrenEntity, var_effects, get_entvar(childrenEntity, var_effects) & ~EF_NODRAW);
			}
		}
	}	
}

public OnPlayerTouchEnergy(const orbEntity, const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;
	
	new orbType = get_entvar(orbEntity, var_orbtype);

	new params[1]; params[0] = clientIndex;
	switch(orbType)
	{
		case ORBTYPE_HEAL:
		{
			if(get_entvar(clientIndex, var_max_health) <= get_entvar(clientIndex, var_health))
				return;
			
			if(task_exists(clientIndex+TASK_PLAYER_REGENERATION_END, 1))
			{
				remove_task(clientIndex+TASK_PLAYER_REGENERATION_END, 1);
				set_task(regenerationTime, "Task_Regeneration_End", clientIndex+TASK_PLAYER_REGENERATION_END, params, sizeof(params));
				return;
			}
			if(regenerationTime > 0.0) 
			{
				remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);
				if(regenerationDelay > 0.0) set_task(regenerationDelay, "Task_Regeneration", clientIndex+TASK_PLAYER_REGENERATION, params, sizeof(params));

				if(strlen(playerHealSound)) 
					rh_emit_sound(clientIndex, clientIndex, CHAN_ITEM, playerHealSound, 0.2, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);

				if(strlen(playerScreenHEAL))
				{
					set_entvar(valo_create_view_sprite(clientIndex, playerScreenHEAL, 3, 4096, 0.275, 0.0, 0.0, 1.0, 16.0, 0.05, true, clientIndex, false), var_renderamt, 125.0);
				} 
					
				if(strlen(playerHealEFFECT))
				{
					new healEffect = valo_create_model_sprite(clientIndex, playerHealEFFECT, Float:{0.0, 0.0, 0.0}, ORIENTED, 0, 0.0, 0.0, 1.0, clientIndex, 0.0, 0, false, false);
					valo_entity_team_glow(healEffect, true);
					set_entvar(healEffect, var_team, valo_get_user_team(clientIndex));
					set_entvar(healEffect, var_effects, 8192);
				}
					
				set_task(regenerationTime, "Task_Regeneration_End", clientIndex+TASK_PLAYER_REGENERATION_END);
			}
		}
		case ORBTYPE_SPEED:
		{
			if(task_exists(clientIndex+TASK_PLAYER_SPEED_END, 1))
			{
				remove_task(clientIndex+TASK_PLAYER_SPEED_END, 1);
				set_task(speedTime, "Task_Speed_End", clientIndex+TASK_PLAYER_SPEED_END, params, sizeof(params));
				return;
			}

			if(strlen(orbSpeedStartSound)) 
				rh_emit_sound(clientIndex, clientIndex, CHAN_STATIC, orbSpeedStartSound, 0.5, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);

			new fovEntity = rg_create_entity("info_target");
			if(!is_nullent(fovEntity))
			{
				set_entvar(fovEntity, var_owner, clientIndex);
				valo_entity_set_parent(clientIndex, fovEntity);

				SetThink(fovEntity, "Think_Speed_Fov_Up");
				set_entvar(fovEntity, var_nextthink, get_gametime() + 0.05); 
			}
			
			if(strlen(playerSpeedEFFECT)) 
			{
				new speedEffect = valo_create_model_sprite(clientIndex, playerSpeedEFFECT, Float:{0.0, 0.0, 0.0}, ORIENTED, 0, 0.0, 0.0, 1.0, clientIndex, 0.0, 0, false, false);
				valo_entity_team_glow(speedEffect, true);
				set_entvar(speedEffect, var_team, valo_get_user_team(clientIndex));
				set_entvar(speedEffect, var_effects, 8192);
			}

			if(speedTime > 0.0) set_task(speedTime, "Task_Speed_End", clientIndex+TASK_PLAYER_SPEED_END, params, sizeof(params));

			valo_set_weapon_fast(clientIndex, true);

			rg_reset_maxspeed(clientIndex);
		}
	}	
}

public Task_Regeneration(params[], taskid)
{
	new clientIndex = params[0]; 

	if(regenerationHeal > 0.0 && delayHealing[clientIndex] <= get_gametime())
	{
		new Float:currentHealth, Float:maxHealth;
		currentHealth = get_entvar(clientIndex, var_health);
		maxHealth = get_entvar(clientIndex, var_max_health);

		if(maxHealth > currentHealth)
		{
			currentHealth = floatclamp(currentHealth+regenerationHeal, 1.0, maxHealth);
			set_entvar(clientIndex, var_health, currentHealth);
			if(currentHealth == maxHealth) valo_play_quote(clientIndex, QUOTE_HEALING);
		}
	}
	new param[1]; param[0] = clientIndex;
	set_task(regenerationDelay, "Task_Regeneration", clientIndex+TASK_PLAYER_REGENERATION, param, sizeof(param));
}

public Task_Regeneration_End(params[], taskid)
{
	new clientIndex = params[0]; 

	remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);

	valo_entity_remove_children_by_model(clientIndex, playerHealEFFECT);
	valo_entity_remove_children_by_model(clientIndex, playerScreenHEAL);
}

public Task_Speed_End(params[], taskid)
{
	new clientIndex = params[0]; 

	valo_entity_remove_children_by_model(clientIndex, playerScreenSPEED);
	valo_entity_remove_children_by_model(clientIndex, playerSpeedEFFECT);

	new fovEntity = rg_create_entity("info_target");
	if(!is_nullent(fovEntity))
	{
		set_entvar(fovEntity, var_owner, clientIndex);
		valo_entity_set_parent(clientIndex, fovEntity);

		SetThink(fovEntity, "Task_Speed_Fov_Down");
		set_entvar(fovEntity, var_nextthink, get_gametime() + 0.05); 
	}

	valo_set_weapon_fast(clientIndex, false);
}

public SpriteFrame_Think(const spriteEntity)
{
	static Float:Frame, Float:fData[3], Float:fMaxFrame; 
	Frame = get_entvar(spriteEntity, var_frame);
	fMaxFrame = float(get_entvar(spriteEntity, var_maxframe));
	get_entvar(spriteEntity, var_vuser1, fData);
	if((Frame += fData[1]) > fMaxFrame) 
	{
		if(fData[2]) Frame = 0.0;
		else {
			valo_entity_remove(spriteEntity, 0.0);
			return;
		}
	} 
	set_entvar(spriteEntity, var_frame, Frame);
	set_entvar(spriteEntity, var_nextthink, get_gametime() + fData[0]);
}

public ModelFrame_Think(const entityIndex)
{
	static Float:fData[3]; get_entvar(entityIndex, var_vuser1, fData);
	static iSkin; iSkin = get_entvar(entityIndex, var_skin);

	if((iSkin += 1) > get_entvar(entityIndex, var_maxframe))
	{
		if(fData[2]) iSkin = 0;
		else {
			valo_entity_remove(entityIndex, 0.0);
			return;
		}	
	}
	set_entvar(entityIndex, var_skin, iSkin);
	set_entvar(entityIndex, var_nextthink, get_gametime() + fData[0]);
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


Play_Animation(const entityIndex, const animName[], Float:frameRate)
{
	static AnimNum, Float:FrameRate, Float:GroundSpeed, bool:Loops
	if ((AnimNum = lookup_sequence(entityIndex, animName, FrameRate, Loops, GroundSpeed)) == -1) AnimNum = 0

	set_entvar(entityIndex, var_animtime, get_gametime());
	set_entvar(entityIndex, var_frame, 0.0);
	set_entvar(entityIndex, var_framerate, frameRate);
	set_entvar(entityIndex, var_sequence, AnimNum);

	return AnimNum;
}  


stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

stock Link_Shared()
{
	Array_itemANGLEY = valo_array_item_angley();
	Array_itemORIGIN = valo_array_item_origin();
	Array_itemTYPE = valo_array_item_type();
}
