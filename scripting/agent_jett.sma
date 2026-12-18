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
new g_iBloods[2];
new Float:vJettDashVelocity[MAX_PLAYERS + 1][3];


#define COOLDOWN 10
new g_Agent = -1;

stock Precache_Res(const idx)
{
	if(contain(Skill_Resources[idx], ".mdl") >= 0 || contain(Skill_Resources[idx], ".spr") >= 0) precache_model(Skill_Resources[idx]);
	else if(contain(Skill_Resources[idx], ".wav") >= 0) precache_sound(Skill_Resources[idx]);
}

public plugin_init()
{
	register_plugin("Valorant TDM - Agent Jett", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
}

public plugin_precache()
{
	g_Agent = valo_register_agent("Jett", "valorant_jett4", "SKILL_DASH", "skill_dash", "v_jett_dash", "", "", COOLDOWN, 1, 242);
	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");
	Precache_Res(0);
	Precache_Res(1);
	Precache_Res(2);
	
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/jett/headshot1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/jett/headshot2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/jett/headshot3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/jett/headshot4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/jett/headshot5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/jett/headshot6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill7.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill8.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill9.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/jett/kill10.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/jett/3kill.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/jett/3kill2.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/jett/4kill.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/jett/4kill2.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/jett_bela1.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/jett_bela2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/jett/5kill.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/jett/almostwin.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/jett/almostwin2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/jett/death1.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/jett/death2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/jett/death3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/jett/pain1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/jett/pain2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/jett/pain3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/jett/head1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/jett/head2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/jett/head3.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/jett/heal1.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/jett/heal2.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/jett/heal3.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/jett/cantuse.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/jett/cantuse2.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/jett/ultready.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/jett/ultready2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/jett/dash1.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/jett/dash2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/jett/dash3.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/jett/win1.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/jett/win2.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/jett/win3.wav");
	valo_register_quote(g_Agent, QUOTE_SELECTED, "Jenessee_Valorant/agent/jett/selected.wav");
}

public plugin_cfg() { Link_Shared(); }

public valo_player_spawn_post(const clientIndex) { remove_task(clientIndex+TASK_PLAYER_DASH, 1); }
public valo_player_killed(victim, attacker, bool:headshot) { new clientIndex = victim; remove_task(clientIndex+TASK_PLAYER_DASH, 1); }
public client_disconnected(clientIndex) { remove_task(clientIndex+TASK_PLAYER_DASH, 1); }

public valo_skill_deploy(const clientIndex, const agent, const weaponEntity)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;

				cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
				
				valo_block_weapon_change(clientIndex, 0.7);

				valo_set_user_cooldown(clientIndex, COOLDOWN);
				valo_play_quote(clientIndex, QUOTE_SKILL1);
				rg_set_user_bpammo(clientIndex, get_member(weaponEntity, m_iId), 0);
				
				remove_task(clientIndex+TASK_PLAYER_DASH, 1);
				new param[1]; param[0] = clientIndex;
				set_task(0.3, "Task_Jett_Dash_End", clientIndex+TASK_PLAYER_DASH, param, sizeof(param));
				set_task(0.6, "Task_Jett_Dash_Remove", weaponEntity+TASK_WEAPON, params, sizeof(params));

				new jettAnimation = valo_create_model_sprite(clientIndex, Skill_Resources[2], Float:{0.0, 0.0, 0.0}, ORIENTED, 0, 0.0, 0.6, 1.0, clientIndex, 0.0, 0, false, false);
				set_entvar(clientIndex, var_effects, get_entvar(clientIndex, var_effects) | EF_NODRAW);
				set_entvar(jettAnimation, var_movetype, MOVETYPE_FLY);
				if(get_viewent(clientIndex) == clientIndex) set_entvar(jettAnimation, var_effects, 8192);

				set_entvar(jettAnimation, var_renderfx, get_entvar(clientIndex, var_renderfx));
				set_entvar(jettAnimation, var_rendermode, get_entvar(clientIndex, var_rendermode));
				set_entvar(jettAnimation, var_renderamt, get_entvar(clientIndex, var_renderamt));
				new colors[3];
				get_entvar(clientIndex, var_rendercolor, colors);
				set_entvar(jettAnimation, var_rendercolor, colors);
				set_entvar(jettAnimation, var_team, get_entvar(clientIndex, var_team));
				valo_entity_team_glow(jettAnimation, true);

				new Button = get_entvar(clientIndex, var_button), Float:vAngle[3];  
				get_entvar(clientIndex, var_v_angle, vAngle);
				vAngle[0] = 0.0;
				if(Button & IN_BACK)
				{
					vAngle[1] -= 180.0;

					rh_emit_sound(clientIndex, 0, CHAN_STATIC, Skill_Resources[0], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					valo_set_deploy_anim(3);
					valo_send_weapon_anim(clientIndex, 3); // Draw Animation
					
					if(Button & IN_MOVERIGHT) {
						vAngle[1] += 45.0;
						Play_Animation(jettAnimation, "jett_dash_right", 0.7);
					} else if(Button & IN_MOVELEFT) {
						vAngle[1] -= 45.0;
						Play_Animation(jettAnimation, "jett_dash_left", 0.7);
					} else Play_Animation(jettAnimation, "jett_dash_back", 0.7);
				} else {
					rh_emit_sound(clientIndex, 0, CHAN_STATIC, Skill_Resources[1], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					valo_set_deploy_anim(2);
					valo_send_weapon_anim(clientIndex, 2); 
					if(Button & IN_FORWARD)
					{
						if(Button & IN_MOVERIGHT) {
							vAngle[1] -= 45.0;
							Play_Animation(jettAnimation, "jett_dash_right", 0.7);
						} else if(Button & IN_MOVELEFT) {
							vAngle[1] += 45.0;
							Play_Animation(jettAnimation, "jett_dash_left", 0.7);
						} else Play_Animation(jettAnimation, "Jenessee", 0.7);
					} else {
						if(Button & IN_MOVERIGHT) {
							valo_set_deploy_anim(0);
							valo_send_weapon_anim(clientIndex, 0); 
							Play_Animation(jettAnimation, "jett_dash_right", 0.7);
							vAngle[1] -= 90.0;
						} else if(Button & IN_MOVELEFT) {
							valo_set_deploy_anim(1);
							valo_send_weapon_anim(clientIndex, 1); 
							Play_Animation(jettAnimation, "jett_dash_left", 0.7);
							vAngle[1] += 90.0;
						} else Play_Animation(jettAnimation, "Jenessee", 0.7);
					}
				}

				new Float:vTarget[3]; get_entvar(clientIndex, var_origin, vTarget);
				GetPosition(0, 100.0, 0.0, 0.0, vTarget, vAngle, true, vTarget, true);
				HookEnt(clientIndex, vTarget, 1000.0, true);

				vJettDashVelocity[clientIndex] = vAngle;

				RequestFrame("Think_Player_Dash", clientIndex);
			
	return PLUGIN_CONTINUE;
}

public valo_skill_button(const clientIndex, const agent, const weaponEntity, const Button)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;

	return PLUGIN_CONTINUE;
}




public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1)) remove_task(entityIndex+TASK_WEAPON);
}


