#include <amxmodx>
#include <amxmisc>
#include <fakemeta>
#include <hamsandwich>
#include <reapi>
#include <xs>
#include <cstrike>
#include <fun>
#include <geoip>
#include <nvault>
#include <valo_core>
#include <valo_agents>
#include <valo_weapons>
#include <valo_bots>

#define PLUGIN "Valorant TDM"
#define VERSION "1.0"
#define AUTHOR "Jenessee"
new GameName[32] = PLUGIN;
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
	ASAMA_YOK = -1,
	ASAMA_1 = 0,
	ASAMA_2,
	ASAMA_3,
	ASAMA_FINAL
}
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
new const Barrier_Hit[][] = 
{
	"Jenessee_Valorant/god_hit1.wav",
	"Jenessee_Valorant/god_hit2.wav",
	"Jenessee_Valorant/god_hit3.wav"
};
new const Announcer_Sounds[][] = 
{
	"Jenessee_Valorant/announcer/baslarken_bilgilendirme1.wav", // 0
	"Jenessee_Valorant/announcer/baslarken_bilgilendirme2.wav", // 1

	"Jenessee_Valorant/announcer/baslama1.wav", // 2
	"Jenessee_Valorant/announcer/baslama2.wav", // 3
	"Jenessee_Valorant/announcer/baslama3.wav", // 4
	"Jenessee_Valorant/announcer/baslama4.wav", // 5
	"Jenessee_Valorant/announcer/baslama5.wav", // 6
	"Jenessee_Valorant/announcer/baslama6.wav", // 7

	"Jenessee_Valorant/announcer/bariyerden_cik1.wav", // 8
	"Jenessee_Valorant/announcer/bariyerden_cik2.wav", // 9
	"Jenessee_Valorant/announcer/bariyerden_cik3.wav", // 10

	"Jenessee_Valorant/announcer/10_saniye_asama.wav", // 11
	"Jenessee_Valorant/announcer/10_saniye_asama2.wav", // 12

	"Jenessee_Valorant/announcer/2_asama.wav", // 13
	"Jenessee_Valorant/announcer/2_asama2.wav", // 14
	"Jenessee_Valorant/announcer/3_asama.wav", // 15
	"Jenessee_Valorant/announcer/3_asama2.wav", // 16
	"Jenessee_Valorant/announcer/final_asamasi.wav", // 17
	"Jenessee_Valorant/announcer/final_asamasi2.wav", // 18
	
	"Jenessee_Valorant/announcer/10_saniye.wav", // 19
	"Jenessee_Valorant/announcer/10_saniye2.wav", // 20
	"Jenessee_Valorant/announcer/10_saniye3.wav", // 21

	"Jenessee_Valorant/announcer/30_saniye.wav", // 22
	"Jenessee_Valorant/announcer/30_saniye2.wav", // 23
	"Jenessee_Valorant/announcer/30_saniye3.wav", // 24

	"Jenessee_Valorant/announcer/60_saniye.wav", // 25
	"Jenessee_Valorant/announcer/60_saniye2.wav", // 26

	"Jenessee_Valorant/announcer/attacker_win.wav", // 27
	"Jenessee_Valorant/announcer/defender_win.wav" // 28
};
new const Background_Musics[][] = 
{
	"Jenessee_Valorant/music/background_final.mp3", // 0
	"Jenessee_Valorant/music/background_final2.mp3", // 1
	"Jenessee_Valorant/music/background_final3.mp3", // 2

	"Jenessee_Valorant/music/map_start_background1.mp3", // 3
	"Jenessee_Valorant/music/map_start_background2.mp3", // 4
	"Jenessee_Valorant/music/map_start_background3.mp3", // 5
	"Jenessee_Valorant/music/map_start_background4.mp3", // 6
	"Jenessee_Valorant/music/map_start_background5.mp3", // 7
	"Jenessee_Valorant/music/map_start_background6.mp3", // 8

	"Jenessee_Valorant/music/lose.mp3", // 9
	"Jenessee_Valorant/music/win.mp3" // 10
};
new const Kill_Mark[][][] = 
{
	{"Jenessee_Valorant/1kill.wav", "sprites/Jenessee_Valorant/1kill.spr"},
	{"Jenessee_Valorant/2kill.wav", "sprites/Jenessee_Valorant/2kill.spr"},
	{"Jenessee_Valorant/3kill.wav", "sprites/Jenessee_Valorant/3kill.spr"},
	{"Jenessee_Valorant/4kill.wav", "sprites/Jenessee_Valorant/4kill.spr"},
	{"Jenessee_Valorant/5kill.wav", "sprites/Jenessee_Valorant/5kill.spr"},
};
new const Roman_Numerals[][] = 
{
	"I", // 0	
	"II", // 1
	"III", // 2
	"IV", // 3
	"V", // 4
	"VI", // 5
	"VII", // 6
	"VIII", // 7
	"IX", // 8
	"X" // 9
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
enum Forwards
{
	FW_ON_PLAYER_ASSIST = 0
}
new g_Forwards[Forwards];
new g_fwResult;
const EntVars:var_owner2 = var_iuser1; // for solid entities
const EntVars:var_parent = var_iuser2;
const EntVars:var_maxframe = var_enemy;
const EntVars:var_code = var_flTimeStepSound;
new const spriteBarrier[64] = "sprites/Jenessee_Valorant/barrier_effect.spr"
new const barrierLoopSound[64] = "Jenessee_Valorant/barrier_loop.wav"
new const barrierInsideSound[64] = "Jenessee_Valorant/barrier_inside.wav"
new const barrierDecaySound[64] = "Jenessee_Valorant/barrier_inside_decay.wav"
new const barrierQuitSound[64] =;
new const Float:immortalTime = 15.0;
new const Float:decayHealth = 15.0;
new const Float:orbSpeedPOWER = 100.0;
new const orbSpeedFOV = 105;
new const orbSpeedFOV2 = 120;
new const weaponChangeSPRITE[128] = ""
new const weaponChangeSOUND[64] =;
new const agentSelectSOUND[64] =;
new Array:Array_playerALIVE;
new Array:Array_playerATTACKERS;
new Array:Array_playerCONNECTED;
new Array:Array_playerDEAD;
new Array:Array_playerDEFENDERS;
new playerTEAM[MAX_PLAYERS + 1];
new bool:bPlayerTurkish[MAX_PLAYERS+1];
new playerCOUNTRY[MAX_PLAYERS+1][46];
new playerNAME[MAX_PLAYERS+1][32];
new Array:Array_boxDISTANCE;
new Array:Array_boxDISTANCE_Menu;
new Array:Array_itemANGLEY;
new Array:Array_itemANGLEY_Menu;
new Array:Array_itemORIGIN;
new Array:Array_itemORIGIN_Menu;
new Array:Array_itemTYPE;
new Array:Array_itemTYPE_Menu;
new laserBeam;
new playerUsingMenu = NULLENT;
new szFilepath[100];
new Array:Array_semiclipATTACKER;
new Array:Array_semiclipDEFENDER;
new TotalSemiclipATTACKER;
new TotalSemiclipDEFENDER;
new bool:bSemiclipATTACKER[1366];
new bool:bSemiclipDEFENDER[1366];
new bool:bEntityHavePARENT[1366];
new Array:entityCHILDRENS[1366];
new entityPARENT[1366] = { NULLENT, ... };
new entityTotalCHILDRENS[1366];
new Array:Array_attackerSpawnAngle_Map;
new Array:Array_attackerSpawnOrigin_Map;
new Array:Array_defenderSpawnAngle_Map;
new Array:Array_defenderSpawnOrigin_Map;
new Array:Array_attackerSpawnAngle;
new Array:Array_attackerSpawnOrigin;
new Array:Array_defenderSpawnAngle;
new Array:Array_defenderSpawnOrigin;
new Array:Array_entitiesWillREMOVE;
new bool:entityWillREMOVE[1366];
new Array:Array_barrierENTITIES;
new bool:attackersHaveBARRIER;
new bool:defendersHaveBARRIER;
new bool:entityBARRIER[1366];
new bool:playerInBASE[MAX_PLAYERS + 1];
new Message_SetFOV;
new playerDefaultFOV[MAX_PLAYERS + 1];
new Array:Array_3KillSounds[MAX_PLAYERS + 1];
new Array:Array_4KillSounds[MAX_PLAYERS + 1];
new Array:Array_5KillSounds[MAX_PLAYERS + 1];
new Array:Array_AceSounds[MAX_PLAYERS + 1];
new Array:Array_AlmostWinSounds[MAX_PLAYERS + 1];
new Array:Array_CantUseSounds[MAX_PLAYERS + 1];
new Array:Array_DeathSounds[MAX_PLAYERS + 1];
new Array:Array_HeadshotKillSounds[MAX_PLAYERS + 1];
new Array:Array_HealSounds[MAX_PLAYERS + 1];
new Array:Array_KillSounds[MAX_PLAYERS + 1];
new Array:Array_PainBodySounds[MAX_PLAYERS + 1];
new Array:Array_PainHeadSounds[MAX_PLAYERS + 1];
new Array:Array_Skill1Sounds[MAX_PLAYERS + 1];
new Array:Array_Skill2Sounds[MAX_PLAYERS + 1];
new Array:Array_UltReadySounds[MAX_PLAYERS + 1];
new Array:Array_WinSounds[MAX_PLAYERS + 1];
new playerAgentID[MAX_PLAYERS + 1] = { NULLENT, ... };
new Array:botFollowPoint;
new Array:botFollowPoint2[MAX_PLAYERS + 1];
new Array:playersDamageBody[MAX_PLAYERS+1][HIT_RIGHTLEG+1];
new Array:playersEnemy[MAX_PLAYERS+1];
new Array:playersHitsBody[MAX_PLAYERS+1][HIT_RIGHTLEG+1];
new Array:playersTotalDamage[MAX_PLAYERS+1];
new MyLastAttacker[MAX_PLAYERS + 1] = { NULLENT, ... };
new MyLastKiller[MAX_PLAYERS + 1] = { NULLENT, ... };
new MyLastWeaponName[MAX_PLAYERS+1][32];
new Float:myTotalDamage[MAX_PLAYERS+1];
new playerID[MAX_PLAYERS+1][MAX_PLAYERS+1];
new deathInfoSYNC;
new HookChain:HookChain_Killed_Post;
new Array:playersAGENT;
new Array:playersCONNECTED;
new Array:playersCOOLDOWN;
new Array:playersDEATH;
new Array:playersSCORE;
new Array:playersSTEAMID;
new Array:playersStageWEAPONS[ASAMA_FINAL + 1];
new playerTotalKILL[MAX_PLAYERS + 1];
new Array:Array_weaponOrbENTITIES;
new Array:ArrayWillRemoveEntities[MAX_PLAYERS+1];
new bool:bEntityFullPack[1366];
new bool:bEntitySprite[1366];
new iTotalWillRemoveEntities[MAX_PLAYERS+1];
new bool:bAceSound[MAX_PLAYERS + 1];
new bool:bAceSound2[MAX_PLAYERS + 1];
new bool:bWeaponFast[MAX_PLAYERS + 1];
new currentWeaponENTITY[MAX_PLAYERS + 1];
new Float:delayHealing[MAX_PLAYERS + 1];
new lastWeaponENTITY[MAX_PLAYERS + 1];
new Float:weaponSPEED[MAX_PLAYERS + 1];
new bool:bMuteEntity[1366];
new bool:bCustomAudio;
new currentSTAGE;
new MyStageWeapons[MAX_PLAYERS + 1][ASAMA_FINAL + 1];
new mainMENU;
new myHideWeapon[MAX_PLAYERS + 1];
new bDeadlockEntity[1366];
new bEyeEntity[1366];
new bProwlerEntity[1366];
new bool:playerDECAY[MAX_PLAYERS + 1];
new szLOGNAME[64];
new BlockedObj_Forward;
new bool:Available;
new Message_CurWeapon;
new Message_ScoreInfo;
new Message_WeapPickup;
new g_iBloods[2];
new lastBODY[MAX_PLAYERS + 1];
new muzzleFlashENTITY = NULLENT;
new muzzleFlashENTITY2 = NULLENT;
new myCROSSHAIR[MAX_PLAYERS + 1][32];
new playerCOOLDOWN[MAX_PLAYERS + 1];
new bool:haveBot;
new g_BuyzoneEnt;
new bool:bSkyBoxEntity[1366];
new mySkyBox[MAX_PLAYERS+1] = { NULLENT, ... };
new const g_fog_density[] = { 0, 0, 0, 0, 111, 18, 3, 58, 111, 18, 125, 58, 66, 96, 27, 59, 90, 101, 60, 59, 90,
			101, 68, 59, 10, 41, 95, 59, 111, 18, 125, 59, 111, 18, 3, 60, 68, 116, 19, 60 };
new bool:bHideTeammates[MAX_PLAYERS + 1];
new bool:isPlayerBlind[MAX_PLAYERS + 1];
new Message_Fog;
new playerRoomType[MAX_PLAYERS + 1] = { NULLENT, ... };
new IDFormat[MAX_PLAYERS + 1][64];
new Vault;
new bool:bEntityHaveTeam[1366];
new Float:fBlockPlayerAnim[MAX_PLAYERS+1];
new Float:fBlockWeaponChange[MAX_PLAYERS+1];
new lastdistancemeter[MAX_PLAYERS + 1];
new bool:skillFastDRAW[MAX_PLAYERS + 1];
new Array:playerBOT;
new Array:playerEnemy[MAX_PLAYERS+1];
new Array:mapName;
new FOVTYPE[MAX_PLAYERS + 1][64];
new HIDEPLAYERS[MAX_PLAYERS + 1][64];
new bool:bDeadlockEffect[1366];
new bool:bEntityMap[1366];
new bool:bFovTYPE[MAX_PLAYERS + 1];
new bool:bRazeBomb[1366];
native find_ent_by_class(const fk, const szname[]);
native remove_entity(const entityIndex);
enum Coord_e { Float:x, Float:y, Float:z }


new g_fwRoundNew, g_fwRoundStart, g_fwStage, g_fwSpawn, g_fwKilled, g_fwTeam, g_fwBlindEnd, g_fwRet;
new bool:g_RevivePending[MAX_PLAYERS + 1], bool:bEntityPersist[1366], g_AgentBody[16];

public plugin_cfg()
{
	Log("%s/plugin_cfg", PLUGIN);

	Create_Main_Menu();
	RequestFrame("Apply_Cvars");
}

public Hooks()
{
	Log("%s/Hooks", PLUGIN);

	register_event("HLTV", "OnNewRound", "a", "1=0", "2=0");
	register_event("DeathMsg", "OnPlayerDeath", "a");
	register_event("TeamInfo", "OnChangeTeam" , "a");
	register_logevent("OnFreezeTimeEnd", 2, "1=Round_Start");

	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
	register_forward(FM_AddToFullPack, "OnAddToFullPack", true);
	register_forward(FM_PlayerPreThink, "OnPreThink", true);
	register_forward(FM_PlayerPostThink, "OnPostThink");
	register_forward(FM_ClientUserInfoChanged, "OnClientUserInfoChanged");
	register_forward(FM_GetGameDescription, "GetGameDesc");

	RegisterHookChain(RG_CBasePlayerWeapon_DefaultDeploy, "OnDefaultDeploy", false);
	RegisterHookChain(RG_CBasePlayer_Spawn, "OnPlayerSpawn", true);
	RegisterHookChain(RG_CBasePlayer_ResetMaxSpeed, "OnResetMaxSpeed");
	RegisterHookChain(RG_CBasePlayer_Killed, "OnPlayerKilled", false);
	DisableHookChain((HookChain_Killed_Post = RegisterHookChain(RG_CBasePlayer_Killed, "OnPlayerKilled_Post", true)));
	RegisterHookChain(RG_CBasePlayer_SetAnimation, "OnSetAnimation");
	RegisterHookChain(RG_CGrenade_ExplodeFlashbang, "OnExplodeFlashbang_Pre", false);

	RegisterHam(Ham_TraceAttack, "player", "TraceAttack");
	RegisterHam(Ham_TraceAttack, "env_sprite", "TraceAttack");
	RegisterHam(Ham_TraceAttack, "info_target", "TraceAttack");
	RegisterHam(Ham_TraceAttack, "grenade", "TraceAttack");

	RegisterHam(Ham_TakeDamage, "func_breakable", "TakeDamage");
	RegisterHam(Ham_TakeDamage, "info_target", "TakeDamage");
	RegisterHam(Ham_TakeDamage, "env_sprite", "TakeDamage");
	RegisterHam(Ham_TakeDamage, "grenade", "TakeDamage");
	RegisterHam(Ham_TakeDamage, "player", "TakeDamage");
	RegisterHam(Ham_TakeDamage, "player", "TakeDamage_Post", true);

	deathInfoSYNC = CreateHudSyncObj();
	Message_SetFOV = get_user_msgid("SetFOV");
	Message_ScoreInfo = get_user_msgid("ScoreInfo");
	Message_CurWeapon = get_user_msgid("CurWeapon");
	Message_WeapPickup = get_user_msgid("WeapPickup");
	Message_Fog = get_user_msgid("Fog");

	g_Forwards[FW_ON_PLAYER_ASSIST] = CreateMultiForward("OnPlayerAssist", ET_IGNORE, FP_CELL, FP_CELL, FP_CELL);
	g_fwRoundNew   = CreateMultiForward("valo_round_new", ET_IGNORE);
	g_fwRoundStart = CreateMultiForward("valo_round_start", ET_IGNORE);
	g_fwStage      = CreateMultiForward("valo_stage_changed", ET_IGNORE, FP_CELL);
	g_fwSpawn      = CreateMultiForward("valo_player_spawn_post", ET_IGNORE, FP_CELL);
	g_fwKilled     = CreateMultiForward("valo_player_killed", ET_IGNORE, FP_CELL, FP_CELL, FP_CELL);
	g_fwTeam       = CreateMultiForward("valo_player_team_changed", ET_IGNORE, FP_CELL);
	g_fwBlindEnd   = CreateMultiForward("valo_blind_ended", ET_IGNORE, FP_CELL);

	register_clcmd("chooseteam", "Agent_Menu");
	register_clcmd("jointeam", "Agent_Menu");
	register_clcmd("nightvision", "Agent_Menu");
	register_clcmd("radio1", "Agent_Menu");
	register_clcmd("radio2", "Agent_Menu");
	register_clcmd("say /valomenu", "Agent_Menu");
	register_clcmd("say /menu", "Agent_Menu");
	register_clcmd("say /valorant", "Agent_Menu");
	register_clcmd("say /valo", "Agent_Menu");
	register_clcmd("say /dmmenu", "Agent_Menu");

	register_clcmd("say /fps", "CMD_FPS");
	register_clcmd("say /language", "CMD_Language");
	register_clcmd("say /dil", "CMD_Language");
	register_clcmd("say /reset", "CMD_Reset");
	register_clcmd("say /rs", "CMD_Reset");
	register_clcmd("say /rr", "CMD_Reset");
	register_clcmd("say .rr", "CMD_Reset");
	register_clcmd("say !language", "CMD_Language");
	register_clcmd("say !dil", "CMD_Language");
	register_clcmd("say !reset", "CMD_Reset");

	register_message(Message_SetFOV, "OnMessage_SetFOV");
	register_message(get_user_msgid("StatusIcon"), "OnMessage_StatusIcon");
	register_message(get_user_msgid("RoundTime"), "OnMessage_RoundTime");
	register_message(get_user_msgid("SendAudio"), "OnMessage_SendAudio");
	register_message(get_user_msgid("HideWeapon"), "OnMessage_HideWeapon");
	register_message(get_user_msgid("TextMsg"), "OnMessage_TextMsg");

	set_msg_block(Message_WeapPickup, BLOCK_SET);
	set_msg_block(get_user_msgid("AmmoPickup"), BLOCK_SET);

	Vault = nvault_open("player_crosshairs");

	set_task(15.0, "Task_Show_Player_Info", .flags = "b");
	set_task(1.0, "Show_Hud_Messages", .flags = "b");

}

Blind_Begin(const playerIndex)
{
	if(isPlayerBlind[playerIndex])
		return;

	new blindEntity = Create_Model_Sprite(playerIndex, Skill_Resources[39], Float:{0.0, 0.0, 0.0}, VP_PARALLEL_ORIENTED, 0, 0.05, 0.0, 0.0, playerIndex, 36.0, 5, true, false);
	bEntityHaveTeam[blindEntity] = true;
	set_entvar(blindEntity, var_team, playerTEAM[playerIndex]);
	isPlayerBlind[playerIndex] = true;
	PlaySound(playerIndex, Skill_Resources[19]);
	Change_Fog(playerIndex, 9, 155, 50, 255);
	SetPlayerLight(playerIndex, "a");
	Set_Player_RoomType(playerIndex, true);
}

// onlyHud = false: remove everything except the HUD sprites (weapon upgrade / kill mark) -- same rule as OnDefaultDeploy
// onlyHud = true : remove ONLY the HUD sprites
Clear_Deploy_Sprites(const clientIndex, const bool:onlyHud)
{
	for(new arrayIndex = iTotalWillRemoveEntities[clientIndex]-1, entityMODEL[128], entityIndex; arrayIndex >= 0; arrayIndex--)
	{
		entityIndex = ArrayGetCell(ArrayWillRemoveEntities[clientIndex], arrayIndex);
		get_entvar(entityIndex, var_model, entityMODEL, charsmax(entityMODEL));

		new bool:isHud = (equal(entityMODEL, weaponChangeSPRITE) || equal(entityMODEL, Kill_Mark[0][1]) || equal(entityMODEL, Kill_Mark[1][1]) || equal(entityMODEL, Kill_Mark[2][1]) || equal(entityMODEL, Kill_Mark[3][1]) || equal(entityMODEL, Kill_Mark[4][1]));
		if(isHud != onlyHud)
			continue;

		UTIL_RemoveEntity(entityIndex, 0.0);
	}
}

Register_Natives()
{
	register_native("valo_get_stage", "_n_valo_get_stage");
	register_native("valo_get_user_team", "_n_valo_get_user_team");
	register_native("valo_is_in_base", "_n_valo_is_in_base");
	register_native("valo_is_decaying", "_n_valo_is_decaying");
	register_native("valo_is_blind", "_n_valo_is_blind");
	register_native("valo_is_barrier", "_n_valo_is_barrier");
	register_native("valo_get_user_cooldown", "_n_valo_get_user_cooldown");
	register_native("valo_set_user_cooldown", "_n_valo_set_user_cooldown");
	register_native("valo_get_user_agent", "_n_valo_get_user_agent");
	register_native("valo_set_user_agent", "_n_valo_set_user_agent");
	register_native("valo_set_agent_body", "_n_valo_set_agent_body");
	register_native("valo_get_current_weapon", "_n_valo_get_current_weapon");
	register_native("valo_get_last_weapon", "_n_valo_get_last_weapon");
	register_native("valo_set_last_weapon", "_n_valo_set_last_weapon");
	register_native("valo_get_fast_draw", "_n_valo_get_fast_draw");
	register_native("valo_set_fast_draw", "_n_valo_set_fast_draw");
	register_native("valo_is_weapon_fast", "_n_valo_is_weapon_fast");
	register_native("valo_set_weapon_speed", "_n_valo_set_weapon_speed");
	register_native("valo_block_weapon_change", "_n_valo_block_weapon_change");
	register_native("valo_can_switch_weapon", "_n_valo_can_switch_weapon");
	register_native("valo_block_player_anim", "_n_valo_block_player_anim");
	register_native("valo_is_anim_blocked", "_n_valo_is_anim_blocked");
	register_native("valo_player_fov", "_n_valo_player_fov");
	register_native("valo_get_default_fov", "_n_valo_get_default_fov");
	register_native("valo_get_last_attacker", "_n_valo_get_last_attacker");
	register_native("valo_set_revive_pending", "_n_valo_set_revive_pending");
	register_native("valo_set_muzzle_entities", "_n_valo_set_muzzle_entities");
	register_native("valo_send_weapon_anim", "_n_valo_send_weapon_anim");
	register_native("valo_change_weaponlist", "_n_valo_change_weaponlist");
	register_native("valo_set_crosshair", "_n_valo_set_crosshair");
	register_native("valo_send_audio", "_n_valo_send_audio");
	register_native("valo_blind_begin", "_n_valo_blind_begin");
	register_native("valo_blind_end", "_n_valo_blind_end");
	register_native("valo_semiclip_begin", "_n_valo_semiclip_begin");
	register_native("valo_semiclip_end", "_n_valo_semiclip_end");
	register_native("valo_entity_set_parent", "_n_valo_entity_set_parent");
	register_native("valo_entity_remove", "_n_valo_entity_remove");
	register_native("valo_entity_remove_on_round", "_n_valo_entity_remove_on_round");
	register_native("valo_entity_semiclip", "_n_valo_entity_semiclip");
	register_native("valo_entity_team_glow", "_n_valo_entity_team_glow");
	register_native("valo_entity_mute", "_n_valo_entity_mute");
	register_native("valo_entity_flag", "_n_valo_entity_flag");
	register_native("valo_create_model_sprite", "_n_valo_create_model_sprite");
	register_native("valo_create_view_sprite", "_n_valo_create_view_sprite");
	register_native("valo_register_deploy_entity", "_n_valo_register_deploy_entity");
	register_native("valo_clear_deploy_sprites", "_n_valo_clear_deploy_sprites");
	register_native("valo_remove_hud_sprites", "_n_valo_remove_hud_sprites");
	register_native("valo_set_stage", "_n_valo_set_stage");
	register_native("valo_set_weapon_fast", "_n_valo_set_weapon_fast");
	register_native("valo_set_default_fov", "_n_valo_set_default_fov");
	register_native("valo_is_fov_wide", "_n_valo_is_fov_wide");
	register_native("valo_entity_map", "_n_valo_entity_map");
	register_native("valo_entity_remove_children_by_model", "_n_valo_entity_remove_children_by_model");
	register_native("valo_array_item_origin", "_n_valo_array_item_origin");
	register_native("valo_array_item_angley", "_n_valo_array_item_angley");
	register_native("valo_array_item_type", "_n_valo_array_item_type");
	register_native("valo_array_item_boxdist", "_n_valo_array_item_boxdist");
	register_native("valo_array_botfollow", "_n_valo_array_botfollow");
	register_native("valo_array_connected", "_n_valo_array_connected");
	register_native("valo_array_alive", "_n_valo_array_alive");
	register_native("valo_array_dead", "_n_valo_array_dead");
	register_native("valo_array_attackers", "_n_valo_array_attackers");
	register_native("valo_array_defenders", "_n_valo_array_defenders");
}

public _n_valo_get_stage()
{
	return currentSTAGE;
}

public _n_valo_get_user_team()
{
	return playerTEAM[get_param(1)];
}

public _n_valo_is_in_base()
{
	return playerInBASE[get_param(1)];
}

public _n_valo_is_decaying()
{
	return playerDECAY[get_param(1)];
}

public _n_valo_is_blind()
{
	return isPlayerBlind[get_param(1)];
}

public _n_valo_is_barrier()
{
	return entityBARRIER[get_param(1)];
}

public _n_valo_get_user_cooldown()
{
	return playerCOOLDOWN[get_param(1)];
}

public _n_valo_set_user_cooldown()
{
	playerCOOLDOWN[get_param(1)] = get_param(2);
	return 1;
}

public _n_valo_get_user_agent()
{
	return playerAgentID[get_param(1)];
}

public _n_valo_set_user_agent()
{
	playerAgentID[get_param(1)] = get_param(2);
	return 1;
}

public _n_valo_set_agent_body()
{
	g_AgentBody[get_param(1)] = get_param(2);
	return 1;
}

public _n_valo_get_current_weapon()
{
	return currentWeaponENTITY[get_param(1)];
}

public _n_valo_get_last_weapon()
{
	return lastWeaponENTITY[get_param(1)];
}

public _n_valo_set_last_weapon()
{
	lastWeaponENTITY[get_param(1)] = get_param(2);
	return 1;
}

public _n_valo_get_fast_draw()
{
	return skillFastDRAW[get_param(1)];
}

public _n_valo_set_fast_draw()
{
	skillFastDRAW[get_param(1)] = bool:get_param(2);
	return 1;
}

public _n_valo_is_weapon_fast()
{
	return bWeaponFast[get_param(1)];
}

public _n_valo_set_weapon_speed()
{
	weaponSPEED[get_param(1)] = get_param_f(2);
	return 1;
}

public _n_valo_block_weapon_change()
{
	fBlockWeaponChange[get_param(1)] = get_gametime() + get_param_f(2);
	return 1;
}

public _n_valo_can_switch_weapon()
{
	return fBlockWeaponChange[get_param(1)] <= get_gametime();
}

public _n_valo_block_player_anim()
{
	fBlockPlayerAnim[get_param(1)] = get_gametime() + get_param_f(2);
	return 1;
}

public _n_valo_is_anim_blocked()
{
	return fBlockPlayerAnim[get_param(1)] > get_gametime();
}

public _n_valo_player_fov()
{
	Player_FOV(get_param(1), get_param(2), bool:get_param(3));
	return 1;
}

public _n_valo_get_default_fov()
{
	return playerDefaultFOV[get_param(1)];
}

public _n_valo_get_last_attacker()
{
	return MyLastAttacker[get_param(1)];
}

public _n_valo_set_revive_pending()
{
	g_RevivePending[get_param(1)] = bool:get_param(2);
	return 1;
}

public _n_valo_set_muzzle_entities()
{
	muzzleFlashENTITY = get_param(1);
	muzzleFlashENTITY2 = get_param(2);
	return 1;
}

public _n_valo_send_weapon_anim()
{
	UTIL_SendWeaponAnim(get_param(1), get_param(2));
	return 1;
}

public _n_valo_change_weaponlist()
{
	new sprite[96]; get_string(3, sprite, charsmax(sprite));
	Change_WeaponList(get_param(1), get_param(2), sprite, bool:get_param(4));
	return 1;
}

public _n_valo_set_crosshair()
{
	get_string(2, myCROSSHAIR[get_param(1)], 31);
	return 1;
}

public _n_valo_send_audio()
{
	new sound[128]; get_string(2, sound, charsmax(sound));
	bCustomAudio = true;
	rg_send_audio(get_param(1), sound, PITCH_NORM);
	bCustomAudio = false;
	return 1;
}

public _n_valo_blind_begin()
{
	Blind_Begin(get_param(1));
	return 1;
}

public _n_valo_blind_end()
{
	new p[1]; p[0] = get_param(1);
	Task_UnBlind(p, 0);
	return 1;
}

public _n_valo_semiclip_begin()
{
	SemiclipEntity(get_param(1));
	return 1;
}

public _n_valo_semiclip_end()
{
	UnSemiclipEntity(get_param(1));
	return 1;
}

public _n_valo_entity_set_parent()
{
	ChildrenParent_Entity(get_param(1), get_param(2));
	return 1;
}

public _n_valo_entity_remove()
{
	UTIL_RemoveEntity(get_param(1), get_param_f(2));
	return 1;
}

public _n_valo_entity_remove_on_round()
{
	Entity_Will_Remove_NewRound(get_param(1), bool:get_param(2));
	return 1;
}

public _n_valo_entity_semiclip()
{
	Semiclip_Entity(get_param(1), get_param(2));
	return 1;
}

public _n_valo_entity_team_glow()
{
	bEntityHaveTeam[get_param(1)] = bool:get_param(2);
	return 1;
}

public _n_valo_entity_mute()
{
	bMuteEntity[get_param(1)] = bool:get_param(2);
	return 1;
}

public _n_valo_entity_flag()
{
	new ent = get_param(1), bool:set = bool:get_param(3);
	switch(get_param(2))
	{
		case VFLAG_EYE: bEyeEntity[ent] = set;
		case VFLAG_PROWLER: bProwlerEntity[ent] = set;
		case VFLAG_DEADLOCK: bDeadlockEntity[ent] = set;
		case VFLAG_DEADLOCKFX: bDeadlockEffect[ent] = set;
		case VFLAG_RAZEBOMB: bRazeBomb[ent] = set;
		case VFLAG_PERSIST: bEntityPersist[ent] = set;
	}
	return 1;
}

public _n_valo_create_model_sprite()
{
	new model[128], Float:pos[3];
	get_string(2, model, charsmax(model));
	get_array_f(3, pos, 3);
	return Create_Model_Sprite(get_param(1), model, pos, get_param(4), get_param(5), get_param_f(6), get_param_f(7), get_param_f(8), get_param(9), get_param_f(10), get_param(11), bool:get_param(12), bool:get_param(13));
}

public _n_valo_create_view_sprite()
{
	new sprite[128];
	get_string(2, sprite, charsmax(sprite));
	return Create_View_Sprite(get_param(1), sprite, get_param(3), get_param(4), get_param_f(5), get_param_f(6), get_param_f(7), get_param_f(8), get_param_f(9), get_param_f(10), bool:get_param(11), get_param(12), bool:get_param(13));
}

public _n_valo_register_deploy_entity()
{
	new id = get_param(1), ent = get_param(2);
	bEntitySprite[ent] = true;
	if(ArrayFindValue(ArrayWillRemoveEntities[id], ent) == -1)
	{
		ArrayPushCell(ArrayWillRemoveEntities[id], ent);
		iTotalWillRemoveEntities[id]++;
	}
	return 1;
}

public _n_valo_clear_deploy_sprites()
{
	Clear_Deploy_Sprites(get_param(1), false);
	return 1;
}

public _n_valo_remove_hud_sprites()
{
	Clear_Deploy_Sprites(get_param(1), true);
	return 1;
}

public _n_valo_set_stage()
{
	currentSTAGE = get_param(1);
	ExecuteForward(g_fwStage, g_fwRet, currentSTAGE);
	return 1;
}

public _n_valo_set_weapon_fast()
{
	bWeaponFast[get_param(1)] = bool:get_param(2);
	return 1;
}

public _n_valo_set_default_fov()
{
	playerDefaultFOV[get_param(1)] = get_param(2);
	return 1;
}

public _n_valo_is_fov_wide()
{
	return bFovTYPE[get_param(1)];
}

public _n_valo_entity_map()
{
	bEntityMap[get_param(1)] = bool:get_param(2);
	return 1;
}

public _n_valo_entity_remove_children_by_model()
{
	new parent = get_param(1), model[128], entityMODEL[128];
	get_string(2, model, charsmax(model));
	for(new arrayIndex = entityTotalCHILDRENS[parent]-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
	{
		childrenEntity = ArrayGetCell(entityCHILDRENS[parent], arrayIndex);
		get_entvar(childrenEntity, var_model, entityMODEL, charsmax(entityMODEL));
		if(equal(entityMODEL, model)) UTIL_RemoveEntity(childrenEntity, 0.0);
	}
	return 1;
}

public _n_valo_array_item_origin()
{
	return _:Array_itemORIGIN;
}

public _n_valo_array_item_angley()
{
	return _:Array_itemANGLEY;
}

public _n_valo_array_item_type()
{
	return _:Array_itemTYPE;
}

public _n_valo_array_item_boxdist()
{
	return _:Array_boxDISTANCE;
}

public _n_valo_array_botfollow()
{
	return _:botFollowPoint;
}

public _n_valo_array_connected()
{
	return _:Array_playerCONNECTED;
}

public _n_valo_array_alive()
{
	return _:Array_playerALIVE;
}

public _n_valo_array_dead()
{
	return _:Array_playerDEAD;
}

public _n_valo_array_attackers()
{
	return _:Array_playerATTACKERS;
}

public _n_valo_array_defenders()
{
	return _:Array_playerDEFENDERS;
}

public plugin_init()
{
	Log("%s/plugin_init", PLUGIN);

	register_plugin(PLUGIN, VERSION, AUTHOR);

	register_dictionary("valorant_tdm.txt");

	unregister_forward(FM_Spawn, BlockedObj_Forward);

	Load_MapItems();
	Hooks();


	}

public plugin_natives()
{
	#if defined DEBUG
	Debug();
	#endif

	Log("%s/plugin_natives", PLUGIN);
	server_cmd("sv_auto_precache_sounds_in_models 1");
	Register_Natives();
}

public plugin_precache()
{
	Log("%s/plugin_precache", PLUGIN);



	Arrays();

	BlockedObj_Forward = register_forward(FM_Spawn, "BlockedObj_Spawn");

	g_BuyzoneEnt=engfunc(EngFunc_CreateNamedEntity, engfunc(EngFunc_AllocString, "func_buyzone"))

	dllfunc(DLLFunc_Spawn, g_BuyzoneEnt)
	set_entvar(g_BuyzoneEnt, var_solid, SOLID_NOT)    

	laserBeam = precache_model("sprites/laserbeam.spr");

	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");

	if(strlen(spriteBarrier)) precache_model(spriteBarrier);
	if(strlen(weaponChangeSPRITE)) precache_model(weaponChangeSPRITE);
	

	

	if(strlen(barrierLoopSound)) precache_sound(barrierLoopSound);
	if(strlen(barrierInsideSound)) precache_sound(barrierInsideSound);
	if(strlen(barrierDecaySound)) precache_sound(barrierDecaySound);
	if(strlen(barrierQuitSound)) precache_sound(barrierQuitSound);
	if(strlen(weaponChangeSOUND)) precache_generic(fmt("sound/%s", weaponChangeSOUND));
	if(strlen(agentSelectSOUND)) precache_sound(agentSelectSOUND);

	for(new index = 0; index < sizeof(Announcer_Sounds); index++) 
		precache_generic(fmt("sound/%s", Announcer_Sounds[index]));

	for(new index = 0; index < sizeof(Background_Musics); index++) 
		precache_generic(fmt("sound/%s", Background_Musics[index]));

	for(new index = 0; index < sizeof(Kill_Mark); index++) 
	{
		precache_sound(Kill_Mark[index][0]);
		precache_model(Kill_Mark[index][1]);
	}






	for(new index = 0; index < sizeof(Head_Damage_Take); index++)
		precache_sound(Head_Damage_Take[index]);
	for(new index = 0; index < sizeof(Head_Damage_Victim); index++)
		precache_sound(Head_Damage_Victim[index]);
	for(new index = 0; index < sizeof(Body_Damage_Take); index++)
		precache_sound(Body_Damage_Take[index]);
	for(new index = 0; index < sizeof(Body_Damage_Victim); index++)
		precache_sound(Body_Damage_Victim[index]);
	for(new index = 0; index < sizeof(Barrier_Hit); index++)
		precache_sound(Barrier_Hit[index]);
	


	new szMapName[32]; get_mapname(szMapName, 31);
	if (contain(szMapName, "warehouse") >= 0 || contain(szMapName, "bunnyyard") >= 0)
	{
		new linedata[128], Skyboxes[32]; formatex(Skyboxes, charsmax(Skyboxes), "decoy2");
		set_cvar_string("sv_skyname", Skyboxes);
		formatex(linedata, charsmax(linedata), "gfx/env/%sbk.tga", Skyboxes);
		precache_generic(linedata);
		formatex(linedata, charsmax(linedata), "gfx/env/%sdn.tga", Skyboxes);
		precache_generic(linedata);
		formatex(linedata, charsmax(linedata), "gfx/env/%sft.tga", Skyboxes);
		precache_generic(linedata);
		formatex(linedata, charsmax(linedata), "gfx/env/%slf.tga", Skyboxes);
		precache_generic(linedata);
		formatex(linedata, charsmax(linedata), "gfx/env/%srt.tga", Skyboxes);
		precache_generic(linedata);
		formatex(linedata, charsmax(linedata), "gfx/env/%sup.tga", Skyboxes);
		precache_generic(linedata);
	}


	Log("%s/plugin_precache_end", PLUGIN);
	precache_model(Skill_Resources[18]);
	precache_model(Skill_Resources[39]);
}

public plugin_end()
{
	Log("%s/plugin_end", PLUGIN);

	Destroy_Arrays();
}

public Apply_Cvars()
{
	Log("%s/Apply_Cvars", PLUGIN);

	new cfgdir[32]; get_configsdir(cfgdir, charsmax(cfgdir));
	server_cmd("exec %s/valorant_tdm.cfg", cfgdir);
}

public BlockedObj_Spawn(entityIndex)
{
	Log("%s/BlockedObj_Spawn", PLUGIN);

	if(is_nullent(entityIndex))
		return FMRES_IGNORED;
	
	new classNAME[32], Float:vOrigin[3], Float:vAngle[3]; get_entvar(entityIndex, var_classname, classNAME, sizeof(classNAME));
	if(equal(classNAME, "info_player_deathmatch"))
	{
		get_entvar(entityIndex, var_origin, vOrigin);
		get_entvar(entityIndex, var_angles, vAngle);
		ArrayPushArray(Array_attackerSpawnOrigin_Map, vOrigin);
		ArrayPushCell(Array_attackerSpawnAngle_Map, floatround(vAngle[1]));
		return FMRES_IGNORED;
	} else if(equal(classNAME, "info_player_start")) {
		get_entvar(entityIndex, var_origin, vOrigin);
		get_entvar(entityIndex, var_angles, vAngle);
		ArrayPushArray(Array_defenderSpawnOrigin_Map, vOrigin);
		ArrayPushCell(Array_defenderSpawnAngle_Map, floatround(vAngle[1]));
		return FMRES_IGNORED;
	}

	new BlockedObj[][] =
	{
		"func_bomb_target",
		"info_bomb_target",
		"info_vip_start",
		"func_vip_safetyzone",
		"func_escapezone",
		"hostage_entity",
		"monster_scientist",
		"func_hostage_rescue",
		"info_hostage_rescue",
		"item_longjump",
		"func_vehicle",
		"func_buyzone",
		"env_rain",
		"env_snow",
		"env_fog",
		"weaponbox",
		"armoury_entity"
	}


	for(new index = 0; index < sizeof BlockedObj; index++)
	{
		if (equal(classNAME, BlockedObj[index]))
		{
			engfunc(EngFunc_RemoveEntity, entityIndex);
			return FMRES_SUPERCEDE;
		}
	}
	
	return FMRES_IGNORED;
}

public Arrays()
{
	Log("%s/Arrays", PLUGIN);

	mapName = ArrayCreate(32);

	Array_playerCONNECTED = ArrayCreate(1, 1);
	Array_playerALIVE = ArrayCreate(1, 1);
	Array_playerDEAD = ArrayCreate(1, 1);
	Array_playerDEFENDERS = ArrayCreate(1, 1);
	Array_playerATTACKERS = ArrayCreate(1, 1);

	Array_itemORIGIN = ArrayCreate(3, 1);
	Array_itemANGLEY = ArrayCreate(1, 1);
	Array_itemTYPE = ArrayCreate(1, 1);
	Array_boxDISTANCE = ArrayCreate(1, 1);

	Array_itemORIGIN_Menu = ArrayCreate(3, 1);
	Array_itemANGLEY_Menu = ArrayCreate(1, 1);
	Array_itemTYPE_Menu = ArrayCreate(1, 1);
	Array_boxDISTANCE_Menu = ArrayCreate(1, 1);

	Array_semiclipATTACKER = ArrayCreate(1, 1);
	Array_semiclipDEFENDER = ArrayCreate(1, 1);

	for(new entityIndex = 1; entityIndex < 1366; entityIndex++)
	{
		entityCHILDRENS[entityIndex] = ArrayCreate(1, 1);
	}

	Array_attackerSpawnOrigin_Map = ArrayCreate(3, 1);
	Array_attackerSpawnAngle_Map = ArrayCreate(1, 1);
	Array_defenderSpawnOrigin_Map = ArrayCreate(3, 1);
	Array_defenderSpawnAngle_Map = ArrayCreate(1, 1);

	Array_attackerSpawnOrigin = ArrayCreate(3, 1);
	Array_attackerSpawnAngle = ArrayCreate(1, 1);
	Array_defenderSpawnOrigin = ArrayCreate(3, 1);
	Array_defenderSpawnAngle = ArrayCreate(1, 1);

	Array_entitiesWillREMOVE = ArrayCreate(1, 1);

	Array_barrierENTITIES = ArrayCreate(1, 1);
	playerBOT = ArrayCreate(1, 1);

	botFollowPoint = ArrayCreate(3, 1);

	for(new clientIndex = 1, victimIndex, bodyGroup; clientIndex <= MAX_PLAYERS; clientIndex++)
	{
		botFollowPoint2[clientIndex] = ArrayCreate(1, 1);

		playerEnemy[clientIndex] = ArrayCreate(1, 1);

		for(new index = ASAMA_1; index <= ASAMA_FINAL; index++)
		{
			MyStageWeapons[clientIndex][index] = NULLENT;
		}

		Array_DeathSounds[clientIndex] = ArrayCreate(128, 1);
		Array_PainHeadSounds[clientIndex] = ArrayCreate(128, 1);
		Array_PainBodySounds[clientIndex] = ArrayCreate(128, 1);
		Array_HeadshotKillSounds[clientIndex] = ArrayCreate(128, 1);
		Array_KillSounds[clientIndex] = ArrayCreate(128, 1);
		Array_3KillSounds[clientIndex] = ArrayCreate(128, 1);
		Array_4KillSounds[clientIndex] = ArrayCreate(128, 1);
		Array_5KillSounds[clientIndex] = ArrayCreate(128, 1);
		Array_AceSounds[clientIndex] = ArrayCreate(128, 1);
		Array_HealSounds[clientIndex] = ArrayCreate(128, 1);
		Array_AlmostWinSounds[clientIndex] = ArrayCreate(128, 1);
		Array_WinSounds[clientIndex] = ArrayCreate(128, 1);
		Array_CantUseSounds[clientIndex] = ArrayCreate(128, 1);
		Array_UltReadySounds[clientIndex] = ArrayCreate(128, 1);
		Array_Skill1Sounds[clientIndex] = ArrayCreate(128, 1);
		Array_Skill2Sounds[clientIndex] = ArrayCreate(128, 1);

		playersEnemy[clientIndex] = ArrayCreate(1, 1);
		playersTotalDamage[clientIndex] = ArrayCreate(1, 1);

		for(bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
		{
			playersDamageBody[clientIndex][bodyGroup] = ArrayCreate(1, 1);
			playersHitsBody[clientIndex][bodyGroup] = ArrayCreate(1, 1);
		}

		for(victimIndex = 1; victimIndex <= MAX_PLAYERS; victimIndex++) 
		{
			playerID[clientIndex][victimIndex] = NULLENT;
		}
	}

	playersSTEAMID = ArrayCreate(32, 1);
	playersCONNECTED = ArrayCreate(1, 1);
	playersAGENT = ArrayCreate(1, 1);
	playersSCORE = ArrayCreate(1, 1);
	playersDEATH = ArrayCreate(1, 1);
	playersCOOLDOWN = ArrayCreate(1, 1);

	for(new index = ASAMA_1; index <= ASAMA_FINAL; index++) 
		playersStageWEAPONS[index] = ArrayCreate(1, 1);

	Array_weaponOrbENTITIES = ArrayCreate(1, 1);

	for(new clientIndex = 1; clientIndex <= MAX_PLAYERS; clientIndex++) 
	{
		ArrayWillRemoveEntities[clientIndex] = ArrayCreate(1, 1);
	}
}

public Destroy_Arrays()
{	
	Log("%s/Destroy_Arrays", PLUGIN);
	
	ArrayDestroy(mapName);

	ArrayDestroy(Array_playerCONNECTED);
	ArrayDestroy(Array_playerALIVE);
	ArrayDestroy(Array_playerDEAD);
	ArrayDestroy(Array_playerDEFENDERS);
	ArrayDestroy(Array_playerATTACKERS);

	ArrayDestroy(Array_itemORIGIN);
	ArrayDestroy(Array_itemANGLEY);
	ArrayDestroy(Array_itemTYPE);
	ArrayDestroy(Array_boxDISTANCE);

	ArrayDestroy(Array_itemORIGIN_Menu);
	ArrayDestroy(Array_itemANGLEY_Menu);
	ArrayDestroy(Array_itemTYPE_Menu);
	ArrayDestroy(Array_boxDISTANCE_Menu);

	ArrayDestroy(Array_semiclipATTACKER);
	ArrayDestroy(Array_semiclipDEFENDER);

	TotalSemiclipATTACKER = 0;
	TotalSemiclipDEFENDER = 0;

	for(new entityIndex = 1; entityIndex < 1366; entityIndex++)
	{
		ArrayDestroy(entityCHILDRENS[entityIndex]);
		entityTotalCHILDRENS[entityIndex] = 0;
	}

	ArrayDestroy(Array_attackerSpawnOrigin_Map);
	ArrayDestroy(Array_attackerSpawnAngle_Map);
	ArrayDestroy(Array_defenderSpawnOrigin_Map);
	ArrayDestroy(Array_defenderSpawnAngle_Map);

	ArrayDestroy(Array_attackerSpawnOrigin);
	ArrayDestroy(Array_attackerSpawnAngle);
	ArrayDestroy(Array_defenderSpawnOrigin);
	ArrayDestroy(Array_defenderSpawnAngle);

	ArrayDestroy(Array_entitiesWillREMOVE);

	ArrayDestroy(Array_barrierENTITIES);

	ArrayDestroy(playerBOT);
	ArrayDestroy(botFollowPoint);

	for(new clientIndex = 1, bodyGroup; clientIndex <= MAX_PLAYERS; clientIndex++)
	{
		ArrayDestroy(botFollowPoint2[clientIndex]);
		ArrayDestroy(playerEnemy[clientIndex]);
		ArrayDestroy(Array_DeathSounds[clientIndex]);
		ArrayDestroy(Array_PainHeadSounds[clientIndex]);
		ArrayDestroy(Array_PainBodySounds[clientIndex]);
		ArrayDestroy(Array_HeadshotKillSounds[clientIndex]);
		ArrayDestroy(Array_KillSounds[clientIndex]);
		ArrayDestroy(Array_3KillSounds[clientIndex]);
		ArrayDestroy(Array_4KillSounds[clientIndex]);
		ArrayDestroy(Array_5KillSounds[clientIndex]);
		ArrayDestroy(Array_AceSounds[clientIndex]);
		ArrayDestroy(Array_HealSounds[clientIndex]);
		ArrayDestroy(Array_AlmostWinSounds[clientIndex]);
		ArrayDestroy(Array_WinSounds[clientIndex]);
		ArrayDestroy(Array_CantUseSounds[clientIndex]);
		ArrayDestroy(Array_UltReadySounds[clientIndex]);
		ArrayDestroy(Array_Skill1Sounds[clientIndex]);
		ArrayDestroy(Array_Skill2Sounds[clientIndex]);

		ArrayDestroy(playersEnemy[clientIndex]);
		ArrayDestroy(playersTotalDamage[clientIndex]);
		for(bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
		{
			ArrayDestroy(playersDamageBody[clientIndex][bodyGroup]);
			ArrayDestroy(playersHitsBody[clientIndex][bodyGroup]);
		}
	}

	ArrayDestroy(playersSTEAMID);
	ArrayDestroy(playersCONNECTED);
	ArrayDestroy(playersAGENT);
	ArrayDestroy(playersSCORE);
	ArrayDestroy(playersDEATH);
	ArrayDestroy(playersCOOLDOWN);

	for(new index = ASAMA_1; index <= ASAMA_FINAL; index++) 
		ArrayDestroy(playersStageWEAPONS[index]);

	ArrayDestroy(Array_weaponOrbENTITIES);

	for(new clientIndex = 1; clientIndex <= MAX_PLAYERS; clientIndex++) 
	{
		ArrayDestroy(ArrayWillRemoveEntities[clientIndex]);
	}
}

public Debug()
{
	new mapNAME[32]; get_mapname(mapNAME, charsmax(mapNAME));
	new currentTIME[64]; get_time("%m-%d-%Y - %H-%M", currentTIME, charsmax(currentTIME));
	formatex(szLOGNAME, charsmax(szLOGNAME), "%s - %s", mapNAME, currentTIME);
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

public OnNewRound()
{
	Log("%s/OnNewRound", PLUGIN);

	remove_task(TASK_ROUND_STATES, 1);

	currentSTAGE = ASAMA_1;

	for(new clientIndex = 1, bodyGroup, victimIndex; clientIndex <= MAX_PLAYERS; clientIndex++)
	{
		MyLastKiller[clientIndex] = NULLENT;

		if(is_user_connected(clientIndex)) client_cmd(clientIndex, "stopsound");
		myTotalDamage[clientIndex] = 0.0;

		ArrayClear(playersEnemy[clientIndex]);
		ArrayClear(playersTotalDamage[clientIndex]);

		for(bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
		{
			ArrayClear(playersDamageBody[clientIndex][bodyGroup]);
			ArrayClear(playersHitsBody[clientIndex][bodyGroup]);
		}

		for(victimIndex = 1; victimIndex <= MAX_PLAYERS; victimIndex++) 
		{
			playerID[clientIndex][victimIndex] = NULLENT;
		}
	}

	for(new arrayIndex = ArraySize(Array_entitiesWillREMOVE)-1, entityIndex; arrayIndex >= 0; arrayIndex--)
	{
		entityIndex = ArrayGetCell(Array_entitiesWillREMOVE, arrayIndex);
		UTIL_RemoveEntity(entityIndex, 0.0);
	}

	attackersHaveBARRIER = false;
	defendersHaveBARRIER = false;

	new Float:vOrigin[3], Float:vAngle[3], Float:vMins[3], Float:vMaxs[3], pointType, Float:boxDISTANCE;
	for(new arrayIndex = ArraySize(Array_itemTYPE)-1; arrayIndex >= 0; arrayIndex--)
	{
		ArrayGetArray(Array_itemORIGIN, arrayIndex, vOrigin, 3);

		if((vAngle[1] = float(ArrayGetCell(Array_itemANGLEY, arrayIndex))) == 1.0) vAngle[1] = 0.0;
		
		pointType = ArrayGetCell(Array_itemTYPE, arrayIndex);
		boxDISTANCE = float(ArrayGetCell(Array_boxDISTANCE, arrayIndex));

		if(pointType == POINT_TYPE_INVISIBLE_WALL || pointType == POINT_TYPE_ATTACKER_ENERGY_BARRIER || pointType == POINT_TYPE_DEFENDER_ENERGY_BARRIER)
		{
			if(vAngle[1] == 0.0 || vAngle[1] == 180.0) {
				vMins[1] = -boxDISTANCE;
				vMaxs[1] = boxDISTANCE;

				vMins[0] = -5.0;
				vMaxs[0] = 5.0;
			} else if(vAngle[1] == 90.0 || vAngle[1] == 270.0) {
				vMins[0] = -boxDISTANCE;
				vMaxs[0] = boxDISTANCE;

				vMins[1] = -5.0;
				vMaxs[1] = 5.0;
			}

			vMaxs[2] = boxDISTANCE*2.0;
		} else if(pointType != POINT_TYPE_ATTACKER_POINT && pointType != POINT_TYPE_DEFENDER_POINT && pointType != POINT_TYPE_BOT_FOLLOW) {
			vMins[0] = -boxDISTANCE;
			vMins[1] = -boxDISTANCE;

			vMaxs[0] = boxDISTANCE;
			vMaxs[1] = boxDISTANCE;
			vMaxs[2] = boxDISTANCE;
		}
		vAngle[1] -= 180.0;
		switch(pointType)
		{
			case POINT_TYPE_INVISIBLE_WALL:
			{
				Create_InvisibleWall(vOrigin, vAngle, vMins, vMaxs);
			}
			case POINT_TYPE_ATTACKER_ENERGY_BARRIER:
			{
				attackersHaveBARRIER = true
				Create_EnergyBarrier(vOrigin, vAngle, vMins, vMaxs, TEAM_ATTACKERS);
			}
			case POINT_TYPE_DEFENDER_ENERGY_BARRIER:
			{
				defendersHaveBARRIER = true
				Create_EnergyBarrier(vOrigin, vAngle, vMins, vMaxs, TEAM_DEFENDERS);
			}
			
			
			
		}
	}

	RequestFrame("Remove_MapEntities");
	ExecuteForward(g_fwRoundNew, g_fwRet);
}

stock remove_entity_name(const eName[])
{
	new iEntity = find_ent_by_class(-1, eName);
	while (iEntity > 0)
	{
		remove_entity(iEntity);
		iEntity = find_ent_by_class(-1, eName);
	}

	return 1;
}

public Remove_MapEntities()
{
	Log("%s/Remove_MapEntities", PLUGIN);
	Remove_Breakable_Entities();
	remove_entity_name("armoury_entity");
}

public OnFreezeTimeEnd()
{
	Log("%s/OnFreezeTimeEnd", PLUGIN);

	for(new arrayIndex = ArraySize(Array_barrierENTITIES)-1, barrierEntity; arrayIndex >= 0; arrayIndex--)
	{
		barrierEntity = ArrayGetCell(Array_barrierENTITIES, arrayIndex);

		if(get_entvar(barrierEntity, var_solid) == SOLID_TRIGGER)
		{
			SetTouch(barrierEntity, "Touch_PlayerToBarrier");
		} else {
			Semiclip_Entity(barrierEntity, get_entvar(barrierEntity, var_team));
		}
	}

	bCustomAudio = true;
	rg_send_audio(0, Announcer_Sounds[random_num(2, 7)]);
	bCustomAudio = false;

	for(new arrayIndex = ArraySize(Array_playerALIVE)-1, clientIndex, weaponEntity; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerALIVE, arrayIndex);

		

		if((playerTEAM[clientIndex] == TEAM_ATTACKERS && attackersHaveBARRIER) || (playerTEAM[clientIndex] == TEAM_DEFENDERS && defendersHaveBARRIER)) {
			new params[1]; params[0] = clientIndex;
			set_task(immortalTime, "Task_Immortal_End", clientIndex+TASK_PLAYER_IMMORTAL, params, sizeof(params));
			set_task(0.1, "Task_BarrierInside_Sound", clientIndex+TASK_PLAYER_IMMORTAL, params, sizeof(params));
		} else {
			set_user_rendering(clientIndex);
			playerInBASE[clientIndex] = false;
		}
	}

		ExecuteForward(g_fwRoundStart, g_fwRet);
}

public Remove_Breakable_Entities()
{
	new szMapName[32]; get_mapname(szMapName, sizeof (szMapName));
	if(equal(szMapName, "de_aztec"))
	{
		new iEntity = find_ent_by_class(-1, "func_breakable"), entityIndex;
		while (iEntity > entityIndex)
		{
			set_entvar(iEntity, var_health, 1.0);
			set_entvar(iEntity, var_takedamage, DAMAGE_YES);
			ExecuteHamB(Ham_TakeDamage, iEntity, 0, 0, 100.0, DMG_BULLET);
		
			entityIndex = find_ent_by_class(-1, "func_breakable");
			iEntity = entityIndex;
		}
	} else {
		remove_entity_name("func_breakable");
	}
}

public Task_BarrierInside_Sound(params[], taskid)
{
	new clientIndex = params[0];

	Log("%s/Task_BarrierInside_Sound", PLUGIN);

	if(strlen(barrierInsideSound)) 
	{
		rh_emit_sound(clientIndex, clientIndex, CHAN_ITEM, barrierInsideSound, 0.15, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	}
}

public OnRemovedEntity(const entityIndex)
{
	Log("%s/OnRemovedEntity %i", PLUGIN, entityIndex);

	if(bSemiclipATTACKER[entityIndex])
	{
		bSemiclipATTACKER[entityIndex] = false;

		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, entityIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
			TotalSemiclipATTACKER--;
		}
	} 

	if(bSemiclipDEFENDER[entityIndex]) 
	{
		bSemiclipDEFENDER[entityIndex] = false;

		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, entityIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
			TotalSemiclipDEFENDER--;
		}
	}

	if(bEntityHavePARENT[entityIndex])
	{
		Log("%s/OnRemovedEntity %i PARENT", PLUGIN, entityIndex);

		bEntityHavePARENT[entityIndex] = false;

		new parentEntity = entityPARENT[entityIndex];
		if(parentEntity != NULLENT)
		{
			new arrayIndex;
			if((arrayIndex = ArrayFindValue(entityCHILDRENS[parentEntity], entityIndex)) != -1)
			{
				ArrayDeleteItem(entityCHILDRENS[parentEntity], arrayIndex);
				entityTotalCHILDRENS[parentEntity]--;
			}
			entityPARENT[entityIndex] = NULLENT;
		}
	}

	if(entityTotalCHILDRENS[entityIndex] > 0)
	{
		Log("%s/OnRemovedEntity %i CHILDRENS", PLUGIN, entityIndex);

		for(new arrayIndex = entityTotalCHILDRENS[entityIndex]-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = ArrayGetCell(entityCHILDRENS[entityIndex], arrayIndex);

			if(bProwlerEntity[childrenEntity])
				set_entvar(childrenEntity, var_parent, 0);

			UTIL_RemoveEntity(childrenEntity, 0.0);
		}
	}

	if(entityWillREMOVE[entityIndex])
	{
		Log("%s/OnRemovedEntity %i WILLREMOVE", PLUGIN, entityIndex);

		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_entitiesWillREMOVE, entityIndex)) != -1)
			ArrayDeleteItem(Array_entitiesWillREMOVE, arrayIndex);

		entityWillREMOVE[entityIndex] = false;
	}

	if(entityBARRIER[entityIndex])
	{
		Log("%s/OnRemovedEntity %i BARRIER", PLUGIN, entityIndex);

		remove_task(entityIndex+TASK_BARRIER_LINES);

		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_barrierENTITIES, entityIndex)) != -1)
			ArrayDeleteItem(Array_barrierENTITIES, arrayIndex);

		entityBARRIER[entityIndex] = false;
	}

	if(task_exists(entityIndex+TASK_REMOVE_ENTITY, 1))
	{
		remove_task(entityIndex+TASK_REMOVE_ENTITY);
	}

	if(task_exists(entityIndex+TASK_ORB_COOLDOWN, 1))
	{
		remove_task(entityIndex+TASK_ORB_COOLDOWN);
	}

	if(task_exists(entityIndex+TASK_WEAPON, 1))
	{
		remove_task(entityIndex+TASK_WEAPON);
	}

	if(task_exists(entityIndex+TASK_BOMB, 1))
	{
		remove_task(entityIndex+TASK_BOMB);
	}

	if(bMuteEntity[entityIndex])
	{
		rh_emit_sound(entityIndex, 0, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_IDLE, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
		rh_emit_sound(entityIndex, 0, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		bMuteEntity[entityIndex] = false;
	}

	

	if(bEntityHaveTeam[entityIndex])
	{
		bEntityHaveTeam[entityIndex] = false;
	}

	if(bEntitySprite[entityIndex])
	{
		Log("%s/OnRemovedEntity %i SPRITE", PLUGIN, entityIndex);

		bEntitySprite[entityIndex] = false;
		bEntityFullPack[entityIndex] = false;

		remove_task(entityIndex+TASK_VIEWSPRITE, 1);

		new clientIndex = get_entvar(entityIndex, var_owner);
		if(clientIndex > 0 && clientIndex <= MAX_PLAYERS)
		{
			new iArrayID;
			if((iArrayID = ArrayFindValue(ArrayWillRemoveEntities[clientIndex], entityIndex)) != -1)
			{
				ArrayDeleteItem(ArrayWillRemoveEntities[clientIndex], iArrayID);
				iTotalWillRemoveEntities[clientIndex]--;
			}
		}
	}

	if(bSkyBoxEntity[entityIndex])
	{
		new clientIndex = get_entvar(entityIndex, var_owner);
		if(clientIndex > 0 && clientIndex <= MAX_PLAYERS)
		{
			mySkyBox[clientIndex] = -1;
		}
		bSkyBoxEntity[entityIndex] = false;
	}

	

	
	
	

	if(bDeadlockEffect[entityIndex]) bDeadlockEffect[entityIndex] = false;
	if(bEntityMap[entityIndex]) bEntityMap[entityIndex] = false;
	if(bRazeBomb[entityIndex]) bRazeBomb[entityIndex] = false;

	
	bEyeEntity[entityIndex] = false;
	bDeadlockEntity[entityIndex] = false;
	bProwlerEntity[entityIndex] = false;
	bEntityPersist[entityIndex] = false;
}

public client_putinserver(clientIndex)
{
	if(!is_user_connected(clientIndex))
		return;
	
	static bool:hamBOT;
	if(!hamBOT && !valo_is_real_bot(clientIndex) && is_user_bot(clientIndex))
	{
		haveBot = true;

		hamBOT = true
		//set_task(0.1, "RegisterHamBot", clientIndex)
	}

	Log("%s/client_putinserver (client %i)", PLUGIN, clientIndex);

	client_cmd(clientIndex, "crosshair 1");

	get_user_name(clientIndex, playerNAME[clientIndex], sizeof(playerNAME));
	if(!is_user_bot(clientIndex))
	{
		static szPlayerIP[17]; get_user_ip(clientIndex, szPlayerIP, charsmax(szPlayerIP));
		geoip_country_ex(szPlayerIP, playerCOUNTRY[clientIndex], charsmax(playerCOUNTRY));
		if(!strlen(playerCOUNTRY[clientIndex])) playerCOUNTRY[clientIndex] = "-";

		bPlayerTurkish[clientIndex] = equal(playerCOUNTRY[clientIndex], "Turkey") ? true : false;

		client_cmd(clientIndex, "setinfo ^"lang^" ^"%s^"", bPlayerTurkish[clientIndex] ? "tr" : "en");
		set_user_info(clientIndex, "lang", bPlayerTurkish[clientIndex] ? "tr" : "en");
	
		for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
		{
			playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);

			if(is_user_bot(playerIndex))
				continue;

			Color_Chat(playerIndex, 0, "!g[%s]!n %L", PLUGIN, playerIndex, "PLAYER_CONNECTED", playerNAME[clientIndex], playerCOUNTRY[clientIndex]);	
		}
	} 

	if(ArrayFindValue(Array_playerCONNECTED, clientIndex) == -1)
		ArrayPushCell(Array_playerCONNECTED, clientIndex);

	if(ArrayFindValue(Array_playerDEAD, clientIndex) == -1)
		ArrayPushCell(Array_playerDEAD, clientIndex);

	bFovTYPE[clientIndex] = false;

		

	playerDefaultFOV[clientIndex] = bFovTYPE[clientIndex] ? 105 : 90;

	new totalPlayer;
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
	{
		playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);

		if(is_user_bot(playerIndex))
			continue;

		totalPlayer++;	
	}

	if(!Available)
	{
		if(haveBot)
		{
			if(totalPlayer == 1)
			{
				Available = true;
				server_cmd("sv_restart 1");
			}
		} else {
			if(totalPlayer == 2)
			{
				Available = true;
				server_cmd("sv_restart 1");
			}
		}
	}



	RequestFrame("balance_teams");
}

