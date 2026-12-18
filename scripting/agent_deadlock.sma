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
enum
{
	ORIENTED = 0,
	VP_PARALLEL = 2002,
	VP_PARALLEL_ORIENTED = 2003
}
const EntVars:var_parent = var_iuser2;
const EntVars:var_bombtype = var_iuser2;
new bDeadlockEntity[1366];
new g_iBloods[2];
new bool:bCameraEntity[1366];
new cameraEntity[MAX_PLAYERS+1] = { NULLENT, ... };
new bool:bDeadlockEffect[1366];
enum Coord_e { Float:x, Float:y, Float:z }


#define COOLDOWN 22
new g_Agent = -1;

stock Precache_Res(const idx)
{
	if(contain(Skill_Resources[idx], ".mdl") >= 0 || contain(Skill_Resources[idx], ".spr") >= 0) precache_model(Skill_Resources[idx]);
	else if(contain(Skill_Resources[idx], ".wav") >= 0) precache_sound(Skill_Resources[idx]);
}

public plugin_init()
{
	register_plugin("Valorant TDM - Agent Deadlock", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
	RegisterHam(Ham_TraceAttack, "info_target", "Deadlock_TraceAttack");
	RegisterHam(Ham_TraceAttack, "grenade", "Deadlock_TraceAttack");
}

public plugin_precache()
{
	g_Agent = valo_register_agent("Deadlock", "valorant_deadlock", "SKILL_POINT", "skill_point", "v_deadlock_barrier", "p_deadlock_barrier", "c4", COOLDOWN, 260, 15);
	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");
	Precache_Res(28);
	Precache_Res(29);
	Precache_Res(30);
	Precache_Res(31);
	Precache_Res(32);
	Precache_Res(33);
	Precache_Res(34);
	Precache_Res(35);
	Precache_Res(36);
	Precache_Res(37);
	Precache_Res(56);
	precache_model("models/rpgrocket.mdl");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/deadlock/headshot1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/deadlock/headshot2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/deadlock/headshot3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/deadlock/headshot4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/deadlock/headshot5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/deadlock/headshot6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill7.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill8.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill9.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill10.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/deadlock/kill11.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/deadlock/3kill.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/deadlock/3kill2.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/deadlock/4kill.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/deadlock/4kill2.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/deadlock_bela1.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/deadlock_bela2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/deadlock/5kill.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/deadlock/5kill2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/deadlock/5kill3.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/deadlock/5kill4.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/deadlock/almostwin.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/deadlock/almostwin2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/deadlock/death1.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/deadlock/death2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/deadlock/death3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/deadlock/pain1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/deadlock/pain2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/deadlock/pain3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/deadlock/head1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/deadlock/head2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/deadlock/head3.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/deadlock/heal1.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/deadlock/heal2.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/deadlock/heal3.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/deadlock/cantuse.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/deadlock/cantuse2.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/deadlock/ultready.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/deadlock/ultready2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/deadlock/barrier_badcast.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/deadlock/barrier_badcast2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/deadlock/revive.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/deadlock/win1.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/deadlock/win2.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/deadlock/win3.wav");
	valo_register_quote(g_Agent, QUOTE_SELECTED, "Jenessee_Valorant/agent/deadlock/selected.wav");
}

public plugin_cfg() { Link_Shared(); }


public valo_player_killed(victim, attacker, bool:headshot) { new clientIndex = victim; remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1); }
public client_disconnected(clientIndex) { remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1); }

public valo_skill_deploy(const clientIndex, const agent, const weaponEntity)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;

				valo_set_deploy_anim(1);
				valo_skill_set_apply(weaponEntity, 1.5);
				valo_skill_set_idle(weaponEntity, 2.0);
			
	return PLUGIN_CONTINUE;
}

public valo_skill_button(const clientIndex, const agent, const weaponEntity, const Button)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;
	if(!(Button & IN_ATTACK)) return PLUGIN_CONTINUE;

				set_member(clientIndex, m_flNextAttack, -1.0);
				ExecuteHamB(Ham_Weapon_PrimaryAttack, weaponEntity);
				set_pdata_float(weaponEntity, 48, 0.0, 4);
				return PLUGIN_HANDLED;
			
	return PLUGIN_CONTINUE;
}

