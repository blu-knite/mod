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
const EntVars:var_bombtype = var_iuser2;
new laserBeam;
new bool:weaponRight[MAX_PLAYERS + 1];
new g_iBloods[2];
new bool:bRazeBomb[1366];


#define COOLDOWN 15
new g_Agent = -1;

stock Precache_Res(const idx)
{
	if(contain(Skill_Resources[idx], ".mdl") >= 0 || contain(Skill_Resources[idx], ".spr") >= 0) precache_model(Skill_Resources[idx]);
	else if(contain(Skill_Resources[idx], ".wav") >= 0) precache_sound(Skill_Resources[idx]);
}

public plugin_init()
{
	register_plugin("Valorant TDM - Agent Raze", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
}

public plugin_precache()
{
	g_Agent = valo_register_agent("Raze", "valorant_raze", "SKILL_BOMB", "skill_bomb", "v_raze_bomb", "p_raze_bomb", "", COOLDOWN, 260, 121);
	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");
	Precache_Res(4);
	Precache_Res(5);
	Precache_Res(6);
	Precache_Res(7);
	Precache_Res(8);
	Precache_Res(9);
	Precache_Res(10);
	Precache_Res(11);
	Precache_Res(12);
	Precache_Res(13);
	Precache_Res(17);
	laserBeam = precache_model("sprites/laserbeam.spr");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/raze/headshot1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/raze/headshot2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/raze/headshot3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/raze/headshot4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/raze/headshot5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL_HEADSHOT, "Jenessee_Valorant/agent/raze/headshot6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill1.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill2.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill3.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill4.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill5.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill6.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill7.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill8.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill9.wav");
	valo_register_quote(g_Agent, QUOTE_KILL, "Jenessee_Valorant/agent/raze/kill10.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/raze/3kill.wav");
	valo_register_quote(g_Agent, QUOTE_3KILL, "Jenessee_Valorant/agent/raze/3kill2.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/raze/4kill.wav");
	valo_register_quote(g_Agent, QUOTE_4KILL, "Jenessee_Valorant/agent/raze/4kill2.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/raze_bela1.wav");
	valo_register_quote(g_Agent, QUOTE_5KILL, "Jenessee_Valorant/announcer/raze_bela2.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/raze/5kill.wav");
	valo_register_quote(g_Agent, QUOTE_ACE, "Jenessee_Valorant/agent/raze/5kill2.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/raze/almostwin.wav");
	valo_register_quote(g_Agent, QUOTE_ALMOST_WIN, "Jenessee_Valorant/agent/raze/almostwin2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/raze/death1.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/raze/death2.wav");
	valo_register_quote(g_Agent, QUOTE_DEATH, "Jenessee_Valorant/agent/raze/death3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/raze/pain1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/raze/pain2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN, "Jenessee_Valorant/agent/raze/pain3.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/raze/head1.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/raze/head2.wav");
	valo_register_quote(g_Agent, QUOTE_PAIN_HEAD, "Jenessee_Valorant/agent/raze/head3.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/raze/heal1.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/raze/heal2.wav");
	valo_register_quote(g_Agent, QUOTE_HEALING, "Jenessee_Valorant/agent/raze/heal3.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/raze/cantuse.wav");
	valo_register_quote(g_Agent, QUOTE_CANTUSE, "Jenessee_Valorant/agent/raze/cantuse2.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/raze/ultready.wav");
	valo_register_quote(g_Agent, QUOTE_ULTREADY, "Jenessee_Valorant/agent/raze/ultready2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/raze/bomb_throw.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/raze/bomb_throw2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL1, "Jenessee_Valorant/agent/raze/bomb_throw3.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill1.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill2.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill3.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill4.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill5.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill6.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill7.wav");
	valo_register_quote(g_Agent, QUOTE_SKILL2, "Jenessee_Valorant/agent/raze/bomb_kill8.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/raze/win1.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/raze/win2.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/raze/win3.wav");
	valo_register_quote(g_Agent, QUOTE_WIN, "Jenessee_Valorant/agent/raze/win4.wav");
	valo_register_quote(g_Agent, QUOTE_SELECTED, "Jenessee_Valorant/agent/raze/selected.wav");
}

public plugin_cfg() { Link_Shared(); }

public valo_player_spawn_post(const clientIndex) {  }
public valo_player_killed(victim, attacker, bool:headshot) { new clientIndex = victim;  }
public client_disconnected(clientIndex) {  }

public valo_skill_deploy(const clientIndex, const agent, const weaponEntity)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;

				valo_set_deploy_anim(3);

				valo_skill_set_apply(weaponEntity, 0.6);
				valo_skill_set_idle(weaponEntity, 4.5);
			
	return PLUGIN_CONTINUE;
}

public valo_skill_button(const clientIndex, const agent, const weaponEntity, const Button)
{
	if(agent != g_Agent) return PLUGIN_CONTINUE;
	new params[1]; params[0] = weaponEntity;
	if(Button & IN_ATTACK)
	{

				set_member(clientIndex, m_flNextAttack, -1.0);
				weaponRight[clientIndex] = false;
				ExecuteHamB(Ham_Weapon_PrimaryAttack, weaponEntity);
				set_pdata_float(weaponEntity, 48, 0.0, 4);
				return PLUGIN_HANDLED;
			
	}
	if(Button & IN_ATTACK2)
	{

			set_member(clientIndex, m_flNextAttack, -1.0);
			weaponRight[clientIndex] = true;
			
			ExecuteHamB(Ham_Weapon_PrimaryAttack, weaponEntity);
			set_pdata_float(weaponEntity, 48, 0.0, 4);
			return PLUGIN_HANDLED;
		
	}
	return PLUGIN_CONTINUE;
}

public valo_skill_thrown(const clientIndex, const agent, const grenadeEntity, Float:vecVelocity[3])
{
	if(agent != g_Agent) return;

	

	new weaponEntity = valo_get_current_weapon(clientIndex);
	if(weaponEntity != NULLENT && !is_nullent(weaponEntity) && !get_entvar(weaponEntity, var_impulse))
	{
		valo_play_quote(clientIndex, QUOTE_SKILL1);
		remove_task(weaponEntity+TASK_WEAPON);
		valo_block_weapon_change(clientIndex, 0.8);
		valo_set_user_cooldown(clientIndex, COOLDOWN);
		rg_set_user_bpammo(clientIndex, get_member(weaponEntity, m_iId), 0);
		new params[1]; params[0] = weaponEntity;
		set_task(0.5, "Task_Raze_Bomb_Remove", weaponEntity+TASK_WEAPON, params, sizeof(params));
	}

	xs_vec_mul_scalar(vecVelocity, weaponRight[clientIndex] ? 0.55 : 1.2, vecVelocity);
	set_entvar(grenadeEntity, var_velocity, vecVelocity);
	set_entvar(grenadeEntity, var_team, get_entvar(clientIndex, var_team));
	if(!weaponRight[clientIndex])
	{
		RequestFrame("Frame_Raze_Bomb_Animation", clientIndex);
	}

	valo_entity_mute(grenadeEntity, true);
	valo_entity_team_glow(grenadeEntity, true);
	bRazeBomb[grenadeEntity] = true;
		valo_entity_flag(grenadeEntity, VFLAG_RAZEBOMB, true);
		valo_entity_flag(grenadeEntity, VFLAG_PERSIST, true);

	rh_emit_sound(grenadeEntity, 0, CHAN_ITEM, Skill_Resources[5], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);

	new Float:dmgtime; get_entvar(grenadeEntity, var_dmgtime, dmgtime);
	set_entvar(grenadeEntity, var_dmgtime, dmgtime + 0.5);

	set_entvar(grenadeEntity, var_fuser2, get_gametime() + 0.1);
	set_entvar(grenadeEntity, var_netname, fmt("%L", LANG_PLAYER, "SKILL_BOMB"));

	engfunc(EngFunc_SetModel, grenadeEntity, Skill_Resources[4]);
	set_entvar(grenadeEntity, var_avelocity, Float:{0.0, 600.0, 200.0});
	set_entvar(grenadeEntity, var_bombtype, AGENT_RAZE);

	valo_entity_set_parent(clientIndex, grenadeEntity);
	valo_entity_remove_on_round(grenadeEntity, true);

}


public valo_grenade_think(entityIndex, agent)
{
	if(agent != g_Agent || is_nullent(entityIndex)) return PLUGIN_CONTINUE;


	if(get_entvar(entityIndex, var_flags) & FL_ONGROUND)
	{
		set_entvar(entityIndex, var_avelocity, Float:{0.0, 0.0, 0.0});
		set_entvar(entityIndex, var_angles, Float:{0.0, 0.0, 0.0});
		set_entvar(entityIndex, var_sequence, 0);
	} else {
		set_entvar(entityIndex, var_animtime, get_gametime());
		set_entvar(entityIndex, var_framerate, 5.0);
		set_entvar(entityIndex, var_sequence, 1);
	}

	static Float:dmgtime; get_entvar(entityIndex, var_dmgtime, dmgtime);
	if((dmgtime - 0.5) <= get_gametime())
	{
		if(get_entvar(entityIndex, var_fuser1) <= get_gametime())
		{
			new Float:vOrigin[3]; GetBonePosition(entityIndex, 0, vOrigin, Float:{0.0, 0.0, 0.0});
			
			message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
			write_byte(TE_SPARKS);
			write_coord_f(vOrigin[0]);
			write_coord_f(vOrigin[1]);
			write_coord_f(vOrigin[2]);
			message_end();

			set_entvar(entityIndex, var_fuser1, get_gametime() + 0.1);
		}

		if(!get_entvar(entityIndex, var_iuser4))
		{
			set_entvar(entityIndex, var_iuser4, 1);
			rh_emit_sound(entityIndex, 0, CHAN_ITEM, Skill_Resources[6], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
	}

	if(get_entvar(entityIndex, var_fuser2) <= get_gametime())
	{
		message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
		write_byte(TE_BEAMFOLLOW);
		write_short(entityIndex | 0x1000);
		write_short(laserBeam);
		write_byte(15); // life
		write_byte(1);
		write_byte(155);
		write_byte(0);
		write_byte(255);
		write_byte(90);
		message_end();

		set_entvar(entityIndex, var_fuser2, get_gametime() + 9999.0);
	}

	if(dmgtime > get_gametime())
		return PLUGIN_CONTINUE

	new clientIndex = get_entvar(entityIndex, var_owner);
	new Float:vOrigin[3], Float:vTarget[3]; get_entvar(entityIndex, var_origin, vOrigin);
	rh_emit_sound(entityIndex, 0, CHAN_STATIC, Skill_Resources[7], 1.0, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	vOrigin[2] += 1.0;
	for(new index = 0, bombEntity; index < 4; index++)
	{
		vTarget = vOrigin;
		bombEntity = Create_RazeBomb(vOrigin, clientIndex, entityIndex);
		if(bombEntity != NULLENT)
		{
			switch(index)
			{
				case 0: vTarget[0] -= 60.0;
				case 1: vTarget[0] += 60.0;
				case 2: vTarget[1] -= 60.0;
				case 3: vTarget[1] += 60.0;
			}

			HookEnt(bombEntity, vTarget, 60.0, false);
			get_entvar(bombEntity, var_velocity, vTarget);
			vTarget[2] = 300.0;
			set_entvar(bombEntity, var_velocity, vTarget);
		}
	}
	
	set_entvar(entityIndex, var_effects, get_entvar(entityIndex, var_effects) | EF_NODRAW);

	vOrigin[2] += 40.0;
	rg_dmg_radius(vOrigin, entityIndex, clientIndex, 250.0, 200.0, 0, DMG_CLUB);
	valo_create_model_sprite(clientIndex, Skill_Resources[8], vOrigin, VP_PARALLEL, 0, 0.03, 0.0, 0.0, 0, 0.0, 41, false, false);
	valo_entity_remove(entityIndex, 3.0);
	return PLUGIN_HANDLED;

	return PLUGIN_CONTINUE;
}



public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1)) remove_task(entityIndex+TASK_WEAPON);
	if(task_exists(entityIndex+TASK_BOMB, 1)) remove_task(entityIndex+TASK_BOMB);
	if(bRazeBomb[entityIndex]) bRazeBomb[entityIndex] = false;
}


public Frame_Raze_Bomb_Animation(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;
	if(valo_get_current_weapon(clientIndex) == NULLENT)
		return;
	if(get_entvar(valo_get_current_weapon(clientIndex), var_impulse) != 0)
		return;

	valo_send_weapon_anim(clientIndex, 1); 
}

Create_RazeBomb(Float:vOrigin[3], const clientIndex, const grenadeEntity)
{
	new bombEntity = rg_create_entity("info_target");
	if(!is_nullent(bombEntity))
	{
		set_entvar(bombEntity, var_movetype, MOVETYPE_PUSHSTEP);
		set_entvar(bombEntity, var_solid, SOLID_TRIGGER);

		set_entvar(bombEntity, var_origin, vOrigin);
		set_entvar(bombEntity, var_team, get_entvar(clientIndex, var_team));
		set_entvar(bombEntity, var_owner, clientIndex);
		set_entvar(bombEntity, var_iuser1, grenadeEntity);

		engfunc(EngFunc_SetModel, bombEntity, Skill_Resources[17]);

		remove_task(bombEntity+TASK_BOMB, 1);
		new params[1]; params[0] = bombEntity;
		set_task(0.7, "Task_Bomb2_Sounds", bombEntity+TASK_BOMB, params, sizeof(params));
		set_task(1.0, "Task_Bomb2_Ready", bombEntity+TASK_BOMB, params, sizeof(params));
		set_task(random_float(1.3, 1.6), "Task_Bomb2_Explosion", bombEntity+TASK_BOMB, params, sizeof(params));

		new Float:vAngle[3];
		vAngle[1] = random_float(0.0, 360.0);
		set_entvar(bombEntity, var_angles, vAngle);

		set_entvar(bombEntity, var_avelocity, Float:{0.0, 600.0, 200.0});
		set_entvar(bombEntity, var_animtime, get_gametime());
		set_entvar(bombEntity, var_framerate, 2.0);
		set_entvar(bombEntity, var_sequence, random_num(2, 5));
		set_entvar(bombEntity, var_frame, 0.0);

		set_entvar(bombEntity, var_netname, fmt("%L", LANG_PLAYER, "SKILL_BOMB"));

		static Float:vMins[3] = {-1.0, -1.0, 0.0};
		static Float:vMaxs[3] = {1.0, 1.0, 1.0};
		engfunc(EngFunc_SetSize, bombEntity, vMins, vMaxs);
		set_entvar(bombEntity, var_mins, vMins); 
		set_entvar(bombEntity, var_maxs, vMaxs); 
		set_entvar(bombEntity, var_absmin, vMins);
		set_entvar(bombEntity, var_absmax, vMaxs);

		valo_entity_remove_on_round(bombEntity, true);
		valo_entity_set_parent(clientIndex, bombEntity);

		message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
		write_byte(TE_BEAMFOLLOW);
		write_short(bombEntity | 0x1000);
		write_short(laserBeam);
		write_byte(15); // life
		write_byte(1);
		write_byte(155);
		write_byte(0);
		write_byte(255);
		write_byte(90);
		message_end();	

		rh_emit_sound(bombEntity, 0, CHAN_ITEM, Skill_Resources[9], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);

		valo_entity_mute(bombEntity, true);
		valo_entity_team_glow(bombEntity, true);
		bRazeBomb[bombEntity] = true;
		valo_entity_flag(bombEntity, VFLAG_RAZEBOMB, true);
		valo_entity_flag(bombEntity, VFLAG_PERSIST, true);

		SetThink(bombEntity, "Think_Bomb_OnGround");
		set_entvar(bombEntity, var_nextthink, get_gametime());
		return bombEntity;
	}

	return NULLENT;
}

public Think_Bomb_OnGround(const bombEntity)
{
	if(get_entvar(bombEntity, var_flags) & FL_ONGROUND)
	{
		set_entvar(bombEntity, var_avelocity, Float:{0.0, 0.0, 0.0});
		set_entvar(bombEntity, var_animtime, get_gametime());
		set_entvar(bombEntity, var_framerate, 1.0);
		set_entvar(bombEntity, var_sequence, 0);
		set_entvar(bombEntity, var_frame, 0.0);
		new Float:vAngles[3]; get_entvar(bombEntity, var_angles, vAngles);
		vAngles[0] = 0.0;
		set_entvar(bombEntity, var_angles, vAngles);
		return;
	}
	set_entvar(bombEntity, var_nextthink, get_gametime());
}

public Task_Bomb2_Sounds(params[], taskid)
{
	new bombEntity = params[0];

	rh_emit_sound(bombEntity, 0, CHAN_ITEM, Skill_Resources[9], 1.0, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	new param[1]; param[0] = bombEntity;
	set_task(0.7, "Task_Bomb2_Sounds", bombEntity+TASK_BOMB, param, sizeof(param));
}

public Task_Bomb2_Ready(params[], taskid)
{
	new bombEntity = params[0];
	
	new Float:vOrigin[3]; GetBonePosition(bombEntity, 0, vOrigin, Float:{0.0, 0.0, 0.0});
	message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
	write_byte(TE_SPARKS);
	write_coord_f(vOrigin[0]);
	write_coord_f(vOrigin[1]);
	write_coord_f(vOrigin[2]);
	message_end();

	new param[1]; param[0] = bombEntity;
	set_task(0.1, "Task_Bomb2_Ready", bombEntity+TASK_BOMB, param, sizeof(param));
}

public Task_Bomb2_Explosion(params[], taskid)
{
	new bombEntity = params[0];
	
	new Float:vOrigin[3]; get_entvar(bombEntity, var_origin, vOrigin);
	rh_emit_sound(bombEntity, 0, CHAN_STATIC, Skill_Resources[random_num(10, 12)], 0.6, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	new clientIndex = get_entvar(bombEntity, var_owner);
	vOrigin[2] += 36.0;
	rg_dmg_radius(vOrigin, get_entvar(bombEntity, var_iuser1), clientIndex, 120.0, 150.0, 0, DMG_CLUB);
	valo_create_model_sprite(clientIndex, Skill_Resources[13], vOrigin, VP_PARALLEL, 0, 0.03, 0.0, 0.0, 0, 0.0, 26, false, false);
	valo_entity_remove(bombEntity, 0.0);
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


stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

stock Link_Shared()
{
}