public RegisterHamBot(clientIndex)
{
	RegisterHamFromEntity(Ham_TraceAttack, clientIndex, "TraceAttack");
	RegisterHamFromEntity(Ham_TakeDamage, clientIndex, "TakeDamage");
	RegisterHamFromEntity(Ham_TakeDamage, clientIndex, "TakeDamage_Post", true);
}

public client_disconnected(clientIndex)
{
	if(!is_user_connected(clientIndex))
		return;

	Log("%s/client_disconnected (client %i)", PLUGIN, clientIndex);

	new arrayIndex;
	if((arrayIndex = ArrayFindValue(Array_playerATTACKERS, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerATTACKERS, arrayIndex);
	if((arrayIndex = ArrayFindValue(Array_playerDEFENDERS, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerDEFENDERS, arrayIndex);
	if((arrayIndex = ArrayFindValue(Array_playerCONNECTED, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerCONNECTED, arrayIndex);
	if((arrayIndex = ArrayFindValue(Array_playerALIVE, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerALIVE, arrayIndex);
	if((arrayIndex = ArrayFindValue(Array_playerDEAD, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerDEAD, arrayIndex);
	if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, clientIndex)) != -1)
	{
		ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
		TotalSemiclipATTACKER--;
	}
	if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, clientIndex)) != -1)
	{
		ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
		TotalSemiclipDEFENDER--;
	}

	bSemiclipATTACKER[clientIndex] = false;
	bSemiclipDEFENDER[clientIndex] = false;
	bPlayerTurkish[clientIndex] = false;
	lastBODY[clientIndex] = 0;
	MyLastKiller[clientIndex] = NULLENT;

	if(entityTotalCHILDRENS[clientIndex] > 0)
	{
		for(new arrayIndex = entityTotalCHILDRENS[clientIndex]-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = ArrayGetCell(entityCHILDRENS[clientIndex], arrayIndex);
			UTIL_RemoveEntity(childrenEntity, 0.0);
		}
	}

	if(playerUsingMenu == clientIndex) playerUsingMenu = NULLENT;

	remove_task(clientIndex+TASK_CONFIG_MENU, 1);
	remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1);
	remove_task(clientIndex+TASK_PLAYER_PUSH, 1);
	remove_task(clientIndex+TASK_PLAYER_DASH, 1);
	remove_task(clientIndex+TASK_LEERBLIND, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION_END, 1);
	remove_task(clientIndex+TASK_PLAYER_SPEED_END, 1);
	remove_task(clientIndex+TASK_DAMAGEHUD, 1);
	remove_task(clientIndex+TASK_WEAPON_UPGRADE, 1);
	remove_task(clientIndex+TASK_FIX_ORIGIN, 1);

	playerTEAM[clientIndex] = TEAM_UNASSIGNEDS;
	set_entvar(clientIndex, var_team, TEAM_UNASSIGNEDS);

	ArrayClear(Array_DeathSounds[clientIndex]);
	ArrayClear(Array_PainHeadSounds[clientIndex]);
	ArrayClear(Array_PainBodySounds[clientIndex]);
	ArrayClear(Array_HeadshotKillSounds[clientIndex]);
	ArrayClear(Array_KillSounds[clientIndex]);
	ArrayClear(Array_3KillSounds[clientIndex]);
	ArrayClear(Array_4KillSounds[clientIndex]);
	ArrayClear(Array_5KillSounds[clientIndex]);
	ArrayClear(Array_AceSounds[clientIndex]);
	ArrayClear(Array_HealSounds[clientIndex]);
	ArrayClear(Array_AlmostWinSounds[clientIndex]);
	ArrayClear(Array_WinSounds[clientIndex]);
	ArrayClear(Array_CantUseSounds[clientIndex]);
	ArrayClear(Array_UltReadySounds[clientIndex]);
	ArrayClear(Array_Skill1Sounds[clientIndex]);
	ArrayClear(Array_Skill2Sounds[clientIndex]);

	playerAgentID[clientIndex] = NULLENT;

	ArrayClear(playersEnemy[clientIndex]);
	ArrayClear(playersTotalDamage[clientIndex]);

	remove_task(clientIndex+TASK_BOTDEATH, 1);
	remove_task(clientIndex+TASK_BOT_SEARCHENEMY, 1);
	remove_task(clientIndex+TASK_BOT_FIRE, 1);
	
	for(new bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
	{
		ArrayClear(playersDamageBody[clientIndex][bodyGroup]);
		ArrayClear(playersHitsBody[clientIndex][bodyGroup]);
	}

	for(new victimIndex = 1; victimIndex <= MAX_PLAYERS; victimIndex++) 
	{
		playerID[clientIndex][victimIndex] = NULLENT;
	}
	
	Reset_Player_From_Attackers(clientIndex);


	bHideTeammates[clientIndex] = false;

	new totalPlayer;
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
	{
		playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);

		if(is_user_bot(playerIndex))
			continue;

		totalPlayer++;	
	}

	if(Available)
	{
		if(haveBot)
		{
			if(!totalPlayer)
			{
				Available = false;
			}
		} else {
			if(totalPlayer <= 1)
			{
				Available = false;
			}
		}
	}

	RequestFrame("balance_teams");
}

Change_WeaponList(const clientIndex, const weaponEntity, szSpriteName[], bool:bCrosshair)
{
	Log("%s/Change_WeaponList", PLUGIN);

	static Message_WeaponList;
	if(!Message_WeaponList) Message_WeaponList = get_user_msgid("WeaponList");

	if(weaponEntity > 0)
	{
		static WEAPON_ID; WEAPON_ID = rg_get_iteminfo(weaponEntity, ItemInfo_iId);

		if(bCrosshair && strlen(myCROSSHAIR[clientIndex]) && contain(szSpriteName, "_zoom") == -1 && contain(szSpriteName, "bucky") == -1 && contain(szSpriteName, "judge") == -1 && contain(szSpriteName, "shorty") == -1) 
			formatex(szSpriteName, 64, "Jenessee_Valorant/weapons/%s", myCROSSHAIR[clientIndex]);
		
		message_begin(MSG_ONE, Message_WeaponList, _, clientIndex);  
		write_string(szSpriteName);				
		write_byte(WEAPON_ID == CSW_HEGRENADE ? 12 : rg_get_weapon_info(WEAPON_ID, WI_AMMO_TYPE));
		write_byte(WEAPON_ID == CSW_HEGRENADE ? 1 : rg_get_iteminfo(weaponEntity, ItemInfo_iMaxAmmo1));				
		write_byte(-1);												
		write_byte(-1);												
		write_byte(bCrosshair ? 0 : rg_get_iteminfo(weaponEntity, ItemInfo_iSlot));			
		write_byte(bCrosshair ? 11 : rg_get_iteminfo(weaponEntity, ItemInfo_iPosition));		
		write_byte(bCrosshair ? 2 : WEAPON_ID);									
		write_byte(0);												
		message_end();
	} else {
		message_begin(MSG_ONE, Message_WeaponList, _, clientIndex);
		write_string(szSpriteName);
		write_byte(12)
		write_byte(1)
		write_byte(-1)
		write_byte(-1)
		write_byte(3);
		write_byte(1);
		write_byte(CSW_HEGRENADE);
		write_byte(24);
		message_end();
	}
}

public OnDefaultDeploy(const weaponEntity, const szViewModel[], const szWeaponModel[], const iAnim, const szAnimExt[], const skiplocal) 
{
	new clientIndex = get_member(weaponEntity, m_pPlayer), Impulse = get_entvar(weaponEntity, var_impulse); 
	
	Log("%s/OnDefaultDeploy", PLUGIN);
	
	for(new arrayIndex = iTotalWillRemoveEntities[clientIndex]-1, entityMODEL[128], entityIndex; arrayIndex >= 0; arrayIndex--)
	{	
		entityIndex = ArrayGetCell(ArrayWillRemoveEntities[clientIndex], arrayIndex);
		get_entvar(entityIndex, var_model, entityMODEL, charsmax(entityMODEL));
		if(equal(entityMODEL, weaponChangeSPRITE) || equal(entityMODEL, Kill_Mark[0][1]) || equal(entityMODEL, Kill_Mark[1][1]) || equal(entityMODEL, Kill_Mark[2][1]) || equal(entityMODEL, Kill_Mark[3][1]) || equal(entityMODEL, Kill_Mark[4][1]))
			continue;

		UTIL_RemoveEntity(entityIndex, 0.0);
	}
	
	if(currentWeaponENTITY[clientIndex] != NULLENT) 
	{
		lastWeaponENTITY[clientIndex] = currentWeaponENTITY[clientIndex];

		remove_task(currentWeaponENTITY[clientIndex]+TASK_WEAPON);
		
		if(!is_nullent(currentWeaponENTITY[clientIndex])) SetThink(currentWeaponENTITY[clientIndex], "");
		currentWeaponENTITY[clientIndex] = NULLENT;
	} 

	currentWeaponENTITY[clientIndex] = weaponEntity;
	lastBODY[clientIndex] = 0;

	remove_task(weaponEntity+TASK_WEAPON, 1);
}

public Task_Fix_Origin(params[], taskid)
{
	new clientIndex = params[0]; 
	if(playerTEAM[clientIndex] == TEAM_ATTACKERS) {
		new arraySize = ArraySize(Array_attackerSpawnOrigin);
		if(arraySize)
		{
			new arrayIndex = random_num(0, arraySize-1);
			new Float:vOrigin[3], Float:vAngle[3];
			ArrayGetArray(Array_attackerSpawnOrigin, arrayIndex, vOrigin);
			vAngle[1] = Float:ArrayGetCell(Array_attackerSpawnAngle, arrayIndex);

			set_entvar(clientIndex, var_origin, vOrigin);
			set_entvar(clientIndex, var_angles, vAngle);
			set_entvar(clientIndex, var_v_angle, vAngle);
			set_entvar(clientIndex, var_fixangle, 1);
		} else {
			arraySize = ArraySize(Array_attackerSpawnOrigin_Map);
			if(arraySize)
			{
				new arrayIndex = random_num(0, arraySize-1);
				new Float:vOrigin[3], Float:vAngle[3];
				ArrayGetArray(Array_attackerSpawnOrigin_Map, arrayIndex, vOrigin);
				vAngle[1] = Float:ArrayGetCell(Array_attackerSpawnAngle_Map, arrayIndex);

				set_entvar(clientIndex, var_origin, vOrigin);
				set_entvar(clientIndex, var_angles, vAngle);
				set_entvar(clientIndex, var_v_angle, vAngle);
				set_entvar(clientIndex, var_fixangle, 1);
			}
		}

		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, clientIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
			TotalSemiclipDEFENDER--;
		}

		if(ArrayFindValue(Array_semiclipATTACKER, clientIndex) == -1)
		{
			ArrayPushCell(Array_semiclipATTACKER, clientIndex);
			TotalSemiclipATTACKER++;
		}

		bSemiclipDEFENDER[clientIndex] = false;
		bSemiclipATTACKER[clientIndex] = true;
	} else if(playerTEAM[clientIndex] == TEAM_DEFENDERS) {
		new arraySize = ArraySize(Array_defenderSpawnOrigin);
		if(arraySize)
		{
			new arrayIndex = random_num(0, arraySize-1);
			new Float:vOrigin[3], Float:vAngle[3];
			ArrayGetArray(Array_defenderSpawnOrigin, arrayIndex, vOrigin);
			vAngle[1] = Float:ArrayGetCell(Array_defenderSpawnAngle, arrayIndex);

			set_entvar(clientIndex, var_origin, vOrigin);
			set_entvar(clientIndex, var_angles, vAngle);
			set_entvar(clientIndex, var_v_angle, vAngle);
			set_entvar(clientIndex, var_fixangle, 1);
		} else {
			arraySize = ArraySize(Array_defenderSpawnOrigin_Map);
			if(arraySize)
			{
				new arrayIndex = random_num(0, arraySize-1);
				new Float:vOrigin[3], Float:vAngle[3];
				ArrayGetArray(Array_defenderSpawnOrigin_Map, arrayIndex, vOrigin);
				vAngle[1] = Float:ArrayGetCell(Array_defenderSpawnAngle_Map, arrayIndex);

				set_entvar(clientIndex, var_origin, vOrigin);
				set_entvar(clientIndex, var_angles, vAngle);
				set_entvar(clientIndex, var_v_angle, vAngle);
				set_entvar(clientIndex, var_fixangle, 1);
			}
		}

		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, clientIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
			TotalSemiclipATTACKER--;
		}

		if(ArrayFindValue(Array_semiclipDEFENDER, clientIndex) == -1)
		{
			ArrayPushCell(Array_semiclipDEFENDER, clientIndex);
			TotalSemiclipDEFENDER++;
		}

		bSemiclipATTACKER[clientIndex] = false;
		bSemiclipDEFENDER[clientIndex] = true;
	}		
}

public OnPlayerSpawn(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;

	Log("%s/OnPlayerSpawn (client %i)", PLUGIN, clientIndex);
	if(ArrayFindValue(Array_playerALIVE, clientIndex) == -1)
		ArrayPushCell(Array_playerALIVE, clientIndex);

	new arrayIndex;
	if((arrayIndex = ArrayFindValue(Array_playerDEAD, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerDEAD, arrayIndex);

	if(playerTEAM[clientIndex] == TEAM_ATTACKERS) {
		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, clientIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
			TotalSemiclipDEFENDER--;
		}

		if(ArrayFindValue(Array_semiclipATTACKER, clientIndex) == -1)
		{
			ArrayPushCell(Array_semiclipATTACKER, clientIndex);
			TotalSemiclipATTACKER++;
		}

		bSemiclipDEFENDER[clientIndex] = false;
		bSemiclipATTACKER[clientIndex] = true;

		new arraySize = ArraySize(Array_attackerSpawnOrigin);
		if(arraySize)
		{
			new arrayIndex = random_num(0, arraySize-1);
			new Float:vOrigin[3], Float:vAngle[3];
			ArrayGetArray(Array_attackerSpawnOrigin, arrayIndex, vOrigin);
			vAngle[1] = Float:ArrayGetCell(Array_attackerSpawnAngle, arrayIndex);

			set_entvar(clientIndex, var_origin, vOrigin);
			set_entvar(clientIndex, var_angles, vAngle);
			set_entvar(clientIndex, var_v_angle, vAngle);
			set_entvar(clientIndex, var_fixangle, 1);
		} else {
			arraySize = ArraySize(Array_attackerSpawnOrigin_Map);
			if(arraySize)
			{
				new arrayIndex = random_num(0, arraySize-1);
				new Float:vOrigin[3], Float:vAngle[3];
				ArrayGetArray(Array_attackerSpawnOrigin_Map, arrayIndex, vOrigin);
				vAngle[1] = Float:ArrayGetCell(Array_attackerSpawnAngle_Map, arrayIndex);

				set_entvar(clientIndex, var_origin, vOrigin);
				set_entvar(clientIndex, var_angles, vAngle);
				set_entvar(clientIndex, var_v_angle, vAngle);
				set_entvar(clientIndex, var_fixangle, 1);
			}
		}

	} else if(playerTEAM[clientIndex] == TEAM_DEFENDERS) {
		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, clientIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
			TotalSemiclipATTACKER--;
		}

		if(ArrayFindValue(Array_semiclipDEFENDER, clientIndex) == -1)
		{
			ArrayPushCell(Array_semiclipDEFENDER, clientIndex);
			TotalSemiclipDEFENDER++;
		}
		bSemiclipATTACKER[clientIndex] = false;
		bSemiclipDEFENDER[clientIndex] = true;
	
		new arraySize = ArraySize(Array_defenderSpawnOrigin);
		if(arraySize)
		{
			new arrayIndex = random_num(0, arraySize-1);
			new Float:vOrigin[3], Float:vAngle[3];
			ArrayGetArray(Array_defenderSpawnOrigin, arrayIndex, vOrigin);
			vAngle[1] = Float:ArrayGetCell(Array_defenderSpawnAngle, arrayIndex);

			set_entvar(clientIndex, var_origin, vOrigin);
			set_entvar(clientIndex, var_angles, vAngle);
			set_entvar(clientIndex, var_v_angle, vAngle);
			set_entvar(clientIndex, var_fixangle, 1);
		} else {
			arraySize = ArraySize(Array_defenderSpawnOrigin_Map);
			if(arraySize)
			{
				new arrayIndex = random_num(0, arraySize-1);
				new Float:vOrigin[3], Float:vAngle[3];
				ArrayGetArray(Array_defenderSpawnOrigin_Map, arrayIndex, vOrigin);
				vAngle[1] = Float:ArrayGetCell(Array_defenderSpawnAngle_Map, arrayIndex);

				set_entvar(clientIndex, var_origin, vOrigin);
				set_entvar(clientIndex, var_angles, vAngle);
				set_entvar(clientIndex, var_v_angle, vAngle);
				set_entvar(clientIndex, var_fixangle, 1);
			}
		}
	}	

	set_entvar(clientIndex, var_team, playerTEAM[clientIndex]);
	new bool:deadlockBarrier = g_RevivePending[clientIndex];
	if(entityTotalCHILDRENS[clientIndex] > 0)
	{
		for(new arrayIndex = entityTotalCHILDRENS[clientIndex]-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = ArrayGetCell(entityCHILDRENS[clientIndex], arrayIndex);
			if(bEntityPersist[childrenEntity] && !(get_entvar(childrenEntity, var_flags) & FL_KILLME) && get_entvar(clientIndex, var_team) == get_entvar(childrenEntity, var_team))
				continue;

			UTIL_RemoveEntity(childrenEntity, 0.0);
		}
	}

	if(playerUsingMenu == clientIndex) playerUsingMenu = NULLENT;

	remove_task(clientIndex+TASK_CONFIG_MENU, 1);
	remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1);
	remove_task(clientIndex+TASK_PLAYER_PUSH, 1);
	remove_task(clientIndex+TASK_PLAYER_DASH, 1);
	remove_task(clientIndex+TASK_LEERBLIND, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION_END, 1);
	remove_task(clientIndex+TASK_PLAYER_SPEED_END, 1);
	remove_task(clientIndex+TASK_DAMAGEHUD, 1);
	remove_task(clientIndex+TASK_WEAPON_UPGRADE, 1);
	remove_task(clientIndex+TASK_BOTDEATH, 1);
	remove_task(clientIndex+TASK_BOT_SEARCHENEMY, 1);
	remove_task(clientIndex+TASK_BOT_FIRE, 1);

	new params[1]; params[0] = clientIndex;
	if(!deadlockBarrier && (get_member_game(m_bFreezePeriod) || ((playerTEAM[clientIndex] == TEAM_ATTACKERS && attackersHaveBARRIER) || (playerTEAM[clientIndex] == TEAM_DEFENDERS && defendersHaveBARRIER)))) {
		set_user_rendering(clientIndex, kRenderFxGlowShell, 255, 255, 255, kRenderNormal, 1);
		
		if(!get_member_game(m_bFreezePeriod)) 
		{
			set_task(immortalTime, "Task_Immortal_End", clientIndex+TASK_PLAYER_IMMORTAL, params, sizeof(params));
			set_task(0.1, "Task_BarrierInside_Sound", clientIndex+TASK_PLAYER_IMMORTAL, params, sizeof(params));
		} else {
			PlaySound(clientIndex, Background_Musics[random_num(3, 8)])
			bCustomAudio = true;
			PlaySound(clientIndex, Announcer_Sounds[random_num(0, 1)]);
			bCustomAudio = false;
		}
		playerInBASE[clientIndex] = true;
	} else {
		set_user_rendering(clientIndex, kRenderFxGlowShell, 255, 255, 255, kRenderNormal, 1);
		playerInBASE[clientIndex] = false;

		set_task(2.0, "Task_Immortal", clientIndex+TASK_PLAYER_IMMORTAL, params, sizeof(params));
	}
	
	rg_send_bartime(clientIndex, 0, false);
	rg_remove_all_items(clientIndex);
	currentWeaponENTITY[clientIndex] = NULLENT;
	SetThink(clientIndex, "");
	lastBODY[clientIndex] = 0;
	fBlockWeaponChange[clientIndex] = 0.0;
	fBlockPlayerAnim[clientIndex] = 0.0;
	currentWeaponENTITY[clientIndex] = NULLENT;
	lastWeaponENTITY[clientIndex] = NULLENT;
	playerDECAY[clientIndex] = false;
	skillFastDRAW[clientIndex] = false;

	ArrayClear(playersEnemy[clientIndex]);
	ArrayClear(playersTotalDamage[clientIndex]);

	set_entvar(clientIndex, var_effects, get_entvar(clientIndex, var_effects) & ~EF_NODRAW);
	set_entvar(clientIndex, var_flags, get_entvar(clientIndex, var_flags) & ~FL_FROZEN);

	for(new bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
	{
		ArrayClear(playersDamageBody[clientIndex][bodyGroup]);
		ArrayClear(playersHitsBody[clientIndex][bodyGroup]);
	}

	for(new victimIndex = 1; victimIndex <= MAX_PLAYERS; victimIndex++) 
	{
		playerID[clientIndex][victimIndex] = NULLENT;
	}
	

	if(MyLastKiller[clientIndex] != NULLENT)
	{
		static param[3]; param[0] = MyLastKiller[clientIndex];
		param[1] = 31;
		param[2] = clientIndex;
		set_task(0.1, "Show_DamageHud_Victim", clientIndex+TASK_DAMAGEHUD, params, sizeof(params));
		MyLastKiller[clientIndex] = NULLENT;
	} else Reset_Player_From_Attackers(clientIndex);


	playerTotalKILL[clientIndex] = 0;
	delayHealing[clientIndex] = 0.0;
	bWeaponFast[clientIndex] = false;
	Player_FOV(clientIndex, bFovTYPE[clientIndex] ? 105 : 90, true);
	bAceSound[clientIndex] = true;
	bAceSound2[clientIndex] = true;

	Set_Player_RoomType(clientIndex, false);
	client_cmd(clientIndex, "gl_fog 1");
	SetPlayerLight(clientIndex, "n");
	Change_Fog(clientIndex, 0, 0, 0, 0);
	isPlayerBlind[clientIndex] = false;
	Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, "INFO_OPEN_MAIN_MENU");


	Kurtar(clientIndex, 32, 128);
	ExecuteForward(g_fwSpawn, g_fwRet, clientIndex);
}