public valo_skill_thrown(const clientIndex, const agent, const grenadeEntity, Float:vecVelocity[3])
{
	if(agent != g_Agent) return;
	new Float:vecSrc[3];

		if(g_Barrier[clientIndex] > 0 && !is_nullent(g_Barrier[clientIndex]))
			valo_entity_remove(g_Barrier[clientIndex], 0.0);

		new params[1]; 
		new weaponEntity = valo_get_current_weapon(clientIndex);
		if(weaponEntity != NULLENT && !is_nullent(weaponEntity) && !get_entvar(weaponEntity, var_impulse))
		{
			remove_task(weaponEntity+TASK_WEAPON);
			valo_block_weapon_change(clientIndex, 0.9);
			valo_set_user_cooldown(clientIndex, COOLDOWN);
			rg_set_user_bpammo(clientIndex, get_member(weaponEntity, m_iId), 0);

			params[0] = weaponEntity;
			set_task(0.5, "Task_Raze_Bomb_Remove", weaponEntity+TASK_WEAPON, params, sizeof(params));
		}
		
		new Float:dmgtime; get_entvar(grenadeEntity, var_dmgtime, dmgtime);
		set_entvar(grenadeEntity, var_dmgtime, dmgtime + 99999.0);

		remove_task(grenadeEntity+TASK_REMOVE_ENTITY, 1);
		params[0] = grenadeEntity;
		set_task(2.5, "Task_Deadlock_Projectile", grenadeEntity+TASK_REMOVE_ENTITY, params, sizeof(params));

		rh_emit_sound(grenadeEntity, 0, CHAN_ITEM, Skill_Resources[31], 1.0, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);

		valo_entity_mute(grenadeEntity, true);
		valo_entity_team_glow(grenadeEntity, true);
		bDeadlockEntity[grenadeEntity] = true;
		valo_entity_flag(grenadeEntity, VFLAG_DEADLOCK, true);
		g_Barrier[clientIndex] = grenadeEntity;
		
		set_entvar(grenadeEntity, var_netname, fmt("%L", LANG_PLAYER, "SKILL_POINT"));

		set_entvar(grenadeEntity, var_takedamage, DAMAGE_YES);
		set_entvar(grenadeEntity, var_health, 300.0);

		engfunc(EngFunc_SetModel, grenadeEntity, Skill_Resources[28]);

		set_entvar(grenadeEntity, var_bombtype, AGENT_DEADLOCK);
		set_entvar(grenadeEntity, var_team, get_entvar(clientIndex, var_team));
		set_entvar(grenadeEntity, var_iuser1, 1);

		RequestFrame("Deadlock_Barrier_Animation", clientIndex);
		valo_entity_set_parent(clientIndex, grenadeEntity);
		valo_entity_remove_on_round(grenadeEntity, true);
		valo_entity_semiclip(grenadeEntity, TEAM_ATTACKERS);
		valo_entity_semiclip(grenadeEntity, TEAM_DEFENDERS);

		new Float:vMins[3], Float:vMaxs[3];

		vMins[0] = -16.0;
		vMins[1] = -16.0;
		vMins[2] = -2.93;
		vMaxs[0] = 16.0;
		vMaxs[1] = 16.0;
		vMaxs[2] = 3.0;

		engfunc(EngFunc_SetSize, grenadeEntity, vMins, vMaxs);
		set_entvar(grenadeEntity, var_mins, vMins); 
		set_entvar(grenadeEntity, var_maxs, vMaxs); 
		set_entvar(grenadeEntity, var_absmin, vMins);
		set_entvar(grenadeEntity, var_absmax, vMaxs);

		new Float:vAngle[3]; get_entvar(clientIndex, var_v_angle, vAngle);
		GetPosition(clientIndex, 0.0, 0.0, 0.0, vecSrc, vAngle, true, Float:{0.0, 0.0, 0.0}, false);
		set_entvar(grenadeEntity, var_origin, vecSrc);
		Kurtar(grenadeEntity, 32, 128);
		vAngle[1] += 90.0;
		vAngle[0] = 45.0;
		set_entvar(grenadeEntity, var_angles, vAngle);
		return;
	
}


