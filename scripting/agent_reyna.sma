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
native is_in_viewcone(entity, const Float:origin[3], use3d = 0);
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
new Array:Array_playerALIVE;
new Array:Array_playerCONNECTED;
new bEyeEntity[1366];
new bool:bSeeEye[MAX_PLAYERS+1];
new g_iBloods[2];


#define COOLDOWN 18
new g_Agent = -1;

stock Precache_Res(const idx)
{
	if(contain(Skill_Resources[idx], ".mdl") >= 0 || contain(Skill_Resources[idx], ".spr") >= 0) precache_model(Skill_Resources[idx]);
	else if(contain(Skill_Resources[idx], ".wav") >= 0) precache_sound(Skill_Resources[idx]);
}

public plugin_init()
{
	register_plugin("Valorant TDM - Agent Reyna", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
	RegisterHam(Ham_TraceAttack, "env_sprite", "Eye_TraceAttack");
	RegisterHam(Ham_TraceAttack, "info_target", "Eye_TraceAttack");
}

public plugin_precache()
{
	g_Agent = valo_register_agent("Reyna", "valorant_reyna", "SKILL_LEER", "skill_leer", "v_reyna_leer", "", "", COOLDOWN, 260, 0);
	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");
	Precache_Res(14);
	Precache_Res(15);
	Precache_Res(16);
	Precache_Res(19);
	Precache_Res(20);
	Precache_Res(21);
	Precache_Res(22);
	Precache_Res(23);
	Precache_Res(24);
	Precache_Res(25);
	Precache_Res(26);
	Precache_Res(27);
	Precache_Res(38);
	Precache_Res(39);
	
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/reyna/headshot7.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill7.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill8.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill9.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill10.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill11.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/reyna/kill12.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/reyna/3kill.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/reyna/3kill2.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/reyna/4kill.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/reyna/4kill2.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/reyna_bela1.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/reyna_bela2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/reyna/5kill.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/reyna/5kill2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/reyna/5kill3.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/reyna/5kill4.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/reyna/5kill5.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/reyna/almostwin.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/reyna/almostwin2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/reyna/death1.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/reyna/death2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/reyna/death3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/reyna/pain1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/reyna/pain2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/reyna/pain3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/reyna/head1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/reyna/head2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/reyna/head3.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/reyna/heal1.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/reyna/heal2.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/reyna/heal3.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/reyna/cantuse.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/reyna/cantuse2.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/reyna/ultready.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/reyna/ultready2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/reyna/leer_throw1.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/reyna/leer_throw2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/reyna/leer_throw3.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/reyna/leer_throw4.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/reyna/win1.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/reyna/win2.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/reyna/win3.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/reyna/win4.wav");
	valo_register_quote(g_Agent, QUOTE_SELECTED, "Jenessee_Valorant/agent/reyna/selected.wav");
}

public plugin_cfg() { Link_Shared(); }

public valo_player_spawn_post(const clientIndex) { remove_task(clientIndex+TASK_LEERBLIND, 1);
	bSeeEye[clientIndex] = false; }
public valo_player_killed(victim, attacker, bool:headshot) { new clientIndex = victim; remove_task(clientIndex+TASK_LEERBLIND, 1);
	bSeeEye[clientIndex] = false; }
public client_disconnected(clientIndex) { remove_task(clientIndex+TASK_LEERBLIND, 1);
	bSeeEye[clientIndex] = false; }

public valo_skill_deploy(const clientIndex, const agent, const weaponEntity)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;

				valo_set_deploy_anim(0);
				
				valo_create_view_sprite(clientIndex, Skill_Resources[15], 1, 0, 0.035, 0.6, 0.0, 1.0, 11.0, 0.06, true, clientIndex, true);
				valo_create_view_sprite(clientIndex, Skill_Resources[14], 2, 4096, 0.2, 0.0, 0.0, 1.0, 12.0, 0.1, false, clientIndex, true);
				
				new helperEntity = valo_create_model_sprite(clientIndex, Skill_Resources[16], Float:{0.0, 0.0, 0.0}, ORIENTED, 0, 0.0, 0.0, 20.0, 0, 0.0, 0, false, false);
				if(helperEntity != NULLENT)
				{
					set_entvar(helperEntity, var_effects, EF_FORCEVISIBILITY | EF_OWNER_VISIBILITY);
					set_entvar(helperEntity, var_body, 1);
					bSeeEye[clientIndex] = false;
					Think_Leer_Helper(helperEntity);
					SetThink(helperEntity, "Think_Leer_Helper");
					set_entvar(helperEntity, var_nextthink, get_gametime());

					valo_register_deploy_entity(clientIndex, helperEntity);
				}
				valo_skill_set_apply(weaponEntity, 0.5);
				valo_skill_set_idle(weaponEntity, 0.8);
			
	return PLUGIN_CONTINUE;
}

