#if defined _valo_core_included
	#endinput
#endif
#define _valo_core_included

#include <amxmodx>

#define PREFIX "^1[^4INFIT^1] ^3»"

// entity flags for valo_entity_flag()
enum
{
	VFLAG_EYE = 0,
	VFLAG_PROWLER,
	VFLAG_DEADLOCK,
	VFLAG_DEADLOCKFX,
	VFLAG_RAZEBOMB,
	VFLAG_PERSIST		// survives owner death/respawn (raze bombs, placed deadlock barrier)
}

/* ---------------- player / round state ---------------- */
native valo_get_stage();
native valo_get_user_team(id);
native bool:valo_is_in_base(id);
native bool:valo_is_decaying(id);
native bool:valo_is_blind(id);
native bool:valo_is_barrier(ent);
native valo_get_user_cooldown(id);
native valo_set_user_cooldown(id, seconds);
native valo_get_user_agent(id);                       // -1 = none
native valo_set_user_agent(id, agent);
native valo_set_stage(stage);                         // sets the stage and fires valo_stage_changed
native valo_set_weapon_fast(id, bool:set);
native valo_set_default_fov(id, fov);
native bool:valo_is_fov_wide(id);
native valo_set_agent_body(agent, body);
native valo_get_current_weapon(id);
native valo_get_last_weapon(id);
native valo_set_last_weapon(id, ent);
native bool:valo_get_fast_draw(id);
native valo_set_fast_draw(id, bool:set);
native bool:valo_is_weapon_fast(id);
native valo_set_weapon_speed(id, Float:speed);
native valo_block_weapon_change(id, Float:seconds);
native bool:valo_can_switch_weapon(id);
native valo_block_player_anim(id, Float:seconds);
native bool:valo_is_anim_blocked(id);
native valo_player_fov(id, fov, bool:setDefault);
native valo_get_default_fov(id);
native valo_get_last_attacker(id);
native valo_set_revive_pending(id, bool:set);
native valo_set_muzzle_entities(ent1, ent2);

/* ---------------- effects / helpers ---------------- */
native valo_send_weapon_anim(id, sequence);
native valo_change_weaponlist(id, weaponEnt, const sprite[], bool:crosshair);
native valo_set_crosshair(id, const sprite[]);
native valo_send_audio(id, const sound[]);
native valo_blind_begin(id);
native valo_blind_end(id);
native valo_semiclip_begin(id);
native valo_semiclip_end(id);

native valo_entity_set_parent(parent, child);
native valo_entity_remove(ent, Float:delay = 0.0);
native valo_entity_remove_on_round(ent, bool:set = true);
native valo_entity_semiclip(ent, team);
native valo_entity_team_glow(ent, bool:set = true);
native valo_entity_mute(ent, bool:set = true);
native valo_entity_flag(ent, flag, bool:set = true);
native valo_entity_map(ent, bool:set = true);          // map entity: hidden when the viewer cannot see it
native valo_entity_remove_children_by_model(parent, const model[]);

native valo_create_model_sprite(owner, const model[], Float:origin[3], code, fadeOut, Float:thinkUpdate, Float:showTime, Float:frameRate, parent, Float:upParent, maxFrame, bool:loop, bool:solid);
native valo_create_view_sprite(id, const sprite[], attach, effects, Float:scale, Float:delay, Float:showTime, Float:framerate, Float:maxFrame, Float:think, bool:loop, parent, bool:removeDeploy);
native valo_register_deploy_entity(id, ent);
native valo_clear_deploy_sprites(id);
native valo_remove_hud_sprites(id);

// shared player lists (Array handles owned by valo_core)
native Array:valo_array_connected();
native Array:valo_array_alive();
native Array:valo_array_dead();
native Array:valo_array_attackers();
native Array:valo_array_defenders();
native Array:valo_array_item_origin();     // map item list (loaded by core from the map cfg)
native Array:valo_array_item_angley();
native Array:valo_array_item_type();
native Array:valo_array_item_boxdist();
native Array:valo_array_botfollow();

/* ---------------- forwards (implement as public in any plugin) ---------------- */
forward valo_round_new();
forward valo_round_start();
forward valo_stage_changed(stage);
forward valo_player_spawn_post(id);
forward valo_player_killed(victim, attacker, bool:headshot);
forward valo_player_team_changed(id);
forward valo_blind_ended(id);