public valo_grenade_think(entityIndex, agent)
{
	if(agent != g_Agent || is_nullent(entityIndex)) return PLUGIN_CONTINUE;

		new Float:vOrigin[3]; get_entvar(entityIndex, var_origin, vOrigin);
		if(get_entvar(entityIndex, var_flags) & FL_ONGROUND || !DistanceToFloor(entityIndex, vOrigin, 9.0, false))
		{
			if(get_entvar(entityIndex, var_iuser1))
			{
				if(!isPointAvailable(entityIndex, vOrigin))
				{
					new clientIndex = get_entvar(entityIndex, var_owner);
					valo_play_quote(clientIndex, QUOTE_SKILL1);
					if(valo_get_user_cooldown(clientIndex) > 2) valo_set_user_cooldown(clientIndex, 2);
					valo_entity_remove(entityIndex, 0.0);
					return PLUGIN_CONTINUE;
				}

				remove_task(entityIndex+TASK_REMOVE_ENTITY, 1);
				new param[1]; param[0] = entityIndex;
				set_task(1.0, "Task_Deadlock_Idle", entityIndex+TASK_REMOVE_ENTITY, param, sizeof(param));

				set_entvar(entityIndex, var_effects, get_entvar(entityIndex, var_effects) | EF_NODRAW);
				valo_entity_team_glow(entityIndex, false);
				rh_emit_sound(entityIndex, 0, CHAN_STATIC, Skill_Resources[32], 1.0, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				set_entvar(entityIndex, var_iuser1, 0);
				valo_entity_flag(entityIndex, VFLAG_PERSIST, true);
				valo_set_revive_pending(get_entvar(entityIndex, var_owner), true);
				g_Barrier[get_entvar(entityIndex, var_owner)] = entityIndex;

				set_entvar(entityIndex, var_velocity, Float:{0.1, 0.1, 0.1});

				new Float:vAngle[3], Float:vecPlaneNormal[3]; 
				vecPlaneNormal = vOrigin;
				vecPlaneNormal[2] -= 1000.0;
				engfunc(EngFunc_TraceLine, vOrigin, vecPlaneNormal, IGNORE_MONSTERS, entityIndex, 0); 
				get_tr2(0, TR_vecEndPos, vOrigin);	
				vOrigin[2] += 2.93;
				get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);
				vector_to_angle(vecPlaneNormal, vAngle);
				vAngle[0] -= 90.0;
				if(vAngle[0] != 0.0)
				{	
					set_entvar(entityIndex, var_angles, vAngle);
				} else {
					get_entvar(entityIndex, var_angles, vAngle);
					vAngle[0] = 0.0;
					set_entvar(entityIndex, var_angles, vAngle);
				}

				set_entvar(entityIndex, var_origin, vOrigin);

				new modelEntity = rg_create_entity("info_target");
				if(!is_nullent(modelEntity))
				{
					engfunc(EngFunc_SetModel, modelEntity, Skill_Resources[36]);  

					set_entvar(modelEntity, var_owner, get_entvar(entityIndex, var_owner));

					set_entvar(modelEntity, var_movetype, MOVETYPE_FLY);
					set_entvar(modelEntity, var_solid, SOLID_NOT);

					set_entvar(modelEntity, var_origin, vOrigin);
					set_entvar(modelEntity, var_angles, vAngle);

					valo_entity_team_glow(modelEntity, true);
					set_entvar(modelEntity, var_team, get_entvar(entityIndex, var_team));

					valo_entity_set_parent(entityIndex, modelEntity);
					g_BarrierModel[get_entvar(entityIndex, var_owner)] = modelEntity;
					Play_Animation(modelEntity, "spin_idle", 3.0);
				}

				new reviveEffect = rg_create_entity("info_target");
				if(!is_nullent(reviveEffect))
				{
					engfunc(EngFunc_SetModel, reviveEffect, Skill_Resources[29]);  

					valo_entity_team_glow(reviveEffect, true);

					set_entvar(reviveEffect, var_movetype, MOVETYPE_FLY);
					set_entvar(reviveEffect, var_solid, SOLID_NOT);

					set_entvar(reviveEffect, var_owner, get_entvar(entityIndex, var_owner));

					set_entvar(reviveEffect, var_rendermode, kRenderTransAdd);   
					set_entvar(reviveEffect, var_renderamt, 255.0);   
					bDeadlockEffect[reviveEffect] = true;
		valo_entity_flag(reviveEffect, VFLAG_DEADLOCKFX, true);
					set_entvar(reviveEffect, var_team, get_entvar(entityIndex, var_team));
					set_entvar(reviveEffect, var_origin, vOrigin);
					vAngle[0] -= 90.0;
					set_entvar(reviveEffect, var_angles, vAngle);

					valo_entity_set_parent(entityIndex, reviveEffect);
					g_ReviveEffect[get_entvar(entityIndex, var_owner)] = reviveEffect;
					Play_Animation(reviveEffect, "idle", 1.0);
				}
			}
		} else {
			set_entvar(entityIndex, var_animtime, get_gametime());
			set_entvar(entityIndex, var_framerate, 5.0);
			set_entvar(entityIndex, var_sequence, 0);
		}
		return PLUGIN_CONTINUE;
	
	return PLUGIN_CONTINUE;
}