public valo_skill_button(const clientIndex, const agent, const weaponEntity, const Button)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;
	if(!(Button & IN_ATTACK)) return PLUGIN_CONTINUE;

				valo_clear_deploy_sprites(clientIndex);
	
				valo_play_quote(clientIndex, QUOTE_SKILL1);
				Create_Reyna_Leer(clientIndex);
				remove_task(weaponEntity+TASK_WEAPON);
				valo_send_weapon_anim(clientIndex, 2); 
				valo_block_weapon_change(clientIndex, 0.8);
				valo_set_user_cooldown(clientIndex, COOLDOWN);
				rg_set_user_bpammo(clientIndex, get_member(weaponEntity, m_iId), 0);
				set_task(0.7, "Task_Raze_Bomb_Remove", weaponEntity+TASK_WEAPON, params, sizeof(params));
				rg_set_animation(clientIndex, PLAYER_ATTACK1);
				return PLUGIN_HANDLED;
			
	return PLUGIN_CONTINUE;
}




public Task_UnBlind(params[], taskid)
{
	new clientIndex = params[0];
	if(!valo_is_blind(clientIndex)) return;
	valo_blind_end(clientIndex);
}

public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1)) remove_task(entityIndex+TASK_WEAPON);
	if(task_exists(entityIndex+TASK_VIEWSPRITE, 1)) remove_task(entityIndex+TASK_VIEWSPRITE);

	if(bEyeEntity[entityIndex])
	{
		new Float:vEyeOrigin[3]; get_entvar(entityIndex, var_origin, vEyeOrigin);
		valo_create_model_sprite(0, Skill_Resources[27], vEyeOrigin, VP_PARALLEL, 0, 0.04, 0.0, 0.0, 0, 0.0, 11, false, false);
		rh_emit_sound(entityIndex, 0, CHAN_NETWORKVOICE_END, Skill_Resources[26], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		bEyeEntity[entityIndex] = false;
	}
}

public Eye_TraceAttack(const clientIndex, const attackerIndex, Float:fDamage, const Float:vDirection[3], const iTracehandle, const iDamageType)
{
	if(clientIndex <= MAX_PLAYERS || is_nullent(clientIndex) || !bEyeEntity[clientIndex]) return HAM_IGNORED;

			if(get_entvar(clientIndex, var_team) != get_entvar(attackerIndex, var_team))
			{
				rh_emit_sound(clientIndex, attackerIndex, 499, Skill_Resources[38], 0.8, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);

				new Float:vecEnd[3]; get_entvar(clientIndex, var_origin, vecEnd);
				SpawnBlood(vecEnd, HIT_HEAD, 7, 144);
			}
		
	return HAM_IGNORED;
}