public OnSetAnimation(const clientIndex, PLAYER_ANIM:playerAnim)
{ 
	if(fBlockPlayerAnim[clientIndex] > get_gametime())
		return HC_SUPERCEDE;
	
	return HC_CONTINUE;	
}

public OnResetMaxSpeed(const clientIndex)
{
	if(is_user_alive(clientIndex))
	{
		Log("%s/OnResetMaxSpeed", PLUGIN);

		if(get_member_game(m_bFreezePeriod))
		{
			if((playerTEAM[clientIndex] == TEAM_ATTACKERS && !attackersHaveBARRIER) || (playerTEAM[clientIndex] == TEAM_DEFENDERS && !defendersHaveBARRIER))
				return HC_CONTINUE;
		}

		if(fBlockPlayerAnim[clientIndex] > get_gametime())
		{
			set_entvar(clientIndex, var_maxspeed, 1.0);
			return HC_SUPERCEDE;
		}

		new Float:speedWEAPON = weaponSPEED[clientIndex];
		if(weaponSPEED[clientIndex] > 0.0) 
		{
			if(bWeaponFast[clientIndex]) speedWEAPON += orbSpeedPOWER;
			if(get_entvar(clientIndex, var_maxspeed) != speedWEAPON) 
			{
				set_entvar(clientIndex, var_maxspeed, speedWEAPON);
			}
			return HC_SUPERCEDE;
		}
	}
	return HC_CONTINUE
}	