new g_Barrier[MAX_PLAYERS + 1], g_BarrierModel[MAX_PLAYERS + 1], g_ReviveEffect[MAX_PLAYERS + 1];

public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1)) remove_task(entityIndex+TASK_WEAPON);
	if(task_exists(entityIndex+TASK_REMOVE_ENTITY, 1)) remove_task(entityIndex+TASK_REMOVE_ENTITY);

	if(bDeadlockEntity[entityIndex])
	{
		new owner = get_entvar(entityIndex, var_owner);
		if(owner > 0 && owner <= MAX_PLAYERS && g_Barrier[owner] == entityIndex)
		{
			g_Barrier[owner] = 0;
			valo_set_revive_pending(owner, false);
		}
	}

	if(bDeadlockEntity[entityIndex])
	{
		new Float:vOrigin[3]; get_entvar(entityIndex, var_origin, vOrigin);
		vOrigin[2] += 30.0;
		valo_create_model_sprite(0, Skill_Resources[37], vOrigin, VP_PARALLEL, 0, 0.04, 0.0, 0.0, 0, 0.0, 18, false, false);
		rh_emit_sound(entityIndex, 0, CHAN_ITEM, Skill_Resources[34], 1.0, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		bDeadlockEntity[entityIndex] = false;
	}
	if(bDeadlockEffect[entityIndex]) bDeadlockEffect[entityIndex] = false;
	if(bCameraEntity[entityIndex])
	{
		bCameraEntity[entityIndex] = false;
		
		new clientIndex = get_entvar(entityIndex, var_owner);
		if(clientIndex > 0 && clientIndex <= MAX_PLAYERS)
		{
			if(cameraEntity[clientIndex] == entityIndex)	
			{
				if(is_user_connected(clientIndex) && get_viewent(clientIndex) == entityIndex) 
				{
					engset_view(clientIndex, clientIndex);
				}
				cameraEntity[clientIndex] = NULLENT;
			}
		}
	}
}

