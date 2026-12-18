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
const EntVars:var_owner2 = var_iuser1; // for solid entities
const EntVars:var_parent = var_iuser2;
new Array:Array_playerCONNECTED;
new bProwlerEntity[1366];
new g_iBloods[2];


#define COOLDOWN 20
new g_Agent = -1;

stock Precache_Res(const idx)
{
	if(contain(Skill_Resources[idx], ".mdl") >= 0 || contain(Skill_Resources[idx], ".spr") >= 0) precache_model(Skill_Resources[idx]);
	else if(contain(Skill_Resources[idx], ".wav") >= 0) precache_sound(Skill_Resources[idx]);
}

public plugin_init()
{
	register_plugin("Valorant TDM - Agent Fade", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
	RegisterHam(Ham_TraceAttack, "info_target", "Prowler_TraceAttack");
}

public plugin_precache()
{
	g_Agent = valo_register_agent("Fade", "valorant_fade", "SKILL_PROWLER", "skill_prowler", "v_fade_prowler", "", "", COOLDOWN, 260, 0);
	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");
	Precache_Res(38);
	Precache_Res(40);
	Precache_Res(41);
	Precache_Res(42);
	Precache_Res(43);
	Precache_Res(44);
	Precache_Res(45);
	Precache_Res(46);
	Precache_Res(47);
	Precache_Res(48);
	Precache_Res(49);
	Precache_Res(50);
	Precache_Res(51);
	Precache_Res(52);
	Precache_Res(53);
	Precache_Res(54);
	Precache_Res(55);
	precache_model("models/rpgrocket.mdl");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/fade/headshot1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/fade/headshot2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/fade/headshot3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/fade/headshot4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/fade/headshot5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/fade/headshot6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill7.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill8.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill9.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/fade/kill10.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/fade/3kill.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/fade/3kill2.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/fade/4kill.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/fade/4kill2.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/fade_bela1.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/fade_bela2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/fade/5kill.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/fade/5kill2.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/fade/almostwin.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/fade/almostwin2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/fade/death1.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/fade/death2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/fade/death3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/fade/pain1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/fade/pain2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/fade/pain3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/fade/head1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/fade/head2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/fade/head3.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/fade/heal1.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/fade/heal2.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/fade/heal3.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/fade/cantuse.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/fade/cantuse2.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/fade/ultready.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/fade/ultready2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/fade/release_wolf1.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/fade/release_wolf2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/fade/wolf_found_enemy1.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/fade/wolf_found_enemy2.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/fade/win1.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/fade/win2.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/fade/win3.wav");
	valo_register_quote(g_Agent, QUOTE_SELECTED, "Jenessee_Valorant/agent/fade/selected.wav");
}

public plugin_cfg() { Link_Shared(); }

public valo_player_spawn_post(const clientIndex) {  }
public valo_player_killed(victim, attacker, bool:headshot) { new clientIndex = victim;  }
public client_disconnected(clientIndex) {  }

public valo_skill_deploy(const clientIndex, const agent, const weaponEntity)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;

				valo_set_deploy_anim(1);
				valo_skill_set_apply(weaponEntity, 1.2);
				valo_skill_set_idle(weaponEntity, 1.3);
			
	return PLUGIN_CONTINUE;
}

public valo_skill_button(const clientIndex, const agent, const weaponEntity, const Button)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;
	if(!(Button & IN_ATTACK)) return PLUGIN_CONTINUE;

				valo_play_quote(clientIndex, QUOTE_SKILL1);
				remove_task(weaponEntity+TASK_WEAPON);
				valo_send_weapon_anim(clientIndex, 2); 
				valo_block_weapon_change(clientIndex, 0.5);
				valo_set_user_cooldown(clientIndex, COOLDOWN);
				rg_set_user_bpammo(clientIndex, get_member(weaponEntity, m_iId), 0);
				set_task(0.4, "Task_Raze_Bomb_Remove", weaponEntity+TASK_WEAPON, params, sizeof(params));
				rg_set_animation(clientIndex, PLAYER_ATTACK1);
				Create_Fade_Prowler(clientIndex);
				return PLUGIN_HANDLED;
			
	return PLUGIN_CONTINUE;
}