public Task_Immortal(params[], taskid)
{
	new clientIndex = params[0]; 
	Log("%s/Task_Immortal", PLUGIN);

	playerDECAY[clientIndex] = false;
	remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1);
	set_user_rendering(clientIndex);
}

public Task_Immortal_End(params[], taskid)
{
	new clientIndex = params[0]; 
	Log("%s/Task_Immortal_End", PLUGIN);

	if(playerInBASE[clientIndex])
	{
		if(strlen(barrierDecaySound)) 
		{
			rh_emit_sound(clientIndex, clientIndex, CHAN_ITEM, barrierDecaySound, 0.4, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
		playerDECAY[clientIndex] = true;
		bCustomAudio = true;
		rg_send_audio(clientIndex, Announcer_Sounds[random_num(8, 10)]);
		bCustomAudio = false;
		Task_Decay_Inside_Barrier(params, clientIndex+TASK_PLAYER_IMMORTAL);
		return;	
	}

	remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1);
	set_user_rendering(clientIndex);
}

public Task_Decay_Inside_Barrier(params[], taskid)
{
	new clientIndex = params[0]; 
	Log("%s/Task_Decay_Inside_Barrier", PLUGIN);

	new Float:fHealth = get_entvar(clientIndex, var_health);
	if((fHealth -= decayHealth) <= 0.0)
	{
		user_silentkill(clientIndex);
		return;
	}  
	
	valo_play_quote(clientIndex, QUOTE_PAIN);

	set_entvar(clientIndex, var_health, fHealth);
	new param[1]; param[0] = clientIndex;
	set_task(1.0, "Task_Decay_Inside_Barrier", clientIndex+TASK_PLAYER_IMMORTAL, param, sizeof(param));
}

public OnPlayerDeath()
{
	new attackerIndex = read_data(1), bHeadshot = read_data(3); 
	new clientIndex = read_data(2)
	Log("%s/OnPlayerDeath (client %i)", PLUGIN, clientIndex);

	if(ArrayFindValue(Array_playerDEAD, clientIndex) == -1)
		ArrayPushCell(Array_playerDEAD, clientIndex);

	new arrayIndex;
	if((arrayIndex = ArrayFindValue(Array_playerALIVE, clientIndex)) != -1)
		ArrayDeleteItem(Array_playerALIVE, arrayIndex);

	if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, clientIndex)) != -1)
	{
		ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
		TotalSemiclipATTACKER--;
	}

	if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, clientIndex)) != -1)
	{
		ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
		TotalSemiclipDEFENDER--;
	}

	bSemiclipATTACKER[clientIndex] = false;
	bSemiclipDEFENDER[clientIndex] = false;

	if(entityTotalCHILDRENS[clientIndex] > 0)
	{
		for(new arrayIndex = entityTotalCHILDRENS[clientIndex]-1, childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = ArrayGetCell(entityCHILDRENS[clientIndex], arrayIndex);
			if(bEntityPersist[childrenEntity])
				continue;

			UTIL_RemoveEntity(childrenEntity, 0.0);
		}
	}

	if(playerUsingMenu == clientIndex) playerUsingMenu = NULLENT;

	remove_task(clientIndex+TASK_CONFIG_MENU, 1);
	remove_task(clientIndex+TASK_PLAYER_IMMORTAL, 1);
	remove_task(clientIndex+TASK_PLAYER_PUSH, 1);
	remove_task(clientIndex+TASK_PLAYER_DASH, 1);
	remove_task(clientIndex+TASK_LEERBLIND, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION, 1);
	remove_task(clientIndex+TASK_PLAYER_REGENERATION_END, 1);
	remove_task(clientIndex+TASK_PLAYER_SPEED_END, 1);
	remove_task(clientIndex+TASK_WEAPON_UPGRADE, 1);
	remove_task(clientIndex+TASK_BOTDEATH, 1);
	remove_task(clientIndex+TASK_BOT_SEARCHENEMY, 1);
	remove_task(clientIndex+TASK_BOT_FIRE, 1);
	remove_task(clientIndex+TASK_FIX_ORIGIN, 1);
	
	if(bHeadshot) rh_emit_sound(clientIndex, clientIndex, CHAN_BODY, Head_Damage_Take[random_num(0, sizeof(Head_Damage_Take)-1)], 0.6, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);

	MyLastKiller[clientIndex] = NULLENT;
	if(attackerIndex > 0 && attackerIndex <= MAX_PLAYERS)
	{
		if(attackerIndex != clientIndex)
		{
			if(playerTEAM[attackerIndex] == TEAM_DEFENDERS) rg_update_teamscores(1, 0, true);
			else if(playerTEAM[attackerIndex] == TEAM_ATTACKERS) rg_update_teamscores(0, 1, true);

			static params[4];
			new weapon[32]; read_data(4, weapon, charsmax(weapon));

			params[0] = clientIndex;
			params[1] = bHeadshot;
			params[2] = equal(weapon, "grenade") ? 1 : 0;
			params[3] = attackerIndex;
			remove_task(attackerIndex+TASK_DAMAGEHUD, 1);
			set_task(0.1, "Show_DamageHud_Attacker", attackerIndex+TASK_DAMAGEHUD, params, sizeof(params));
			set_task(1.0, "Player_Kill_Quote", attackerIndex+TASK_DAMAGEHUD, params, sizeof(params));

			MyLastKiller[clientIndex] = attackerIndex;
			params[0] = attackerIndex;
			params[1] = 0;
			params[2] = clientIndex;
			remove_task(clientIndex+TASK_DAMAGEHUD, 1);
			set_task(0.1, "Show_DamageHud_Victim", clientIndex+TASK_DAMAGEHUD, params, 3);
		}
	}
	
	set_user_rendering(clientIndex);

	set_entvar(clientIndex, var_effects, get_entvar(clientIndex, var_effects) & ~EF_NODRAW);
	set_entvar(clientIndex, var_flags, get_entvar(clientIndex, var_flags) & ~FL_FROZEN);

	Player_FOV(clientIndex, bFovTYPE[clientIndex] ? 105 : 90, true);
	rg_send_bartime(clientIndex, 0, false);
	SetThink(clientIndex, "");
	rg_remove_all_items(clientIndex);
	currentWeaponENTITY[clientIndex] = NULLENT;
	Set_Player_RoomType(clientIndex, false);
	Change_Fog(clientIndex, 0, 0, 0, 0);
	SetPlayerLight(clientIndex, "n");
	lastBODY[clientIndex] = 0;
	isPlayerBlind[clientIndex] = false;

	rh_emit_sound(clientIndex, clientIndex, 501, "common/null.wav", 0.8, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	rh_emit_sound(clientIndex, clientIndex, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_NORM, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
	rh_emit_sound(clientIndex, clientIndex, CHAN_VOICE, "common/null.wav", VOL_NORM, ATTN_NORM, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
	ExecuteForward(g_fwKilled, g_fwRet, clientIndex, attackerIndex, bHeadshot);
}

public OnChangeTeam()
{
	new clientIndex = read_data(1);
	new Team[2]; read_data(2, Team, 1);

	Log("%s/OnChangeTeam (client %d team %s)", PLUGIN, clientIndex, Team);
	new params[1]; params[0] = clientIndex;
	new arrayIndex;
	switch(Team[0])
	{
		case 'T': 
		{
			playerTEAM[clientIndex] = TEAM_ATTACKERS;
			set_entvar(clientIndex, var_team, TEAM_ATTACKERS);

			if(ArrayFindValue(Array_playerATTACKERS, clientIndex) == -1)
				ArrayPushCell(Array_playerATTACKERS, clientIndex);

			if((arrayIndex = ArrayFindValue(Array_playerDEFENDERS, clientIndex)) != -1)
				ArrayDeleteItem(Array_playerDEFENDERS, arrayIndex);

			if(is_user_alive(clientIndex))
			{
				ExecuteForward(g_fwTeam, g_fwRet, clientIndex);
				Task_Fix_Origin(params, clientIndex+TASK_FIX_ORIGIN);
			}
		}
		case 'C': 
		{
			playerTEAM[clientIndex] = TEAM_DEFENDERS; 
			set_entvar(clientIndex, var_team, TEAM_DEFENDERS);

			if(ArrayFindValue(Array_playerDEFENDERS, clientIndex) == -1)
				ArrayPushCell(Array_playerDEFENDERS, clientIndex);

			if((arrayIndex = ArrayFindValue(Array_playerATTACKERS, clientIndex)) != -1)
				ArrayDeleteItem(Array_playerATTACKERS, arrayIndex);

			if(is_user_alive(clientIndex))
			{
				ExecuteForward(g_fwTeam, g_fwRet, clientIndex);
				Task_Fix_Origin(params, clientIndex+TASK_FIX_ORIGIN);
			}
		}
		case 'S': 
		{
			playerTEAM[clientIndex] = TEAM_SPECTATORS; 
			set_entvar(clientIndex, var_team, TEAM_SPECTATORS);

			if((arrayIndex = ArrayFindValue(Array_playerDEFENDERS, clientIndex)) != -1)
				ArrayDeleteItem(Array_playerDEFENDERS, arrayIndex);
			if((arrayIndex = ArrayFindValue(Array_playerATTACKERS, clientIndex)) != -1)
				ArrayDeleteItem(Array_playerATTACKERS, arrayIndex);

			if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, clientIndex)) != -1)
			{
				ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
				TotalSemiclipATTACKER--;
			}
			if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, clientIndex)) != -1)
			{
				ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
				TotalSemiclipDEFENDER--;
			}

			bSemiclipATTACKER[clientIndex] = false;
			bSemiclipDEFENDER[clientIndex] = false;
		}
		default: 
		{
			playerTEAM[clientIndex] = TEAM_UNASSIGNEDS; 
			set_entvar(clientIndex, var_team, TEAM_UNASSIGNEDS);

			if((arrayIndex = ArrayFindValue(Array_playerDEFENDERS, clientIndex)) != -1)
				ArrayDeleteItem(Array_playerDEFENDERS, arrayIndex);
			if((arrayIndex = ArrayFindValue(Array_playerATTACKERS, clientIndex)) != -1)
				ArrayDeleteItem(Array_playerATTACKERS, arrayIndex);

			if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, clientIndex)) != -1)
			{
				ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
				TotalSemiclipATTACKER--;
			}
			if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, clientIndex)) != -1)
			{
				ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
				TotalSemiclipDEFENDER--;
			}

			bSemiclipATTACKER[clientIndex] = false;
			bSemiclipDEFENDER[clientIndex] = false;
		}
	}
} 

