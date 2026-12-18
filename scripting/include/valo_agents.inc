#if defined _valo_agents_included
	#endinput
#endif
#define _valo_agents_included

#include <valo_core>

// built-in agent ids == plugins.ini load order of the agent_* plugins
enum { AGENT_JETT = 0, AGENT_REYNA, AGENT_RAZE, AGENT_FADE, AGENT_DEADLOCK }

enum
{
	QUOTE_KILL_HEADSHOT = 0, QUOTE_KILL, QUOTE_3KILL, QUOTE_4KILL, QUOTE_5KILL, QUOTE_ACE,
	QUOTE_PAIN_HEAD, QUOTE_PAIN, QUOTE_ALMOST_WIN, QUOTE_HEALING, QUOTE_WIN,
	QUOTE_CANTUSE, QUOTE_ULTREADY, QUOTE_SKILL1, QUOTE_SKILL2,
	QUOTE_DEATH, QUOTE_SELECTED, QUOTE_TYPES
}

/* Call from the agent plugin's plugin_precache(). Returns the agent id.
   Precaches player model, skill view/p model and skill weapon list sprite. */
native valo_register_agent(const name[], const model[], const skillName[], const skillSprite[],
	const skillViewModel[], const skillPModel[], const skillAnim[], cooldown, speed, bodyCode);
native valo_register_quote(agent, quoteType, const path[]);   // path relative to sound/, gets precached
native valo_play_quote(id, quoteType);
native valo_agent_count();
native valo_set_deploy_anim(anim);                             // use inside valo_skill_deploy
native valo_skill_set_apply(weaponEnt, Float:delay);           // start button thinking after delay
native valo_skill_set_idle(weaponEnt, Float:delay);            // play idle anim after delay
native valo_open_agent_menu(id);
native valo_get_agent_sprite(agent, sprite[], len);            // skill weapon list sprite name of an agent

/* ---------------- forwards received by every agent plugin (filter on your agent id) ---------------- */
forward valo_skill_deploy(id, agent, weaponEnt);                              // skill weapon drawn
forward valo_skill_button(id, agent, weaponEnt, buttons);                     // return PLUGIN_HANDLED to stop thinking
forward valo_skill_thrown(id, agent, grenadeEnt, Float:vecVelocity[3]);
forward valo_grenade_think(grenadeEnt, agent);                                // agent = var_bombtype; PLUGIN_HANDLED supersedes
forward valo_agent_selected(id, agent);