public Eye_Blind_Enemies(eyeEntity)
{
	if(is_nullent(eyeEntity))
		return;
	if(get_entvar(eyeEntity, var_flags) & FL_KILLME)
		return;

	new params[1]; 
	static Float:vOrigin[3]; get_entvar(eyeEntity, var_origin, vOrigin);
	for(new arrayIndex = ArraySize(Array_playerALIVE)-1, playerIndex, viewEntity; arrayIndex >= 0; arrayIndex--)
	{
		playerIndex = ArrayGetCell(Array_playerALIVE, arrayIndex);
		if(valo_is_in_base(playerIndex))
			continue;
		viewEntity = get_viewent(playerIndex);
		viewEntity = viewEntity == -1 ? playerIndex : viewEntity;
		if(get_entvar(playerIndex, var_team) == get_entvar(eyeEntity, var_team))
			continue;
		if(!CanSee2(viewEntity, eyeEntity))
			continue;
		if(viewEntity > MAX_PLAYERS)
		{
			if(!DistanceEntityAngles(viewEntity, eyeEntity, 90.0))
				continue;
		} else {
			if(!is_in_viewcone(viewEntity, vOrigin, 1))
				continue;
		}

		if(!valo_is_blind(playerIndex)) valo_blind_begin(playerIndex);

		if(is_user_bot(playerIndex))
		{
			set_entvar(playerIndex, var_maxspeed, 0.1);
		}

		remove_task(playerIndex+TASK_LEERBLIND, 1);
		params[0] = playerIndex;	
		set_task(0.1, "Task_UnBlind", playerIndex+TASK_LEERBLIND, params, sizeof(params));
	}

	RequestFrame("Eye_Blind_Enemies", eyeEntity); 
}

public Think_Leer_Helper(const entityIndex)
{
	new parentIndex = get_entvar(entityIndex, var_owner);

	static Float:vParentOrigin[3], Float:vParentPosition[3], Float:vParentAngles[3]; 
	get_entvar(parentIndex, var_v_angle, vParentAngles);
	GetPosition(parentIndex, 20.0, 8.0, 0.0, vParentOrigin, vParentAngles, true, Float:{0.0, 0.0, 0.0}, false);
	GetPosition(parentIndex, 350.0, 0.0, 0.0, vParentPosition, vParentAngles, true, Float:{0.0, 0.0, 0.0}, false);
	vParentAngles[1] -= 90.0;
	set_entvar(entityIndex, var_angles, vParentAngles);
	
	if(vParentAngles[0] <= 25.0)
	{
		engfunc(EngFunc_TraceHull, vParentPosition, vParentPosition, IGNORE_MONSTERS, HULL_HEAD, parentIndex, 0); 
		if(!get_tr2(0, TR_AllSolid))
		{
			set_entvar(entityIndex, var_velocity, {0.1, 0.1, 0.1});
			set_entvar(entityIndex, var_origin, vParentPosition);
			bSeeEye[parentIndex] = false;
			set_entvar(entityIndex, var_nextthink, get_gametime());
			return;
		}
	}

	engfunc(EngFunc_TraceHull, vParentOrigin, vParentPosition, IGNORE_MONSTERS, HULL_POINT, parentIndex, 0); 
	new Float:flFraction; get_tr2(0, TR_flFraction, flFraction);
	if(flFraction != 1.0)
	{
		get_tr2(0, TR_vecEndPos, vParentPosition);	

		static Float:vecPlaneNormal[3]; get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);
		xs_vec_mul_scalar(vecPlaneNormal, 25.0, vecPlaneNormal);
		xs_vec_add(vParentPosition, vecPlaneNormal, vParentPosition);
	}

	set_entvar(entityIndex, var_velocity, {0.1, 0.1, 0.1});
	set_entvar(entityIndex, var_origin, vParentPosition);
	bSeeEye[parentIndex] = true;
	set_entvar(entityIndex, var_nextthink, get_gametime());
}