public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1)) remove_task(entityIndex+TASK_WEAPON);
	if(task_exists(entityIndex+TASK_REMOVE_ENTITY, 1)) remove_task(entityIndex+TASK_REMOVE_ENTITY);

	if(bProwlerEntity[entityIndex])
	{
		new Float:vOrigin[3]; get_entvar(entityIndex, var_origin, vOrigin);
		valo_create_model_sprite(0, Skill_Resources[41], vOrigin, VP_PARALLEL, 0, 0.08, 0.0, 0.0, 0, 0.0, 14, false, false);
		
		if(!get_entvar(entityIndex, var_iuser3))
			rh_emit_sound(entityIndex, 0, CHAN_ITEM, Skill_Resources[get_entvar(entityIndex, var_health) > 0.0 ? 53 : 52], 1.0, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		
		if(get_entvar(entityIndex, var_parent) > 0)
		{
			valo_entity_remove(get_entvar(entityIndex, var_parent), 0.0);
		}

		new enemyIndex = get_entvar(entityIndex, var_enemy);
		if(!is_nullent(enemyIndex))
		{
			set_entvar(enemyIndex, var_flags, get_entvar(enemyIndex, var_flags) & ~FL_FROZEN);
		}

		bProwlerEntity[entityIndex] = false;
	}
}

public Prowler_TraceAttack(const clientIndex, const attackerIndex, Float:fDamage, const Float:vDirection[3], const iTracehandle, const iDamageType)
{
	if(clientIndex <= MAX_PLAYERS || is_nullent(clientIndex) || !bProwlerEntity[clientIndex]) return HAM_IGNORED;

			if(get_entvar(clientIndex, var_team) != get_entvar(attackerIndex, var_team))
			{
				rh_emit_sound(clientIndex, attackerIndex, 499, Skill_Resources[38], 0.8, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);

				new Float:vecEnd[3]; get_tr2(iTracehandle, TR_vecEndPos, vecEnd);	
				SpawnBlood(vecEnd, HIT_HEAD, 7, 77);
			}
		
	return HAM_IGNORED;
}