public valo_player_spawn_post(const clientIndex)
{
	remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1);
	cameraEntity[clientIndex] = NULLENT;

	new deadlockBarrier = g_Barrier[clientIndex];
	if(deadlockBarrier <= 0 || is_nullent(deadlockBarrier) || (get_entvar(deadlockBarrier, var_flags) & FL_KILLME)
		|| get_entvar(deadlockBarrier, var_iuser1) || get_entvar(deadlockBarrier, var_team) != get_entvar(clientIndex, var_team))
		return;

	if(g_ReviveEffect[clientIndex] > 0 && !is_nullent(g_ReviveEffect[clientIndex])) valo_entity_remove(g_ReviveEffect[clientIndex], 0.0);
	if(g_BarrierModel[clientIndex] > 0 && !is_nullent(g_BarrierModel[clientIndex])) Play_Animation(g_BarrierModel[clientIndex], "spin_idle", 6.0);
	g_Barrier[clientIndex] = 0;
	valo_set_revive_pending(clientIndex, false);

	new params[1]; params[0] = clientIndex;

		UTIL_PlayerAnimation(clientIndex, "skill_revive");
		rh_emit_sound(deadlockBarrier, 0, CHAN_STATIC, Skill_Resources[35], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		set_task(1.7, "Task_Deadlock_Quote", clientIndex+TASK_PLAYER_IMMORTAL, params, sizeof(params));

		RequestFrame("Task_Camera", clientIndex);

		new Float:vOrigin[3], Float:vAngle[3];
		get_entvar(deadlockBarrier, var_origin, vOrigin);
		new respawnEffect = valo_create_model_sprite(clientIndex, Skill_Resources[30], vOrigin, ORIENTED, 0, 0.0, 1.7, 1.0, 0, 0.0, 0, false, false);
		valo_entity_team_glow(respawnEffect, true);
		set_entvar(respawnEffect, var_team, valo_get_user_team(clientIndex));
		vOrigin[2] += 36.0;
		get_entvar(deadlockBarrier, var_angles, vAngle);
		vAngle[0] = 0.0;

		set_entvar(clientIndex, var_origin, vOrigin);
		set_entvar(clientIndex, var_angles, vAngle);
		set_entvar(clientIndex, var_v_angle, vAngle);
		set_entvar(clientIndex, var_fixangle, 1);
		Kurtar(clientIndex, 32, 128);
		valo_entity_remove(deadlockBarrier, 2.0);
		valo_block_weapon_change(clientIndex, 1.8);
		valo_block_player_anim(clientIndex, 1.6);
		set_entvar(clientIndex, var_maxspeed, 1.0);
		set_entvar(clientIndex, var_weaponmodel, "");

		new weaponEntity = valo_get_current_weapon(clientIndex);
		if(weaponEntity != NULLENT)
		{
			remove_task(weaponEntity+TASK_WEAPON);
		}
	
}