public Create_Reyna_Leer(const clientIndex)
{
	new eyeEntity = rg_create_entity("info_target");
	if (!is_nullent((eyeEntity)))
	{
		engfunc(EngFunc_SetModel, eyeEntity, Skill_Resources[21]);  

		set_entvar(eyeEntity, var_rendermode, kRenderTransAdd);   
		set_entvar(eyeEntity, var_renderamt, 255.0);   

		set_entvar(eyeEntity, var_owner, clientIndex);
		if(!bSeeEye[clientIndex])
		{
			set_entvar(eyeEntity, var_movetype, MOVETYPE_NOCLIP);
		} else {
			set_entvar(eyeEntity, var_movetype, MOVETYPE_FLY);
			SetTouch(eyeEntity, "Touch_Eye");
		}
		set_entvar(eyeEntity, var_solid, SOLID_TRIGGER); 

		set_entvar(eyeEntity, var_animtime, get_gametime());
		set_entvar(eyeEntity, var_frame, 0.0);
		set_entvar(eyeEntity, var_framerate, 20.0);
		set_entvar(eyeEntity, var_sequence, 0);
		set_entvar(eyeEntity, var_body, 1);

		set_entvar(eyeEntity, var_team, get_entvar(clientIndex, var_team));

		new Float:vOrigin[3]; GetPosition(clientIndex, 20.0, 8.0, 0.0, vOrigin, Float:{0.0, 0.0, 0.0}, false, Float:{0.0, 0.0, 0.0}, false);
		set_entvar(eyeEntity, var_origin, vOrigin);

		set_entvar(eyeEntity, var_mins, Float:{ -1.0, -1.0, -1.0 }); 
		set_entvar(eyeEntity, var_maxs, Float:{ 1.0, 1.0, 1.0 }); 

		valo_entity_remove_on_round(eyeEntity, true);

		GetPosition(clientIndex, 1000.0, 0.0, 0.0, vOrigin, Float:{0.0, 0.0, 0.0}, false, Float:{0.0, 0.0, 0.0}, false);
		HookEnt(eyeEntity, vOrigin, 1000.0, true);

		SetThink(eyeEntity, "Think_Eye_Delay");
		set_entvar(eyeEntity, var_nextthink, get_gametime() + 0.35);

		for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
		{
			playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
			if(valo_get_user_team(playerIndex) != valo_get_user_team(clientIndex))
			{
				rh_emit_sound(eyeEntity, playerIndex, CHAN_NETWORKVOICE_END, Skill_Resources[23], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			} else {
				rh_emit_sound(eyeEntity, playerIndex, CHAN_NETWORKVOICE_END, Skill_Resources[22], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}
		}
	} 
}

public Think_Eye_Delay(const eyeEntity)
{
	new Float:vEyeOrigin[3], Float:vVelocity[3], Float:vAngle[3], Float:vForward[3]; get_entvar(eyeEntity, var_origin, vEyeOrigin), get_entvar(eyeEntity, var_velocity, vVelocity);
	vector_to_angle(vVelocity, vAngle);
	vAngle[0] *= -1.0;
	angle_vector(vAngle, ANGLEVECTOR_FORWARD, vForward);

	vVelocity[0] = vEyeOrigin[0] + vForward[0] * 25.0;
	vVelocity[1] = vEyeOrigin[1] + vForward[1] * 25.0;
	vVelocity[2] = vEyeOrigin[2] + vForward[2] * 25.0;

	engfunc(EngFunc_TraceLine, vEyeOrigin, vVelocity, IGNORE_MONSTERS, eyeEntity, 0); 
	new Float:flFraction; get_tr2(0, TR_flFraction, flFraction);
	if(flFraction != 1.0)
	{
		static Float:vecPlaneNormal[3]; get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);
		xs_vec_mul_scalar(vecPlaneNormal, 33.0, vecPlaneNormal);
		xs_vec_add(vEyeOrigin, vecPlaneNormal, vEyeOrigin);
	}

	new clientIndex = get_entvar(eyeEntity, var_owner);
	new eyeStartEntity = valo_create_view_sprite(clientIndex, Skill_Resources[14], 0, 0, 0.3, 0.0, 0.0, 1.0, 12.0, 0.075, false, 0, false);
	if(eyeStartEntity != NULLENT)
	{
		set_entvar(eyeStartEntity, var_origin, vEyeOrigin);

		for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
		{
			playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
			if(valo_get_user_team(playerIndex) != valo_get_user_team(clientIndex))
			{
				rh_emit_sound(eyeEntity, playerIndex, CHAN_NETWORKVOICE_END, Skill_Resources[25], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			} else {
				rh_emit_sound(eyeEntity, playerIndex, CHAN_NETWORKVOICE_END, Skill_Resources[24], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			}
		}
		new params[1]; params[0] = eyeStartEntity;
		set_task(0.4, "Task_Eye_Loop", eyeStartEntity+TASK_VIEWSPRITE, params, sizeof(params));
	}

	set_entvar(eyeEntity, var_flags, FL_KILLME);
}

public Touch_Eye(const eyeEntity, const victimIndex)
{
	if(is_user_alive(victimIndex))
		return;

	SetTouch(eyeEntity, "");
	Think_Eye_Delay(eyeEntity);
}

public Task_Eye_Loop(params[], taskid)
{
	new eyeStartEntity = params[0];

	new Float:vEyeOrigin[3]; get_entvar(eyeStartEntity, var_origin, vEyeOrigin);
	new clientIndex = get_entvar(eyeStartEntity, var_owner);
	new eyeLoopEntity = valo_create_view_sprite(clientIndex, Skill_Resources[15], 0, 0, 0.3, 0.0, 2.0, 1.0, 11.0, 0.085, true, 0, false);
	if((eyeLoopEntity) != NULLENT)
	{
		set_entvar(eyeLoopEntity, var_origin, vEyeOrigin);

		set_entvar(eyeLoopEntity, var_solid, SOLID_BBOX);
		set_entvar(eyeLoopEntity, var_movetype, MOVETYPE_NOCLIP);
		set_entvar(eyeLoopEntity, var_takedamage, DAMAGE_YES);
		set_entvar(eyeLoopEntity, var_health, 100.0);
		set_entvar(eyeLoopEntity, var_team, get_entvar(clientIndex, var_team));

		bEyeEntity[eyeLoopEntity] = true;
		valo_entity_flag(eyeLoopEntity, VFLAG_EYE, true);	

		static Float:Mins[3] = { -15.0, -15.0, -10.0 }; 
		static Float:Maxs[3] = { 15.0, 15.0, 10.0 };

		engfunc(EngFunc_SetSize, eyeLoopEntity, Mins, Maxs);
		set_entvar(eyeLoopEntity, var_mins, Mins); 
		set_entvar(eyeLoopEntity, var_maxs, Maxs); 
		set_entvar(eyeLoopEntity, var_absmin, Mins);
		set_entvar(eyeLoopEntity, var_absmax, Maxs);

		valo_entity_remove_on_round(eyeLoopEntity, true);

		valo_entity_semiclip(eyeLoopEntity, TEAM_ATTACKERS);
		valo_entity_semiclip(eyeLoopEntity, TEAM_DEFENDERS);

		RequestFrame("Eye_Blind_Enemies", eyeLoopEntity); 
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

bool:DistanceEntityAngles(const Entity, const iTarget, const Float:ViewDis)
{
	static Float:Origin[3]; get_entvar(Entity, var_origin, Origin);
	static Float:Angles[3]; get_entvar(Entity, Entity > MAX_PLAYERS ? var_angles : var_v_angle, Angles);
	static Float:Target[3]; get_entvar(iTarget, var_origin, Target);
	static Float:X; X = Target[0] - Origin[0];
	static Float:Y; Y = Target[1] - Origin[1];
	static Float:Radians; Radians = floatatan2(Y, X, radian);
	static Float:GoalAngles[3]; GoalAngles[1] = Radians * (180 / 3.14);
    	
	static Float:Distance; Distance = 180.0 - floatabs(floatabs(GoalAngles[1] - Angles[1]) - 180.0);
	if(Distance <= (ViewDis*0.5)) return true;
	return false;
}   


bool:CanSee2(const clientIndex, const targetIndex)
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

	engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0);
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
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}
			else
			{
				targetOrig = targetBaseOrig;
				targetOrig[2] -= 17.0;
				engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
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
	Array_playerALIVE = valo_array_alive();
	Array_playerCONNECTED = valo_array_connected();
}