public OnMessage_StatusIcon(Index, Dest, clientIndex)
{
	static spriteIcon[8]; get_msg_arg_string(2, spriteIcon, charsmax(spriteIcon))
	if (equal(spriteIcon, "buyzone") && get_msg_arg_int(1))
	{
		set_msg_arg_int(3, get_msg_argtype(1), 0)
		set_msg_arg_int(4, get_msg_argtype(1), 0)
		set_msg_arg_int(5, get_msg_argtype(1), 0)
	}
	
	return PLUGIN_CONTINUE;
}

public OnMessage_RoundTime()
{
	if(!get_member_game(m_bFreezePeriod))
		set_msg_arg_int(1, ARG_SHORT, get_timeleft() + 1);
}

public OnMessage_SendAudio()
{
	return bCustomAudio ? PLUGIN_CONTINUE : PLUGIN_HANDLED;
}

public OnMessage_TextMsg(msg_id, msg_dest, clientIndex)
{
	new szMessage[22]; get_msg_arg_string(2, szMessage, charsmax(szMessage));
	if (equal(szMessage, "#Hostages_Not_Rescued") || equal(szMessage, "#Round_Draw") || equal(szMessage, "#CTs_Win") || equal(szMessage, "#Terrorists_Win"))
		return PLUGIN_HANDLED

	if(get_msg_args() == 5) {
		if(get_msg_argtype(5) == ARG_STRING)
		{
			new value5[64]; get_msg_arg_string(5, value5 ,63);
			if(equal(value5, "#Fire_in_the_hole"))
			{
				return PLUGIN_HANDLED;
			}
		}
	} else if(get_msg_args() == 6) {
		if(get_msg_argtype(6) == ARG_STRING)
		{
			new value6[64]; get_msg_arg_string(6, value6 ,63);
			if(equal(value6 ,"#Fire_in_the_hole"))
			{
				return PLUGIN_HANDLED;
			}
		}
	}

	return PLUGIN_CONTINUE;
}

public OnMessage_HideWeapon(iMsgId, iMsgDest, clientIndex)
{
	myHideWeapon[clientIndex] = get_msg_arg_int(1) | (1<<5);
	set_msg_arg_int(1, ARG_BYTE, myHideWeapon[clientIndex] | (1<<6));
}

public OnMessage_SetFOV(iMsgId, iMsgDest, clientIndex) 
{
	if(get_msg_arg_int(1) == 90)
	{
		set_msg_arg_int(1, get_msg_argtype(1), playerDefaultFOV[clientIndex]);
	}
}

public OnAddToFullPack(es, e, entityIndex, clientIndex, hostflags, EntityIsPlayer, pSet)
{
 	if(is_nullent(entityIndex))
	{
		return FMRES_IGNORED;
	}

	if(bSemiclipATTACKER[entityIndex] || bSemiclipDEFENDER[entityIndex]) 
	{
		set_es(es, ES_Solid, SOLID_NOT);
	}

	if(is_user_bot(clientIndex))
	{
		if(entityIndex <= MAX_PLAYERS && !playerInBASE[entityIndex] && playerInBASE[clientIndex])
		{
			set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
			return FMRES_HANDLED;	
		}

		return FMRES_IGNORED;
	}

	static codeParallel; codeParallel = get_entvar(entityIndex, var_code);
	if(codeParallel == VP_PARALLEL || codeParallel == VP_PARALLEL_ORIENTED) 
	{
		/*static viewEntity, Float:vEntityOrigin[3], Float:vClientOrigin[3], Float:vAngles[3], Float:vUp[3], Float:vDirection[3]; 
		if((viewEntity = get_viewent(clientIndex)) == NULLENT) viewEntity = clientIndex;
		get_entvar(viewEntity, var_origin, vClientOrigin);
		if(viewEntity <= MAX_PLAYERS) 
		{	
			get_entvar(viewEntity, var_view_ofs, vUp);
			xs_vec_add(vClientOrigin, vUp, vClientOrigin);
		}
		get_entvar(entityIndex, var_origin, vEntityOrigin);

		if(codeParallel == VP_PARALLEL_ORIENTED) vEntityOrigin[2] = vClientOrigin[2];	
		xs_vec_sub(vEntityOrigin, vClientOrigin, vDirection);
		xs_vec_normalize(vDirection, vDirection);
		vector_to_angle(vDirection, vAngles);
		vAngles[0] += 90.0;
		set_es(es, ES_Angles, vAngles);*/

		static viewEntity, Float:vAngles[3]; 
		if((viewEntity = get_viewent(clientIndex)) == NULLENT) viewEntity = clientIndex;
		if(viewEntity > MAX_PLAYERS) get_entvar(viewEntity, var_angles, vAngles);
		else get_entvar(viewEntity, var_v_angle, vAngles);
		if(codeParallel == VP_PARALLEL_ORIENTED) vAngles[0] = 90.0;	
		else {
			vAngles[1] -= 180.0;
			vAngles[0] -= 90.0;
		} 
		set_es(es, ES_Angles, vAngles);
	}

	if(bEntityFullPack[entityIndex] && get_viewent(clientIndex) == clientIndex && cs_get_user_zoom(clientIndex) <= CS_SET_NO_ZOOM) 
	{
		set_es(es, ES_AimEnt, clientIndex);
		set_es(es, ES_Skin, clientIndex);
	}

	

	

	if(isPlayerBlind[clientIndex])
	{
		if(entityIndex != muzzleFlashENTITY && entityIndex != muzzleFlashENTITY2 && get_entvar(entityIndex, var_owner) != clientIndex && !bEyeEntity[entityIndex] && !entityBARRIER[entityIndex])
		{
			new classNAME[32]; get_entvar(entityIndex, var_classname, classNAME, sizeof(classNAME));
			if(get_entvar(entityIndex, var_rendermode) == kRenderTransAdd || (!bProwlerEntity[entityIndex] && equal(classNAME, "info_target")))
			{
				set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
				return FMRES_HANDLED;	
			}
		}
	}

	if(bEntityMap[entityIndex])
	{
		if(!CanSee(clientIndex, entityIndex))
		{
			set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
			return FMRES_HANDLED;	
		}
	}

	if(entityIndex <= MAX_PLAYERS || bEntityHaveTeam[entityIndex])
	{
		if(entityIndex <= MAX_PLAYERS && ((!playerInBASE[clientIndex] && playerInBASE[entityIndex]) || !CanSee(clientIndex, entityIndex) || isPlayerBlind[clientIndex]))
		{
			set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
			return FMRES_HANDLED;
		}
		if(entityIndex <= MAX_PLAYERS)
		{
			if(playerTEAM[entityIndex] == playerTEAM[clientIndex])
			{
				if(entityIndex != clientIndex && bHideTeammates[clientIndex])
				{
					set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
					return FMRES_HANDLED;
				}
				return FMRES_IGNORED;
			} else {
				if(playerInBASE[clientIndex])
				{
					set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
					return FMRES_HANDLED;
				}
			}
		} else {
			if(get_entvar(entityIndex, var_team) == playerTEAM[clientIndex])
			{
				if(get_entvar(entityIndex, var_owner) != clientIndex && bHideTeammates[clientIndex] && !bProwlerEntity[entityIndex] && !bRazeBomb[entityIndex])
				{
					set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
					return FMRES_HANDLED;
				}
				return FMRES_IGNORED;
			} else {
				if(playerInBASE[clientIndex] && !bProwlerEntity[entityIndex] && !bRazeBomb[entityIndex])
				{
					set_es(es, ES_Effects, get_es(es, ES_Effects) | EF_NODRAW);
					return FMRES_HANDLED;
				}
			}
		}
		if(get_entvar(entityIndex, var_flags) & EF_NODRAW)
			return FMRES_IGNORED;
		if(bDeadlockEffect[entityIndex])
		{
			set_es(es, ES_Skin, 1);
			return FMRES_IGNORED;
		}
		if(get_entvar(entityIndex, var_renderfx) != kRenderFxNone)
			return FMRES_IGNORED;
		if(get_entvar(entityIndex, var_rendermode) != kRenderNormal)
			return FMRES_IGNORED;

		set_es(es, ES_RenderFx, kRenderFxGlowShell);
		set_es(es, ES_RenderColor, {255, 0, 0});
		set_es(es, ES_RenderAmt, 8);
	}

	return FMRES_HANDLED;
}

public GetGameDesc()
{
	forward_return(FMV_STRING, GameName)
	return FMRES_SUPERCEDE
}

public OnPreThink(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;

	dllfunc(DLLFunc_Touch, g_BuyzoneEnt, clientIndex);

	if(playerTEAM[clientIndex] == TEAM_ATTACKERS) {
		if(TotalSemiclipATTACKER)
		{
			for(new arrayIndex = TotalSemiclipATTACKER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipATTACKER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;

				set_entvar(entityIndex, var_solid, SOLID_NOT);
			}
		}
	} else if(playerTEAM[clientIndex] == TEAM_DEFENDERS) {
		if(TotalSemiclipDEFENDER)
		{
			for(new arrayIndex = TotalSemiclipDEFENDER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipDEFENDER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;

				set_entvar(entityIndex, var_solid, SOLID_NOT);
			}
		}
	}
}

public OnPostThink(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;

	if(playerTEAM[clientIndex] == TEAM_ATTACKERS) {
		if(TotalSemiclipATTACKER)
		{
			for(new arrayIndex = TotalSemiclipATTACKER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipATTACKER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;

				set_entvar(entityIndex, var_solid, SOLID_BBOX);
			}
		}
	} else if(playerTEAM[clientIndex] == TEAM_DEFENDERS) {
		if(TotalSemiclipDEFENDER)
		{
			for(new arrayIndex = TotalSemiclipDEFENDER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipDEFENDER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;

				set_entvar(entityIndex, var_solid, SOLID_BBOX);
			}
		}
	}
} 

public SemiclipEntity(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;

	if(playerTEAM[clientIndex] == TEAM_ATTACKERS) {
		if(TotalSemiclipATTACKER)
		{
			for(new arrayIndex = TotalSemiclipATTACKER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipATTACKER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;
				if(entityBARRIER[entityIndex] || bEyeEntity[entityIndex] || bProwlerEntity[entityIndex] || bDeadlockEntity[entityIndex])
					continue;

				set_entvar(entityIndex, var_solid, SOLID_NOT);
			}
		}
	} else if(playerTEAM[clientIndex] == TEAM_DEFENDERS) {
		if(TotalSemiclipDEFENDER)
		{
			for(new arrayIndex = TotalSemiclipDEFENDER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipDEFENDER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;
				if(entityBARRIER[entityIndex] || bEyeEntity[entityIndex] || bProwlerEntity[entityIndex] || bDeadlockEntity[entityIndex])
					continue;

				set_entvar(entityIndex, var_solid, SOLID_NOT);
			}
		}
	}
}

public UnSemiclipEntity(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;

	if(playerTEAM[clientIndex] == TEAM_ATTACKERS) {
		if(TotalSemiclipATTACKER)
		{
			for(new arrayIndex = TotalSemiclipATTACKER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipATTACKER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;
				if(entityBARRIER[entityIndex] || bEyeEntity[entityIndex] || bProwlerEntity[entityIndex] || bDeadlockEntity[entityIndex])
					continue;

				set_entvar(entityIndex, var_solid, SOLID_BBOX);
			}
		}
	} else if(playerTEAM[clientIndex] == TEAM_DEFENDERS) {
		if(TotalSemiclipDEFENDER)
		{
			for(new arrayIndex = TotalSemiclipDEFENDER-1, entityIndex; arrayIndex >= 0; arrayIndex--)
			{
				entityIndex = ArrayGetCell(Array_semiclipDEFENDER, arrayIndex);
				if(entityIndex == clientIndex)
					continue;
				if(entityBARRIER[entityIndex] || bEyeEntity[entityIndex] || bProwlerEntity[entityIndex] || bDeadlockEntity[entityIndex])
					continue;

				set_entvar(entityIndex, var_solid, SOLID_BBOX);
			}
		}
	}
} 

public OnClientUserInfoChanged(const clientIndex, const buffer)
{
	static szName[32]; engfunc(EngFunc_InfoKeyValue, buffer, "name", szName, charsmax(szName));
	formatex(playerNAME[clientIndex], charsmax(playerNAME), szName);

	static szClientValue[2];	
	if(get_user_info(clientIndex, "cl_lw", szClientValue, charsmax(szClientValue)))
	{
		set_user_info(clientIndex, "cl_lw", "0");
		return FMRES_SUPERCEDE;
	}

	return FMRES_IGNORED;
}

public Player_FOV(const clientIndex, const FOV, const bool:defaultFOV)
{
	if(defaultFOV) playerDefaultFOV[clientIndex] = FOV;

	if(cs_get_user_zoom(clientIndex) <= CS_SET_NO_ZOOM)
	{
		message_begin(MSG_ONE, Message_SetFOV, _, clientIndex);
		write_byte(FOV);
		message_end();
	}
}

public Semiclip_Entity(const entityIndex, entityTEAM) 
{
	if(entityTEAM == TEAM_ATTACKERS) {
		/*new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipDEFENDER, entityIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipDEFENDER, arrayIndex);
			TotalSemiclipDEFENDER--;
			bSemiclipDEFENDER[entityIndex] = false;
		}*/

		if(ArrayFindValue(Array_semiclipATTACKER, entityIndex) == -1)
		{
			ArrayPushCell(Array_semiclipATTACKER, entityIndex);
			TotalSemiclipATTACKER++;
		}

		bSemiclipATTACKER[entityIndex] = true;
	} else if(entityTEAM == TEAM_DEFENDERS) {
		/*new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_semiclipATTACKER, entityIndex)) != -1)
		{
			ArrayDeleteItem(Array_semiclipATTACKER, arrayIndex);
			TotalSemiclipATTACKER--;
			bSemiclipATTACKER[entityIndex] = false;
		}*/

		if(ArrayFindValue(Array_semiclipDEFENDER, entityIndex) == -1)
		{
			ArrayPushCell(Array_semiclipDEFENDER, entityIndex);
			TotalSemiclipDEFENDER++;
		}
		bSemiclipDEFENDER[entityIndex] = true;
	}	
}