public Task_Jett_Dash_Remove(params[], taskid)
{
	new weaponEntity = params[0];

	new clientIndex = get_entvar(weaponEntity, var_owner); 

	valo_set_fast_draw(clientIndex, true);
	set_entvar(clientIndex, var_effects, get_entvar(clientIndex, var_effects) & ~EF_NODRAW);
	ExecuteHamB(Ham_Weapon_RetireWeapon, weaponEntity);
	rg_remove_items_by_slot(clientIndex, GRENADE_SLOT);
	valo_set_last_weapon(clientIndex, NULLENT);

	new Float:vVelocity[3]; get_entvar(clientIndex, var_velocity, vVelocity);
	xs_vec_mul_scalar(vVelocity, 0.3, vVelocity);
	set_entvar(clientIndex, var_velocity, vVelocity);
}

public Task_Jett_Dash_End(params[], taskid)
{
	new clientIndex = params[0]; 

	remove_task(clientIndex+TASK_PLAYER_DASH, 1);
}

public Think_Player_Dash(const clientIndex)
{
	if(!task_exists(clientIndex+TASK_PLAYER_DASH, 1))
		return;

	new Float:vTarget[3]; get_entvar(clientIndex, var_origin, vTarget);
	GetPosition(0, 100.0, 0.0, 0.0, vTarget, vJettDashVelocity[clientIndex], true, vTarget, true);
	HookEnt(clientIndex, vTarget, 1000.0, true);
	RequestFrame("Think_Player_Dash", clientIndex);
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


stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

stock Link_Shared()
{
}