public Create_Fade_Prowler(const clientIndex)
{
	new moveEntity = rg_create_entity("info_target");
	if (!is_nullent((moveEntity)))
	{
		engfunc(EngFunc_SetModel, moveEntity, "models/rpgrocket.mdl");  
		set_entvar(moveEntity, var_owner, clientIndex);

		set_entvar(moveEntity, var_movetype, MOVETYPE_BOUNCEMISSILE);
		set_entvar(moveEntity, var_solid, SOLID_TRIGGER); 
		set_entvar(moveEntity, var_effects, get_entvar(moveEntity, var_effects) | EF_NODRAW);

		new Float:vOrigin[3]; GetPosition(clientIndex, 0.0, 0.0, 0.0, vOrigin, Float:{0.0, 0.0, 0.0}, false, Float:{0.0, 0.0, 0.0}, false);
		set_entvar(moveEntity, var_origin, vOrigin);
		get_entvar(clientIndex, var_v_angle, vOrigin);
		vOrigin[0] *= -1.0;
		set_entvar(moveEntity, var_angles, vOrigin);

		static Float:Mins[3] = { -1.0, -1.0, -1.0 }; 
		static Float:Maxs[3] = { 1.0, 1.0, 1.0 };

		engfunc(EngFunc_SetSize, moveEntity, Mins, Maxs);
		set_entvar(moveEntity, var_mins, Mins); 
		set_entvar(moveEntity, var_maxs, Maxs); 
		set_entvar(moveEntity, var_absmin, Mins);
		set_entvar(moveEntity, var_absmax, Maxs);

		valo_entity_remove_on_round(moveEntity, true);
		valo_entity_set_parent(clientIndex, moveEntity);

		SetThink(moveEntity, "Think_Prowler_Move");
		set_entvar(moveEntity, var_nextthink, get_gametime());
	} 

	new prowlerEntity = rg_create_entity("info_target");
	if (!is_nullent((prowlerEntity)))
	{
		engfunc(EngFunc_SetModel, prowlerEntity, Skill_Resources[40]);  
		set_entvar(prowlerEntity, var_owner2, clientIndex);

		set_entvar(prowlerEntity, var_movetype, MOVETYPE_BOUNCEMISSILE);
		set_entvar(prowlerEntity, var_solid, SOLID_BBOX); 
		set_entvar(prowlerEntity, var_parent, moveEntity); 
		set_entvar(moveEntity, var_parent, prowlerEntity); 

		Play_Animation(prowlerEntity, "spottedrun", 1.0);

		set_entvar(prowlerEntity, var_takedamage, DAMAGE_YES);
		set_entvar(prowlerEntity, var_health, 160.0);

		set_entvar(prowlerEntity, var_team, get_entvar(clientIndex, var_team));
		valo_entity_team_glow(prowlerEntity, true);

		set_entvar(prowlerEntity, var_netname, fmt("%L", LANG_PLAYER, "SKILL_PROWLER"));

		new Float:vOrigin[3]; GetPosition(clientIndex, 0.0, 0.0, 0.0, vOrigin, Float:{0.0, 0.0, 0.0}, false, Float:{0.0, 0.0, 0.0}, false);
		set_entvar(prowlerEntity, var_origin, vOrigin);
		get_entvar(clientIndex, var_v_angle, vOrigin);
		vOrigin[0] *= -1.0;
		set_entvar(prowlerEntity, var_angles, vOrigin);

		static Float:Mins[3] = { -16.0, -16.0, -20.0 }; 
		static Float:Maxs[3] = { 16.0, 16.0, 20.0 };

		engfunc(EngFunc_SetSize, prowlerEntity, Mins, Maxs);
		set_entvar(prowlerEntity, var_mins, Mins); 
		set_entvar(prowlerEntity, var_maxs, Maxs); 
		set_entvar(prowlerEntity, var_absmin, Mins);
		set_entvar(prowlerEntity, var_absmax, Maxs);

		valo_entity_remove_on_round(prowlerEntity, true);
		valo_entity_set_parent(moveEntity, prowlerEntity);

		valo_entity_mute(prowlerEntity, true);

		valo_entity_semiclip(prowlerEntity, TEAM_ATTACKERS);
		valo_entity_semiclip(prowlerEntity, TEAM_DEFENDERS);

		for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
		{
			playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
			if(valo_get_user_team(playerIndex) != valo_get_user_team(clientIndex))
			{
				rh_emit_sound(prowlerEntity, playerIndex, CHAN_ITEM, Skill_Resources[random_num(49, 51)], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			} else {
				rh_emit_sound(prowlerEntity, playerIndex, CHAN_ITEM, Skill_Resources[random_num(43, 46)], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}
		}

		SetTouch(prowlerEntity, "Touch_Prowler_Player");

		valo_entity_remove(prowlerEntity, 3.0);
		bProwlerEntity[prowlerEntity] = true;
		valo_entity_flag(prowlerEntity, VFLAG_PROWLER, true);
	} 
}	

public Touch_Prowler_Player(const prowlerEntity, const touchIndex)
{
	if(!is_user_alive(touchIndex))
		return;
	if(get_entvar(touchIndex, var_team) == get_entvar(prowlerEntity, var_team))
		return;

	new moveEntity = get_entvar(prowlerEntity, var_parent);
	if(moveEntity > 0) 
	{
		SetThink(moveEntity, "");
		set_entvar(moveEntity, var_velocity, Float:{0.0, 0.0, 0.0});
	}
	static Float:Mins[3] = { -1.0, -1.0, -1.0 }; 
	static Float:Maxs[3] = { 1.0, 1.0, 1.0 };

	new clientIndex = get_entvar(prowlerEntity, var_owner2);
	valo_play_quote(clientIndex, QUOTE_SKILL2);

	engfunc(EngFunc_SetSize, prowlerEntity, Mins, Maxs);
	set_entvar(prowlerEntity, var_mins, Mins); 
	set_entvar(prowlerEntity, var_maxs, Maxs); 
	set_entvar(prowlerEntity, var_absmin, Mins);
	set_entvar(prowlerEntity, var_absmax, Maxs);

	set_entvar(prowlerEntity, var_iuser3, 1);
	set_entvar(prowlerEntity, var_velocity, Float:{0.0, 0.0, 0.0});
	set_entvar(prowlerEntity, var_solid, SOLID_NOT); 

	SetTouch(prowlerEntity, "");
	valo_entity_remove(prowlerEntity, 0.6);
	new params[1]; params[0] = prowlerEntity;
	set_task(0.5, "Task_Prowler_Bite", prowlerEntity+TASK_REMOVE_ENTITY, params, sizeof(params));
	rh_emit_sound(prowlerEntity, 0, CHAN_ITEM, Skill_Resources[54], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	Play_Animation(prowlerEntity, "iyigeceler", 1.0);
	set_entvar(prowlerEntity, var_enemy, touchIndex);
	set_entvar(touchIndex, var_flags, get_entvar(touchIndex, var_flags) | FL_FROZEN);

	new Float:vOrigin[3]; get_entvar(clientIndex, var_origin, vOrigin);
	new Float:vTarget[3]; get_entvar(touchIndex, var_origin, vTarget);

	static Float:vPosition[3], Float:vAngle[3]; 
	xs_vec_sub(vOrigin, vTarget, vPosition);
	xs_vec_normalize(vPosition, vPosition);
	vector_to_angle(vPosition, vAngle);
	vAngle[0] *= -1.0;
	GetPosition(0, 70.0, 0.0, 0.0, vPosition, vAngle, true, vTarget, true);

	vAngle[1] -= 180.0;
	set_entvar(prowlerEntity, var_angles, vAngle);
	set_entvar(prowlerEntity, var_origin, vPosition);

	get_entvar(touchIndex, var_origin, vOrigin);
	valo_create_model_sprite(0, Skill_Resources[42], vOrigin, VP_PARALLEL, 0, 0.08, 0.0, 0.0, 0, 0.0, 18, false, false);
}

public Task_Prowler_Bite(params[], taskid)
{
	new prowlerEntity = params[0];

	new clientIndex = get_entvar(prowlerEntity, var_owner2);
	rh_emit_sound(prowlerEntity, clientIndex, CHAN_STATIC, Skill_Resources[55], 1.0, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);

	new enemyIndex = get_entvar(prowlerEntity, var_enemy);
	if(is_user_alive(enemyIndex))
	{
		rh_emit_sound(prowlerEntity, enemyIndex, CHAN_STATIC, Skill_Resources[48], 1.0, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		
		set_entvar(enemyIndex, var_flags, get_entvar(enemyIndex, var_flags) & ~FL_FROZEN);

		ExecuteHamB(Ham_TakeDamage, enemyIndex, prowlerEntity, clientIndex, 12000.0, DMG_CLUB);
	}
}

public Think_Prowler_Move(const moveEntity)
{
	static prowlerEntity, Float:vAngle[3], Float:vOrigin[3], clientIndex, Float:vVelocity[3]; 
	prowlerEntity = get_entvar(moveEntity, var_parent);
	if(prowlerEntity <= 0)
		return;
		
	get_entvar(moveEntity, var_origin, vOrigin);
	if(engfunc(EngFunc_PointContents, vOrigin) == CONTENTS_SKY)
	{
		set_entvar(moveEntity, var_flags, FL_KILLME);
		return;
	}

	clientIndex = get_entvar(moveEntity, var_owner);

	set_entvar(prowlerEntity, var_origin, vOrigin);
	set_entvar(prowlerEntity, var_velocity, Float:{0.1, 0.1, 0.1});
	set_entvar(moveEntity, var_nextthink, get_gametime());

	GetPosition(clientIndex, 4096.0, 0.0, 0.0, vOrigin, vAngle, false, vAngle, false);
	HookEnt(moveEntity, vOrigin, 360.0, true);

	get_entvar(moveEntity, var_velocity, vVelocity);
	vector_to_angle(vVelocity, vAngle); 
	set_entvar(prowlerEntity, var_angles, vAngle);
	set_entvar(moveEntity, var_angles, vAngle);

	GetPosition(prowlerEntity, 0.0, 0.0, 0.0, vOrigin, vAngle, false, vAngle, false);
	GetPosition(prowlerEntity, 32.0, 0.0, 0.0, vAngle, vAngle, false, vAngle, false);

	engfunc(EngFunc_TraceHull, vOrigin, vAngle, IGNORE_MONSTERS, HULL_HEAD, prowlerEntity, 0); 

	new Float:flFraction; get_tr2(0, TR_flFraction, flFraction);
	if(flFraction != 1.0)
	{
		new Float:vecPlaneNormal[3]; get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);
		xs_vec_mul_scalar(vecPlaneNormal, 16.0, vecPlaneNormal);
		xs_vec_add(vOrigin, vecPlaneNormal, vOrigin);

		set_entvar(moveEntity, var_origin, vOrigin);
		set_entvar(prowlerEntity, var_origin, vOrigin);
		set_entvar(prowlerEntity, var_velocity, Float:{0.1, 0.1, 0.1});
	}

	GetPosition(prowlerEntity, 0.0, 0.0, 0.0, vOrigin, vAngle, false, vAngle, false);
	GetPosition(prowlerEntity, 0.0, 0.0, -8.0, vAngle, vAngle, false, vAngle, false);

	engfunc(EngFunc_TraceHull, vOrigin, vAngle, IGNORE_MONSTERS, HULL_HEAD, prowlerEntity, 0); 

 	get_tr2(0, TR_flFraction, flFraction);
	if(flFraction != 1.0)
	{
		new Float:vecPlaneNormal[3]; get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);
		xs_vec_mul_scalar(vecPlaneNormal, 8.0, vecPlaneNormal);
		xs_vec_add(vOrigin, vecPlaneNormal, vOrigin);

		set_entvar(moveEntity, var_origin, vOrigin);
		set_entvar(prowlerEntity, var_origin, vOrigin);
		set_entvar(prowlerEntity, var_velocity, Float:{0.1, 0.1, 0.1});
	}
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


HookEnt(const clientIndex, const Float:vTargetOrigin[3], Float:fSpeed, bool:zSpeed)
{
	static Float:vOrigin[3];
	static Float:vVelocity[3];

	get_entvar(clientIndex, var_velocity, vVelocity);
	get_entvar(clientIndex, var_origin, vOrigin);

	static Float:fDistance; fDistance = get_distance_f(vOrigin, vTargetOrigin);
	static Float:fTime; fTime = fDistance / fSpeed;

	vVelocity[0] = (vTargetOrigin[0] - vOrigin[0]) / fTime;
	vVelocity[1] = (vTargetOrigin[1] - vOrigin[1]) / fTime;
	if(zSpeed) 
	{
		vVelocity[2] = (vTargetOrigin[2] - vOrigin[2]) / fTime;
	}

	set_entvar(clientIndex, var_velocity, vVelocity);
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


SpawnBlood(const Float:Origin[3], const iBody, const iScale, const Color)
{
	static Blood_Scale;
	switch (iBody)
	{
		case HIT_HEAD: Blood_Scale = iScale+8; // Eğer kafaya vurulmuşsa kan daha büyük çıkar.
		case HIT_CHEST, HIT_STOMACH: Blood_Scale = iScale+3;
		default: Blood_Scale = iScale;
	}

	engfunc(EngFunc_MessageBegin, MSG_PVS, SVC_TEMPENTITY, Origin);
	write_byte(TE_BLOODSPRITE);
	engfunc(EngFunc_WriteCoord, Origin[0]);
	engfunc(EngFunc_WriteCoord, Origin[1]);
	engfunc(EngFunc_WriteCoord, Origin[2]);
	write_short(g_iBloods[1]);
	write_short(g_iBloods[0]);
	write_byte(Color);
	write_byte(Blood_Scale);
	message_end();
}    


stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

stock Link_Shared()
{
	Array_playerCONNECTED = valo_array_connected();
}