public ChildrenParent_Entity(const parentEntity, const childrenEntity) 
{
	if(bEntityHavePARENT[childrenEntity])
	{
		new oldParent = entityPARENT[childrenEntity];
		if(oldParent != NULLENT)
		{
			new arrayIndex;
			if((arrayIndex = ArrayFindValue(entityCHILDRENS[oldParent], childrenEntity)) != -1)
			{
				ArrayDeleteItem(entityCHILDRENS[oldParent], arrayIndex);
				entityTotalCHILDRENS[oldParent]--;
			}
		}
	}

	bEntityHavePARENT[childrenEntity] = true;
	entityPARENT[childrenEntity] = parentEntity;

	if(ArrayFindValue(entityCHILDRENS[parentEntity], childrenEntity) == -1)
	{
		ArrayPushCell(entityCHILDRENS[parentEntity], childrenEntity);
		entityTotalCHILDRENS[parentEntity]++;
	}
}

public Entity_Will_Remove_NewRound(const entityIndex, const bool:bSet) 
{
	if(bSet)
	{
		if(ArrayFindValue(Array_entitiesWillREMOVE, entityIndex) == -1)
			ArrayPushCell(Array_entitiesWillREMOVE, entityIndex);

		entityWillREMOVE[entityIndex] = true;
	} else {
		new arrayIndex;
		if((arrayIndex = ArrayFindValue(Array_entitiesWillREMOVE, entityIndex)) != -1)
			ArrayDeleteItem(Array_entitiesWillREMOVE, arrayIndex);

		entityWillREMOVE[entityIndex] = false;
	}
}

Load_MapItems()
{
	new bool:bScratch;
	if(!strlen(szFilepath))
	{
		new cfgdir[32], mapname[32];
		get_configsdir(cfgdir, charsmax(cfgdir));
		get_mapname(mapname, charsmax(mapname));
		formatex(szFilepath, charsmax(szFilepath), "%s/Jenessee_Valorant/%s.cfg", cfgdir, mapname);

		bScratch = true;
	}

	if(!file_exists(szFilepath))
		return;
	
	ArrayClear(Array_itemORIGIN_Menu);
	ArrayClear(Array_itemANGLEY_Menu);
	ArrayClear(Array_itemTYPE_Menu);
	ArrayClear(Array_boxDISTANCE_Menu);

	new linedata[64];
	new Float:vOrigin[3], data[7][6], file = fopen(szFilepath, "rt");
	while (file && !feof(file))
	{
		fgets(file, linedata, charsmax(linedata));

		if(!linedata[0] || str_count(linedata, ' ') < 2) continue;
		
		parse(linedata, data[0], 5, data[1], 5, data[2], 5, data[3], 5, data[4], 5, data[5], 5);
		
		vOrigin[0] = floatstr(data[0]);
		vOrigin[1] = floatstr(data[1]);
		vOrigin[2] = floatstr(data[2]);

		if(vOrigin[0] == 0.0 && vOrigin[1] == 0.0 && vOrigin[2] == 0.0)
			continue;

		if(bScratch) 
		{
			ArrayPushArray(Array_itemORIGIN, vOrigin);
			ArrayPushCell(Array_itemANGLEY, str_to_num(data[3]));
			ArrayPushCell(Array_itemTYPE, str_to_num(data[4]));
			ArrayPushCell(Array_boxDISTANCE, str_to_num(data[5]));

			switch(str_to_num(data[4]))
			{
				case POINT_TYPE_ATTACKER_POINT:
				{
					ArrayPushArray(Array_attackerSpawnOrigin, vOrigin);
					ArrayPushCell(Array_attackerSpawnAngle, str_to_num(data[3]));
				}
				case POINT_TYPE_DEFENDER_POINT:
				{
					ArrayPushArray(Array_defenderSpawnOrigin, vOrigin);
					ArrayPushCell(Array_defenderSpawnAngle, str_to_num(data[3]));
				}
				case POINT_TYPE_BOT_FOLLOW:
				{
					ArrayPushArray(botFollowPoint, vOrigin);
				}
			}
		}

		ArrayPushArray(Array_itemORIGIN_Menu, vOrigin);
		ArrayPushCell(Array_itemANGLEY_Menu, str_to_num(data[3]));
		ArrayPushCell(Array_itemTYPE_Menu, str_to_num(data[4]));
		ArrayPushCell(Array_boxDISTANCE_Menu, str_to_num(data[5]));
	}

	if(file) fclose(file);
}

Create_InvisibleWall(const Float:vOrigin[3], const Float:vAngle[3], const Float:vMins[3], const Float:vMaxs[3])
{
	new wallEntity = rg_create_entity("info_target");
	if(is_nullent(wallEntity))
		return NULLENT;

	set_entvar(wallEntity, var_movetype, MOVETYPE_NOCLIP);
	set_entvar(wallEntity, var_solid, SOLID_BBOX);

	set_entvar(wallEntity, var_origin, vOrigin);
	set_entvar(wallEntity, var_angles, vAngle);

	engfunc(EngFunc_SetSize, wallEntity, vMins, vMaxs);
	set_entvar(wallEntity, var_mins, vMins); 
	set_entvar(wallEntity, var_maxs, vMaxs); 
	set_entvar(wallEntity, var_absmin, vMins);
	set_entvar(wallEntity, var_absmax, vMaxs);

	Entity_Will_Remove_NewRound(wallEntity, true);
	return wallEntity;
}

Create_EnergyBarrier(Float:vOrigin[3], Float:vAngle[3], const Float:vMins[3], const Float:vMaxs[3], const entityTEAM)
{
	new barrierEntity = rg_create_entity("info_target");
	if(!is_nullent(barrierEntity))
	{
		set_entvar(barrierEntity, var_movetype, MOVETYPE_NOCLIP);
		set_entvar(barrierEntity, var_solid, SOLID_BBOX);

		set_entvar(barrierEntity, var_origin, vOrigin);
		set_entvar(barrierEntity, var_angles, vAngle);

		set_entvar(barrierEntity, var_team, entityTEAM);

		engfunc(EngFunc_SetSize, barrierEntity, vMins, vMaxs);
		set_entvar(barrierEntity, var_mins, vMins); 
		set_entvar(barrierEntity, var_maxs, vMaxs); 
		set_entvar(barrierEntity, var_absmin, vMins);
		set_entvar(barrierEntity, var_absmax, vMaxs);

		Entity_Will_Remove_NewRound(barrierEntity, true);

		if(ArrayFindValue(Array_barrierENTITIES, barrierEntity) == -1)
			ArrayPushCell(Array_barrierENTITIES, barrierEntity);

		entityBARRIER[barrierEntity] = true;

		remove_task(barrierEntity+TASK_BARRIER_LINES);
		new params[1]; params[0] = barrierEntity;
		set_task(1.0, "Task_Barrier_Lines", barrierEntity+TASK_BARRIER_LINES, params, sizeof(params), "b");
	}

	new barrierTrigger = rg_create_entity("info_target");
	if(!is_nullent(barrierTrigger))
	{
		set_entvar(barrierTrigger, var_movetype, MOVETYPE_NOCLIP);
		set_entvar(barrierTrigger, var_solid, SOLID_TRIGGER);

		set_entvar(barrierTrigger, var_origin, vOrigin);
		set_entvar(barrierTrigger, var_angles, vAngle);

		set_entvar(barrierTrigger, var_team, entityTEAM);

		engfunc(EngFunc_SetSize, barrierTrigger, vMins, vMaxs);
		set_entvar(barrierTrigger, var_mins, vMins); 
		set_entvar(barrierTrigger, var_maxs, vMaxs); 
		set_entvar(barrierTrigger, var_absmin, vMins);
		set_entvar(barrierTrigger, var_absmax, vMaxs);

		ChildrenParent_Entity(barrierEntity, barrierTrigger);

		if(ArrayFindValue(Array_barrierENTITIES, barrierTrigger) == -1)
			ArrayPushCell(Array_barrierENTITIES, barrierTrigger);

		entityBARRIER[barrierTrigger] = true;
	}

	if(strlen(spriteBarrier))
	{
		vOrigin[2] += (vMaxs[2] * 0.5);
		
		GetPosition(0, -5.0, 0.0, 0.0, vOrigin, vAngle, true, vOrigin, true);
		new barrierSprite1 = rg_create_entity("env_sprite");
		if(!is_nullent(barrierSprite1))
		{
			engfunc(EngFunc_SetModel, barrierSprite1, spriteBarrier); 

			set_entvar(barrierSprite1, var_origin, vOrigin);

			set_entvar(barrierSprite1, var_angles, vAngle);

			set_entvar(barrierSprite1, var_scale, vMaxs[2] * 0.00395);

			set_entvar(barrierSprite1, var_effects, EF_FORCEVISIBILITY);
			set_entvar(barrierSprite1, var_rendermode, kRenderTransAdd);  
			set_entvar(barrierSprite1, var_renderamt, 255.0);   

			ChildrenParent_Entity(barrierEntity, barrierSprite1);

			SetThink(barrierSprite1, "Think_Barrier_SpriteFrame");
			set_entvar(barrierSprite1, var_nextthink, get_gametime());
		}

		GetPosition(0, 10.0, 0.0, 0.0, vOrigin, vAngle, true, vOrigin, true);
		vAngle[1] += 180.0;

		new barrierSprite2 = rg_create_entity("env_sprite");
		if(!is_nullent(barrierSprite2))
		{
			engfunc(EngFunc_SetModel, barrierSprite2, spriteBarrier); 

			set_entvar(barrierSprite2, var_origin, vOrigin);

			set_entvar(barrierSprite2, var_angles, vAngle);

			set_entvar(barrierSprite2, var_scale, vMaxs[2] * 0.00395);

			set_entvar(barrierSprite2, var_effects, EF_FORCEVISIBILITY);

			ChildrenParent_Entity(barrierEntity, barrierSprite2);

			SetThink(barrierSprite2, "Think_Barrier_SpriteFrame");
			set_entvar(barrierSprite2, var_nextthink, get_gametime());
		}
	}
}