public Deadlock_TraceAttack(const clientIndex, const attackerIndex, Float:fDamage, const Float:vDirection[3], const iTracehandle, const iDamageType)
{
	if(clientIndex <= MAX_PLAYERS || is_nullent(clientIndex) || !bDeadlockEntity[clientIndex]) return HAM_IGNORED;

			if(get_entvar(clientIndex, var_team) != get_entvar(attackerIndex, var_team))
			{
				rh_emit_sound(clientIndex, attackerIndex, 499, Skill_Resources[56], 0.8, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}
			new Float:vecPlaneNormal[3]; get_tr2(iTracehandle, TR_vecPlaneNormal, vecPlaneNormal);	
			new Float:vecEnd[3]; get_tr2(iTracehandle, TR_vecEndPos, vecEnd);	

			message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
			write_byte(TE_STREAK_SPLASH);
			write_coord_f(vecEnd[0]);
			write_coord_f(vecEnd[1]);
			write_coord_f(vecEnd[2]);
			write_coord_f(vecPlaneNormal[0] * random_float(25.0, 30.0));
			write_coord_f(vecPlaneNormal[1] * random_float(25.0, 30.0));
			write_coord_f(vecPlaneNormal[2] * random_float(25.0, 30.0));
			write_byte(0);
			write_short(0);
			write_short(3);
			write_short(75);
			message_end();
		
	return HAM_IGNORED;
}


public Task_Deadlock_Projectile(params[], taskid)
{
	new entityIndex = params[0];

	rh_emit_sound(entityIndex, 0, CHAN_ITEM, Skill_Resources[31], 1.0, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
}

public Deadlock_Barrier_Animation(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;
	if(valo_get_current_weapon(clientIndex) == NULLENT)
		return;
	if(get_entvar(valo_get_current_weapon(clientIndex), var_impulse) != 0)
		return;

	UTIL_PlayerAnimation(clientIndex, "ref_shoot_grenade");
	valo_send_weapon_anim(clientIndex, 2); 
}

public Task_Deadlock_Idle(params[], taskid)
{
	new entityIndex = params[0];

	rh_emit_sound(entityIndex, 0, CHAN_ITEM, Skill_Resources[33], 1.0, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	new param[1]; param[0] = entityIndex;
	set_task(20.0, "Task_Deadlock_Idle", entityIndex+TASK_REMOVE_ENTITY, param, sizeof(param));
}

public Task_Camera(clientIndex)
{
	if(!task_exists(clientIndex+TASK_PLAYER_IMMORTAL, 1))
		return;
	if(!is_user_alive(clientIndex))
		return;

	Set_Player_View(clientIndex, 0.0, 0.0, 0.0, 100.0, clientIndex);
}

public Task_Deadlock_Quote(params[], taskid)
{
	new clientIndex = params[0]; 
	if(valo_get_user_agent(clientIndex) == AGENT_DEADLOCK)
	{
		valo_play_quote(clientIndex, QUOTE_SKILL2);
	}		
	rg_reset_maxspeed(clientIndex);

	if(Get_Player_ViewEntity(clientIndex) > 0) valo_entity_remove(Get_Player_ViewEntity(clientIndex), 0.0);

	new weaponEntity = valo_get_current_weapon(clientIndex);
	if(weaponEntity != NULLENT)
	{
		ExecuteHamB(Ham_Item_Deploy, weaponEntity);
	}
}

public Set_Player_View(const clientIndex, const Float:fForwardAdd, const Float:fRightAdd, const Float:fUpAdd, const Float:fDistance, const iParent)
{
	new iCameraEntity;
	if((iCameraEntity = cameraEntity[clientIndex]) <= 0) iCameraEntity = rg_create_entity("info_target"); 
	
	if(!is_nullent(iCameraEntity))
	{
		new Float:Position[3]; 
		Position[0] = fForwardAdd;
		Position[1] = fRightAdd;
		Position[2] = fUpAdd;

		if(iParent != clientIndex) valo_entity_set_parent(clientIndex, iCameraEntity);
		valo_entity_set_parent(iParent, iCameraEntity);

		bCameraEntity[iCameraEntity] = true;
		set_entvar(iCameraEntity, var_vuser1, Position);
		set_entvar(iCameraEntity, var_fuser1, fDistance);
		set_entvar(iCameraEntity, var_parent, iParent);

		if(cameraEntity[clientIndex] != iCameraEntity)
		{
			engfunc(EngFunc_SetModel, iCameraEntity, "models/rpgrocket.mdl");

			set_entvar(iCameraEntity, var_rendermode, kRenderTransTexture);  
			set_entvar(iCameraEntity, var_renderamt, 0.1);     

			set_entvar(iCameraEntity, var_owner, clientIndex);
			set_entvar(iCameraEntity, var_movetype, MOVETYPE_BOUNCEMISSILE);

			SetThink(iCameraEntity, "Think_Camera");
			Think_Camera(iCameraEntity);
			
			engset_view(clientIndex, iCameraEntity);
		}

		cameraEntity[clientIndex] = iCameraEntity;
		return iCameraEntity;
	}

	cameraEntity[clientIndex] = NULLENT;
	return NULLENT;
}

public Think_Camera(const iCameraEntity)
{
	static iParent, iOwner, Float:vCameraPosition[3], Float:vParentOrigin[3], Float:fDistance, Float:vAngles[3], Float:flFraction;  
	iParent = get_entvar(iCameraEntity, var_parent); 
	if(is_nullent(iParent))
	{	
		set_entvar(iCameraEntity, var_flags, FL_KILLME);
		return;
	}
	iOwner = get_entvar(iCameraEntity, var_owner);
	get_entvar(iCameraEntity, var_vuser1, vCameraPosition);
	get_entvar(iCameraEntity, var_fuser1, fDistance);
	get_entvar(iOwner, var_v_angle, vAngles);
	fDistance *= -1.0;

	GetPosition(iParent, 9.0, 0.0, 0.0, vParentOrigin, vAngles, true, Float:{0.0, 0.0, 0.0}, false);
	fDistance += vCameraPosition[0];
	GetPosition(iParent, fDistance, vCameraPosition[1], vCameraPosition[2], vCameraPosition, vAngles, true, vParentOrigin, true);

	engfunc(EngFunc_TraceHull, vParentOrigin, vCameraPosition, IGNORE_MONSTERS, HULL_POINT, iParent, 0);
	get_tr2(0, TR_flFraction, flFraction);
	if(flFraction != 1.0)
	{ 
		get_tr2(0, TR_vecEndPos, vCameraPosition);
		static Float:vecPlaneNormal[3]; get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);
		xs_vec_mul_scalar(vecPlaneNormal, 5.0, vecPlaneNormal);
		xs_vec_add(vCameraPosition, vecPlaneNormal, vCameraPosition);
		
		//Set_Position(iParent, (flFraction*fDistance), 0.0, 0.0, vCameraPosition, vAngles, true, vParentOrigin, false);
	} 
	
	set_entvar(iCameraEntity, var_origin, vCameraPosition);
	set_entvar(iCameraEntity, var_angles, vAngles);
	set_entvar(iCameraEntity, var_nextthink, get_gametime());
}

public Get_Player_ViewEntity(const clientIndex)
{
	if(clientIndex > 0 && clientIndex <= MAX_PLAYERS) 
		return cameraEntity[clientIndex];

	return NULLENT;
}	

public Task_Raze_Bomb_Remove(params[], taskid)
{
	new weaponEntity = params[0];

	new clientIndex = get_entvar(weaponEntity, var_owner); 
	valo_set_fast_draw(clientIndex, true);
	ExecuteHamB(Ham_Weapon_RetireWeapon, weaponEntity);
	rg_remove_items_by_slot(clientIndex, GRENADE_SLOT);
	valo_set_last_weapon(clientIndex, NULLENT);
}


bool:DistanceToFloor(const clientIndex, const Float:vPoint[3], const Float:fDistance, const bool:hull) 
{
	static Float:vEnd[3], Float:fFraction;

	vEnd[0] = vPoint[0];
	vEnd[1] = vPoint[1];
	vEnd[2] = vPoint[2] - fDistance;

	if(hull) engfunc(EngFunc_TraceHull, vPoint, vEnd, IGNORE_MONSTERS, HULL_HEAD, clientIndex, 0);
	else engfunc(EngFunc_TraceLine, vPoint, vEnd, IGNORE_MONSTERS, clientIndex, 0);
	get_tr2(0, TR_flFraction, fFraction)
	return (fFraction >= 1.0 && !get_tr2(0, TR_StartSolid) && !get_tr2(0, TR_AllSolid) && get_tr2(0, TR_InOpen)) ? true : false;
}


GetPosition(const entityIndex, const Float:fForwardAdd, const Float:fRightAdd, const Float:fUpAdd, Float:vPosition[3], const Float:vCustomAngle[3], const bool:WorkCustomAngle, const Float:vCustomOrigin[3], const bool:WorkCustomOrigin)
{
	static Float:vEntityAngle[3], Float:vForward[3], Float:vRight[3], Float:vUp[3];
	
	if(WorkCustomOrigin) {
		vPosition = vCustomOrigin;
	} else {
		get_entvar(entityIndex, var_origin, vPosition);
		get_entvar(entityIndex, var_view_ofs, vUp);
		xs_vec_add(vPosition, vUp, vPosition);
	}
	
	if(!WorkCustomAngle)
	{
		if(entityIndex > MAX_PLAYERS) get_entvar(entityIndex, var_angles, vEntityAngle);
		else get_entvar(entityIndex, var_v_angle, vEntityAngle);
	} else {
		vEntityAngle = vCustomAngle;
	}

	if(fForwardAdd != 0.0) angle_vector(vEntityAngle, ANGLEVECTOR_FORWARD, vForward);
	if(fRightAdd != 0.0) angle_vector(vEntityAngle, ANGLEVECTOR_RIGHT, vRight);
	if(fUpAdd != 0.0) angle_vector(vEntityAngle, ANGLEVECTOR_UP, vUp);
	
	vPosition[0] += vForward[0] * fForwardAdd + vRight[0] * fRightAdd + vUp[0] * fUpAdd;
	vPosition[1] += vForward[1] * fForwardAdd + vRight[1] * fRightAdd + vUp[1] * fUpAdd;
	vPosition[2] += vForward[2] * fForwardAdd + vRight[2] * fRightAdd + vUp[2] * fUpAdd;
}    


bool:Kurtar(const clientIndex, const i_StartDistance, const i_MaxAttempts)
{
	static Float:vf_OriginalOrigin[Coord_e], Float:vf_NewOrigin[Coord_e];
	static i_Attempts, i_Distance;
	
	// --| Get the current player's origin.
	get_entvar(clientIndex, var_origin, vf_OriginalOrigin);
	engfunc(EngFunc_TraceHull, vf_OriginalOrigin, vf_OriginalOrigin, IGNORE_MONSTERS, clientIndex <= MAX_PLAYERS ? (get_entvar(clientIndex, var_flags) & FL_DUCKING ? HULL_HEAD : HULL_HUMAN) : HULL_HEAD, clientIndex, 0);

	if(!get_tr2(0, TR_InOpen) || get_tr2(0, TR_AllSolid) || get_tr2(0, TR_StartSolid))
	{
		i_Distance = i_StartDistance;
		
		while (i_Distance < 1000)
		{
			i_Attempts = i_MaxAttempts;
			
			while (i_Attempts--)
			{
				vf_NewOrigin[x] = random_float(vf_OriginalOrigin[x] - i_Distance, vf_OriginalOrigin[x] + i_Distance);
				vf_NewOrigin[y] = random_float(vf_OriginalOrigin[y] - i_Distance, vf_OriginalOrigin[y] + i_Distance);
				vf_NewOrigin[z] = random_float(vf_OriginalOrigin[z] - i_Distance, vf_OriginalOrigin[z] + i_Distance);
			
				engfunc(EngFunc_TraceHull, vf_NewOrigin, vf_NewOrigin, DONT_IGNORE_MONSTERS, clientIndex <= MAX_PLAYERS ? (get_entvar(clientIndex, var_flags) & FL_DUCKING ? HULL_HEAD : HULL_HUMAN) : HULL_HEAD, clientIndex, 0);
			
				// --| Free space found.
				if (get_tr2(0, TR_InOpen) && !get_tr2(0, TR_AllSolid) && !get_tr2(0, TR_StartSolid))
				{
					// --| Set the new origin .
					engfunc(EngFunc_SetOrigin, clientIndex, vf_NewOrigin);
					return true;
				}
			}
			
			i_Distance += i_StartDistance;
		}
	}
	
	return false;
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


stock UTIL_PlayerAnimation(const clientIndex, const szAnim[], Float:frameRate = 1.0) 
{
	new iAnimDesired, Float: flFrameRate, Float: flGroundSpeed, bool: bLoops;
	if ((iAnimDesired = lookup_sequence(clientIndex, szAnim, flFrameRate, bLoops, flGroundSpeed)) == -1) 
		iAnimDesired = 0;

	new Float:flGameTime = get_gametime();

	set_entvar(clientIndex, var_animtime, get_gametime());
	set_entvar(clientIndex, var_frame, 0.0);
	set_entvar(clientIndex, var_framerate, frameRate);
	set_entvar(clientIndex, var_sequence, iAnimDesired);

	set_member(clientIndex, m_fSequenceLoops, bLoops);
	set_member(clientIndex, m_fSequenceFinished, 0);
	set_member(clientIndex, m_flFrameRate, flFrameRate);
	set_member(clientIndex, m_flGroundSpeed, flGroundSpeed);
	set_member(clientIndex, m_flLastEventCheck, flGameTime);
	set_member(clientIndex, m_Activity, ACT_RANGE_ATTACK1);
	set_member(clientIndex, m_IdealActivity, ACT_RANGE_ATTACK1);
	set_member(clientIndex, m_flLastFired, flGameTime);
}


bool:isPointAvailable(const clientIndex, const Float:vOrigin[3])
{
	static Float:vPosition[3], Float:fFraction;

	vPosition[0] = vOrigin[0];
	vPosition[1] = vOrigin[1];
	vPosition[2] = vOrigin[2] - 9000.0;

	engfunc(EngFunc_TraceLine, vOrigin, vPosition, IGNORE_MONSTERS, clientIndex, 0);
	get_tr2(0, TR_flFraction, fFraction);

	vPosition = vOrigin;
	vPosition[2] -= (9000.0*fFraction);

	if((vOrigin[2] - vPosition[2]) > 10.0)
	{
		return false;
	}

	vPosition[2] += 36.1;
	engfunc(EngFunc_TraceHull, vPosition, vPosition, IGNORE_MONSTERS, HULL_HUMAN, clientIndex, 0);
	if(get_tr2(0, TR_AllSolid))
	{
		return false;
	}
	
	return true;
}


stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

stock Link_Shared()
{
}