public Touch_PlayerToBarrier(const barrierEntity, const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return;
	if(get_entvar(barrierEntity, var_team) == playerTEAM[clientIndex])
	{
		new param[2];
		param[0] = barrierEntity;
		param[1] = clientIndex;
		remove_task(clientIndex+TASK_PLAYER_PUSH);
		set_task(0.1, "Task_Barrier_Out", clientIndex+TASK_PLAYER_PUSH, param, sizeof(param));

		if(is_user_bot(clientIndex))
		{
			if(!playerInBASE[clientIndex])
				return;
		}
	}

	static bCheckMap;
	if(!bCheckMap)
	{
		new szMapName[32]; get_mapname(szMapName, 31);
		if(contain(szMapName, "dm_industry2") >= 0 || contain(szMapName, "dm_gallery") >= 0) bCheckMap = 1;
		else bCheckMap = 2;
	}

	static Float:vTargetOrigin[3], Float:vVictimOrigin[3], Float:vOrigin2[3], Float:vOrigin[3], Float:vAngles[3]; 

	if(bCheckMap == 2) get_entvar(barrierEntity, var_origin, vOrigin), get_entvar(clientIndex, var_origin, vOrigin2);
	else get_entvar(clientIndex, var_origin, vOrigin), vOrigin2 = vOrigin;

	get_entvar(barrierEntity, var_angles, vAngles);

	GetPosition(0, 100.0, 0.0, 0.0, vTargetOrigin, vAngles, true, vOrigin, true);
	
	if(get_entvar(barrierEntity, var_team) == playerTEAM[clientIndex])
	{
		HookEnt(clientIndex, vTargetOrigin, 250.0, false);

		switch(playerTEAM[clientIndex])
		{
			case TEAM_DEFENDERS:
			{
				for(new arrayIndex = ArraySize(Array_playerATTACKERS)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
				{
					playerIndex = ArrayGetCell(Array_playerATTACKERS, arrayIndex);
					get_entvar(playerIndex, var_origin, vVictimOrigin);

					if(get_distance_f(vVictimOrigin, vOrigin2) <= 50.0)
					{
						HookEnt(playerIndex, vTargetOrigin, 400.0, false);
					}
				}
			}
			case TEAM_ATTACKERS:
			{
				for(new arrayIndex = ArraySize(Array_playerDEFENDERS)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
				{
					playerIndex = ArrayGetCell(Array_playerDEFENDERS, arrayIndex);
					get_entvar(playerIndex, var_origin, vVictimOrigin);

					if(get_distance_f(vVictimOrigin, vOrigin2) <= 50.0)
					{
						HookEnt(playerIndex, vTargetOrigin, 400.0, false);
					}
				}
			}
		}

	} else HookEnt(clientIndex, vTargetOrigin, 400.0, false);
}

public Task_Barrier_Out(params[], clientIndex)
{
	new clientIndex = params[1]; 
	new barrierEntity = params[0];
	if(is_nullent(barrierEntity))
		return;

	static Float:vTargetOrigin[3], Float:vBarrierOrigin[3], Float:vOrigin[3], Float:vAngles[3], Float:Distance_Forward; 
	get_entvar(clientIndex, var_origin, vOrigin);
	get_entvar(barrierEntity, var_origin, vBarrierOrigin);
	get_entvar(barrierEntity, var_angles, vAngles);

	GetPosition(0, 100.0, 0.0, 0.0, vTargetOrigin, vAngles, true, vBarrierOrigin, true);
	
	Distance_Forward = get_distance_f(vOrigin, vTargetOrigin);

	GetPosition(0, -100.0, 0.0, 0.0, vTargetOrigin, vAngles, true, vBarrierOrigin, true);
	if(get_distance_f(vOrigin, vTargetOrigin) > Distance_Forward)
	{
		if(task_exists(clientIndex+TASK_PLAYER_IMMORTAL, 1))
		{
			playerDECAY[clientIndex] = false;

			rh_emit_sound(clientIndex, clientIndex, CHAN_ITEM, "common/null.wav", VOL_NORM, ATTN_NORM, SND_STOP, PITCH_NORM, SND_EMIT2_NOPAS);
			if(strlen(barrierQuitSound)) rh_emit_sound(clientIndex, 0, CHAN_ITEM, barrierQuitSound, VOL_NORM, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
			
			playerInBASE[clientIndex] = false;
			new params[1]; params[0] = clientIndex;
			Task_Immortal_End(params, clientIndex+TASK_PLAYER_IMMORTAL);
		}
	}
}

public Think_Barrier_SpriteFrame(const spriteEntity)
{
	static Float:Frame; Frame = get_entvar(spriteEntity, var_frame);
	if((Frame += 1.0) > 29.0) 
	{
		Frame = 0.0;
	} 
	set_entvar(spriteEntity, var_frame, Frame);
	set_entvar(spriteEntity, var_nextthink, get_gametime() + 0.035);
}

public Task_Barrier_Lines(params[], taskid)
{
	new barrierEntity = params[0];

	if(!get_member_game(m_bFreezePeriod) && strlen(barrierLoopSound)) 
	{
		rh_emit_sound(barrierEntity, 0, CHAN_STATIC, barrierLoopSound, 0.2, ATTN_IDLE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	}

	/*static Float:vOrigin[3], Float:vMins[3], Float:vMaxs[3];
	get_entvar(barrierEntity, var_origin, vOrigin); 
	get_entvar(barrierEntity, var_mins, vMins); 
	get_entvar(barrierEntity, var_maxs, vMaxs); 

	xs_vec_add(vMins, vOrigin, vMins);
	xs_vec_add(vMaxs, vOrigin, vMaxs);

	draw_line_barrier(42, 212, 255, vMaxs[0], vMaxs[1], vMaxs[2], vMins[0], vMaxs[1], vMaxs[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMaxs[0], vMaxs[1], vMaxs[2], vMaxs[0], vMins[1], vMaxs[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMaxs[0], vMaxs[1], vMaxs[2], vMaxs[0], vMaxs[1], vMins[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMins[0], vMins[1], vMins[2], vMaxs[0], vMins[1], vMins[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMins[0], vMins[1], vMins[2], vMins[0], vMaxs[1], vMins[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMins[0], vMins[1], vMins[2], vMins[0], vMins[1], vMaxs[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMins[0], vMaxs[1], vMaxs[2], vMins[0], vMaxs[1], vMins[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMins[0], vMaxs[1], vMins[2], vMaxs[0], vMaxs[1], vMins[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMaxs[0], vMaxs[1], vMins[2], vMaxs[0], vMins[1], vMins[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMaxs[0], vMins[1], vMins[2], vMaxs[0], vMins[1], vMaxs[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMaxs[0], vMins[1], vMaxs[2], vMins[0], vMins[1], vMaxs[2], 10, 11);
	draw_line_barrier(42, 212, 255, vMins[0], vMins[1], vMaxs[2], vMins[0], vMaxs[1], vMaxs[2], 10, 11);*/
}

stock str_count(const str[], searchchar)
{
	new count, i, len = strlen(str)
	
	for (i = 0; i <= len; i++)
	{
		if(str[i] == searchchar)
			count++
	}
	
	return count;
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

UTIL_RemoveEntity(const entityIndex, const Float:delayTime)
{
	remove_task(entityIndex+TASK_REMOVE_ENTITY, 1);
	new params[1]; params[0] = entityIndex;
	if(delayTime > 0.0) set_task(delayTime, "Task_Remove_Entity", entityIndex+TASK_REMOVE_ENTITY, params, sizeof(params));
	else Task_Remove_Entity(params, entityIndex+TASK_REMOVE_ENTITY);
}

public Task_Remove_Entity(params[], taskid)
{
	new entityIndex = params[0];

	Log("%s/Task_Remove_Entity", PLUGIN);

	//engfunc(EngFunc_RemoveEntity, entityIndex);
	set_entvar(entityIndex, var_effects, get_entvar(entityIndex, var_effects) | EF_NODRAW);
	set_entvar(entityIndex, var_flags, FL_KILLME);
}

Create_Model_Sprite(const ownerIndex, const szModel[], Float:vEffectPosition[3], const iCode, const fadeOut, const Float:fThinkUpdate, const Float:fShowTime, const Float:fFrameRate, const iParentIndex, const Float:fUpParentPosition, const iMaxFrame, const bool:Loop, const bool:Solid)
{
	Log("%s/Create_Model_Sprite", PLUGIN);

	static bool:bSprite; bSprite = equal(szModel[strlen(szModel)-4], ".spr") ? true : false;
	new entityIndex = bSprite ? rg_create_entity("env_sprite") : rg_create_entity("info_target");
	if (!is_nullent(entityIndex))
	{
		if(fShowTime > 0.0) UTIL_RemoveEntity(entityIndex, fShowTime);

		engfunc(EngFunc_SetModel, entityIndex, szModel);  

		set_entvar(entityIndex, Solid ? var_owner2 : var_owner, ownerIndex);
		set_entvar(entityIndex, var_maxframe, iMaxFrame);

		new Float:fData[3]; 
		fData[0] = fThinkUpdate; 
		fData[1] = fFrameRate; 
		fData[2] = Loop ? 1.0 : 0.0;
		set_entvar(entityIndex, var_vuser1, fData);   

		set_entvar(entityIndex, var_rendermode, kRenderTransAdd);   
		set_entvar(entityIndex, var_renderamt, 255.0);   

		set_entvar(entityIndex, var_movetype, MOVETYPE_FLY);
		if(ownerIndex > 0) ChildrenParent_Entity(ownerIndex, entityIndex);

		if(bSprite) 
		{
			if(iCode != 0) set_entvar(entityIndex, var_effects, EF_FORCEVISIBILITY | iCode);
			else set_entvar(entityIndex, var_effects, EF_FORCEVISIBILITY);
			set_entvar(entityIndex, var_frame, 0.0);
		} else {
			set_entvar(entityIndex, var_effects, EF_FORCEVISIBILITY);
			set_entvar(entityIndex, var_code, iCode);
			if(fFrameRate > 0.0)
			{
				set_entvar(entityIndex, var_animtime, get_gametime());
				set_entvar(entityIndex, var_frame, 0.0);
				set_entvar(entityIndex, var_framerate, fFrameRate);
				set_entvar(entityIndex, var_sequence, 0);
			}
		}

		if(iParentIndex > 0) 
		{
			set_entvar(entityIndex, var_parent, iParentIndex);
			fData[0] = fUpParentPosition; 
			fData[1] = fadeOut ? 1.0 : 0.0; 
			if(ownerIndex != iParentIndex && is_user_connected(iParentIndex)) 
			{
				ChildrenParent_Entity(iParentIndex, entityIndex);
			}
			set_entvar(entityIndex, var_vuser2, fData);  
			FrameParent_Follow(entityIndex);
		} else {
			fData[1] = fadeOut ? 1.0 : 0.0; 
			set_entvar(entityIndex, var_vuser2, fData);  
			set_entvar(entityIndex, var_origin, vEffectPosition);
		}

		if(iMaxFrame > 0) 
		{
			SetThink(entityIndex, bSprite ? "SpriteFrame_Think" : "ModelFrame_Think");
			set_entvar(entityIndex, var_nextthink, get_gametime());
		}

		return entityIndex;
	} 

	return NULLENT;
}

public FrameParent_Follow(entityIndex)
{
	if(is_nullent(entityIndex))
		return;

	static iParentIndex; iParentIndex = get_entvar(entityIndex, var_parent);
	static Float:vEffectPosition[3]; get_entvar(iParentIndex, var_origin, vEffectPosition); 
	static Float:vEffectAngle[3]; get_entvar(iParentIndex, iParentIndex <= MAX_PLAYERS ? var_v_angle : var_angles, vEffectAngle); 
	vEffectAngle[0] = 0.0;
	static Float:fData[3]; get_entvar(entityIndex, var_vuser2, fData);
	vEffectPosition[2] += fData[0];
	set_entvar(entityIndex, var_angles, vEffectAngle);
	set_entvar(entityIndex, var_velocity, {0.1, 0.1, 0.1});
	set_entvar(entityIndex, var_origin, vEffectPosition);
	RequestFrame("FrameParent_Follow", entityIndex);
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
			UTIL_RemoveEntity(spriteEntity, 0.0);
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
			UTIL_RemoveEntity(entityIndex, 0.0);
			return;
		}	
	}
	set_entvar(entityIndex, var_skin, iSkin);
	set_entvar(entityIndex, var_nextthink, get_gametime() + fData[0]);
}

public Show_DamageHud_Attacker(params[], taskid)
{
	new clientIndex = params[0];
	new attackerIndex = params[3];
	new arrayIndex = playerID[attackerIndex][clientIndex];
	if(arrayIndex == NULLENT)
		return;

	new Float:maxFrame; 
	switch(playerTotalKILL[attackerIndex])
	{
		case 1: maxFrame = 13.0;
		case 2: maxFrame = 20.0;
		case 3: maxFrame = 21.0;
		case 4: maxFrame = 17.0;
		default: maxFrame = 22.0;
	}

	for(new arrayIndex2 = iTotalWillRemoveEntities[attackerIndex]-1, entityMODEL[128], entityIndex; arrayIndex2 >= 0; arrayIndex2--)
	{	
		entityIndex = ArrayGetCell(ArrayWillRemoveEntities[attackerIndex], arrayIndex2);
		get_entvar(entityIndex, var_model, entityMODEL, charsmax(entityMODEL));

		if(equal(entityMODEL, weaponChangeSPRITE) || equal(entityMODEL, Kill_Mark[0][1]) || equal(entityMODEL, Kill_Mark[1][1]) || equal(entityMODEL, Kill_Mark[2][1]) || equal(entityMODEL, Kill_Mark[3][1]) || equal(entityMODEL, Kill_Mark[4][1]))
		{
			UTIL_RemoveEntity(entityIndex, 0.0);
		}
	}

	set_entvar(Create_View_Sprite(attackerIndex, Kill_Mark[min(4, playerTotalKILL[attackerIndex]-1)][1], 4, 4096, 0.03, 0.0, 0.0, 1.0, maxFrame, 0.1, false, attackerIndex, true), var_rendermode, kRenderTransAlpha);
	rh_emit_sound(attackerIndex, attackerIndex, 501, Kill_Mark[min(4, playerTotalKILL[attackerIndex]-1)][0], 0.8, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	
	static szDeathMessage[512], len; 

	len = format(szDeathMessage, charsmax(szDeathMessage), "%L", attackerIndex, "KILLINFO_ATTACKER_PLAYERDEATH", playerNAME[clientIndex]);

	if(is_user_connected(clientIndex))
	{
		new vOriginAttacker[3], vOriginVictim[3];
		get_user_origin(attackerIndex, vOriginAttacker);
		get_user_origin(clientIndex, vOriginVictim);

		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n%L %im", attackerIndex, "KILLINFO_DISTANCE", get_distance(vOriginAttacker, vOriginVictim)/40);
	}
	
	if(arrayIndex != NULLENT)
	{
		new totalDamage = floatround(Float:ArrayGetCell(playersTotalDamage[attackerIndex], arrayIndex));

		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n*%L", attackerIndex, "KILLINFO_ATTACKER_TOTALDAMAGE", MyLastWeaponName[clientIndex], totalDamage);
	
		for(new bodyGroup = HIT_HEAD, bodyGroupDamage, bodyGroupHit; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
		{
			bodyGroupDamage = floatround(Float:ArrayGetCell(playersDamageBody[attackerIndex][bodyGroup], arrayIndex));
			bodyGroupHit = ArrayGetCell(playersHitsBody[attackerIndex][bodyGroup], arrayIndex);
			if(bodyGroupDamage <= 0 && bodyGroupHit <= 0)	
				continue;

			len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n%L", attackerIndex, fmt("KILLINFO_DAMAGE_HITGROUP%i", bodyGroup), bodyGroupDamage);
		}
	} else {
		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n*%L", attackerIndex, "KILLINFO_ATTACKER_USED_WEAPON", MyLastWeaponName[clientIndex]);
	}

	set_hudmessage(50, 155, 253, 0.55, 0.65, 0, 0.0, 5.0);
	ShowSyncHudMsg(attackerIndex, deathInfoSYNC, szDeathMessage);
}

public Player_Kill_Quote(params[], taskid)
{
	new attackerIndex = params[3];

	switch(playerTotalKILL[attackerIndex])
	{
		case 3: 
		{
			valo_play_quote(attackerIndex, (params[2] && playerAgentID[attackerIndex] == AGENT_RAZE) ? QUOTE_SKILL2 : QUOTE_3KILL);
		}
		case 4:
		{
			valo_play_quote(attackerIndex, (params[2] && playerAgentID[attackerIndex] == AGENT_RAZE) ? QUOTE_SKILL2 : QUOTE_4KILL);
		}
		case 5:
		{
			valo_play_quote(attackerIndex, QUOTE_5KILL);
			bAceSound[attackerIndex] = false;
		}
		case 6:
		{
			valo_play_quote(attackerIndex, QUOTE_ACE);
			bAceSound2[attackerIndex] = false;
		}
		default:
		{
			if(playerTotalKILL[attackerIndex] > 6 && bAceSound2[attackerIndex] && !bAceSound[attackerIndex])
			{
				valo_play_quote(attackerIndex, QUOTE_ACE);
				bAceSound2[attackerIndex] = false;
			}

			if(playerTotalKILL[attackerIndex] > 5 && bAceSound[attackerIndex])
			{
				valo_play_quote(attackerIndex, QUOTE_5KILL);
				bAceSound[attackerIndex] = false;
			} else valo_play_quote(attackerIndex, (params[2] && playerAgentID[attackerIndex] == AGENT_RAZE) ? QUOTE_SKILL2 : (params[1] ? QUOTE_KILL_HEADSHOT : QUOTE_KILL));
		}
	}
}

public Show_DamageHud_Victim(params[], taskid)
{
	new clientIndex = params[2]; 
	new attackerIndex = params[0];
	new arrayIndex = playerID[attackerIndex][clientIndex];
	if(arrayIndex == NULLENT)
	{
		if(params[1] == 31) Reset_Player_From_Attackers(clientIndex);
		return;
	}

	new remainingHP, remainingAP;

	static szDeathMessage[512], len; 

	len = formatex(szDeathMessage, charsmax(szDeathMessage), "%L", clientIndex, "KILLINFO_VICTIM_PLAYERDEATH", playerNAME[attackerIndex]);

	if(is_user_connected(attackerIndex))
	{
		remainingHP = floatround(get_entvar(attackerIndex, var_health));
		remainingAP = floatround(get_entvar(attackerIndex, var_armorvalue));

		new vOriginAttacker[3], vOriginVictim[3];
		get_user_origin(clientIndex, vOriginVictim);
		get_user_origin(attackerIndex, vOriginAttacker);

		if(params[1] != 31)
		{
			lastdistancemeter[clientIndex] = get_distance(vOriginAttacker, vOriginVictim)/40
		}
		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n%L %im", clientIndex, "KILLINFO_DISTANCE", lastdistancemeter[clientIndex]);
	}

	if(arrayIndex != NULLENT)
	{
		new totalDamage = floatround(Float:ArrayGetCell(playersTotalDamage[attackerIndex], arrayIndex));

		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n*%L", clientIndex, "KILLINFO_VICTIM_TOTALDAMAGE", MyLastWeaponName[clientIndex], totalDamage);
	
		for(new bodyGroup = HIT_HEAD, bodyGroupDamage, bodyGroupHit; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
		{
			bodyGroupDamage = floatround(Float:ArrayGetCell(playersDamageBody[attackerIndex][bodyGroup], arrayIndex));
			bodyGroupHit = ArrayGetCell(playersHitsBody[attackerIndex][bodyGroup], arrayIndex);
			if(bodyGroupDamage <= 0 && bodyGroupHit <= 0)	
				continue;

			len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n%L", clientIndex, fmt("KILLINFO_DAMAGE_HITGROUP%i", bodyGroup), bodyGroupDamage);
		}
	} else {
		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n*%L^n", clientIndex, "KILLINFO_VICTIM_USED_WEAPON", MyLastWeaponName[clientIndex]);
	}

	if(remainingHP || remainingAP)
	{
		len += format(szDeathMessage[len], charsmax(szDeathMessage)-len, "^n^n%L", clientIndex, "KILLINFO_VICTIM_HEALTH_AP", remainingHP, remainingAP);
	}

	set_hudmessage(239, 155, 55, 0.40, 0.60, 0, 0.0, 5.0);
	ShowSyncHudMsg(clientIndex, deathInfoSYNC, szDeathMessage);

	if(params[1] == 31) Reset_Player_From_Attackers(clientIndex);
}

public Reset_Player_From_Attackers(const clientIndex)
{
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex, damageID; arrayIndex >= 0; arrayIndex--) 
	{
		playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
		if(playerIndex == clientIndex)
			continue;
		damageID = playerID[playerIndex][clientIndex];
		if(damageID == NULLENT)
			continue;

		ArrayDeleteItem(playersEnemy[playerIndex], damageID);
		ArrayDeleteItem(playersTotalDamage[playerIndex], damageID);

		for(new bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
		{
			ArrayDeleteItem(playersDamageBody[playerIndex][bodyGroup], damageID);
			ArrayDeleteItem(playersHitsBody[playerIndex][bodyGroup], damageID);
		}

		playerID[playerIndex][clientIndex] = NULLENT;
	}

	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex, damageID; arrayIndex >= 0; arrayIndex--) 
	{
		playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
		if(playerIndex == clientIndex)
			continue;

		for(damageID = ArraySize(playersEnemy[playerIndex])-1; damageID >= 0; damageID--)
		{
			playerID[playerIndex][ArrayGetCell(playersEnemy[playerIndex], damageID)] = damageID;
		}
	}
}

public TraceAttack(const clientIndex, const attackerIndex, Float:fDamage, const Float:vDirection[3], const iTracehandle, const iDamageType)
{
	if(is_user_connected(clientIndex))
	{
		if(is_user_connected(attackerIndex))
		{
			if(task_exists(clientIndex+TASK_PLAYER_IMMORTAL, 1))
			{
				static Float:vecPlaneNormal[3]; get_tr2(iTracehandle, TR_vecPlaneNormal, vecPlaneNormal);	
				static Float:vecEnd[3];	get_tr2(iTracehandle, TR_vecEndPos, vecEnd);	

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

				static Float:delaysound;
				if(delaysound <= get_gametime())
				{
					rh_emit_sound(clientIndex, attackerIndex, CHAN_STATIC, Barrier_Hit[random_num(0, sizeof(Barrier_Hit)-1)], 0.6, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					delaysound = get_gametime() + 0.1;
				}

				SetHamParamFloat(3, 0.0);
				return HAM_SUPERCEDE;
			}
		}
	}

	return HAM_IGNORED;
}

public TakeDamage(const clientIndex, const iInflictor, const attackerIndex, Float:fDamage, DamageBits)
{
	if(is_user_connected(attackerIndex) && !is_nullent(clientIndex))
	{
		if(is_user_connected(clientIndex)) 
		{
			if(task_exists(clientIndex+TASK_PLAYER_IMMORTAL, 1) || playerInBASE[clientIndex] || playerInBASE[attackerIndex] || (attackerIndex != clientIndex && playerTEAM[attackerIndex] == playerTEAM[clientIndex]))
			{
				SetHamParamFloat(4, 0.0);
				return HAM_SUPERCEDE;
			}

			if(!is_nullent(iInflictor))
			{
				get_entvar(iInflictor, var_netname, MyLastWeaponName[clientIndex], charsmax(MyLastWeaponName));
			}

			MyLastAttacker[clientIndex] = attackerIndex;

			if(DamageBits & DMG_CLUB)
			{
				new Float:vecAiming[3]; get_entvar(clientIndex, var_punchangle, vecAiming);
				vecAiming[0] -= 6.0; 
				vecAiming[1] += random_float(-6.0, 6.0); 
				set_entvar(clientIndex, var_punchangle, vecAiming);		
				set_member(clientIndex, m_LastHitGroup, HIT_STOMACH);
			}	
		}

		
	}
	
	if(!is_user_connected(clientIndex)) 
	{
		if(!is_nullent(attackerIndex))
		{
			if(get_entvar(attackerIndex, var_team) == get_entvar(clientIndex, var_team))
			{
				SetHamParamFloat(4, 0.0);
				return HAM_SUPERCEDE;
			}
		}
	}

	return HAM_IGNORED;
}

public TakeDamage_Post(const clientIndex, const iInflictor, const attackerIndex, Float:fDamage, DamageBits)
{
	if(is_user_connected(clientIndex))
	{
		if(playerInBASE[clientIndex] || (is_user_connected(attackerIndex) && playerInBASE[attackerIndex]))
		{
			SetHamParamFloat(4, 0.0);
			return HAM_SUPERCEDE;
		}

		if(DamageBits & DMG_CLUB)
		{
			set_member(clientIndex, m_flVelocityModifier, 1.0);
		}	

		MyLastAttacker[clientIndex] = NULLENT;
		if(is_user_connected(attackerIndex))
		{
			if(clientIndex == attackerIndex)
				return HAM_IGNORED;
			if(get_entvar(attackerIndex, var_team) == get_entvar(clientIndex, var_team))
				return HAM_IGNORED;


			delayHealing[clientIndex] = get_gametime() + 2.0;
			
			if(playerID[attackerIndex][clientIndex] == NULLENT)
			{
				new hitGroup = get_member(clientIndex, m_LastHitGroup);
				hitGroup = clamp(hitGroup == 0 ? HIT_STOMACH : hitGroup, HIT_HEAD, HIT_RIGHTLEG);
				new arrayIndex = ArrayPushCell(playersEnemy[attackerIndex], clientIndex);  
				ArrayPushCell(playersTotalDamage[attackerIndex], fDamage); 
				for(new bodyGroup = HIT_HEAD; bodyGroup <= HIT_RIGHTLEG; bodyGroup++) 
				{
					ArrayPushCell(playersDamageBody[attackerIndex][bodyGroup], hitGroup == bodyGroup ? fDamage : 0.0); 
					ArrayPushCell(playersHitsBody[attackerIndex][bodyGroup], hitGroup == bodyGroup ? 1 : 0); 
				}
				playerID[attackerIndex][clientIndex] = arrayIndex;
			} else {
				new hitGroup = get_member(clientIndex, m_LastHitGroup);
				hitGroup = clamp(hitGroup == 0 ? HIT_STOMACH : hitGroup, HIT_HEAD, HIT_RIGHTLEG);

				static arrayIndex; arrayIndex = playerID[attackerIndex][clientIndex];
				ArraySetCell(playersTotalDamage[attackerIndex], arrayIndex, Float:ArrayGetCell(playersTotalDamage[attackerIndex], arrayIndex) + fDamage);
				ArraySetCell(playersDamageBody[attackerIndex][hitGroup], arrayIndex, Float:ArrayGetCell(playersDamageBody[attackerIndex][hitGroup], arrayIndex) + fDamage); 
				ArraySetCell(playersHitsBody[attackerIndex][hitGroup], arrayIndex, ArrayGetCell(playersHitsBody[attackerIndex][hitGroup], arrayIndex) + 1); 
			}

			myTotalDamage[attackerIndex] += fDamage;
		}
	}

	return HAM_IGNORED;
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

public OnPlayerKilled(const clientIndex, const attackerIndex)
{
	if(attackerIndex == clientIndex)
		return;
	if(attackerIndex <= 0 || attackerIndex > MAX_PLAYERS) return;

	Log("%s/OnPlayerKilled", PLUGIN);

	playerTotalKILL[attackerIndex]++;

	new assistIndex = -1;
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, playerIndex, damageID, Float:fMaxDamage = -1.0; arrayIndex >= 0; arrayIndex--) 
	{
		playerIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
		if(attackerIndex == playerIndex)
			continue
		damageID = playerID[playerIndex][clientIndex];
		if(damageID == -1)
			continue;
		if(fMaxDamage >= Float:ArrayGetCell(playersTotalDamage[playerIndex], damageID))
			continue;

		assistIndex = playerIndex;
		ExecuteForward(g_Forwards[FW_ON_PLAYER_ASSIST], g_fwResult, playerIndex, attackerIndex, clientIndex);
	}

	static szBuffer[64];
	if(assistIndex != -1)
	{
		static szAssistName[32], szAttackerName[32], iLen[2];
		szAssistName = playerNAME[assistIndex];
		szAttackerName = playerNAME[attackerIndex];

		iLen[0] = strlen(szAttackerName);
		iLen[1] = strlen(szAssistName);
		if(iLen[0] > 28 / 2)
		{
			if(iLen[1] > 28 / 2)
			{
				if(iLen[0] - 28 / 2 > 1)
				{
					if(iLen[1] - 28 / 2 > 1)
					{
						strclip(szAttackerName, charsmax(szAttackerName), 28 / 2);
						strclip(szAssistName, charsmax(szAssistName), 28 / 2);
					}
					else strclip(szAttackerName, charsmax(szAttackerName), 28 / 2 - (iLen[1] - 28 / 2));
				}
				else strclip(szAssistName, charsmax(szAssistName), 28 / 2 - (iLen[0] - 28 / 2));
			}
			else strclip(szAttackerName, charsmax(szAttackerName), 28 - iLen[1]);
		}
		else if(iLen[1] > 28 / 2) strclip(szAssistName, charsmax(szAssistName), 28 - iLen[0]);
		
		formatex(szBuffer, charsmax(szBuffer), "%s %s + %s", Roman_Numerals[min(9, playerTotalKILL[attackerIndex]-1)], szAttackerName, szAssistName);

		Set_Fake_Name(attackerIndex, szBuffer);
		EnableHookChain(HookChain_Killed_Post);
	} else {
		formatex(szBuffer, charsmax(szBuffer), "%s %s", Roman_Numerals[min(9, playerTotalKILL[attackerIndex]-1)], playerNAME[attackerIndex]);

		Set_Fake_Name(attackerIndex, szBuffer);
		EnableHookChain(HookChain_Killed_Post);
	}
}

stock strclip(szString[], iSize, iClip)
{
	copy(szString, iClip - 2, szString)
	add(szString, iSize, "..")
}

public OnPlayerKilled_Post(const clientIndex, const attackerIndex)
{
	DisableHookChain(HookChain_Killed_Post);

	#if AMXX_VERSION_NUM >= 183 && defined HLTV_FIX
		set_task(0.1, "Task_Reset_Info", attackerIndex + 64)
	#else
		Reset_User_Info(attackerIndex)
	#endif
}

public Task_Reset_Info(clientIndex) Reset_User_Info(clientIndex - 64)

Reset_User_Info(clientIndex)
{
	new szUserInfo[256]; copy_infokey_buffer(engfunc(EngFunc_GetInfoKeyBuffer, clientIndex), szUserInfo, charsmax(szUserInfo))
	#if defined HLTV_FIX
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, clientIndex; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
		if(!is_user_hltv(clientIndex))
		{
			message_begin(MSG_ONE, SVC_UPDATEUSERINFO, _, clientIndex)
	#else
			message_begin(MSG_ALL, SVC_UPDATEUSERINFO)
	#endif
			write_byte(clientIndex - 1)
			write_long(get_user_userid(clientIndex))
			write_string(szUserInfo)
			write_long(0)
			write_long(0)
			write_long(0)
			write_long(0)
			message_end()
	#if defined HLTV_FIX
		}
	}
	#endif
}

Set_Fake_Name(const clientIndex, const szName[])
{
	#if defined HLTV_FIX
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, clientIndex; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
		if(!is_user_hltv(clientIndex))
		{
			message_begin(MSG_ONE, SVC_UPDATEUSERINFO, _, clientIndex);
	#else
			message_begin(MSG_ALL, SVC_UPDATEUSERINFO);
	#endif
			write_byte(clientIndex - 1);
			write_long(get_user_userid(clientIndex));
			write_char('\');
			write_char('n');
			write_char('a');
			write_char('m');
			write_char('e');
			write_char('\');
			write_string(szName);
			for(new index; index < 16; index++) write_byte(0);
			message_end();
	#if defined HLTV_FIX
		}
	}
	#endif
}

UpdateFrags(const attackerIndex, const victimIndex, const AddScore, const AddDeath, bool:Update)
{
	Log("%s/UpdateFrags", PLUGIN);
	if(attackerIndex && is_user_connected(attackerIndex))
	{
		set_entvar(attackerIndex, var_frags, float(get_entvar(attackerIndex, var_frags) + AddScore));
		
		if(Update)
		{
			message_begin(MSG_BROADCAST, Message_ScoreInfo);
			write_byte(attackerIndex);
			write_short(get_entvar(attackerIndex, var_frags));
			write_short(get_member(attackerIndex, m_iDeaths));
			write_short(0);
			write_short(get_member(attackerIndex, m_iTeam));
			message_end();
		}
	}
	
	if(victimIndex && is_user_connected(victimIndex))
	{
		set_member(victimIndex, m_iDeaths, get_member(victimIndex, m_iDeaths) + AddDeath);

		if(Update)
		{
			message_begin(MSG_BROADCAST, Message_ScoreInfo);
			write_byte(victimIndex);
			write_short(get_entvar(victimIndex, var_frags));
			write_short(get_member(victimIndex, m_iDeaths));
			write_short(0);
			write_short(get_member(victimIndex, m_iTeam));
			message_end();
		}
	}
}

PlaySound(const clientIndex, const szSound[])
{
	if(equal(szSound[strlen(szSound)-4], ".mp3")) 
	{ 
		client_cmd(clientIndex, "mp3 play ^"sound/%s^"", szSound);
	} else client_cmd(clientIndex, "spk ^"%s^"", szSound);
}

UTIL_SendWeaponAnim(const clientIndex, const iSequence) 
{
	new bodyIndex;
	new weaponEntity = currentWeaponENTITY[clientIndex];
	if(weaponEntity != NULLENT && get_entvar(weaponEntity, var_impulse) > 0 && playerAgentID[clientIndex] != NULLENT) 
	{
		bodyIndex = g_AgentBody[playerAgentID[clientIndex]];
	}

	set_entvar(clientIndex, var_weaponanim, iSequence);
	
	message_begin(MSG_ONE, SVC_WEAPONANIM, _, clientIndex);
	write_byte(iSequence);
	write_byte(bodyIndex);
	message_end();	

	if(get_entvar(clientIndex, var_iuser1))
		return;

	for(new arrayIndex = ArraySize(Array_playerDEAD)-1, playerIndex; arrayIndex >= 0; arrayIndex--)
	{
		playerIndex = ArrayGetCell(Array_playerDEAD, arrayIndex);

		if (get_entvar(playerIndex, var_iuser1) != OBS_IN_EYE)
			continue;
		if (get_entvar(playerIndex, var_iuser2) != clientIndex)
			continue;

		set_entvar(playerIndex, var_weaponanim, iSequence);

		message_begin(MSG_ONE_UNRELIABLE, SVC_WEAPONANIM, .player = playerIndex);
		write_byte(iSequence);
		write_byte(bodyIndex);
		message_end();
	}
}

public Agent_Menu(const clientIndex)
{
	if(TEAM_ATTACKERS <= get_user_team(clientIndex) <= TEAM_DEFENDERS)
	{
		Main_Menu(clientIndex)
		return PLUGIN_HANDLED;
	}

	return PLUGIN_CONTINUE;
}

public Color_Chat(const clientIndex, const print_team, const message[], any:...)
{
	static szMessage[256]; vformat(szMessage, charsmax(szMessage), message, 4);

	replace_all(szMessage, charsmax(szMessage), "!g", "^x04");
	replace_all(szMessage, charsmax(szMessage), "!n", "^x01");
	replace_all(szMessage, charsmax(szMessage), "!t", "^x03");

	client_print_color(clientIndex, print_team, szMessage);
}

public Create_View_Sprite(const clientIndex, const szSprite[], const AttachmentID, const Effects, const Float:fScale, const Float:fDelayTime, const Float:fShowTime, const Float:fFramerate, const Float:fMaxFrame, const Float:fThinkTime, const bool:Loop, const parentIndex, const bool:bRemoveDeploy)
{
	Log("%s/Create_View_Sprite", PLUGIN);

	new spriteEntity = rg_create_entity("env_sprite");
	if (!is_nullent(spriteEntity))
   	{
		if(clientIndex <= 0 && parentIndex <= 0)
		{
			bEntityFullPack[spriteEntity] = true;
		}
 
		engfunc(EngFunc_SetModel, spriteEntity, szSprite),
		set_entvar(spriteEntity, var_rendermode, kRenderTransAdd);  
		set_entvar(spriteEntity, var_renderamt, fDelayTime > 0.0 ? 0.1 : 255.0);   
		set_entvar(spriteEntity, var_scale, fScale);

		set_entvar(spriteEntity, var_movetype, MOVETYPE_FOLLOW);
		if(parentIndex > 0)
		{
			set_entvar(spriteEntity, var_aiment, parentIndex);   
			set_entvar(spriteEntity, var_skin, parentIndex); 
		}    

		set_entvar(spriteEntity, var_body, AttachmentID); 
		set_entvar(spriteEntity, var_effects, EF_FORCEVISIBILITY | Effects);

		if(fFramerate > 0.0 && fMaxFrame > 0.0) 
		{
			new Float:fData[3];
			fData[0] = fFramerate; 
			fData[1] = fMaxFrame;
			fData[2] = fThinkTime;
			set_entvar(spriteEntity, var_vuser1, fData);
			set_entvar(spriteEntity, var_iuser1, Loop ? 1 : 0);

			SetThink(spriteEntity, "Think_Sprite");
			set_entvar(spriteEntity, var_nextthink, get_gametime()+fDelayTime);
		}

		if(clientIndex > 0 && clientIndex <= MAX_PLAYERS)
		{
			set_entvar(spriteEntity, var_owner, clientIndex); 

			ChildrenParent_Entity(clientIndex, spriteEntity);
			if(bRemoveDeploy)
			{
				if(ArrayFindValue(ArrayWillRemoveEntities[clientIndex], spriteEntity) == -1)
				{
					ArrayPushCell(ArrayWillRemoveEntities[clientIndex], spriteEntity);
					iTotalWillRemoveEntities[clientIndex]++;
				}
			}
		}

		bEntitySprite[spriteEntity] = true;
		remove_task(spriteEntity+TASK_VIEWSPRITE, 1);

		if(parentIndex > 0) RequestFrame("Think_CheckSprite", spriteEntity);
		if(fDelayTime > 0.0) 
		{
			new params[1]; params[0] = spriteEntity;
			set_task(fDelayTime, "Show_Sprite", spriteEntity+TASK_VIEWSPRITE, params, sizeof(params));
			if(fShowTime > 0.0) UTIL_RemoveEntity(spriteEntity, fDelayTime+fShowTime);
		} else if(fShowTime > 0.0) {
			UTIL_RemoveEntity(spriteEntity, fShowTime);
		} 

		return spriteEntity;
	}
	return NULLENT;
}

public Think_CheckSprite(SpriteEntity)
{
	if(is_nullent(SpriteEntity))
		return;
	if(get_entvar(SpriteEntity, var_flags) & FL_KILLME)	
		return;

	new clientIndex = get_entvar(SpriteEntity, var_owner);
	if(cs_get_user_zoom(clientIndex) > CS_SET_NO_ZOOM && get_viewent(clientIndex) == clientIndex)
	{
		if(!(get_entvar(SpriteEntity, var_effects) & EF_NODRAW)) set_entvar(SpriteEntity, var_effects, get_entvar(SpriteEntity, var_effects) | EF_NODRAW);
	} else if(get_entvar(SpriteEntity, var_effects) & EF_NODRAW) {
		set_entvar(SpriteEntity, var_effects, get_entvar(SpriteEntity, var_effects) & ~EF_NODRAW);
	}

	RequestFrame("Think_CheckSprite", SpriteEntity);
}

public Show_Sprite(params[], taskid)
{
	new entityIndex = params[0];

	Log("%s/Show_Sprite", PLUGIN);

	set_entvar(entityIndex, var_renderamt, 255.0);
}

public Think_Sprite(const entityIndex)
{
	static Float:Frame, Float:fData[3]; Frame = get_entvar(entityIndex, var_frame);
	get_entvar(entityIndex, var_vuser1, fData);

	if((Frame += fData[0]) > fData[1]) 
	{
		if(get_entvar(entityIndex, var_iuser1)) Frame = 0.0;
		else {
			UTIL_RemoveEntity(entityIndex, 0.0);
			return;
		}
	} 
	set_entvar(entityIndex, var_frame, Frame);
	set_entvar(entityIndex, var_nextthink, get_gametime() + fData[2]);
}

bool:CanSee(const clientIndex, const targetIndex)
{
	static flags; flags = get_entvar(targetIndex, var_flags);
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
	
			targetOrig = targetBaseOrig;
			targetOrig[2] += 20.0;
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}

			targetOrig = targetBaseOrig;
			targetOrig[2] -= 17.0;
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}

			targetOrig = targetBaseOrig;
			GetPosition(0, 0.0, 20.0, 0.0, targetOrig, Float:{0.0, 0.0, 0.0}, false, targetOrig, true);
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}

			targetOrig = targetBaseOrig;
			GetPosition(0, 0.0, -20.0, 0.0, targetOrig, Float:{0.0, 0.0, 0.0}, false, targetOrig, true);
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}
	
			targetOrig = targetBaseOrig;
			GetPosition(0, -20.0, 0.0, 0.0, targetOrig, Float:{0.0, 0.0, 0.0}, false, targetOrig, true);
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}

			targetOrig = targetBaseOrig;
			GetPosition(0, 20.0, 0.0, 0.0, targetOrig, Float:{0.0, 0.0, 0.0}, false, targetOrig, true);
			engfunc(EngFunc_TraceLine, lookerOrig, targetOrig, IGNORE_MONSTERS, clientIndex, 0); 
			get_tr2(0, TraceResult:TR_flFraction, flFraction);
			if (flFraction == 1.0 || (get_tr2(0, TraceResult:TR_pHit) == targetIndex))
			{
				return true;
			}
		}
	}
	return false;
}

stock GetEyePosition(const clientIndex, Float:vecEyeLevel[3])
{
	static Float:vecOrigin[3]; get_entvar(clientIndex, var_origin, vecOrigin);
	static Float:vecViewOfs[3]; get_entvar(clientIndex, var_view_ofs, vecViewOfs);

	xs_vec_add(vecOrigin, vecViewOfs, vecEyeLevel);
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

public CMD_Language(const clientIndex)
{
	client_cmd(clientIndex, "setinfo ^"lang^" ^"%s^"", !bPlayerTurkish[clientIndex] ? "tr" : "en");
	set_user_info(clientIndex, "lang", !bPlayerTurkish[clientIndex] ? "tr" : "en");

	bPlayerTurkish[clientIndex] = !bPlayerTurkish[clientIndex];
	Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, "INFO_LANGUAGE_CHANGED");	
}

public CMD_Reset(const clientIndex)
{
	set_entvar(clientIndex, var_frags, 0.0);
	set_member(clientIndex, m_iDeaths, 0);

	message_begin(MSG_BROADCAST, Message_ScoreInfo);
	write_byte(clientIndex);
	write_short(get_entvar(clientIndex, var_frags));
	write_short(get_member(clientIndex, m_iDeaths));
	write_short(0);
	write_short(get_member(clientIndex, m_iTeam));
	message_end();

	Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, "INFO_SCORE_RESET");	
}

public Task_Show_Player_Info()
{
	static iShowInfo;

	new szInfo[32];
	switch(iShowInfo)
	{
		case 0: formatex(szInfo, charsmax(szInfo), "INFO_DEVELOPER");
		case 1: formatex(szInfo, charsmax(szInfo), "THANKS");
		case 2: formatex(szInfo, charsmax(szInfo), "INFO_YOUTUBE");
	}
	
	for(new arrayID = ArraySize(Array_playerCONNECTED)-1, clientIndex; arrayID >= 0; arrayID--)
	{
		clientIndex = ArrayGetCell(Array_playerCONNECTED, arrayID);
		if(is_user_bot(clientIndex))
			continue;

 		if(iShowInfo == 0) Color_Chat(clientIndex, 0, "!g[%s]!n %L : !tJenessee", PLUGIN, clientIndex, szInfo);
		else if(iShowInfo == 1) Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, szInfo, "Virtualzio");
		else Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, szInfo);
	}

	if(++iShowInfo >= 3) iShowInfo = 0;
}

public Show_Hud_Messages()
{
	for(new arrayID = ArraySize(Array_playerALIVE)-1, clientIndex; arrayID >= 0; arrayID--)
	{
		clientIndex = ArrayGetCell(Array_playerALIVE, arrayID);

		if(is_user_bot(clientIndex))
			continue;

 		set_dhudmessage(255, 255, 255, -1.0, 0.0, 0, 1.0, 1.0);
   	 	show_dhudmessage(clientIndex, "%i %L | %L | %L %i", get_member_game(m_iNumTerroristWins), clientIndex, "SCOREBOARD_ATTACKERS", clientIndex, fmt("SCOREBOARD_STAGE%i", currentSTAGE+1), clientIndex, "SCOREBOARD_DEFENDERS", get_member_game(m_iNumCTWins));
	}
}

bool:Distance_Entity_Angles(const Entity, const iTarget, const Float:ViewDis)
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

public balance_teams()
{
	new iTimes = ArraySize(Array_playerDEFENDERS) - ArraySize(Array_playerATTACKERS);
	if(iTimes == 0)
		return;

	iTimes = abs(iTimes)

	if(iTimes < 2 || iTimes <= get_cvar_pointer("mp_limitteams"))
	{
		return
	}

	static iMsgTeamInfo;
	if(!iMsgTeamInfo) iMsgTeamInfo = get_user_msgid("TeamInfo");

	rg_balance_teams();
	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, clientIndex; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);

		if(playerTEAM[clientIndex] == TEAM_DEFENDERS && cs_get_user_team(clientIndex) == CS_TEAM_T)
		{
			emessage_begin(MSG_ALL, iMsgTeamInfo);
			ewrite_byte(clientIndex);
			ewrite_string("TERRORIST"); 
			emessage_end();

			if(is_user_alive(clientIndex))
			{
				rg_round_respawn(clientIndex);
			}
		}

		if(playerTEAM[clientIndex] == TEAM_ATTACKERS && cs_get_user_team(clientIndex) == CS_TEAM_CT)
		{
			emessage_begin(MSG_ALL, iMsgTeamInfo);
			ewrite_byte(clientIndex);
			ewrite_string("CT"); 
			emessage_end();

			if(is_user_alive(clientIndex))
			{
				rg_round_respawn(clientIndex);
			}
		}
	}
}

public CMD_FPS(const clientIndex)
{
	bHideTeammates[clientIndex] = !bHideTeammates[clientIndex];
	new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
	formatex(IDFormat[clientIndex], charsmax(IDFormat), "%s-HIDE", steamID)
	num_to_str(bHideTeammates[clientIndex] ? 1 : 0, HIDEPLAYERS[clientIndex], charsmax(HIDEPLAYERS));
	nvault_set(Vault, IDFormat[clientIndex], HIDEPLAYERS[clientIndex]);
}

public OnExplodeFlashbang_Pre(const entityIndex, const tracehandle, const bitsDamageType)   
{
	UTIL_RemoveEntity(entityIndex, 0.0);
	return HC_SUPERCEDE;
}

public Set_Player_RoomType(const clientIndex, bool:bActive)
{
	if(bActive)
	{
		playerRoomType[clientIndex] = floatround(get_member(clientIndex, m_flSndRoomtype));

		emessage_begin(MSG_ONE, SVC_ROOMTYPE, .player = clientIndex);
		ewrite_short(16);
		emessage_end();
	} else if(playerRoomType[clientIndex] != NULLENT) {
		emessage_begin(MSG_ONE, SVC_ROOMTYPE, .player = clientIndex);
		ewrite_short(playerRoomType[clientIndex]);
		emessage_end();

		playerRoomType[clientIndex] = NULLENT;
	}
}

public Change_Fog(const clientIndex, const Density, const Red, const Green, const Blue) 
{
	if(Red == 0 && Green == 0 && Blue == 0 && Density == 0)
	{	
		if(mySkyBox[clientIndex] > 0)
		{
			set_entvar(mySkyBox[clientIndex], var_flags, FL_KILLME);
			mySkyBox[clientIndex] = NULLENT;
		}
	} else if(mySkyBox[clientIndex] <= 0) {
		mySkyBox[clientIndex] = CreateSky(clientIndex);
	}

	static Density2; Density2 = (4 * Density);
	if(clientIndex <= 0) message_begin(MSG_BROADCAST, Message_Fog);
	else message_begin(MSG_ONE, Message_Fog, _, clientIndex);
	write_byte(Red);
	write_byte(Green);
	write_byte(Blue); 
	write_byte(g_fog_density[Density2]); 
	write_byte(g_fog_density[Density2+1]); 
	write_byte(g_fog_density[Density2+2]); 
	write_byte(g_fog_density[Density2+3]);
	message_end();
}

public CreateSky(const clientIndex)
{
	new skyEntity = rg_create_entity("info_target");
	if (skyEntity != NULLENT)
	{
		engfunc(EngFunc_SetModel, skyEntity, Skill_Resources[18]);
		
		set_entvar(skyEntity, var_sequence, 0);
		set_entvar(skyEntity, var_framerate, 1.0);
		set_entvar(skyEntity, var_owner, clientIndex);
		set_entvar(skyEntity, var_light_level, 10.0);
		set_entvar(skyEntity, var_origin, Float:{0.0, 0.0, 0.0});
		set_entvar(skyEntity, var_effects, EF_FORCEVISIBILITY | EF_OWNER_VISIBILITY);

		bSkyBoxEntity[skyEntity] = true;
	}
	return skyEntity;
}

SetPlayerLight(const clientIndex, const LightStyle[])
{
	new light[5];
	formatex(light, charsmax(light), LightStyle);

	if(equal(light, "n"))
	{
		new szMapName[32]; get_mapname(szMapName, 31);
		if (contain(szMapName, "library") >= 0) formatex(light, charsmax(light), "e");
	}


	if(clientIndex > 0) message_begin(MSG_ONE, SVC_LIGHTSTYLE, .player = clientIndex);
	else message_begin(MSG_BROADCAST, SVC_LIGHTSTYLE);
	write_byte(0);
	write_string(light);
	message_end();
}

public Task_UnBlind(params[], taskid)
{
	new clientIndex = params[0]; 
	if(!isPlayerBlind[clientIndex])
		return;

	if(entityTotalCHILDRENS[clientIndex] > 0)
	{
		for(new arrayIndex = entityTotalCHILDRENS[clientIndex]-1, entityMODEL[128], childrenEntity; arrayIndex >= 0; arrayIndex--)
		{
			childrenEntity = ArrayGetCell(entityCHILDRENS[clientIndex], arrayIndex);
			get_entvar(childrenEntity, var_model, entityMODEL, charsmax(entityMODEL));

			if(!equal(entityMODEL, Skill_Resources[39]))
				continue;

			UTIL_RemoveEntity(childrenEntity, 0.0);
		}
	}

	isPlayerBlind[clientIndex] = false;
	Change_Fog(clientIndex, 0, 0, 0, 0);
	SetPlayerLight(clientIndex, "n");
	PlaySound(clientIndex, Skill_Resources[20]);
	Set_Player_RoomType(clientIndex, false);

	
	ExecuteForward(g_fwBlindEnd, g_fwRet, clientIndex);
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

public Main_Menu(const clientIndex)
{
	menu_setprop(mainMENU, MPROP_TITLE, fmt("%L", clientIndex, "MAIN_MENUTITLE"));
	menu_setprop(mainMENU, MPROP_BACKNAME, fmt("\w%L", clientIndex, "BACK_MENU"));
	menu_setprop(mainMENU, MPROP_NEXTNAME, fmt("\w%L", clientIndex, "NEXT_MENU"));
	menu_setprop(mainMENU, MPROP_EXITNAME, fmt("\w%L", clientIndex, "EXIT_MENU"));
	menu_display(clientIndex, mainMENU, 0);
	return PLUGIN_HANDLED;
}

Create_Main_Menu()
{
	new szMenuTitle[64]; formatex(szMenuTitle, charsmax(szMenuTitle), "%L", LANG_PLAYER, "MAIN_MENUTITLE"); 
	mainMENU = menu_create(szMenuTitle, "MenuHandle_MAIN");
	new callBack = menu_makecallback("MenuCallback_MAIN");

	menu_additem(mainMENU, "0", "0", _, callBack);
	menu_additem(mainMENU, "1", "1", _, callBack);
	menu_additem(mainMENU, "2", "2", _, callBack);
	menu_additem(mainMENU, "3", "3", _, callBack);
	menu_additem(mainMENU, "4", "4", _, callBack);
	menu_additem(mainMENU, "5", "5", _, callBack);
}

public MenuCallback_MAIN(const clientIndex, const iMenu, const Item)
{
	new szInfo[12];
	menu_item_getinfo(iMenu, Item, _, szInfo, charsmax(szInfo), _, _, _);

	new menuCODE = str_to_num(szInfo);
	switch(menuCODE)
	{
		case 0:
		{
			menu_item_setname(iMenu, Item, fmt("%L", clientIndex, "MAIN_MENUWEAPONS"));
		}
		case 1:
		{
			menu_item_setname(iMenu, Item, fmt("%L", clientIndex, "MAIN_MENUAGENTS"));
		}
		case 2:
		{
			menu_item_setname(iMenu, Item, fmt("%L", clientIndex, "MAIN_MENUCROSSHAIR"));
		}
		case 3:
		{
			menu_item_setname(iMenu, Item, fmt("%L \r[%L]", clientIndex, "MAIN_MENUHIDE", clientIndex, (bHideTeammates[clientIndex] ? "MAIN_OPEN" : "MAIN_CLOSE")));
		}
		case 4:
		{
			menu_item_setname(iMenu, Item, fmt("%L \r[%L]", clientIndex, "MAIN_MENUFOV", clientIndex, (bFovTYPE[clientIndex] ? "MAIN_OPEN" : "MAIN_CLOSE")));
		}
		case 5:
		{
			menu_item_setname(iMenu, Item, fmt("%L", clientIndex, "MAIN_MENUCHANGE_LANGUAGE"));
		}
	}
	return ITEM_ENABLED;
}

public MenuHandle_MAIN(const clientIndex, const iMenu, const Item)
{
	if(Item == MENU_EXIT)
		return;
	if(Item < 0)
		return;

	Log("%s/MenuHandle_Main", PLUGIN);
	new szInfo[12];
	menu_item_getinfo(iMenu, Item, _, szInfo, charsmax(szInfo), _, _, _);

	new menuCODE = str_to_num(szInfo);
	switch(menuCODE)
	{
		case 0:
		{
			valo_open_weapon_menu(clientIndex);
		}
		case 1:
		{
			valo_open_agent_menu(clientIndex);
		}
		case 2:
		{
			valo_open_crosshair_menu(clientIndex);
		}
		case 3:
		{
			bHideTeammates[clientIndex] = !bHideTeammates[clientIndex];
			new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
			formatex(IDFormat[clientIndex], charsmax(IDFormat), "%s-HIDE", steamID)
			num_to_str(bHideTeammates[clientIndex] ? 1 : 0, HIDEPLAYERS[clientIndex], charsmax(HIDEPLAYERS));
			nvault_set(Vault, IDFormat[clientIndex], HIDEPLAYERS[clientIndex]);
			Main_Menu(clientIndex);
		}
		case 4:
		{
			bFovTYPE[clientIndex] = !bFovTYPE[clientIndex];
			new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
			formatex(IDFormat[clientIndex], charsmax(IDFormat), "%s-FOV", steamID)
			num_to_str(bFovTYPE[clientIndex] ? 1 : 0, FOVTYPE[clientIndex], charsmax(FOVTYPE));
			nvault_set(Vault, IDFormat[clientIndex], FOVTYPE[clientIndex]);
			Main_Menu(clientIndex);

			if(bWeaponFast[clientIndex]) Player_FOV(clientIndex, bFovTYPE[clientIndex] ? orbSpeedFOV2 : orbSpeedFOV, true);
			else Player_FOV(clientIndex, bFovTYPE[clientIndex] ? 105 : 90, true);
		}
		case 5:
		{
			CMD_Language(clientIndex);
		}
	}
}

stock bool:IsHullStucked(ignoreEnt, const Float:origin[3], hull = HULL_HUMAN)
{
	engfunc(EngFunc_TraceHull, origin, origin, DONT_IGNORE_MONSTERS, hull, ignoreEnt, 0)
	if (!get_tr2(0, TR_InOpen) || get_tr2(0, TR_StartSolid) || get_tr2(0, TR_AllSolid)) return true
	return false
}

stock bool:IsMonsterStucked(ent, const Float:origin[3])
{
	engfunc(EngFunc_TraceMonsterHull, ent, origin, origin, DONT_IGNORE_MONSTERS, ent, 0)
	if (!get_tr2(0, TR_InOpen) || get_tr2(0, TR_StartSolid) || get_tr2(0, TR_AllSolid)) return true
	return false
}

stock bool:IsHullVacant(const Float:origin[3], hull = HULL_HUMAN)
{
	engfunc(EngFunc_TraceHull, origin, origin, DONT_IGNORE_MONSTERS, hull, 0, 0)
	if (!get_tr2(0, TR_InOpen) || get_tr2(0, TR_AllSolid) || get_tr2(0, TR_StartSolid)) return false
	return true
}

stock bool:rh_emit_sound(const entity, const recipient, const channel, const sample[], Float:vol = VOL_NORM, Float:attn = ATTN_NORM, const flags = 0, const pitch = PITCH_NORM, emitFlags = 0, const Float:origin[3] = {0.0,0.0,0.0})

public bool:Get_Origin_MapEntities(const entityIndex, Float:vOrigin[3])
{
	static bool:bMapEntity; bMapEntity = false;
	if(entityIndex > 0 && entityIndex <= 1365) 
	{
		get_entvar(entityIndex, var_origin, vOrigin);
		if(vOrigin[0] == 0.0 && vOrigin[1] == 0.0 && vOrigin[2] == 0.0)
		{
			static Float:vMins[3], Float:vMaxs[3]
			get_entvar(entityIndex, var_absmin, vMins)
			get_entvar(entityIndex, var_absmax, vMaxs)

			vOrigin[0] += (vMins[0] + vMaxs[0]) * 0.5
			vOrigin[1] += (vMins[1] + vMaxs[1]) * 0.5
			vOrigin[2] += (vMins[2] + vMaxs[2]) * 0.5
			bMapEntity = true;
		}
	}
	return bMapEntity;
}

stock Link_Shared()
{
}
