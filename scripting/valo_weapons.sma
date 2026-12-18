#include <amxmodx>
#include <amxmisc>
#include <fakemeta>
#include <hamsandwich>
#include <reapi>
#include <xs>
#include <cstrike>
#include <fun>
#include <nvault>
#include <valo_core>
#include <valo_agents>
#include <valo_weapons>
#include <valo_bots>

#define PLUGIN "Valorant TDM"
#define VERSION "1.0"
#define AUTHOR "Jenessee"
enum 
{
	PLAYER_MODEL = 0,
	NAME,
	ARES,
	BUCKY,
	BULLDOG,
	CLASSIC,
	FRENZY,
	GHOST,
	GUARDIAN,
	JUDGE,
	KNIFE,
	MARSHALL,
	ODIN,
	OPERATOR,
	PHANTOM,
	SHERRIF,
	SHORTY,
	SPECTRE, 
	STINGER,
	VANDAL
}
new const Agent_Info[][][] = 
{
	{"valorant_jett4", "Jett", "v_aresfx", "v_bucky", "v_bulldog", "v_classic", "v_frenzyfx", "v_ghost", "v_guardian", "v_judge", "v_knife_base", "v_marshall", "v_odinfx", "v_operatorfx2", "v_phantom", "v_sherriffx", "v_shorty", "v_spectrefx", "v_stingerfx", "v_vandal"},
	{"valorant_reyna", "Reyna", "v_ares2fx", "v_bucky2", "v_bulldog2", "v_classic2", "v_frenzy2fx", "v_ghost2", "v_guardian2", "v_judge2", "v_knife_base2", "v_marshall2", "v_odin2fx", "v_operatorfx3", "v_phantom2", "v_sherrif2fx", "v_shorty2", "v_spectre2fx", "v_stinger2fx", "v_vandal2"},
	{"valorant_raze", "Raze", "v_aresfx", "v_bucky", "v_bulldog", "v_classic", "v_frenzyfx", "v_ghost", "v_guardian", "v_judge", "v_knife_base", "v_marshall", "v_odinfx", "v_operatorfx2", "v_phantom", "v_sherriffx", "v_shorty", "v_spectrefx", "v_stingerfx", "v_vandal"},
	{"valorant_fade", "Fade", "v_aresfx", "v_bucky", "v_bulldog", "v_classic", "v_frenzyfx", "v_ghost", "v_guardian", "v_judge", "v_knife_base", "v_marshall", "v_odinfx", "v_operatorfx2", "v_phantom", "v_sherriffx", "v_shorty", "v_spectrefx", "v_stingerfx", "v_vandal"},
	{"valorant_deadlock", "Deadlock", "v_ares2fx", "v_bucky2", "v_bulldog2", "v_classic2", "v_frenzy2fx", "v_ghost2", "v_guardian2", "v_judge2", "v_knife_base2", "v_marshall2", "v_odin2fx", "v_operatorfx3", "v_phantom2", "v_sherrif2fx", "v_shorty2", "v_spectre2fx", "v_stinger2fx", "v_vandal2"}
};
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
enum crossInfo
{
	CROSSHAIR_NAME[32],
	CROSSHAIR_SPRITE[32]
}
new const Crosshair_Info[][crossInfo] = 
{
	{"CROSSHAIR_WEAPON", ""}, // 0
	{"CROSSHAIR_NOKTA", "crosshair_nokta"}, // 1
	{"CROSSHAIR_NOKTA2", "crosshair_nokta2"}, // 1
	{"CROSSHAIR_ARTI1", "crosshair_arti1"}, // 2
	{"CROSSHAIR_ARTI2", "crosshair_arti2"}, // 3
	{"CROSSHAIR_ARTI3", "crosshair_arti3"}, // 4
	{"CROSSHAIR_ARTI4", "crosshair_arti4"}, // 5
	{"CROSSHAIR_ARTI5", "crosshair_arti5"}, // 6
	{"CROSSHAIR_ARTI6", "crosshair_arti6"}, // 7
	{"CROSSHAIR_ARTI7", "crosshair_arti7"}, // 8
	{"CROSSHAIR_ARTI8", "crosshair_arti8"}, // 9
	{"CROSSHAIR_ARTI9", "crosshair_arti9"}, // 10
	{"CROSSHAIR_ARTI10", "crosshair_arti10"}, // 11
	{"CROSSHAIR_ARTI11", "crosshair_arti11"}, // 12
	{"CROSSHAIR_ARTI12", "crosshair_arti12"}, // 13
	{"CROSSHAIR_ARTI13", "crosshair_arti13"}, // 14
	{"CROSSHAIR_ARTI14", "crosshair_arti14"} // 15
};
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
new const Asama_Silahlari[][] = 
{
	{-1, CLASSIC, ASAMA_1, 125}, // 0
	{-1, FRENZY, ASAMA_1, 100}, // 1
	{-1, GHOST, ASAMA_1, 100}, // 2
	{-1, SHORTY, ASAMA_1, 100}, // 3

	{STINGER, -1, ASAMA_2, 150}, // 4
	{ARES, -1, ASAMA_2, 125}, // 5
	{-1, SHERRIF, ASAMA_2, 150}, // 6

	{BULLDOG, -1, ASAMA_3, 150}, // 7
	{GUARDIAN, -1, ASAMA_3, 125}, // 8
	{SPECTRE, -1, ASAMA_3, 150}, // 9
	{ARES, -1, ASAMA_3, 150}, // 10
	{BUCKY, -1, ASAMA_3, 125}, // 11

	{VANDAL, -1, ASAMA_FINAL, 150}, // 12
	{PHANTOM, -1, ASAMA_FINAL, 150}, // 13
	{BUCKY, -1, ASAMA_FINAL, 150} // 14
};
new const Barrier_Hit[][] = 
{
	"Jenessee_Valorant/god_hit1.wav",
	"Jenessee_Valorant/god_hit2.wav",
	"Jenessee_Valorant/god_hit3.wav"
};
new const Weapon_Fire_Sounds[][] = 
{
	"Jenessee_Valorant/weapons/ares/ares1.wav", // 0
	"Jenessee_Valorant/weapons/bucky/bucky1.wav", // 1
	"Jenessee_Valorant/weapons/bucky/bucky2.wav", // 2
	"Jenessee_Valorant/weapons/bulldog/bulldog1.wav", // 3
	"Jenessee_Valorant/weapons/bulldog/bulldog1.wav", // 4
	"Jenessee_Valorant/weapons/classic/classic1.wav", // 5
	"Jenessee_Valorant/weapons/classic/classic2.wav", // 6
	"Jenessee_Valorant/weapons/frenzy/frenzy1.wav", // 7
	"Jenessee_Valorant/weapons/ghost/ghost1.wav", // 8
	"Jenessee_Valorant/weapons/guardian/guardian_1.wav", // 9
	"Jenessee_Valorant/weapons/judge/judge1.wav", // 10
	"Jenessee_Valorant/weapons/marshall/marshall1.wav", // 11
	"Jenessee_Valorant/weapons/odin/odin_1.wav", // 12
	"Jenessee_Valorant/weapons/operator/operator1.wav", // 13
	"Jenessee_Valorant/weapons/phantom/phantom1.wav", // 14
	"Jenessee_Valorant/weapons/sherrif/sherrif1.wav", // 15
	"Jenessee_Valorant/weapons/shorty/shorty1.wav", // 16
	"Jenessee_Valorant/weapons/spectre/spectre1.wav", // 17
	"Jenessee_Valorant/weapons/stinger/stinger1.wav", // 18
	"Jenessee_Valorant/weapons/vandal/vandal1.wav", // 19
	"Jenessee_Valorant/weapons/zoom_open.wav", // 20
	"Jenessee_Valorant/weapons/zoom_close.wav", // 21

	"Jenessee_Valorant/weapons/knife/knife_hit1.wav", // 22
	"Jenessee_Valorant/weapons/knife/knife_hit2.wav", // 23
	"Jenessee_Valorant/weapons/knife/knife_hit3.wav", // 24
	"Jenessee_Valorant/weapons/knife/knife_hit4.wav", // 25
	"Jenessee_Valorant/weapons/knife/knife_slash1.wav", // 26
	"Jenessee_Valorant/weapons/knife/knife_slash2.wav", // 27
	"Jenessee_Valorant/weapons/knife/knife_slash3.wav", // 28
	"Jenessee_Valorant/weapons/knife/knife_wall.wav" // 29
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
const EntVars:var_orbweapon = var_enemy;
const EntVars:var_weapon_zoom = var_iuser1;
const EntVars:var_weapon_hold = var_iuser2;
const EntVars:var_weapon_right = var_iuser3;
new const Float:upgradeWeaponTIME = 5.0;
new const weaponChangeSPRITE[128] = ""
new const weaponChangeSOUND[64] =;
new const muzzleflashFire[128] = "sprites/Jenessee_Valorant/ef_chainsr_shadowshoot2.spr"
new const muzzleflashGhost[128] =;
new Array:Array_playerALIVE;
new MyStageWeapons[MAX_PLAYERS + 1][ASAMA_FINAL + 1];
new lastPage[MAX_PLAYERS + 1];
new stageWeaponMENU;
new crosshairSelectMENU;
new szLOGNAME[64];
new Message_CurWeapon;
new Message_WeapPickup;
new bool:bUpdateMenu[MAX_PLAYERS + 1];
new crosshairPAGE[MAX_PLAYERS + 1];
new Float:fLastValue;
new g_iBloods[2];
new lastBODY[MAX_PLAYERS + 1];
new Float:lastSCALE[MAX_PLAYERS + 1];
new muzzleFlashENTITY = NULLENT;
new muzzleFlashENTITY2 = NULLENT;
new myMuzzle[MAX_PLAYERS + 1];
new playerCROSSHAIR[MAX_PLAYERS + 1];
new spriteFRAME[MAX_PLAYERS + 1];
new wallPuffEffect;
new HamHook:fwBuckShootTraceAttack_Post[8];
new const g_szBuckShootTraceAttack[][] =
{
	"info_target",
	"worldspawn",
	"func_breakable",
	"func_wall",
	"func_door",
	"func_door_rotating",
	"func_plat",
	"func_rotating"
};
new const Commands[][]=
{
    "galil",
    "defender",
    "ak47",
    "cv47",
    "scout",
    "sg552",
    "krieg552",
    "awp",
    "magnum",
    "g3sg1",
    "d3au1",
    "famas",
    "clarion",
    "m4a1",
    "aug",
    "bullpup",
    "krieg550",
    "glock",
    "9x19mm",
    "km45",
    "p228",
    "228compact",
    "nighthawk",
    "elites",
    "fn57",
    "fiveseven",
    "12gauge",
    "xm1014",
    "autoshotgun",
    "mac10",
    "tmp",
    "mp",
    "mp5",
    "smg",
    "ump45",
    "p90",
    "c90",
    "m249",
    "vest",
    "vesthelm",
    "flash",
    "hegren",
    "sgren",
    "nvgs",
    "shield",
    
    "cl_setautobuy", 
    "cl_autobuy",
    "cl_setrebuy",
    "cl_rebuy",
    "buyequip"
};
enum
{
    HIT_NONE = 0,
	HIT_ENEMY,
	HIT_WALL
}
new Crosshair[MAX_PLAYERS + 1][64];
new IDFormat[MAX_PLAYERS + 1][64];
new Vault;
new Float:vLastRandom[MAX_PLAYERS + 1][3];
enum {
    // Edict
    GL_trace_ent = 0,

    // Float
    GL_coop,
    GL_deathmatch,
    GL_force_retouch,
    GL_found_secrets,
    GL_frametime,
    GL_serverflags,
    GL_teamplay,
    GL_time,
    GL_trace_allsolid,
    GL_trace_fraction,
    GL_trace_inopen,
    GL_trace_inwater,
    GL_trace_plane_dist,
    GL_trace_startsolid,

    // Int
    GL_cdAudioTrack,
    GL_maxClients,
    GL_maxEntities,
    GL_msg_entity,
    GL_trace_flags,
    GL_trace_hitgroup,

    // String
    GL_pStringBase,
    GL_mapname,
    GL_startspot,

    // Vector
    GL_trace_endpos,
    GL_trace_plane_normal,
    GL_v_forward,
    GL_v_right,
    GL_v_up,
    GL_vecLandmarkOffset,

    // Void (not supported)
    GL_pSaveData
}
native get_global_vector(variable, Float:vector[3]);
new const seed_table[256] = {
    28985, 27138, 26457, 9451, 17764, 10909, 28790, 8716, 6361, 4853, 17798, 21977, 19643, 20662, 10834, 20103,
    27067, 28634, 18623, 25849, 8576, 26234, 23887, 18228, 32587, 4836, 3306, 1811, 3035, 24559, 18399, 315,
    26766, 907, 24102, 12370, 9674, 2972, 10472, 16492, 22683, 11529, 27968, 30406, 13213, 2319, 23620, 16823,
    10013, 23772, 21567, 1251, 19579, 20313, 18241, 30130, 8402, 20807, 27354, 7169, 21211, 17293, 5410, 19223,
    10255, 22480, 27388, 9946, 15628, 24389, 17308, 2370, 9530, 31683, 25927, 23567, 11694, 26397, 32602, 15031,
    18255, 17582, 1422, 28835, 23607, 12597, 20602, 10138, 5212, 1252, 10074, 23166, 19823, 31667, 5902, 24630,
    18948, 14330, 14950, 8939, 23540, 21311, 22428, 22391, 3583, 29004, 30498, 18714, 4278, 2437, 22430, 3439,
    28313, 23161, 25396, 13471, 19324, 15287, 2563, 18901, 13103, 16867, 9714, 14322, 15197, 26889, 19372, 26241,
    31925, 14640, 11497, 8941, 10056, 6451, 28656, 10737, 13874, 17356, 8281, 25937, 1661, 4850, 7448, 12744,
    21826, 5477, 10167, 16705, 26897, 8839, 30947, 27978, 27283, 24685, 32298, 3525, 12398, 28726, 9475, 10208,
    617, 13467, 22287, 2376, 6097, 26312, 2974, 9114, 21787, 28010, 4725, 15387, 3274, 10762, 31695, 17320,
    18324, 12441, 16801, 27376, 22464, 7500, 5666, 18144, 15314, 31914, 31627, 6495, 5226, 31203, 2331, 4668,
    12650, 18275, 351, 7268, 31319, 30119, 7600, 2905, 13826, 11343, 13053, 15583, 30055, 31093, 5067, 761,
    9685, 11070, 21369, 27155, 3663, 26542, 20169, 12161, 15411, 30401, 7580, 31784, 8985, 29367, 20989, 14203,
    29694, 21167, 10337, 1706, 28578, 887, 3373, 19477, 14382, 675, 7033, 15111, 26138, 12252, 30996, 21409,
    25678, 18555, 13256, 23316, 22407, 16727, 991, 9236, 5373, 29402, 6117, 15241, 27715, 19291, 19888, 19847
};
enum spreadActivities
{
	Act_NormalShoot = 0,
	Act_OnAir,
	Act_OnMove,
	Act_Ducking,
	Act_Shift
}
#define VECTOR_CONE_DM_SHOTGUN {0.06976, 0.06976, 0.06976}


new Trie:g_SavedWeapons;

public plugin_init()
{
	register_plugin("Valorant TDM - Weapons", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");

	g_SavedWeapons = TrieCreate();

	register_event("CurWeapon", "OnEventCurWeapon", "be", "1=1", "2!18");

	register_forward(FM_UpdateClientData, "OnUpdateClientData", true);
	register_forward(FM_ClientCommand, "ClientCommands");
	register_forward(FM_OnFreeEntPrivateData, "OnRemovedEntity");
	register_forward(FM_AddToFullPack, "OnAddToFullPack", true);
	register_forward(FM_CheckVisibility, "OnCheckVisibility");

	RegisterHookChain(RG_CBasePlayerWeapon_DefaultDeploy, "OnDefaultDeploy", false);
	RegisterHookChain(RG_CBasePlayerWeapon_DefaultDeploy, "OnDefaultDeploy_Post", true);
	RegisterHookChain(RG_CBasePlayer_AddPlayerItem, "OnAddPlayerItem", false);
	RegisterHookChain(RG_IsPenetrableEntity, "OnPenetrableEntity_Post", true);

	RegisterHam(Ham_TakeDamage, "func_breakable", "Weapon_TakeDamage");
	RegisterHam(Ham_TakeDamage, "info_target", "Weapon_TakeDamage");
	RegisterHam(Ham_TakeDamage, "env_sprite", "Weapon_TakeDamage");
	RegisterHam(Ham_TakeDamage, "grenade", "Weapon_TakeDamage");
	RegisterHam(Ham_TakeDamage, "player", "Weapon_TakeDamage");

	Message_CurWeapon = get_user_msgid("CurWeapon");
	Message_WeapPickup = get_user_msgid("WeapPickup");
	Vault = nvault_open("player_crosshairs");

	register_clcmd("drop", "CMD_Drop");
	register_clcmd("say /crosshair", "CMD_Crosshair");
	register_clcmd("say /cross", "CMD_Crosshair");
	register_clcmd("buy_wpn", "vgui_menu_hook");
	register_clcmd("buy", "vgui_menu_hook");
	register_clcmd("say /buy", "vgui_menu_hook");

	for(new i; i < sizeof(fwBuckShootTraceAttack_Post); i++)
		DisableHamForward(fwBuckShootTraceAttack_Post[i] = RegisterHam(Ham_TraceAttack, g_szBuckShootTraceAttack[i], "HAM_BuckShoot_TraceAttack_Post", true));

	new weaponENTITYNAMES[][] = { "", "weapon_p228", "", "weapon_scout", "weapon_hegrenade", "weapon_xm1014", "weapon_c4", "weapon_mac10",
			"weapon_aug", "weapon_smokegrenade", "weapon_elite", "weapon_fiveseven", "weapon_ump45", "weapon_sg550",
			"weapon_galil", "weapon_famas", "weapon_usp", "weapon_glock18", "weapon_awp", "weapon_mp5navy", "weapon_m249",
			"weapon_m3", "weapon_m4a1", "weapon_tmp", "weapon_g3sg1", "weapon_flashbang", "weapon_deagle", "weapon_sg552",
			"weapon_ak47", "weapon_knife", "weapon_p90" };

	for(new index = 1; index < sizeof(weaponENTITYNAMES); index++)
	{
		if(weaponENTITYNAMES[index][0])
			RegisterHam(Ham_Item_PostFrame, weaponENTITYNAMES[index], "OnWeaponPostFrame");
	}

	for(new i; i <= charsmax(Commands); i++)
		register_clcmd(Commands[i], "BlockAutobuy");

	for(new index = 2; index < sizeof(Weapon_Info); index++)
	{
		if(index == PHANTOM || index == STINGER || index == SPECTRE || index == GUARDIAN || index == BULLDOG || index == VANDAL)
		{
			register_clcmd(fmt("Jenessee_Valorant/weapons/%s_zoom", Weapon_Info[index][WEAPON_SPRITE_NAME]), fmt("Hook_%s", Weapon_Info[index][WEAPON_ENTITY_NAME]));
		}
		register_clcmd(fmt("Jenessee_Valorant/weapons/%s", Weapon_Info[index][WEAPON_SPRITE_NAME]), fmt("Hook_%s", Weapon_Info[index][WEAPON_ENTITY_NAME]));
	}

	set_task(5.3, "Task_Player_Weapon_Huds", .flags = "b");
}

public plugin_precache()
{
	g_iBloods[0] = precache_model("sprites/blood.spr");
	g_iBloods[1] = precache_model("sprites/bloodspray.spr");
	wallPuffEffect = precache_model("sprites/black_smoke4.spr");

	for(new index = 0; index < sizeof(Agent_Info); index++)
	{
		for(new index2 = ARES; index2 <= VANDAL; index2++)
		{
			precache_model(fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[index][index2]));
			UTIL_PrecacheSoundsFromModel(fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[index][index2]));
		}
	}

	for(new index = 2; index < sizeof(Weapon_Info); index++)
	{
		if(index == PHANTOM || index == STINGER || index == SPECTRE || index == GUARDIAN || index == BULLDOG || index == VANDAL)
			UTIL_PrecacheWeaponList(fmt("%s_zoom", Weapon_Info[index][WEAPON_SPRITE_NAME]));

		UTIL_PrecacheWeaponList(Weapon_Info[index][WEAPON_SPRITE_NAME]);
		precache_model(fmt("models/Jenessee_Valorant/weapons/%s.mdl", Weapon_Info[index][WEAPON_P_MODEL]));
		if(strlen(Weapon_Info[index][WEAPON_D_MODEL])) precache_model(fmt("models/Jenessee_Valorant/weapons/%s.mdl", Weapon_Info[index][WEAPON_D_MODEL]));
	}

	for(new index = 1; index < sizeof(Crosshair_Info); index++)
		UTIL_PrecacheWeaponList(Crosshair_Info[index][CROSSHAIR_SPRITE]);
	for(new index = 0; index < sizeof(Weapon_Fire_Sounds); index++)
		precache_sound(Weapon_Fire_Sounds[index]);
	for(new index = 0; index < sizeof(Barrier_Hit); index++)
		precache_sound(Barrier_Hit[index]);

	precache_sound("weapons/dryfire_rifle.wav");
	precache_sound("weapons/dryfire_pistol.wav");

	if(strlen(muzzleflashFire)) 
	{
		precache_model(muzzleflashFire);
		muzzleFlashENTITY = rg_create_entity("env_sprite");
		if (!is_nullent(muzzleFlashENTITY))
		{
			engfunc(EngFunc_SetModel, muzzleFlashENTITY, muzzleflashFire);
			set_entvar(muzzleFlashENTITY, var_rendermode, kRenderTransAdd);  
			set_entvar(muzzleFlashENTITY, var_renderamt, 0.0);   
			set_entvar(muzzleFlashENTITY, var_movetype, MOVETYPE_FOLLOW);
			set_entvar(muzzleFlashENTITY, var_effects, EF_FORCEVISIBILITY);
		}
	}
	if(strlen(muzzleflashGhost)) 
	{
		precache_model(muzzleflashGhost);
		muzzleFlashENTITY2 = rg_create_entity("env_sprite");
		if (!is_nullent(muzzleFlashENTITY2))
		{
			engfunc(EngFunc_SetModel, muzzleFlashENTITY2, muzzleflashGhost);
			set_entvar(muzzleFlashENTITY2, var_rendermode, kRenderTransAdd);  
			set_entvar(muzzleFlashENTITY2, var_renderamt, 0.0);   
			set_entvar(muzzleFlashENTITY2, var_movetype, MOVETYPE_FOLLOW);
			set_entvar(muzzleFlashENTITY2, var_effects, EF_FORCEVISIBILITY);
		}
	}

	valo_set_muzzle_entities(muzzleFlashENTITY, muzzleFlashENTITY2);
}

public plugin_cfg()
{
	Link_Shared();
	Create_StageWeapon_Menu();
	Create_Crosshair_Menu();
}

public plugin_natives()
{
	register_native("valo_open_weapon_menu", "_n_open_weapons");
	register_native("valo_open_crosshair_menu", "_n_open_crosshair");
}
public _n_open_weapons() { Show_WeaponMenu(get_param(1)); return 1; }
public _n_open_crosshair() { Crosshair_Select_Menu(get_param(1)); return 1; }

public OnRemovedEntity(const entityIndex)
{
	if(task_exists(entityIndex+TASK_WEAPON, 1))
		remove_task(entityIndex+TASK_WEAPON);
}

public client_putinserver(clientIndex)
{
	for(new index = ASAMA_1; index <= ASAMA_FINAL; index++)
		MyStageWeapons[clientIndex][index] = NULLENT;

	bUpdateMenu[clientIndex] = true;
	playerCROSSHAIR[clientIndex] = 0;

	if(!is_user_bot(clientIndex))
	{
		new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
		formatex(IDFormat[clientIndex], charsmax(IDFormat[]), "%s-Crosshair", steamID);
		nvault_get(Vault, IDFormat[clientIndex], Crosshair[clientIndex], charsmax(Crosshair[]));
		playerCROSSHAIR[clientIndex] = str_to_num(Crosshair[clientIndex]);
		if(playerCROSSHAIR[clientIndex] < 0 || playerCROSSHAIR[clientIndex] >= sizeof(Crosshair_Info))
		{
			playerCROSSHAIR[clientIndex] = 0;
			num_to_str(playerCROSSHAIR[clientIndex], Crosshair[clientIndex], charsmax(Crosshair[]));
			nvault_set(Vault, IDFormat[clientIndex], Crosshair[clientIndex]);
		}

		if(TrieKeyExists(g_SavedWeapons, steamID))
			TrieGetArray(g_SavedWeapons, steamID, MyStageWeapons[clientIndex], ASAMA_FINAL + 1);
	}

	new sprite[32]; copy(sprite, charsmax(sprite), Crosshair_Info[playerCROSSHAIR[clientIndex]][CROSSHAIR_SPRITE]);
	valo_set_crosshair(clientIndex, sprite);
	crosshairPAGE[clientIndex] = (playerCROSSHAIR[clientIndex]) <= 6 ? 0 : ((playerCROSSHAIR[clientIndex]) / 7);
}

public client_disconnected(clientIndex)
{
	remove_task(clientIndex+TASK_WEAPON_UPGRADE, 1);

	if(!is_user_bot(clientIndex))
	{
		new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
		TrieSetArray(g_SavedWeapons, steamID, MyStageWeapons[clientIndex], ASAMA_FINAL + 1);
	}
}

public valo_player_killed(victim, attacker, bool:headshot)
{
	remove_task(victim+TASK_WEAPON_UPGRADE, 1);
}

public valo_player_spawn_post(const clientIndex)
{
	remove_task(clientIndex+TASK_WEAPON_UPGRADE, 1);

	set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[KNIFE][WEAPON_ENTITY_NAME], GT_REPLACE, KNIFE), var_orbweapon, 0);
	lastBODY[clientIndex] = 0;
	new Array:Array_weaponID = ArrayCreate(1, 1);
	for(new index = ASAMA_1; index <= ASAMA_FINAL; index++)
	{
		if(MyStageWeapons[clientIndex][index] != NULLENT)
			continue;

		for(new index2 = 0; index2 < sizeof(Asama_Silahlari); index2++)
		{
			if(Asama_Silahlari[index2][2] != index)
				continue;
		
			ArrayPushCell(Array_weaponID, index2);
		}
		if(ArraySize(Array_weaponID))
			MyStageWeapons[clientIndex][index] = ArrayGetCell(Array_weaponID, random_num(0, ArraySize(Array_weaponID)-1));

		ArrayClear(Array_weaponID);
	}
	ArrayDestroy(Array_weaponID);

	set_entvar(clientIndex, var_health, float(Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][3]));
	set_entvar(clientIndex, var_max_health, float(Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][3]));

	new weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][1];
	if(weaponID != NULLENT)
	{
		set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
	} else 	if(valo_get_stage() > ASAMA_1) {
		weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][ASAMA_1]][1];
		if(weaponID != NULLENT)
		{
			set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
		} 
	} 

	weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][0];
	if(weaponID != NULLENT)
	{
		set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
	} 

	new weaponEntity = valo_get_current_weapon(clientIndex);
	if(weaponEntity != NULLENT)
	{
		ExecuteHamB(Ham_Item_Deploy, weaponEntity);
	}

	

	if(bUpdateMenu[clientIndex]) Show_WeaponMenu(clientIndex);
}

public valo_stage_changed(const stage)
{
	new players[MAX_PLAYERS], num; get_players(players, num, "a");
	for(new i = 0, clientIndex; i < num; i++)
	{
		clientIndex = players[i];

		bUpdateMenu[clientIndex] = true;

		remove_task(clientIndex+TASK_WEAPON_UPGRADE);
		if(upgradeWeaponTIME)
		{
			if(strlen(weaponChangeSPRITE))
			{
				valo_remove_hud_sprites(clientIndex);
				valo_create_view_sprite(clientIndex, weaponChangeSPRITE, 4, 4096, 0.03, 0.0, upgradeWeaponTIME, 1.0, 19.0, 0.1, true, clientIndex, false);
			}

			if(strlen(weaponChangeSOUND)) PlaySound(clientIndex, weaponChangeSOUND);

			set_dhudmessage(255, 255, 255, -1.0, 0.6, 0, 0.0, upgradeWeaponTIME, 0.1, 0.0);
			show_dhudmessage(clientIndex, "%L", clientIndex, "WEAPON_UPGRADE_G");

			rg_send_bartime(clientIndex, floatround(upgradeWeaponTIME), false);
			new params[1]; params[0] = clientIndex;
			set_task(upgradeWeaponTIME, "Task_Change_Weapon_End", clientIndex+TASK_WEAPON_UPGRADE, params, sizeof(params));
		}
	}
}

public Weapon_TakeDamage(const clientIndex, const iInflictor, const attackerIndex, Float:fDamage, DamageBits)
{
	if(is_user_connected(attackerIndex) && !is_nullent(clientIndex))
	{
		new weaponEntity = valo_get_current_weapon(attackerIndex);
		if(DamageBits & DMG_BULLET && get_entvar(attackerIndex, var_team) != get_entvar(clientIndex, var_team) && weaponEntity != NULLENT)
		{
			new weaponCODE = get_entvar(weaponEntity, var_impulse);
			if(weaponCODE)
			{
				new Float:damage, hitGroup;
				if(clientIndex > MAX_PLAYERS) hitGroup = HIT_STOMACH;
				else hitGroup = get_member(clientIndex, m_LastHitGroup);
				switch (hitGroup)
				{
					case HIT_HEAD: 
					{
						damage = float(Weapon_Info[weaponCODE][HEADSHOT_DAMAGE]);
					}
					case HIT_CHEST, HIT_STOMACH, HIT_LEFTARM, HIT_RIGHTARM: 
					{
						damage = float(Weapon_Info[weaponCODE][BODY_DAMAGE]);
					}
					default: 
					{
						damage = float(Weapon_Info[weaponCODE][LEG_DAMAGE]);
					}
				}
				
				switch(weaponCODE)
				{
					case KNIFE:
					{
						damage = float(Weapon_Info[weaponCODE][get_entvar(weaponEntity, var_weapon_right) ? BODY_DAMAGE : LEG_DAMAGE]);
						if(clientIndex <= MAX_PLAYERS) if(!Distance_Entity_Angles(clientIndex, attackerIndex, 90.0)) damage *= 2.0;
					}
					case ARES, ODIN, CLASSIC, FRENZY, GHOST, SHERRIF:
					{
						new Float:vOrigin[3], Float:vTarget[3];
						get_entvar(attackerIndex, var_origin, vOrigin);
						Get_Origin_MapEntities(clientIndex, vTarget)
						if(get_distance_f(vOrigin, vTarget) > 1200.0)
						{
							if(weaponCODE == CLASSIC || weaponCODE == FRENZY || weaponCODE == GHOST || weaponCODE == SHERRIF) damage *= 0.8;
							else damage *= 0.9;
						}
					}
					case JUDGE:
					{
						new Float:vOrigin[3], Float:vTarget[3];
						get_entvar(attackerIndex, var_origin, vOrigin);
						Get_Origin_MapEntities(clientIndex, vTarget)
						new Float:distance = get_distance_f(vOrigin, vTarget)
						if(distance > 600.0)
						{
							damage *= 0.45;
						} else if(distance > 400.0) {
							damage *= 0.55;
						}
					}
					case BUCKY:
					{
						new Float:vOrigin[3], Float:vTarget[3];
						get_entvar(attackerIndex, var_origin, vOrigin);
						Get_Origin_MapEntities(clientIndex, vTarget)
						new Float:distance = get_distance_f(vOrigin, vTarget)
						if(distance > 480.0)
						{
							damage *= 0.45;
						} else if(distance > 320.0) {
							damage *= 0.55;
						}
					}
					case PHANTOM, SPECTRE, STINGER:
					{
						new Float:vOrigin[3], Float:vTarget[3];
						get_entvar(attackerIndex, var_origin, vOrigin);
						Get_Origin_MapEntities(clientIndex, vTarget)
						new Float:distance = get_distance_f(vOrigin, vTarget)
						if(distance > 600.0)
						{
							damage *= 0.9;
						} else if(distance > 1200.0 && weaponCODE != STINGER) {
							damage *= 0.7;
						}	
					}
					case SHORTY:
					{
						new Float:vOrigin[3], Float:vTarget[3];
						get_entvar(attackerIndex, var_origin, vOrigin);
						Get_Origin_MapEntities(clientIndex, vTarget)
						new Float:distance = get_distance_f(vOrigin, vTarget)
						if(distance > 600.0)
						{
							damage *= 0.4;
						} else if(distance > 280.0) {
							damage *= 0.55;
						}
					}
				}

				if(damage > 0.0)
				{
					SetHamParamFloat(4, damage);
				}
			}
		}
	}
	return HAM_IGNORED;
}

public OnAddToFullPack(es, e, entityIndex, clientIndex, hostflags, EntityIsPlayer, pSet)
{
	if(is_nullent(entityIndex) || is_user_bot(clientIndex))
		return FMRES_IGNORED;

	if(entityIndex == muzzleFlashENTITY && lastBODY[clientIndex] > 0 && !myMuzzle[clientIndex]) 
	{
		set_es(es, ES_Scale, lastSCALE[clientIndex]);
		set_es(es, ES_Body, lastBODY[clientIndex]);
		set_es(es, ES_AimEnt, clientIndex);
		set_es(es, ES_Skin, clientIndex);
		set_es(es, ES_Frame, float(spriteFRAME[clientIndex]));
		set_es(es, ES_RenderAmt, 255);

		lastBODY[clientIndex] = 0;
	}
	if(entityIndex == muzzleFlashENTITY2 && lastBODY[clientIndex] > 0 && spriteFRAME[clientIndex] < 14 && myMuzzle[clientIndex]) 
	{
		set_es(es, ES_Scale, lastSCALE[clientIndex]);
		set_es(es, ES_Body, lastBODY[clientIndex]);
		set_es(es, ES_AimEnt, clientIndex);
		set_es(es, ES_Skin, clientIndex);
		set_es(es, ES_Frame, float(spriteFRAME[clientIndex]));
		set_es(es, ES_RenderAmt, 100);
	}

	return FMRES_IGNORED;
}

public OnDefaultDeploy(const weaponEntity, const szViewModel[], const szWeaponModel[], const iAnim, const szAnimExt[], const skiplocal)
{
	new clientIndex = get_member(weaponEntity, m_pPlayer), Impulse = get_entvar(weaponEntity, var_impulse);

	new lastWeapon = valo_get_last_weapon(clientIndex);
	if(lastWeapon != NULLENT) remove_task(lastWeapon+TASK_WEAPON);
	remove_task(weaponEntity+TASK_WEAPON, 1);

	if(Impulse == 0)
		return;

	lastBODY[clientIndex] = 0;
	

	set_entvar(weaponEntity, var_weapon_zoom, 0);
	set_entvar(weaponEntity, var_weapon_hold, 1);
	set_member(weaponEntity, m_Weapon_iShotsFired, 0);
	set_member(weaponEntity, m_Weapon_fInReload, 0);
	set_member(weaponEntity, m_Weapon_iDirection, -1);
	set_entvar(weaponEntity, var_fuser2, 0.0);

	if(valo_get_user_agent(clientIndex) != NULLENT)
		SetHookChainArg(2, ATYPE_STRING, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][Impulse])); 
	SetHookChainArg(3, ATYPE_STRING, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Weapon_Info[Impulse][WEAPON_P_MODEL]));

	switch(Impulse)
	{
		case ARES, BULLDOG, GUARDIAN, SPECTRE, STINGER, VANDAL:
		{
			SetHookChainArg(4, ATYPE_INTEGER, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 5 : 4); // Draw Animation
		}
		case BUCKY:
		{
			SetHookChainArg(4, ATYPE_INTEGER, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 12 : 11); // Draw Animation
		}
		case CLASSIC, FRENZY, JUDGE, KNIFE, GHOST, OPERATOR, SHERRIF, SHORTY:
		{
			SetHookChainArg(4, ATYPE_INTEGER, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 6 : 5); // Draw Animation
		}	
		case MARSHALL:
		{
			SetHookChainArg(4, ATYPE_INTEGER, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 9 : 8); // Draw Animation
		}
		case ODIN, PHANTOM:
		{
			SetHookChainArg(4, ATYPE_INTEGER, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 9 : 8); // Draw Animation
		}
	}

	SetHookChainArg(5, ATYPE_STRING, Weapon_Info[Impulse][WEAPON_PLAYER_ANIM]);

	valo_set_weapon_speed(clientIndex, float(Weapon_Info[Impulse][WEAPON_SPEED]));

}

public OnDefaultDeploy_Post(const weaponEntity, const szViewModel[], const szWeaponModel[], const iAnim, const szAnimExt[], const skiplocal)
{
	new clientIndex = get_member(weaponEntity, m_pPlayer), Impulse = get_entvar(weaponEntity, var_impulse);
	if(Impulse == 0)
		return;
	

	switch(Impulse)
	{
		case ARES, BULLDOG, GUARDIAN, SPECTRE, STINGER, VANDAL:
		{
			valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 5 : 4); // Draw Animation
		}
		case BUCKY:
		{
			valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 12 : 11); // Draw Animation
		}
		case CLASSIC, FRENZY, JUDGE, KNIFE, GHOST, OPERATOR, SHERRIF, SHORTY:
		{
			valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 6 : 5); // Draw Animation
		}	
		case MARSHALL:
		{
			valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 9 : 8); // Draw Animation
		}
		case ODIN, PHANTOM:
		{
			valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 9 : 8); // Draw Animation
		}
	}
	rg_reset_maxspeed(clientIndex);
	new params[1]; params[0] = weaponEntity;
	set_task(0.2, "Task_Apply_Button", weaponEntity+TASK_WEAPON, params, sizeof(params));

}


public OnWeaponPostFrame(const weaponEntity)
{	
	new clientIndex = get_member(weaponEntity, m_pPlayer);
	if(clientIndex > 0 && clientIndex <= MAX_PLAYERS)
	{	
		if(get_member(weaponEntity, m_iId) != WEAPON_HEGRENADE || (valo_get_user_agent(clientIndex) != AGENT_RAZE && valo_get_user_agent(clientIndex) != AGENT_DEADLOCK))
		{
			set_member(clientIndex, m_flNextAttack, 1000.0);
			return HAM_SUPERCEDE;
		}
	}
	return HAM_IGNORED;
}

public OnUpdateClientData(const clientIndex, const sendweapons, const cd_handle)
{
	set_cd(cd_handle, CD_flNextAttack, get_gametime() + 1000.0);  
	return FMRES_HANDLED;   
}

public OnEventCurWeapon(const clientIndex) 
{
	if(!is_user_connected(clientIndex) || is_user_bot(clientIndex))
		return;

	Log("%s/OnEventCurWeapon", PLUGIN);

	new weaponEntity = valo_get_current_weapon(clientIndex);
	if(weaponEntity == NULLENT)
		return;

	Change_Crosshair(clientIndex, weaponEntity);
}

Change_Crosshair(const clientIndex, const weaponEntity) 
{
	Log("%s/Change_Crosshair", PLUGIN);

	new impulse = get_entvar(weaponEntity, var_impulse);
	if(!impulse)
	{
		new szSkillSprite[32]; valo_get_agent_sprite(valo_get_user_agent(clientIndex), szSkillSprite, charsmax(szSkillSprite));
		valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s", szSkillSprite), true);
		return;
	}

	if(impulse == OPERATOR || impulse == MARSHALL || impulse == KNIFE)
	{
		valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s", Weapon_Info[impulse][WEAPON_SPRITE_NAME]), true);
		
		if(impulse != KNIFE)
		{
			new weaponClip = get_member(weaponEntity, m_Weapon_iClip);
			new iId = rg_get_iteminfo(weaponEntity, ItemInfo_iId);
			message_begin(MSG_ONE_UNRELIABLE, Message_CurWeapon, _, clientIndex);
			write_byte(1);
			write_byte(impulse == OPERATOR ? CSW_AWP : iId);
			write_byte(weaponClip);
			message_end();
		}
		return;
	}

	if(get_entvar(weaponEntity, var_weapon_zoom) && (impulse == PHANTOM || impulse == STINGER || impulse == SPECTRE || impulse == GUARDIAN || impulse == BULLDOG || impulse == VANDAL))
	{
		rg_set_iteminfo(weaponEntity, ItemInfo_pszName, fmt("Jenessee_Valorant/weapons/%s_zoom", Weapon_Info[impulse][WEAPON_SPRITE_NAME]));
		valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s_zoom", Weapon_Info[impulse][WEAPON_SPRITE_NAME]), true);
		
	} else {
		rg_set_iteminfo(weaponEntity, ItemInfo_pszName, fmt("Jenessee_Valorant/weapons/%s", Weapon_Info[impulse][WEAPON_SPRITE_NAME]));
		valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s", Weapon_Info[impulse][WEAPON_SPRITE_NAME]), true);
	}


	valo_player_fov(clientIndex, 89, false);
	new weaponClip = get_member(weaponEntity, m_Weapon_iClip);
	message_begin(MSG_ONE, Message_CurWeapon, _, clientIndex);
	write_byte(1);
	write_byte(2);
	write_byte(weaponClip);
	message_end();
	valo_player_fov(clientIndex, valo_get_default_fov(clientIndex), false);
}

public client_impulse(const clientIndex, const Impulse)
{
	if(Impulse == 100)
	{
		Log("%s/client_impulse", PLUGIN);

		new weaponEntity = valo_get_current_weapon(clientIndex);

		if(weaponEntity != NULLENT)
		{
			new weaponCODE = get_entvar(weaponEntity, var_impulse);
			if(weaponCODE && get_entvar(weaponEntity, var_nextthink) <= (get_gametime() + 0.05) && !get_entvar(weaponEntity, var_weapon_zoom))
			{
				if(!task_exists(weaponEntity+TASK_WEAPON, 1))
				{
					valo_send_weapon_anim(clientIndex, Weapon_Info[weaponCODE][valo_is_weapon_fast(clientIndex) ? INSPECT_ANIM_FAST : INSPECT_ANIM]);
				}
			}
		}
		return PLUGIN_HANDLED;
	}

	return PLUGIN_CONTINUE
}  

public Think_Weapon_Buttons(const weaponEntity) 
{
	new clientIndex = get_entvar(weaponEntity, var_owner); 
	if(clientIndex <= 0 || clientIndex > MAX_PLAYERS || valo_get_current_weapon(clientIndex) != weaponEntity)
		return;

	static Button; Button = get_entvar(clientIndex, var_button); 
	static Float:Time; Time = get_gametime();
	static weaponClip;
	static weaponAmmo;
	static weaponID; weaponID = get_entvar(weaponEntity, var_impulse);
	if(weaponID != KNIFE)
	{
		weaponClip = get_member(weaponEntity, m_Weapon_iClip);
		weaponAmmo = rg_get_user_bpammo(clientIndex, get_member(weaponEntity, m_iId));
	}

	if(valo_is_real_bot(clientIndex) && get_entvar(weaponEntity, var_weapon_hold))
	{
		Time += 0.15;
		set_entvar(weaponEntity, var_nextthink, Time);
		set_entvar(weaponEntity, var_weapon_hold, 0);
		return;
	}

	if(Button & IN_ATTACK)
	{
		if(weaponID != KNIFE && !weaponClip)
		{
			rh_emit_sound(clientIndex, 0, CHAN_STATIC, (weaponID == CLASSIC || weaponID == FRENZY || weaponID == GHOST || weaponID == SHERRIF || weaponID == SHORTY) ? "weapons/dryfire_pistol.wav" : "weapons/dryfire_rifle.wav", VOL_NORM, ATTN_NORM, 0, PITCH_NORM);
			set_entvar(weaponEntity, var_nextthink, Time + 0.2);
			return;
		}

		Log("%s/Think_Weapon_Buttons ATTACK1", PLUGIN);

		new params[1]; params[0] = weaponEntity;
		new bool:weaponZOOM = get_entvar(weaponEntity, var_weapon_zoom) ? true : false;
		switch(weaponID)
		{
			case ARES:
			{
				CBasePlayerWeapon__Fire(weaponEntity);
				
				Muzzleflash_Fire2(clientIndex, 0.02);
				remove_task(weaponEntity+TASK_WEAPON);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[0], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, weaponZOOM ? (valo_is_weapon_fast(clientIndex) ? 9 : 8) : (valo_is_weapon_fast(clientIndex) ? 7 : 6));
				Time += valo_is_weapon_fast(clientIndex) ? 0.06 : 0.08;
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
			}
			case BUCKY:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				set_entvar(weaponEntity, var_weapon_right, 0);
				CBasePlayerWeapon__BuckFire(weaponEntity, 15);
				
				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				Muzzleflash_Fire(clientIndex, 0.03);
				remove_task(weaponEntity+TASK_WEAPON);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[1], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.5 : 0.9;
				set_member(weaponEntity, m_Weapon_fInReload, 0);
			}
			case BULLDOG:
			{
				if(weaponZOOM)
				{
					if(get_entvar(weaponEntity, var_weapon_hold))
					{
						set_entvar(weaponEntity, var_nextthink, Time);
						return;
					}
					CBasePlayerWeapon__Fire(weaponEntity);
					
					remove_task(weaponEntity+TASK_WEAPON);
					set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
					valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) ? 9 : 8));
					rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[3], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					Muzzleflash_Fire2(clientIndex, 0.02, true);
					if(weaponClip)
					{
						RequestFrame("Frame_Bulldog_Shoot1", weaponEntity);
						set_task(0.3, "Task_Reset_Weapon", weaponEntity+TASK_WEAPON, params, sizeof(params));
						return;
					} else {
						Time += valo_is_weapon_fast(clientIndex) ? 0.09 : 0.1;
						set_entvar(weaponEntity, var_weapon_hold, 1);
					}
				} else {
					CBasePlayerWeapon__Fire(weaponEntity);
					
					remove_task(weaponEntity+TASK_WEAPON);
					set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
					rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[4], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 7 : 6);
					Time += valo_is_weapon_fast(clientIndex) ? 0.09 : 0.1;
					Muzzleflash_Fire2(clientIndex, 0.02);
				}
			}
			case CLASSIC:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				CBasePlayerWeapon__Fire(weaponEntity);
				
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire2(clientIndex, 0.02);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[5], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.08 : 0.12;
			}	
			case FRENZY:
			{
				CBasePlayerWeapon__Fire(weaponEntity);
				
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire2(clientIndex, 0.02);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[7], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.068 : 0.1;
			}
			case GHOST:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}
				CBasePlayerWeapon__Fire(weaponEntity);
				
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Ghost(clientIndex, 0.015);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[8], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.08 : 0.12;
			}
			case GUARDIAN:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}
				CBasePlayerWeapon__Fire(weaponEntity);
				
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire(clientIndex, 0.026, weaponZOOM ? true : false);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[9], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, weaponZOOM ? (valo_is_weapon_fast(clientIndex) ? 9 : 8) : (valo_is_weapon_fast(clientIndex) ? 7 : 6));
				Time += valo_is_weapon_fast(clientIndex) ? 0.15 : 0.2;
			}
			case JUDGE:
			{
				CBasePlayerWeapon__BuckFire(weaponEntity, 12);
				
				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire(clientIndex, 0.03);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[10], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.2 : 0.3;
			}
			case KNIFE:
			{
				set_entvar(weaponEntity, var_weapon_right, 0);

				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				remove_task(weaponEntity+TASK_WEAPON);
				set_task(0.1, "Task_Knife_Hit", weaponEntity+TASK_WEAPON, params, sizeof(params));

				static bool:switchSlash[MAX_PLAYERS + 1];
				valo_send_weapon_anim(clientIndex, switchSlash[clientIndex] ? (valo_is_weapon_fast(clientIndex) ? 4 : 3) : (valo_is_weapon_fast(clientIndex) ? 2 : 1));
				switchSlash[clientIndex] = !switchSlash[clientIndex];
				Time += valo_is_weapon_fast(clientIndex) ? 0.3 : 0.5;
			}
			case MARSHALL:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				CBasePlayerWeapon__Fire(weaponEntity);

				if(weaponZOOM)
				{
					set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][weaponID]));
					cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
					set_entvar(weaponEntity, var_weapon_zoom, 0);
				}

				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire(clientIndex, 0.04);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[11], VOL_NORM, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.4 : 0.6;
				set_member(weaponEntity, m_Weapon_fInReload, 0);
			}
			case ODIN:
			{
				CBasePlayerWeapon__Fire(weaponEntity);
				
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire2(clientIndex, 0.02, weaponZOOM ? true : false);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[12], 0.8, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, weaponZOOM ? (valo_is_weapon_fast(clientIndex) ? 5 : 4) : (valo_is_weapon_fast(clientIndex) ? 3 : 2));
				Time += valo_is_weapon_fast(clientIndex) ? 0.05 : 0.07;
			}
			case OPERATOR:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				CBasePlayerWeapon__Fire(weaponEntity);
				
				if(weaponZOOM)
				{
					set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][weaponID]));
					cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
					set_entvar(weaponEntity, var_weapon_zoom, 0);
				}

				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire(clientIndex, 0.05);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[13], VOL_NORM, ATTN_NONE, 0, PITCH_NORM);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 1.0 : 1.5;
			}
			case PHANTOM:
			{	
				CBasePlayerWeapon__Fire(weaponEntity);
				
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Ghost(clientIndex, 0.015, weaponZOOM ? true : false, 1);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[14], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, weaponZOOM ? (valo_is_weapon_fast(clientIndex) ? 5 : 4) : (valo_is_weapon_fast(clientIndex) ? 3 : 2));
				Time += valo_is_weapon_fast(clientIndex) ? 0.065 : 0.085;
			}
			case SHERRIF:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				CBasePlayerWeapon__Fire(weaponEntity);
		
				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire(clientIndex, 0.03);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[15], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.1 : 0.2;
			}
			case SHORTY:
			{
				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}
				CBasePlayerWeapon__BuckFire(weaponEntity, 15);
				
				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire(clientIndex, 0.03);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[16], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				Time += valo_is_weapon_fast(clientIndex) ? 0.15 : 0.25;
			}
			case SPECTRE:
			{
				CBasePlayerWeapon__Fire(weaponEntity);

				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Ghost(clientIndex, 0.015, weaponZOOM ? true : false, 1);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[17], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, weaponZOOM ? (valo_is_weapon_fast(clientIndex) ? 9 : 8) : (valo_is_weapon_fast(clientIndex) ? 7 : 6));
				Time += valo_is_weapon_fast(clientIndex) ? 0.06 : 0.08;
			} 
			case STINGER:
			{
				if(weaponZOOM)
				{
					if(get_entvar(weaponEntity, var_weapon_hold))
					{
						set_entvar(weaponEntity, var_nextthink, Time);
						return;
					}
					CBasePlayerWeapon__Fire(weaponEntity);

					set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
					remove_task(weaponEntity+TASK_WEAPON);
					valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) ? 9 : 8));
					rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[18], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					Muzzleflash_Fire2(clientIndex, 0.02, true);

					if(weaponClip)
					{
						RequestFrame("Frame_Stinger_Shoot1", weaponEntity);
						set_task(0.3, "Task_Reset_Weapon", weaponEntity+TASK_WEAPON, params, sizeof(params));
						return;
					} else {
						Time += valo_is_weapon_fast(clientIndex) ? 0.04 : 0.06;
						set_entvar(weaponEntity, var_weapon_hold, 1);
					}
				} else {
					CBasePlayerWeapon__Fire(weaponEntity);

					Muzzleflash_Fire2(clientIndex, 0.02);
					set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
					remove_task(weaponEntity+TASK_WEAPON);
					rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[18], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 7 : 6);
					Time += valo_is_weapon_fast(clientIndex) ? 0.04 : 0.06;
				}
			}
			case VANDAL:
			{
				CBasePlayerWeapon__Fire(weaponEntity);

				remove_task(weaponEntity+TASK_WEAPON);
				Muzzleflash_Fire2(clientIndex, 0.02, weaponZOOM ? true : false);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[19], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, weaponZOOM ? (valo_is_weapon_fast(clientIndex) ? 9 : 8) : (valo_is_weapon_fast(clientIndex) ? 7 : 6));
				Time += valo_is_weapon_fast(clientIndex) ? 0.075 : 0.1;
			}
		}	

		set_task(0.3, "Task_Reset_Weapon", weaponEntity+TASK_WEAPON, params, sizeof(params));
		set_entvar(weaponEntity, var_nextthink, Time); 
		return;
	}

	if(Button & IN_ATTACK2)
	{
		Log("%s/Think_Weapon_Buttons ATTACK2", PLUGIN);
		new params[1]; params[0] = weaponEntity;
		switch(weaponID)
		{
			case BULLDOG, GUARDIAN, MARSHALL, OPERATOR, PHANTOM, SPECTRE, STINGER, VANDAL:
			{
				if(get_entvar(weaponEntity, var_fuser2) <= Time)
				{	
					remove_task(weaponEntity+TASK_WEAPON);
					Task_Reset_Weapon(params, weaponEntity+TASK_WEAPON);
					new zoomMode = get_entvar(weaponEntity, var_weapon_zoom);
					if(weaponID == OPERATOR || weaponID == MARSHALL)
					{
						PlaySound(clientIndex, "weapons/zoom.wav");
						switch(zoomMode)
						{
							case 2:
							{
								set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][weaponID]));
								cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
								set_entvar(weaponEntity, var_weapon_zoom, 0);
								valo_send_weapon_anim(clientIndex, 0);
							}
							case 1:
							{
								if(weaponID == OPERATOR)
								{
									set_entvar(clientIndex, var_viewmodel, "");
									cs_set_user_zoom(clientIndex, CS_SET_SECOND_ZOOM, 1);
									set_entvar(weaponEntity, var_weapon_zoom, 2);
								} else {
									set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][weaponID]));
									cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
									set_entvar(weaponEntity, var_weapon_zoom, 0);
									valo_send_weapon_anim(clientIndex, 0);
								}
							}
							case 0:
							{
								set_entvar(clientIndex, var_viewmodel, "");
								cs_set_user_zoom(clientIndex, CS_SET_FIRST_ZOOM, 1);
								set_entvar(weaponEntity, var_weapon_zoom, 1);
							}
						}
					} else {
						set_entvar(weaponEntity, var_weapon_hold, 1);
						set_member(weaponEntity, m_Weapon_fInReload, 0);
						set_entvar(weaponEntity, var_weapon_zoom, !zoomMode);
						cs_set_user_zoom(clientIndex, zoomMode ? CS_SET_NO_ZOOM : CS_SET_AUGSG552_ZOOM, 1);
						PlaySound(clientIndex, Weapon_Fire_Sounds[20+zoomMode]);
						valo_send_weapon_anim(clientIndex, !zoomMode);
						Change_Crosshair(clientIndex, weaponEntity);
					}
					set_entvar(weaponEntity, var_fuser2, Time + 0.2);
				}
			}
			case CLASSIC:
			{
				if(!weaponClip)
				{
					rh_emit_sound(clientIndex, 0, CHAN_STATIC, "weapons/dryfire_pistol.wav", VOL_NORM, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					set_entvar(weaponEntity, var_nextthink, Time + 0.2);
					return;
				}

				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				set_member(weaponEntity, m_Weapon_iClip, max(weaponClip - 3, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);

				Muzzleflash_Fire(clientIndex, 0.03);

				rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[weaponClip == 1 ? 5 : 6], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 2 : 1);
				if(weaponClip == 1) 
				{
					CBasePlayerWeapon__Fire(weaponEntity);
					Time += valo_is_weapon_fast(clientIndex) ? 0.115 : 0.175;
				} else {
					Time += valo_is_weapon_fast(clientIndex) ? 0.3 : 0.4;
					CBasePlayerWeapon__BuckFire(weaponEntity, min(weaponClip, 3));
				}

				

				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				remove_task(weaponEntity+TASK_WEAPON);
				set_entvar(weaponEntity, var_nextthink, Time); 
				return;
			}
			case BUCKY:
			{
				if(!weaponClip)
				{
					rh_emit_sound(clientIndex, 0, CHAN_STATIC, "weapons/dryfire_rifle.wav", VOL_NORM, ATTN_NORM, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					set_entvar(weaponEntity, var_nextthink, Time + 0.2);
					return;
				}

				if(get_entvar(weaponEntity, var_weapon_hold))
				{
					set_entvar(weaponEntity, var_nextthink, Time);
					return;
				}

				set_entvar(weaponEntity, var_weapon_right, 1);
				
				new Float:vOrigin[3], Float:vTarget[3];
				GetPosition(clientIndex, 0.0, 0.0, 0.0, vOrigin, Float:{0.0, 0.0, 0.0}, true, Float:{0.0, 0.0, 0.0}, false);
				GetPosition(clientIndex, 260.0, 0.0, 0.0, vTarget, Float:{0.0, 0.0, 0.0}, false, vOrigin, true);

				engfunc(EngFunc_TraceLine, vOrigin, vTarget, DONT_IGNORE_MONSTERS, clientIndex, 0); 
				new Float:fFraction; get_tr2(0, TR_flFraction, fFraction);

				if(fFraction >= 1.0)
				{
					CBasePlayerWeapon__BuckFire(weaponEntity, 7);
					rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[1], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				} else {
					CBasePlayerWeapon__Fire(weaponEntity);
					rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[2], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				}

				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				Muzzleflash_Fire(clientIndex, 0.03);
				set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
				set_entvar(weaponEntity, var_weapon_hold, 1);
				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 4 : 3);
				Time += valo_is_weapon_fast(clientIndex) ? 0.5 : 0.9;
				remove_task(weaponEntity+TASK_WEAPON);
				set_entvar(weaponEntity, var_nextthink, Time); 
				set_member(weaponEntity, m_Weapon_fInReload, 0);
				return;
			}
			case KNIFE:
			{
				set_entvar(weaponEntity, var_weapon_right, 1);

				rg_set_animation(clientIndex, PLAYER_ATTACK1);

				remove_task(weaponEntity+TASK_WEAPON);
				set_task(0.1, "Task_Knife_Hit", weaponEntity+TASK_WEAPON, params, sizeof(params));

				valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 8 : 7);

				Time += valo_is_weapon_fast(clientIndex) ? 0.7 : 1.2;
				set_entvar(weaponEntity, var_nextthink, Time); 
				return;
			}
		}
	}

	if(get_entvar(weaponEntity, var_orbweapon) && !weaponClip && !weaponAmmo)
	{
		Log("%s/Think_Weapon_Buttons WeaponChange", PLUGIN);

		if(weaponID == CLASSIC || weaponID == FRENZY || weaponID == GHOST || weaponID == SHERRIF || weaponID == SHORTY)
		{
			weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][1];
			if(weaponID != NULLENT)
			{
				set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
			} else if(valo_get_stage() > ASAMA_1) {
				weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][ASAMA_1]][1];
				if(weaponID != NULLENT)
				{
					set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
				} 
			} 
		} else {
			weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][0];
			if(weaponID != NULLENT)
			{
				set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
			} else {
				rg_remove_items_by_slot(clientIndex, PRIMARY_WEAPON_SLOT);
			}
		}
		return;
	}

	if(get_entvar(weaponEntity, var_weapon_hold))
	{
		set_entvar(weaponEntity, var_weapon_hold, 0);
	}

	if(weaponID != MARSHALL && weaponID != BUCKY && weaponID != KNIFE)
	{
		if(Button & IN_RELOAD || !weaponClip)
		{
			if(rg_get_iteminfo(weaponEntity, ItemInfo_iMaxClip) > weaponClip && weaponAmmo)
			{
				Log("%s/Think_Weapon_Buttons WeaponReload1", PLUGIN);

				if(get_entvar(weaponEntity, var_weapon_zoom))
				{
					set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][weaponID]));
					cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
					set_entvar(weaponEntity, var_weapon_zoom, 0);
				}

				set_member(weaponEntity, m_Weapon_iDirection, -1);
				set_member(weaponEntity, m_Weapon_fInReload, 1);
				set_member(weaponEntity, m_Weapon_iShotsFired, 0);

				rg_set_animation(clientIndex, PLAYER_RELOAD);

				new Float:refillTIME, Float:completeTIME, weaponANIM;
				switch(weaponID)
				{
					case ARES:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 3 : 2;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 1.35 : 2.0;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 2.25 : 3.3;
					}
					case BULLDOG:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 3 : 2;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 1.15 : 1.7;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.65 : 2.6;
					}
					case CLASSIC:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.68 : 1.0;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.25 : 1.85;
					}	
					case FRENZY:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.74 : 1.1;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.1 : 1.6;
					}
					case GHOST:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.5 : 0.75;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.1 : 1.6;
					}
					case GUARDIAN:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 3 : 2;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.9 : 1.3;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.85 : 2.75;
					}
					case JUDGE:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.74 : 1.1;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.6 : 2.4;
					}
					case ODIN:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 7 : 6;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 1.9 : 2.9;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 3.6 : 5.3;
					}
					case OPERATOR:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 1.2 : 2.0;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 2.68 : 4.0;
					}
					case PHANTOM:
					{	
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 7 : 6;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 1.0 : 1.5;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.75 : 2.6;
					}
					case SHERRIF:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.68 : 1.0;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.55 : 2.35;
					}
					case SHORTY:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 4 : 3;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.68 : 1.0;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.45 : 2.1;
					}
					case SPECTRE:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 3 : 2;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.9 : 1.3;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.5 : 2.3;
					} 
					case STINGER:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 3 : 2;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 0.68 : 1.0;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.45 : 2.2;
					}
					case VANDAL:
					{
						weaponANIM = valo_is_weapon_fast(clientIndex) ? 3 : 2;
						refillTIME = valo_is_weapon_fast(clientIndex) ? 1.0 : 1.5;
						completeTIME = valo_is_weapon_fast(clientIndex) ? 1.75 : 2.6;
					}
				}	

				valo_send_weapon_anim(clientIndex, weaponANIM);
				remove_task(weaponEntity+TASK_WEAPON);
				new params[1]; params[0] = weaponEntity;
				set_task(refillTIME, "Refill_Ammo", weaponEntity+TASK_WEAPON, params, sizeof(params));
				Time += completeTIME;
				set_entvar(weaponEntity, var_nextthink, Time);
				return;
			}
		}
	} else if(weaponID != KNIFE) {
		if(Button & IN_RELOAD || !weaponClip)
		{
			if(!get_member(weaponEntity, m_Weapon_fInReload) && rg_get_iteminfo(weaponEntity, ItemInfo_iMaxClip) > weaponClip && weaponAmmo)
			{
				Log("%s/Think_Weapon_Buttons WeaponReload2", PLUGIN);

				if(get_entvar(weaponEntity, var_weapon_zoom))
				{
					set_entvar(clientIndex, var_viewmodel, fmt("models/Jenessee_Valorant/weapons/%s.mdl", Agent_Info[valo_get_user_agent(clientIndex)][weaponID]));
					cs_set_user_zoom(clientIndex, CS_SET_NO_ZOOM, 1);
					set_entvar(weaponEntity, var_weapon_zoom, 0);
				}

				set_member(weaponEntity, m_Weapon_iDirection, -1);
				set_member(weaponEntity, m_Weapon_fInReload, 1);
				set_member(weaponEntity, m_Weapon_iShotsFired, 0);

				rg_set_animation(clientIndex, PLAYER_RELOAD);

				remove_task(weaponEntity+TASK_WEAPON);
				new params[1]; params[0] = weaponEntity;
				switch(weaponID)
				{
					case MARSHALL:
					{
						valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 5 : 4);
						set_task(valo_is_weapon_fast(clientIndex) ? 0.1 : 0.2, "Refill_Ammo_Buck", weaponEntity+TASK_WEAPON, params, sizeof(params));
					}
					case BUCKY:
					{
						valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 10 : 9);
						set_task(valo_is_weapon_fast(clientIndex) ? 0.1 : 0.2, "Refill_Ammo_Buck", weaponEntity+TASK_WEAPON, params, sizeof(params));
					}
				}
				return;
			}
		}
	}

	set_entvar(weaponEntity, var_nextthink, Time); 
}

public Task_Knife_Hit(params[], taskid)
{
	new weaponEntity = params[0];

	Log("%s/Task_Knife_Hit", PLUGIN);
	new clientIndex = get_entvar(weaponEntity, var_owner);
	rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[random_num(26, 28)], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);

	switch(Knife_Damage(clientIndex, weaponEntity, 80.0))
	{
		case HIT_ENEMY:
		{
			rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[random_num(22, 25)], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
		case HIT_WALL:
		{
			rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[29], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
		}
	}
}		

public Task_Reset_Weapon(params[], taskid)
{
	new weaponEntity = params[0];

	Log("%s/Task_Reset_Weapon", PLUGIN);

	set_member(weaponEntity, m_Weapon_iDirection, -1);
	set_member(weaponEntity, m_Weapon_iShotsFired, 0);
}

public Refill_Ammo(params[], taskid)
{
	new weaponEntity = params[0];

	Log("%s/Refill_Ammo", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new iId = get_member(weaponEntity, m_iId);
	new weaponAmmo = rg_get_user_bpammo(clientIndex, WeaponIdType:iId);
	new weaponClip = get_member(weaponEntity, m_Weapon_iClip);
	new weaponMaxClip = rg_get_iteminfo(weaponEntity, ItemInfo_iMaxClip);
	new addAmmo = clamp(weaponMaxClip - weaponClip, 0, weaponAmmo);

	set_member(weaponEntity, m_Weapon_iClip, weaponClip+addAmmo);
	message_begin(MSG_ONE_UNRELIABLE, Message_CurWeapon, _, clientIndex);
	write_byte(1);
	write_byte(iId);
	write_byte(weaponClip+addAmmo);
	message_end();

	set_member(weaponEntity, m_Weapon_fInReload, 0);
	if(get_entvar(weaponEntity, var_orbweapon)) rg_set_user_bpammo(clientIndex, WeaponIdType:iId, weaponAmmo-addAmmo);

	OnEventCurWeapon(clientIndex);
	new param[1]; param[0] = weaponEntity;
	set_task(0.1, "Task_Crosshair", weaponEntity+TASK_WEAPON, param, sizeof(param));
}

stock Muzzleflash_Fire(clientIndex, Float:Scale, bool:bZoom = false)
{
	if(strlen(muzzleflashFire)) 
	{
		Log("%s/Muzzleflash_Fire", PLUGIN);
		new random, bool:loop = true;
		while(loop)
		{
			random = random_num(0, 11);
			if(random != 2 && random != 3 && random != 6 && random != 7 && random != 10 && random != 11)
			{
				loop = false;
			}
			
		}
		myMuzzle[clientIndex] = 0;
		lastSCALE[clientIndex] = Scale
		lastBODY[clientIndex] = bZoom ? 2 : 1;
		spriteFRAME[clientIndex] = random;
	}
}

stock Muzzleflash_Fire2(clientIndex, Float:Scale, bool:bZoom = false)
{
	if(strlen(muzzleflashFire)) 
	{
		Log("%s/Muzzleflash_Fire2", PLUGIN);
		myMuzzle[clientIndex] = 0;
		lastSCALE[clientIndex] = Scale
		lastBODY[clientIndex] = bZoom ? 2 : 1;
		spriteFRAME[clientIndex] = random_num(0, 11);
	}
}

stock Muzzleflash_Ghost(clientIndex, Float:Scale, bool:bZoom = false, fast = 0)
{
	if(strlen(muzzleflashGhost)) 
	{
		Log("%s/Muzzleflash_Ghost", PLUGIN);
		myMuzzle[clientIndex] = 1;
		lastSCALE[clientIndex] = Scale
		lastBODY[clientIndex] = bZoom ? 2 : 1;
		spriteFRAME[clientIndex] = 0;

		SetThink(clientIndex, fast ? "Muzzle_Fast" : "Muzzle");
		set_entvar(clientIndex, var_nextthink, get_gametime());
	}
}

public Muzzle_Fast(const clientIndex)
{
	if(spriteFRAME[clientIndex] < 14 && myMuzzle[clientIndex])
	{
		spriteFRAME[clientIndex]++
		set_entvar(clientIndex, var_nextthink, get_gametime() + 0.025);
	}
}

public Muzzle(const clientIndex)
{
	if(spriteFRAME[clientIndex] < 14 && myMuzzle[clientIndex])
	{
		spriteFRAME[clientIndex]++
		set_entvar(clientIndex, var_nextthink, get_gametime() + 0.05);
	}
}

public Refill_Ammo_Buck(params[], taskid)
{
	new weaponEntity = params[0];

	Log("%s/Refill_Ammo_Buck", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new iId = get_member(weaponEntity, m_iId);
	new weaponAmmo = rg_get_user_bpammo(clientIndex, WeaponIdType:iId);
	new weaponID = get_entvar(weaponEntity, var_impulse);
	if(weaponAmmo > 0 && get_member(weaponEntity, m_Weapon_fInReload))
	{
		new weaponClip = get_member(weaponEntity, m_Weapon_iClip);
		new weaponMaxClip = rg_get_iteminfo(weaponEntity, ItemInfo_iMaxClip);
		new param[1]; param[0] = weaponEntity;
		if(weaponAmmo && weaponClip < weaponMaxClip) 
		{
			switch(weaponID)
			{
				case BUCKY:
				{
					valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 6 : 5);
					set_task(0.1, "Add_Ammo", weaponEntity+TASK_WEAPON, param, sizeof(param));
				}
				case MARSHALL:
				{
					valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 7 : 6);
					set_task(valo_is_weapon_fast(clientIndex) ? 0.2 : 0.3, "Add_Ammo", weaponEntity+TASK_WEAPON, param, sizeof(param));
				}
			}
		} else {
			if(weaponID == BUCKY) valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 8 : 7);
			set_member(weaponEntity, m_Weapon_fInReload, 0);
		}
		
	} else {
		if(weaponID == BUCKY) valo_send_weapon_anim(clientIndex, valo_is_weapon_fast(clientIndex) ? 8 : 7);
		set_member(weaponEntity, m_Weapon_fInReload, 0);
	}
}

public Add_Ammo(params[], taskid)
{
	new weaponEntity = params[0];

	Log("%s/Add_Ammo", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new iId = get_member(weaponEntity, m_iId);
	new weaponAmmo = rg_get_user_bpammo(clientIndex, WeaponIdType:iId);
	if(weaponAmmo > 0 && get_member(weaponEntity, m_Weapon_fInReload))
	{
		new weaponClip = get_member(weaponEntity, m_Weapon_iClip);
		new weaponMaxClip = rg_get_iteminfo(weaponEntity, ItemInfo_iMaxClip);
		new addAmmo = clamp(weaponMaxClip - weaponClip, 0, 1);

		set_member(weaponEntity, m_Weapon_iClip, weaponClip+addAmmo);
		if(get_entvar(weaponEntity, var_orbweapon)) rg_set_user_bpammo(clientIndex, WeaponIdType:iId, weaponAmmo-addAmmo);

		new param[1]; param[0] = weaponEntity;
		set_task(valo_is_weapon_fast(clientIndex) ? 0.1 : 0.2, "Refill_Ammo_Buck", weaponEntity+TASK_WEAPON, param, sizeof(param));
		set_entvar(weaponEntity, var_nextthink, get_gametime());

		set_task(0.1, "Task_Crosshair", weaponEntity+TASK_WEAPON, param, sizeof(param));
		OnEventCurWeapon(clientIndex);
	}
}

public Task_Crosshair(params[], taskid)
{
	new weaponEntity = params[0];

	new clientIndex = get_entvar(weaponEntity, var_owner);
	OnEventCurWeapon(clientIndex);
}

public Frame_Bulldog_Shoot1(weaponEntity)
{
	if(is_nullent(weaponEntity))
		return;
	
	new clientIndex = get_entvar(weaponEntity, var_owner);
	if(valo_get_current_weapon(clientIndex) != weaponEntity)
		return;

	SetThink(weaponEntity, "Think_Bulldog_Shoot1");
	new Float:Time = get_gametime();
	Time += valo_is_weapon_fast(clientIndex) ? 0.05 : 0.075;
	set_entvar(weaponEntity, var_nextthink, Time);
}

public Think_Bulldog_Shoot1(weaponEntity)
{
	Log("%s/Think_Bulldog_Shoot1", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new Float:Time = get_gametime();
	new weaponClip = get_member(weaponEntity, m_Weapon_iClip);

	CBasePlayerWeapon__Fire(weaponEntity);

	valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) ? 9 : 8));
	rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[3], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
	Muzzleflash_Fire2(clientIndex, 0.02, true);
	
	if(weaponClip) 
	{
		RequestFrame("Frame_Bulldog_Shoot2", weaponEntity);
	} else {
		SetThink(weaponEntity, "Think_Weapon_Buttons");
		Time += valo_is_weapon_fast(clientIndex) ? 0.2 : 0.3;
		set_entvar(weaponEntity, var_nextthink, Time);
	}
}

public Frame_Bulldog_Shoot2(weaponEntity)
{
	if(is_nullent(weaponEntity))
		return;
	
	new clientIndex = get_entvar(weaponEntity, var_owner);
	if(valo_get_current_weapon(clientIndex) != weaponEntity)
		return;

	SetThink(weaponEntity, "Think_Bulldog_Shoot2");
	new Float:Time = get_gametime();
	Time += valo_is_weapon_fast(clientIndex) ? 0.05 : 0.075;
	set_entvar(weaponEntity, var_nextthink, Time);
}

public Think_Bulldog_Shoot2(weaponEntity)
{
	Log("%s/Think_Bulldog_Shoot2", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new Float:Time = get_gametime();
	new weaponClip = get_member(weaponEntity, m_Weapon_iClip);

	CBasePlayerWeapon__Fire(weaponEntity);
	
	valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) ? 9 : 8));
	rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[3], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
	Muzzleflash_Fire2(clientIndex, 0.02, true);

	SetThink(weaponEntity, "Think_Weapon_Buttons");
	Time += valo_is_weapon_fast(clientIndex) ? 0.2 : 0.3;
	set_entvar(weaponEntity, var_nextthink, Time);
	set_entvar(weaponEntity, var_weapon_hold, 1);
}

public Frame_Stinger_Shoot1(weaponEntity)
{
	if(is_nullent(weaponEntity))
		return;
	
	new clientIndex = get_entvar(weaponEntity, var_owner);
	if(valo_get_current_weapon(clientIndex) != weaponEntity)
		return;

	SetThink(weaponEntity, "Think_Stinger_Shoot1");
	new Float:Time = get_gametime();
	Time += valo_is_weapon_fast(clientIndex) ? 0.05 : 0.075;
	set_entvar(weaponEntity, var_nextthink, Time);
}

public Think_Stinger_Shoot1(weaponEntity)
{
	Log("%s/Think_Stinger_Shoot1", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new Float:Time = get_gametime();
	new weaponClip = get_member(weaponEntity, m_Weapon_iClip);

	CBasePlayerWeapon__Fire(weaponEntity);
	
	valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) ? 9 : 8));
	rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[18], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
	Muzzleflash_Fire2(clientIndex, 0.02, true);

	if(weaponClip) 
	{
		RequestFrame("Frame_Stinger_Shoot2", weaponEntity);
	} else {
		SetThink(weaponEntity, "Think_Weapon_Buttons");
		Time += valo_is_weapon_fast(clientIndex) ? 0.2 : 0.3;
		set_entvar(weaponEntity, var_nextthink, Time);
	}
}

public Frame_Stinger_Shoot2(weaponEntity)
{
	if(is_nullent(weaponEntity))
		return;
	
	new clientIndex = get_entvar(weaponEntity, var_owner);
	if(valo_get_current_weapon(clientIndex) != weaponEntity)
		return;

	SetThink(weaponEntity, "Think_Stinger_Shoot2");
	new Float:Time = get_gametime();
	Time += valo_is_weapon_fast(clientIndex) ? 0.05 : 0.075;
	set_entvar(weaponEntity, var_nextthink, Time);
}

public Think_Stinger_Shoot2(weaponEntity)
{
	Log("%s/Think_Stinger_Shoot2", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	new Float:Time = get_gametime();
	new weaponClip = get_member(weaponEntity, m_Weapon_iClip);

	CBasePlayerWeapon__Fire(weaponEntity);
	
	valo_send_weapon_anim(clientIndex, (valo_is_weapon_fast(clientIndex) ? 9 : 8));
	rh_emit_sound(clientIndex, 0, CHAN_WEAPON, Weapon_Fire_Sounds[18], VOL_NORM, ATTN_STATIC, 0, PITCH_NORM, SND_EMIT2_NOPAS);
	set_member(weaponEntity, m_Weapon_iClip, max(--weaponClip, 0));
	Muzzleflash_Fire2(clientIndex, 0.02, true);

	SetThink(weaponEntity, "Think_Weapon_Buttons");
	Time += valo_is_weapon_fast(clientIndex) ? 0.2 : 0.3;
	set_entvar(weaponEntity, var_nextthink, Time);
	set_entvar(weaponEntity, var_weapon_hold, 1);
}

public OnAddPlayerItem(const clientIndex, const weaponEntity)
{
	new impulse = get_entvar(weaponEntity, var_impulse);
	if(!impulse) 
	{
		return HC_CONTINUE;
	}

	Log("%s/OnAddPlayerItem %i", PLUGIN, impulse);

	set_entvar(weaponEntity, var_netname, Weapon_Info[impulse][WEAPON_NAME]);
	rg_set_iteminfo(weaponEntity, ItemInfo_pszName, fmt("Jenessee_Valorant/weapons/%s", Weapon_Info[impulse][WEAPON_SPRITE_NAME]));
	if(impulse != KNIFE)
	{
		set_member(weaponEntity, m_Weapon_iClip, Weapon_Info[impulse][WEAPON_AMMO])
		set_member(weaponEntity, m_Weapon_iDefaultAmmo,  Weapon_Info[impulse][WEAPON_BPAMMO]);
	
		rg_set_iteminfo(weaponEntity, ItemInfo_iMaxClip, Weapon_Info[impulse][WEAPON_AMMO]);
		rg_set_iteminfo(weaponEntity, ItemInfo_iMaxAmmo1, Weapon_Info[impulse][WEAPON_BPAMMO]);
		RequestFrame("Refresh_Ammo", weaponEntity);
	}

	valo_change_weaponlist(clientIndex, weaponEntity, fmt("Jenessee_Valorant/weapons/%s", Weapon_Info[impulse][WEAPON_SPRITE_NAME]), false);
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, Weapon_Info[impulse][WEAPON_ENTITY_NAME]);
	return HC_CONTINUE;
}

public Refresh_Ammo(const weaponEntity)
{
	if(is_nullent(weaponEntity))
		return;

	Log("%s/Refresh_Ammo", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	if(get_entvar(weaponEntity, var_impulse) == OPERATOR)
	{
		new weaponClip = get_member(weaponEntity, m_Weapon_iClip);
		message_begin(MSG_ONE_UNRELIABLE, Message_CurWeapon, _, clientIndex);
		write_byte(1);
		write_byte(CSW_AWP);
		write_byte(weaponClip);
		message_end();
	}

	rg_set_user_bpammo(clientIndex, WeaponIdType:get_member(weaponEntity, m_iId), Weapon_Info[get_entvar(weaponEntity, var_impulse)][WEAPON_BPAMMO]);
}

public Task_Apply_Button(params[], taskid)
{
	new weaponEntity = params[0];

	new clientIndex = get_entvar(weaponEntity, var_owner), Impulse = get_entvar(weaponEntity, var_impulse), Float:Time = get_gametime(); 
	switch(Impulse)
	{
		case ARES:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 1.0 : 1.5;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00175);
		}
		case BUCKY:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.6 : 1.0;
		}
		case BULLDOG:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.6 : 1.0;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00175);
		}
		case CLASSIC:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.5 : 0.8;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.0125);
		}	
		case FRENZY:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.6 : 1.0;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.0025);
		}
		case GHOST:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.6 : 1.0;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.0025);
		}
		case GUARDIAN:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.8 : 1.2;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00125);
		}
		case JUDGE:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.8 : 1.2;
		}
		case KNIFE:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.6 : 1.0;
		}
		case MARSHALL:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 1.0 : 1.5;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.025);
		}
		case ODIN:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 1.0 : 1.9;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00175);
		}
		case OPERATOR:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 1.2 : 1.8;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.0325);
		}
		case PHANTOM:
		{	
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.8 : 1.2;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00175);
		}
		case SHERRIF:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.8 : 1.2;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.0425);
		}
		case SHORTY:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.5 : 0.8;
		}
		case SPECTRE:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.6 : 1.0;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.0015);
		} 
		case STINGER:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.8 : 1.2;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00175);
		}
		case VANDAL:
		{
			Time += (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.8 : 1.2;
			set_member(weaponEntity, m_Weapon_flAccuracy, 0.00225);
		}
	}	
	Time -= (valo_is_weapon_fast(clientIndex) || valo_get_fast_draw(clientIndex)) ? 0.5 : 0.4;
	if(valo_get_fast_draw(clientIndex)) valo_set_fast_draw(clientIndex, false);
	SetThink(weaponEntity, "Think_Weapon_Buttons");
	set_entvar(weaponEntity, var_nextthink, Time); 
}

spreadActivities:GetSpreadByAction(const weaponIndex, const Float:flSpreadInActions[5], const Float:flMoveSpeed)
{
	fLastValue = Float:flSpreadInActions[Act_NormalShoot];

	new spreadActivities:Act;
	static clientIndex; clientIndex = get_member(weaponIndex, m_pPlayer);
	static bitsFlags; bitsFlags = get_entvar(clientIndex, var_flags);	
	static Float:vecVelocity[3]; get_entvar(clientIndex, var_velocity, vecVelocity);

	if (~bitsFlags & FL_ONGROUND)
	{	
		Act = Act_OnAir;
		fLastValue *= Float:flSpreadInActions[Act_OnAir];
	} else if(xs_vec_len_2d(vecVelocity) > flMoveSpeed) {
		if(xs_vec_len_2d(vecVelocity) > 200.0)
		{
			Act = Act_OnMove;
			fLastValue *= Float:flSpreadInActions[Act_OnMove];
		} else {
			Act = Act_Shift;
			fLastValue *= Float:flSpreadInActions[Act_Shift];
		}
	} else if(bitsFlags & FL_DUCKING && bitsFlags & FL_ONGROUND) {
		Act = Act_Ducking;
		fLastValue *= Float:flSpreadInActions[Act_Ducking];
	} else {
		Act = Act_NormalShoot;
	}

	return Act;
}

stock WeaponKickBack(const pItem, const pPlayer, Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax) 
{
	new Float: flKickUp, Float: flKickLateral;
	new iShotsFired = get_member( pItem, m_Weapon_iShotsFired );
	new iDirection = get_member( pItem, m_Weapon_iDirection );
	new Float:vecPunchangle[3]; get_entvar( pPlayer, var_punchangle, vecPunchangle );

	if ( iShotsFired == 1 ) 
	{
		flKickUp = flUpBase;
		flKickLateral = flLateralBase;
	}
	else
	{
		flKickUp = iShotsFired * flUpModifier;
		flKickLateral = flLateralModifier * 3.0;
	}

	vecPunchangle[ 0 ] -= flKickUp;

	if ( vecPunchangle[ 0 ] < -flUpMax ) 
		vecPunchangle[ 0 ] = -flUpMax;

	if(iDirection != -1)
	{
		if ( iDirection ) 
		{
			vecPunchangle[ 1 ] += flKickLateral;
			if ( vecPunchangle[ 1 ] > flLateralMax ) 
				vecPunchangle[ 1 ] = flLateralMax;
		}
		else
		{
			vecPunchangle[ 1 ] -= flKickLateral;
			if ( vecPunchangle[ 1 ] < -flLateralMax ) 
				vecPunchangle[ 1 ] = -flLateralMax;
		}
	}

	set_entvar( pPlayer, var_punchangle, vecPunchangle );
}

public CBasePlayerWeapon__Fire(const weaponEntity)
{
	Log("%s/CBasePlayerWeapon__Fire", PLUGIN);
	
	new clientIndex = get_entvar(weaponEntity, var_owner);
	valo_semiclip_begin(clientIndex);
	static Float:vecSrc[3]; GetEyePosition(clientIndex, vecSrc);
	static Float:vecAiming[3]; GetVectorAiming(clientIndex, vecAiming);
	static iShotsFired; iShotsFired = get_member(weaponEntity, m_Weapon_iShotsFired) + 1;

	set_member(weaponEntity, m_Weapon_iShotsFired, iShotsFired);

	new weaponCode = get_entvar(weaponEntity, var_impulse);
	switch(weaponCode)
	{
		case BUCKY:
		{
			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, 0.0, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));

			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 7.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case CLASSIC:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/
			GetSpreadByAction(weaponEntity, Float:{0.016, 7.0, 2.1, 0.8, 1.6}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);
			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 1.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case GHOST:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/
			GetSpreadByAction(weaponEntity, Float:{0.016, 7.0, 3.2, 0.8, 2.0}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 2.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case SHERRIF:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/
			GetSpreadByAction(weaponEntity, Float:{0.01, 8.0, 4.0, 0.8, 2.5}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 5.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case FRENZY:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/
			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.02, 7.0, 2.0, 0.8, 1.5}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/4)*4))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			switch(Act)
			{	
				/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
				case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
				case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
				case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 5.0, 2.5);
				case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 6.0, 2.5);
			} 	
		}
		case VANDAL:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.012, 13.0, 8.0, 0.8, 3.0}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}
*/
			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/8)*8))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 6.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 6.0, 2.5);
				} 	
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 9.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
				} 
			}
		}
		case PHANTOM:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.01, 13.0, 8.0, 0.8, 3.0}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/8)*8))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 7.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 6.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 5.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 5.0, 2.5);
				} 	
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 8.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 7.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 6.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.15, 6.0, 2.5);
				} 
			}
		}
		case SPECTRE:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.0165, 10.0, 3.5, 0.8, 2.0}, 30.0); 
		/*	static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.8);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/6)*6))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 6.0, 1.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 5.0, 1.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 4.0, 1.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 4.0, 1.5);
				} 	
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 6.0, 1.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 5.0, 1.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 4.0, 1.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.1, 4.0, 1.5);
				} 
			}
		}
		case ARES:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.025, 10.0, 6.0, 0.8, 2.4}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/10)*10))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 10.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
				} 	
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 10.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
				} 
			}
		}
		case ODIN:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.03, 10.0, 6.0, 0.8, 2.4}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/10)*10))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 10.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
				} 	
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.12, 10.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
				} 
			}
		}
		case STINGER:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.013, 10.0, 3.5, 0.8, 2.0}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 1.2;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(get_member(weaponEntity, m_Weapon_iDirection) == -1)
			{
				if(iShotsFired == ((iShotsFired/6)*6))
					set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			} else {
				if(iShotsFired == ((iShotsFired/18)*18))
					set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			}
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				/*switch(Act)
				{	
					Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 4.0, 0.8, 10.0, 10.0);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 4.0, 0.6, 8.0, 8.0);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 4.0, 0.4, 6.0, 6.0);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 4.0, 0.4, 6.0, 6.0);
				} 	*/
				get_entvar(clientIndex, var_punchangle, vecAiming);
				vecAiming[0] -= 1.75; 
				set_entvar(clientIndex, var_punchangle, vecAiming);		
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.6, 0.2, 8.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.6, 0.2, 7.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.6, 0.2, 6.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.6, 0.2, 6.0, 2.5);
				} 
			}
		}
		case BULLDOG:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.012, 10.0, 5.0, 0.8, 2.0}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));

			if(iShotsFired == ((iShotsFired/8)*8))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				/*switch(Act)
				{	
					Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 1.0, 0.0, 4.0, 0.2, 7.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 1.0, 0.0, 4.0, 0.2, 6.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 1.0, 0.0, 4.0, 0.2, 5.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 1.0, 0.0, 4.0, 0.2, 5.0, 2.5);
				} */
				get_entvar(clientIndex, var_punchangle, vecAiming);
				vecAiming[0] -= 1.0; 
				set_entvar(clientIndex, var_punchangle, vecAiming);		
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 8.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 7.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 6.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 2.0, 0.0, 0.4, 0.2, 6.0, 2.5);
				} 
			}
		}
		case GUARDIAN:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/

			new spreadActivities:Act = GetSpreadByAction(weaponEntity, Float:{0.01, 10.0, 5.0, 0.8, 2.0}, 30.0); 
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			if(get_entvar(weaponEntity, var_weapon_zoom)) fLastValue *= 0.9;

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			if(iShotsFired == ((iShotsFired/4)*4))
				set_member(weaponEntity, m_Weapon_iDirection, get_member(weaponEntity, m_Weapon_iDirection) == -1 ? random_num(0, 1) : get_member(weaponEntity, m_Weapon_iDirection) ? 0 : 1);
			
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 6.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 5.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 4.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 4.0, 2.5);
				} 	
			} else {
				switch(Act)
				{	
					/*Float: flUpBase, Float: flLateralBase, Float: flUpModifier, Float: flLateralModifier, Float: flUpMax, Float: flLateralMax*/
					case Act_OnAir: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 6.0, 2.5);
					case Act_OnMove, Act_Shift: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 5.0, 2.5);
					case Act_Ducking: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 4.0, 2.5);
					case Act_NormalShoot: WeaponKickBack(weaponEntity, clientIndex, 1.5, 0.0, 1.5, 0.2, 4.0, 2.5);
				} 
			}
		}
		case MARSHALL:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				GetSpreadByAction(weaponEntity, Float:{0.01, 200.0, 150.0, 0.8, 100.0}, 60.0); 
			} else {
				GetSpreadByAction(weaponEntity, Float:{0.03, 20.0, 15.0, 0.8, 10.0}, 60.0); 	
			}
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.3);
			}*/

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 5.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case OPERATOR:
		{
			/*
				Act_NormalShoot = 0,
				Act_OnAir,
				Act_OnMove,
				Act_Ducking,
				Act_Shift
			*/
			if(get_entvar(weaponEntity, var_weapon_zoom))
			{
				GetSpreadByAction(weaponEntity, Float:{0.01, 150.0, 150.0, 0.8, 100.0}, 60.0); 
			} else {
				GetSpreadByAction(weaponEntity, Float:{0.1, 15.0, 15.0, 0.8, 10.0}, 60.0); 	
			}
			/*static Float:flAccuracy; flAccuracy = get_member(weaponEntity, m_Weapon_flAccuracy);

			if(iShotsFired) 
			{
				fLastValue += (iShotsFired*flAccuracy);
				fLastValue = floatclamp(fLastValue, 0.0, 0.6);
			}*/

			rg_fire_bullets3(weaponEntity, clientIndex, vecSrc, vecAiming, fLastValue, 4096.0, 1, BULLET_PLAYER_9MM, 40, 1.0, false, get_member(clientIndex, random_seed));
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 7.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
	}	
	
	rg_set_animation(clientIndex, PLAYER_ATTACK1);
	valo_semiclip_end(clientIndex);		
}

public CBasePlayerWeapon__BuckFire(const weaponEntity, const ammo)
{
	Log("%s/CBasePlayerWeapon__BuckFire", PLUGIN);

	new clientIndex = get_entvar(weaponEntity, var_owner);
	valo_semiclip_begin(clientIndex);
	static Float:vecSrc[3]; GetEyePosition(clientIndex, vecSrc);
	static Float:vecAiming[3]; GetVectorAiming(clientIndex, vecAiming);
	static Float:vecSpread[3]; 

	set_member(weaponEntity, m_Weapon_iShotsFired, get_member(weaponEntity, m_Weapon_iShotsFired) + 1);

	new weaponCode = get_entvar(weaponEntity, var_impulse);
	switch(weaponCode)
	{
		case BUCKY:
		{
			if(get_entvar(weaponEntity, var_weapon_right))
			{
				CalculateWeaponSpread(weaponEntity, Float:VECTOR_CONE_DM_SHOTGUN, 1.1, 0.4, 0.8, 1.2, vecSpread);
			} else {
				CalculateWeaponSpread(weaponEntity, Float:VECTOR_CONE_DM_SHOTGUN, 1.2, 0.6, 0.8, 1.5, vecSpread);
			} 
			FireBulletsPlayer(weaponEntity, ammo, vecSrc, vecAiming, vecSpread, 4096.0, 40.0, 1.0, clientIndex, Float:{0.0, 0.0, 0.0});

			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 7.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case CLASSIC:
		{
			CalculateWeaponSpread(weaponEntity, Float:VECTOR_CONE_DM_SHOTGUN, 1.3, 0.45, 0.9, 2.1, vecSpread);
			FireBulletsPlayer(weaponEntity, ammo, vecSrc, vecAiming, vecSpread, 4096.0, 40.0, 1.0, clientIndex, Float:{0.0, 0.0, 0.0});
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 3.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case JUDGE:
		{
			CalculateWeaponSpread(weaponEntity, Float:VECTOR_CONE_DM_SHOTGUN, 1.2, 0.9, 0.8, 1.6, vecSpread);
			FireBulletsPlayer(weaponEntity, ammo, vecSrc, vecAiming, vecSpread, 4096.0, 40.0, 1.0, clientIndex, Float:{0.0, 0.0, 0.0});
		
			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 5.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
		case SHORTY:
		{
			CalculateWeaponSpread(weaponEntity, Float:VECTOR_CONE_DM_SHOTGUN, 1.1, 1.1, 0.8, 1.5, vecSpread);
			FireBulletsPlayer(weaponEntity, ammo, vecSrc, vecAiming, vecSpread, 4096.0, 40.0, 1.0, clientIndex, Float:{0.0, 0.0, 0.0});

			get_entvar(clientIndex, var_punchangle, vecAiming);
			vecAiming[0] -= 6.0; 
			set_entvar(clientIndex, var_punchangle, vecAiming);		
		}
	}	
	valo_semiclip_end(clientIndex);
}

stock Float:CalculateWeaponSpread(const pWeapon, const Float:vecSpread[3], Float:flMovementFactor, Float:flFirstShotModifier, Float:flDuckFactor, Float:flAirFactor, Float:vecOut[3]) 
{
	new pPlayer = get_member(pWeapon, m_pPlayer);
	new iPlayerFlags = get_entvar(pPlayer, var_flags);

	new Float:flSpreadRatio = flFirstShotModifier;
	new Float:vecVelocity[3]; get_entvar(pPlayer, var_velocity, vecVelocity);
	if (~iPlayerFlags & FL_ONGROUND)
	{	
		flSpreadRatio *= flAirFactor;
	} else if(xs_vec_len_2d(vecVelocity) > 30.0) {
		flSpreadRatio *= flMovementFactor;
	} else if(iPlayerFlags & FL_ONGROUND && iPlayerFlags & FL_DUCKING) {
		flSpreadRatio *= flDuckFactor;
	} 

	xs_vec_mul_scalar(vecSpread, flSpreadRatio, vecOut);
	return flSpreadRatio;
}

FireBulletsPlayer(weaponEntity, cShots, Float:vecSrc[3], Float:vecDirShooting[3], Float:vecSpread[3], Float:flDistance, Float:flDamage, Float:flRangeModifier, attackerIndex, Float:vecOut[3]) 
{
	new clientIndex = get_member(weaponEntity, m_pPlayer);
	new shared_rand = clientIndex > 0 ? get_member(clientIndex, random_seed) : 0;

	new pTr = create_tr2();

	static Float:vecRight[3];
	get_global_vector(GL_v_right, vecRight);

	static Float:vecUp[3];
	get_global_vector(GL_v_up, vecUp);

	static Float:vecMultiplier[3];

	if (!attackerIndex) {
		attackerIndex = weaponEntity;    
	}

	for (new iShot = 1; iShot <= cShots; iShot++) {
		vecMultiplier[0] = SharedRandomFloat( shared_rand + iShot, -0.5, 0.5 ) + SharedRandomFloat( shared_rand + ( 1 + iShot ) , -0.5, 0.5 );
		vecMultiplier[1] = SharedRandomFloat( shared_rand + ( 2 + iShot ), -0.5, 0.5 ) + SharedRandomFloat( shared_rand + ( 3 + iShot ), -0.5, 0.5 );
		vecMultiplier[2] = vecMultiplier[0] * vecMultiplier[0] + vecMultiplier[1] * vecMultiplier[1];

		static Float:vecDir[3];
		for (new i = 0; i < 3; ++i) {
			vecDir[i] = vecDirShooting[i] + (vecMultiplier[0] * vecSpread[0] * vecRight[i]) + (vecMultiplier[1] * vecSpread[1] * vecUp[i]);
		}

		static Float:vecEnd[3];
		for (new i = 0; i < 3; ++i) {
			vecEnd[i] = vecSrc[i] + (vecDir[i] * flDistance);
		}

		engfunc(EngFunc_TraceLine, vecSrc, vecEnd, DONT_IGNORE_MONSTERS, weaponEntity, pTr);

		new Float:flFraction;
		get_tr2(pTr, TR_flFraction, flFraction);
		
		get_tr2(pTr, TR_vecEndPos, vecEnd);

		// do damage, paint decals
		if (flFraction != 1.0) {
			new pHit = get_tr2(pTr, TR_pHit);

			if (pHit < 0) {
				pHit = 0;
			}

			new Float:flCurrentDistance = flDistance * flFraction;
			new Float:flCurrentDamage = flDamage * floatpower(flRangeModifier, flCurrentDistance / 500.0);

			rg_multidmg_clear();
			ExecuteHamB(Ham_TraceAttack, pHit, attackerIndex, flCurrentDamage, vecDir, pTr, DMG_BULLET | DMG_NEVERGIB);
			OnPenetrableEntity_Post(vecSrc, vecEnd, attackerIndex, pHit);
			rg_multidmg_apply(weaponEntity, attackerIndex);
		}
	}

	vecOut[0] = vecMultiplier[0] * vecSpread[0];
	vecOut[1] = vecMultiplier[1] * vecSpread[1];
	vecOut[2] = 0.0;

	free_tr2(pTr);
}

Float:SharedRandomFloat(seed, Float:low, Float:high) {
    new Float:range = high - low;
    if (!range) {
        return low;
    }

    new glSeed = U_Srand(seed + floatround(low) + floatround(high));
    U_Random(glSeed);
    U_Random(glSeed);

    new tensixrand = U_Random(glSeed) & 65535;
    new Float:offset = float(tensixrand) / 65536.0;

    return (low + offset * range );
}

U_Random(&glSeed)    {
    glSeed *= 69069; 
    glSeed += seed_table[glSeed & 0xff];

    return (++glSeed & 0x0fffffff);
}

U_Srand(seed) {
    return seed_table[seed & 0xff];
}

stock GetVectorAiming(const clientIndex, Float:vecAiming[3]) 
{
	static Float:vecAngles[3], Float:punchAngle[3]; 
	
	if(valo_is_real_bot(clientIndex)) 
	{
		new Float:vVector[3], Float:vOrigin[3]; GetEyePosition(clientIndex, vOrigin);
		xs_vec_sub(vOrigin, vLastRandom[clientIndex], vVector);
		xs_vec_normalize(vVector, vVector);
		vector_to_angle(vVector, vecAngles);
		vecAngles[1] -= 180.0;
		get_entvar(clientIndex, var_punchangle, punchAngle);
		xs_vec_add(vecAngles, punchAngle, vecAngles);
	} else get_entvar(clientIndex, var_v_angle, vecAngles);

	engfunc(EngFunc_MakeVectors, vecAngles);

	get_global_vector(GL_v_forward, vecAiming);
	xs_vec_mul_scalar(vecAiming, 1.0, vecAiming);
}

public ReadyForBuckShoot(bool:enable)
{
	if(enable)
	{
		for(new i; i < sizeof(fwBuckShootTraceAttack_Post); i++)
		{
			EnableHamForward(fwBuckShootTraceAttack_Post[i]);
		}
	} else {
		for(new i; i < sizeof(fwBuckShootTraceAttack_Post); i++)
		{
			DisableHamForward(fwBuckShootTraceAttack_Post[i]);
		}
	}
}

public HAM_BuckShoot_TraceAttack_Post(const clientIndex, const attackerIndex, Float:fDamage, const Float:vDirection[3], const iTracehandle, const iDamageType)
{
	static Float:vecEnd[3];	get_tr2(iTracehandle, TR_vecEndPos, vecEnd);	
	static Float:vecStart[3]; 
	if(attackerIndex > 0 && attackerIndex <= MaxClients) GetEyePosition(attackerIndex, vecStart);	
	OnPenetrableEntity_Post(vecStart, vecEnd, attackerIndex, clientIndex);
}

public OnPenetrableEntity_Post(const Float:vecStart[3], Float:vecEnd[3], const clientIndex, const victimIndex)
{
	Log("%s/OnPenetrableEntity_Post", PLUGIN);

	static Float:vecPlaneNormal[3]; global_get(glb_trace_plane_normal, vecPlaneNormal);
	if(is_user_connected(victimIndex) || (victimIndex > MaxClients && valo_is_barrier(victimIndex)))
	{
		new weaponEntity = valo_get_current_weapon(clientIndex);
		if(weaponEntity != NULLENT)
		{
			new Float:vecStart2[3]; 
			new impulse = get_entvar(weaponEntity, var_impulse);
			if(impulse == OPERATOR || impulse == MARSHALL)
			{
				GetPosition(clientIndex, 30.0, 12.0, -6.0, vecStart2, Float:{0.0, 0.0, 0.0}, false, vecStart, true);
				Create_Trace(clientIndex, vecStart2, vecEnd, 0.0, 3, 5, 255);
			} else {
				GetPosition(clientIndex, 0.0, get_entvar(weaponEntity, var_weapon_zoom) ? 0.0 : 12.0, -6.0, vecStart2, Float:{0.0, 0.0, 0.0}, false, vecStart, true);
				Create_Trace(clientIndex, vecStart2, vecEnd, 0.0, 1, impulse == PHANTOM || impulse == SPECTRE || impulse == GHOST ? 0 : 5, 255);
			}
		}

		if(victimIndex > MaxClients)
		{
			message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
			write_byte(TE_STREAK_SPLASH);
			write_coord_f(vecEnd[0]);
			write_coord_f(vecEnd[1]);
			write_coord_f(vecEnd[2]);
			write_coord_f(vecPlaneNormal[0] * random_float(25.0, 30.0));
			write_coord_f(vecPlaneNormal[1] * random_float(25.0, 30.0));
			write_coord_f(vecPlaneNormal[2] * random_float(25.0, 30.0));
			write_byte(0);
			write_short(6);
			write_short(3);
			write_short(75);
			message_end();

			if(is_user_connected(clientIndex))
			{
				static Float:delaysound;
				if(delaysound <= get_gametime())
				{
					rh_emit_sound(victimIndex, clientIndex, CHAN_STATIC, Barrier_Hit[random_num(0, sizeof(Barrier_Hit)-1)], 0.6, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
					delaysound = get_gametime() + 0.1;
				}
			}
		}
		return;
	}
	static iPointContents; iPointContents = engfunc(EngFunc_PointContents, vecEnd);
	if(iPointContents == CONTENTS_SKY)
		return;
	if(victimIndex && is_nullent(victimIndex) || (get_entvar(victimIndex, var_flags) & FL_KILLME))
		return;
	if(!ExecuteHam(Ham_IsBSPModel, victimIndex) || get_entvar(victimIndex, var_takedamage) == DAMAGE_YES)
		return;

	new weaponEntity = valo_get_current_weapon(clientIndex);
	if(weaponEntity != NULLENT)
	{
		new Float:vecStart2[3]; 
		new impulse = get_entvar(weaponEntity, var_impulse);
		if(impulse == OPERATOR || impulse == MARSHALL)
		{
			GetPosition(clientIndex, 30.0, 12.0, -6.0, vecStart2, Float:{0.0, 0.0, 0.0}, false, vecStart, true);
			Create_Trace(clientIndex, vecStart2, vecEnd, 0.0, 3, 5, 255);
		} else {
			GetPosition(clientIndex, 0.0, get_entvar(weaponEntity, var_weapon_zoom) ? 0.0 : 12.0, -6.0, vecStart2, Float:{0.0, 0.0, 0.0}, false, vecStart, true);
			Create_Trace(clientIndex, vecStart2, vecEnd, 0.0, 1, impulse == PHANTOM || impulse == SPECTRE || impulse == GHOST ? 0 : 5, 255);
		}
	}

	GunshotDecalTrace(victimIndex, vecEnd);

	xs_vec_mul_scalar(vecPlaneNormal, 7.5, vecPlaneNormal);

	static Float:vSmokeOrigin[3];
	xs_vec_add(vecEnd, vecPlaneNormal, vSmokeOrigin);

	if(vecEnd[2] < vSmokeOrigin[2]) vSmokeOrigin[2] -= 15.0;
	else vSmokeOrigin[2] -= 7.5;

	message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
	write_byte(TE_STREAK_SPLASH);
	write_coord_f(vecEnd[0]);
	write_coord_f(vecEnd[1]);
	write_coord_f(vecEnd[2]);
	write_coord_f(vecPlaneNormal[0]);
	write_coord_f(vecPlaneNormal[1]);
	write_coord_f(vecPlaneNormal[2]);
	write_byte(5);
	write_short(random_num(10, 20));
	write_short(3);
	write_short(64);
	message_end();
	
	message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
	write_byte(TE_SMOKE);
	write_coord_f(vSmokeOrigin[0]);
	write_coord_f(vSmokeOrigin[1]);
	write_coord_f(vSmokeOrigin[2] - 15.0);
	write_short(wallPuffEffect);
	write_byte(2);
	write_byte(45);
	message_end();
}

stock GunshotDecalTrace(const entityIndex, const Float:vecOrigin[3])
{	
	new iDecalId = UTIL_DamageDecal(entityIndex);
	if (iDecalId == -1) return;

	message_begin_f(MSG_PAS, SVC_TEMPENTITY, vecOrigin, 0);
	write_byte(TE_GUNSHOTDECAL);
	write_coord_f(vecOrigin[0]);
	write_coord_f(vecOrigin[1]);
	write_coord_f(vecOrigin[2]);
	write_short(entityIndex);
	write_byte(iDecalId);
	message_end();
}

stock UTIL_DamageDecal(const entityIndex)
{
	new iRenderMode = get_entvar(entityIndex, var_rendermode);
	if (iRenderMode == kRenderTransAlpha)
		return -1;

	static iGlassDecalId; if (!iGlassDecalId) iGlassDecalId = engfunc(EngFunc_DecalIndex, "{bproof1");
	if (iRenderMode != kRenderNormal)
		return iGlassDecalId;

	static iShotDecalId; if(!iShotDecalId) iShotDecalId = engfunc(EngFunc_DecalIndex, "{shot1");
	return (iShotDecalId - random_num(0, 4));
}

Create_Trace(const clientIndex, const Float:vStartOrigin[3], const Float:vEndOrigin[3], const Float:fSpeed, const Life, const Color, const Length)
{
	static Float:vVelocity[3], Float:fTime;

	if(fSpeed <= 0.0) fTime = 3.0;
	else fTime = get_distance_f(vStartOrigin, vEndOrigin) / fSpeed;

	vVelocity[0] = (vStartOrigin[0] - vEndOrigin[0]) / fTime;
	vVelocity[1] = (vStartOrigin[1] - vEndOrigin[1]) / fTime;
	vVelocity[2] = (vStartOrigin[2] - vEndOrigin[2]) / fTime;
	
	if(clientIndex > 0) message_begin_f(MSG_ONE_UNRELIABLE, SVC_TEMPENTITY, vEndOrigin, clientIndex);
	else message_begin_f(MSG_BROADCAST, SVC_TEMPENTITY, vEndOrigin, 0);
	write_byte(TE_USERTRACER);
	write_coord_f(vEndOrigin[0]);
	write_coord_f(vEndOrigin[1]);
	write_coord_f(vEndOrigin[2]);
	write_coord_f(vVelocity[0]);
	write_coord_f(vVelocity[1]);
	write_coord_f(vVelocity[2]);
	write_byte(Life);
	write_byte(clamp(Color, 0, 12));
	write_byte(Length);
	message_end();
}    

Knife_Damage(const clientIndex, const weaponEntity, const Float:fDistance)
{
	static iTarget, iHitGroup = HIT_GENERIC; 
	static Float:vAttackerOrigin[3]; get_entvar(clientIndex, var_origin, vAttackerOrigin);
	static Float:vUp[3]; get_entvar(clientIndex, var_view_ofs, vUp);
	static Float:vAttackerAngle[3]; get_entvar(clientIndex, var_v_angle, vAttackerAngle);
	xs_vec_add(vAttackerOrigin, vUp, vAttackerOrigin)
	static Float:vForward[3]; angle_vector(vAttackerAngle, ANGLEVECTOR_FORWARD, vForward);
	static Float:vTargetOrigin[3]; 

	vTargetOrigin[0] = vAttackerOrigin[0] + vForward[0] * fDistance;
	vTargetOrigin[1] = vAttackerOrigin[1] + vForward[1] * fDistance;
	vTargetOrigin[2] = vAttackerOrigin[2] + vForward[2] * fDistance;

	engfunc(EngFunc_TraceLine, vAttackerOrigin, vTargetOrigin, DONT_IGNORE_MONSTERS, clientIndex, 0); 

	static Float:flFraction; get_tr2(0, TR_flFraction, flFraction);
	iTarget = get_tr2(0, TR_pHit);
	if(flFraction == 1.0 || iTarget <= 0 || (iTarget > MaxClients && get_entvar(iTarget, var_takedamage) == DAMAGE_YES))
	{
		engfunc(EngFunc_TraceHull, vAttackerOrigin, vTargetOrigin, DONT_IGNORE_MONSTERS, HULL_HEAD, clientIndex, 0); 
		get_tr2(0, TR_flFraction, flFraction);
		iTarget = get_tr2(0, TR_pHit);
	}
	
	iHitGroup = get_tr2(0, TR_iHitgroup); 
	get_tr2(0, TR_vecEndPos, vTargetOrigin);

	if(iTarget > MaxClients && get_entvar(iTarget, var_takedamage) == DAMAGE_YES)
	{
		ExecuteHamB(Ham_TakeDamage, iTarget, weaponEntity, clientIndex, float(Weapon_Info[KNIFE][BODY_DAMAGE]), DMG_BULLET);
		return HIT_ENEMY;
	}
	
	if(flFraction < 1.0) 
	{
		if(is_user_connected(iTarget) || (iTarget > MaxClients && get_entvar(iTarget, var_takedamage) == DAMAGE_YES))
		{
			if(iTarget <= MaxClients && rg_is_player_can_takedamage(clientIndex, iTarget))
			{
				iHitGroup = get_tr2(0, TR_iHitgroup);
				set_member(iTarget, m_LastHitGroup, iHitGroup);
				SpawnBlood(vTargetOrigin, iHitGroup, 9, 247);
			}

			ExecuteHamB(Ham_TakeDamage, iTarget, weaponEntity, clientIndex, 1.0, DMG_BULLET);
			return HIT_ENEMY;
		} 

		static Float:vecEnd[3], Float:vecPlaneNormal[3]; 
		get_tr2(0, TR_vecEndPos, vecEnd);
		get_tr2(0, TR_vecPlaneNormal, vecPlaneNormal);

		xs_vec_mul_scalar(vecPlaneNormal, 15.0, vecPlaneNormal);
		
		message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
		write_byte(TE_STREAK_SPLASH);
		write_coord_f(vecEnd[0]);
		write_coord_f(vecEnd[1]);
		write_coord_f(vecEnd[2]);
		write_coord_f(vecPlaneNormal[0]);
		write_coord_f(vecPlaneNormal[1]);
		write_coord_f(vecPlaneNormal[2]);
		if(!is_nullent(iTarget) && valo_is_barrier(iTarget))
		{
			write_byte(0);

			static Float:delaysound;
			if(delaysound <= get_gametime())
			{
				rh_emit_sound(iTarget, clientIndex, CHAN_STATIC, Barrier_Hit[random_num(0, sizeof(Barrier_Hit)-1)], 0.6, ATTN_NONE, 0, PITCH_NORM, SND_EMIT2_NOPAS);
				delaysound = get_gametime() + 0.1;
			}
		} else write_byte(5);
		write_short(random_num(10, 20));
		write_short(3);
		write_short(64);
		message_end();

		return HIT_WALL;
	} 
	return HIT_NONE;
}

public Hook_weapon_m3(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_m3");
	return PLUGIN_HANDLED;
}

public Hook_weapon_aug(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_aug");
	return PLUGIN_HANDLED;
}

public Hook_weapon_deagle(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_deagle");
	return PLUGIN_HANDLED;
}

public Hook_weapon_galil(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_galil");
	return PLUGIN_HANDLED;
}

public Hook_weapon_xm1014(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_xm1014");
	return PLUGIN_HANDLED;
}

public Hook_weapon_knife(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_knife");
	return PLUGIN_HANDLED;
}

public Hook_weapon_scout(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_scout");
	return PLUGIN_HANDLED;
}

public Hook_weapon_m249(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_m249");
	return PLUGIN_HANDLED;
}

public Hook_weapon_awp(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_awp");
	return PLUGIN_HANDLED;
}

public Hook_weapon_m4a1(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_m4a1");
	return PLUGIN_HANDLED;
}

public Hook_weapon_ak47(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_ak47");
	return PLUGIN_HANDLED;
}

public Hook_weapon_p90(const clientIndex)
{
	if(valo_can_switch_weapon(clientIndex)) engclient_cmd(clientIndex, "weapon_p90");
	return PLUGIN_HANDLED;
}

public Show_Weapon_Huds(const clientIndex)
{
	for (new InventorySlotType:weaponSlot = KNIFE_SLOT, weaponEntity; weaponSlot >= PRIMARY_WEAPON_SLOT; weaponSlot--) 
	{
		if((weaponEntity = get_member(clientIndex, m_rgpPlayerItems, weaponSlot)) != -1) 
		{
			do 
			{
				new weaponID = get_member(weaponEntity, m_iId);
				message_begin(MSG_ONE_UNRELIABLE, Message_WeapPickup, _, clientIndex);
				write_byte(weaponID);
				message_end();
			} while ((weaponEntity = get_member(weaponEntity, m_pNext)) != -1);
		}
	}

	message_begin(MSG_ONE_UNRELIABLE, Message_WeapPickup, _, clientIndex);
	write_byte(CSW_HEGRENADE);
	message_end();
}

public Task_Player_Weapon_Huds()
{
	set_msg_block(Message_WeapPickup, BLOCK_NOT)

	for(new arrayID = ArraySize(Array_playerALIVE)-1, clientIndex; arrayID >= 0; arrayID--)
	{
		clientIndex = ArrayGetCell(Array_playerALIVE, arrayID);
		if(is_user_bot(clientIndex))
			continue;

 		Show_Weapon_Huds(clientIndex);
	}

	set_msg_block(Message_WeapPickup, BLOCK_SET)
}

Create_StageWeapon_Menu()
{
	new szMenuTitle[64]; formatex(szMenuTitle, charsmax(szMenuTitle), "%L", LANG_PLAYER, "WEAPON_MENUTITLE"); 
	stageWeaponMENU = menu_create(szMenuTitle, "MenuHandle_Weapon");
	new callBack = menu_makecallback("MenuCallback_Weapon");
	for(new index = 0, lastStage = ASAMA_YOK, totalweapon = -1, bool:stopfix; index < sizeof(Asama_Silahlari); index++)
	{
		if(lastStage != Asama_Silahlari[index][2])
		{
			if(!stopfix)
			{
				if(totalweapon == -1) totalweapon++
				else {
					if(totalweapon < 6)
					{
						for(new index2 = totalweapon; index2 < 6; index2++) 
							menu_additem(stageWeaponMENU, "-", "bosluk", _, callBack);
					} if(totalweapon > 6) {
						stopfix = true;
					}
					totalweapon = 0;
				}
			}

			lastStage = Asama_Silahlari[index][2];
			menu_additem(stageWeaponMENU, fmt("stage%i", lastStage), fmt("stage%i", lastStage), _, callBack);
		}

		totalweapon++;
		menu_additem(stageWeaponMENU, fmt("%i", index), fmt("%i", index), _, callBack);
	}
}

public MenuCallback_Weapon(const clientIndex, const iMenu, const Item)
{
	new szInfo[12], szMenuItem_Name[128];
	menu_item_getinfo(iMenu, Item, _, szInfo, charsmax(szInfo), _, _, _);

	if(equal(szInfo, "bosluk"))
	{
		return ITEM_DISABLED;
	}

	if(contain(szInfo, "stage") != -1)
	{
		new stageLevel = str_to_num(szInfo[5]);
		formatex(szMenuItem_Name, charsmax(szMenuItem_Name), "%s%L", valo_get_stage() >= stageLevel ? "\r" : "\d", clientIndex, fmt("WEAPON_MENU_STAGE%i", stageLevel+1));
		menu_item_setname(iMenu, Item, szMenuItem_Name);
		return ITEM_DISABLED;
	}

	new weaponCode = str_to_num(szInfo);
	new stageLevel = Asama_Silahlari[weaponCode][2];

	new szWeaponName[32], szPistolName[32]; 
	if(Asama_Silahlari[weaponCode][0] != -1) formatex(szWeaponName, charsmax(szWeaponName), Weapon_Info[Asama_Silahlari[weaponCode][0]][WEAPON_NAME]);
	if(Asama_Silahlari[weaponCode][1] != -1) formatex(szPistolName, charsmax(szPistolName), Weapon_Info[Asama_Silahlari[weaponCode][1]][WEAPON_NAME]);

	if(Asama_Silahlari[weaponCode][0] != -1 && Asama_Silahlari[weaponCode][1] != -1) formatex(szMenuItem_Name, charsmax(szMenuItem_Name), "%s + %s + %i %L", szWeaponName, szPistolName, Asama_Silahlari[weaponCode][3], clientIndex, "WEAPON_MENU_HEAL");
	else if(Asama_Silahlari[weaponCode][0] == -1 && Asama_Silahlari[weaponCode][1] != -1) formatex(szMenuItem_Name, charsmax(szMenuItem_Name), "%s + %i %L", szPistolName, Asama_Silahlari[weaponCode][3], clientIndex, "WEAPON_MENU_HEAL");
	else if(Asama_Silahlari[weaponCode][0] != -1 && Asama_Silahlari[weaponCode][1] == -1) formatex(szMenuItem_Name, charsmax(szMenuItem_Name), "%s + %i %L", szWeaponName, Asama_Silahlari[weaponCode][3], clientIndex, "WEAPON_MENU_HEAL");
	else formatex(szMenuItem_Name, charsmax(szMenuItem_Name), "%i %L", Asama_Silahlari[weaponCode][3], clientIndex, "WEAPON_MENU_HEAL");

	if(valo_get_stage() > stageLevel)
	{
		if(stageLevel != ASAMA_1)
		{
			menu_item_setname(iMenu, Item, fmt("\d%s", szMenuItem_Name));
			return ITEM_DISABLED;
		}
	}

	if(weaponCode == MyStageWeapons[clientIndex][stageLevel])
	{
		menu_item_setname(iMenu, Item, fmt("\y%s", szMenuItem_Name));
		return ITEM_ENABLED;
	}

	menu_item_setname(iMenu, Item, szMenuItem_Name);
	return ITEM_ENABLED;
}

public Show_WeaponMenu(const clientIndex)
{
	if(bUpdateMenu[clientIndex])
	{
		lastPage[clientIndex] = valo_get_stage();
		bUpdateMenu[clientIndex] = false;
	}

	menu_setprop(stageWeaponMENU, MPROP_TITLE, fmt("%L", clientIndex, "WEAPON_MENUTITLE"));
	menu_setprop(stageWeaponMENU, MPROP_BACKNAME, fmt("\w%L", clientIndex, "BACK_MENU_STAGE"));
	menu_setprop(stageWeaponMENU, MPROP_NEXTNAME, fmt("\w%L", clientIndex, "NEXT_MENU_STAGE"));
	menu_setprop(stageWeaponMENU, MPROP_EXITNAME, fmt("\w%L", clientIndex, "EXIT_MENU"));
	menu_display(clientIndex, stageWeaponMENU, lastPage[clientIndex]);
}

public MenuHandle_Weapon(const clientIndex, const iMenu, const iItem)
{
	if(iItem == MENU_EXIT)
	{
		return;
	}
	
	Log("%s/MenuHandle_Weapon", PLUGIN);

	new szInfo[12];
	menu_item_getinfo(iMenu, iItem, _, szInfo, charsmax(szInfo), _, _, _);

	new weaponCode = str_to_num(szInfo);
	new stageLevel = Asama_Silahlari[weaponCode][2];

	if(MyStageWeapons[clientIndex][stageLevel] == weaponCode)
		return;

	MyStageWeapons[clientIndex][stageLevel] = weaponCode;
	lastPage[clientIndex] = stageLevel;

	if(valo_is_in_base(clientIndex) && is_user_alive(clientIndex) && stageLevel <= valo_get_stage())
	{
		if(stageLevel == valo_get_stage())
		{
			if(!valo_is_decaying(clientIndex)) set_entvar(clientIndex, var_health, float(Asama_Silahlari[weaponCode][3]));
			set_entvar(clientIndex, var_max_health, float(Asama_Silahlari[weaponCode][3]));
		}

		new weaponID = Asama_Silahlari[weaponCode][1];
		if(weaponID != NULLENT)
		{
			set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
		} else if(valo_get_stage() > ASAMA_1) {
			weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][ASAMA_1]][1];
			if(weaponID != NULLENT)
			{
				set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
			} 
		} 

		weaponID = Asama_Silahlari[weaponCode][0];
		if(weaponID != NULLENT)
		{
			set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
		} else if(stageLevel != ASAMA_1){
			rg_remove_items_by_slot(clientIndex, PRIMARY_WEAPON_SLOT);
		}
	}
}

public vgui_menu_hook(clientIndex)
{
	if(!is_user_alive(clientIndex))
		return PLUGIN_CONTINUE

	message_begin(MSG_ONE, get_user_msgid("BuyClose"), _, clientIndex)
	message_end()

	Show_WeaponMenu(clientIndex);
	return PLUGIN_HANDLED
}

public BlockAutobuy(clientIndex)
    return PLUGIN_HANDLED

public CMD_Drop(const clientIndex)
{
	if(!is_user_alive(clientIndex))
		return PLUGIN_CONTINUE

	Log("%s/CMD_Drop", PLUGIN);

	if(task_exists(clientIndex+TASK_WEAPON_UPGRADE, 1))
	{
		rg_send_bartime(clientIndex, 0, false);

		remove_task(clientIndex+TASK_WEAPON_UPGRADE, 1);

		new weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][1];
		if(weaponID != NULLENT)
		{
			set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
		} else if(valo_get_stage() > ASAMA_1) {
			weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][ASAMA_1]][1];
			if(weaponID != NULLENT)
			{
				set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
			} 
		} 

		weaponID = Asama_Silahlari[MyStageWeapons[clientIndex][valo_get_stage()]][0];
		if(weaponID != NULLENT)
		{
			set_entvar(rg_give_custom_item(clientIndex, Weapon_Info[weaponID][WEAPON_ENTITY_NAME], GT_REPLACE, weaponID), var_orbweapon, 0);
		} else if(valo_get_stage() != ASAMA_1){
			rg_remove_items_by_slot(clientIndex, PRIMARY_WEAPON_SLOT);
		}
	}
	return PLUGIN_HANDLED
}

public Task_Change_Weapon_End(params[], taskid)
{
	//new clientIndex = params[0];

	Log("%s/Task_Change_Weapon_End", PLUGIN);
}

public CMD_Crosshair(const clientIndex)
{
	Crosshair_Select_Menu(clientIndex);
}

public CMD_Nightvision(const clientIndex)
{
	Crosshair_Select_Menu(clientIndex);
	return PLUGIN_HANDLED;
}

public Crosshair_Select_Menu(const clientIndex)
{
	menu_setprop(crosshairSelectMENU, MPROP_TITLE, fmt("%L", clientIndex, "CROSSHAIR_MENUTITLE"));
	menu_setprop(crosshairSelectMENU, MPROP_BACKNAME, fmt("\w%L", clientIndex, "BACK_MENU"));
	menu_setprop(crosshairSelectMENU, MPROP_NEXTNAME, fmt("\w%L", clientIndex, "NEXT_MENU"));
	menu_setprop(crosshairSelectMENU, MPROP_EXITNAME, fmt("\w%L", clientIndex, "EXIT_MENU"));
	menu_display(clientIndex, crosshairSelectMENU, crosshairPAGE[clientIndex]);
	return PLUGIN_HANDLED;
}

Create_Crosshair_Menu()
{
	new szMenuTitle[64]; formatex(szMenuTitle, charsmax(szMenuTitle), "%L", LANG_PLAYER, "CROSSHAIR_MENUTITLE"); 
	crosshairSelectMENU = menu_create(szMenuTitle, "MenuHandle_Crosshair");
	new callBack = menu_makecallback("MenuCallback_Crosshair");
	for(new index = 0; index < sizeof(Crosshair_Info); index++)
	{
		menu_additem(crosshairSelectMENU, fmt("%s", Crosshair_Info[index][CROSSHAIR_NAME]), fmt("%i", index), _, callBack);
	}
}

public MenuCallback_Crosshair(const clientIndex, const iMenu, const Item)
{
	new szInfo[12];
	menu_item_getinfo(iMenu, Item, _, szInfo, charsmax(szInfo), _, _, _);

	new crossCODE = str_to_num(szInfo);
	if(crossCODE == playerCROSSHAIR[clientIndex])
	{
		menu_item_setname(iMenu, Item, fmt("\y%L", clientIndex, Crosshair_Info[crossCODE][CROSSHAIR_NAME]));
		return ITEM_ENABLED;
	}

	menu_item_setname(iMenu, Item, fmt("%L", clientIndex, Crosshair_Info[crossCODE][CROSSHAIR_NAME]));
	return ITEM_ENABLED;
}

public MenuHandle_Crosshair(const clientIndex, const iMenu, const crossCODE)
{
	if(crossCODE == MENU_EXIT)
	{
		return;
	}
	if(crossCODE < 0)
		return;
	if(playerCROSSHAIR[clientIndex] == crossCODE)
		return;

	Log("%s/MenuHandle_Crosshair", PLUGIN);

	new crossNAME[128];
	menu_item_getinfo(iMenu, crossCODE, _, _,_, crossNAME, charsmax(crossNAME), _);

	new steamID[32]; get_user_authid(clientIndex, steamID, charsmax(steamID));
	formatex(IDFormat[clientIndex], charsmax(IDFormat), "%s-Crosshair", steamID)
	num_to_str(crossCODE, Crosshair[clientIndex], charsmax(Crosshair));
	nvault_set(Vault, IDFormat[clientIndex], Crosshair[clientIndex]);

	playerCROSSHAIR[clientIndex] = crossCODE;
	crosshairPAGE[clientIndex] = crossCODE <= 6 ? 0 : (crossCODE / 7);

	valo_set_crosshair(clientIndex, Crosshair_Info[crossCODE][CROSSHAIR_SPRITE]);

	Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, "CROSSHAIR_SELECTED", clientIndex, Crosshair_Info[crossCODE][CROSSHAIR_NAME]);

	if(is_user_alive(clientIndex))
	{
		new weaponEntity = valo_get_current_weapon(clientIndex);
		if(weaponEntity != NULLENT)
		{
			Change_Crosshair(clientIndex, weaponEntity);
		}
	}
}

public ClientCommands(const clientIndex)
{
	new szCMD[32]; read_argv(0, szCMD, charsmax(szCMD));
	if(!is_user_bot(clientIndex))
	{
		if(equal(szCMD, "weapon_" , 7))
			return FMRES_SUPERCEDE;
	}
		
	new weaponEntity = valo_get_last_weapon(clientIndex);
	if(weaponEntity != NULLENT)
	{
		if(valo_get_user_agent(clientIndex) == AGENT_JETT && !get_entvar(weaponEntity, var_impulse))
		{
			if(equal(szCMD, "lastinv"))
				return FMRES_SUPERCEDE;
		}
	}
	if(valo_can_switch_weapon(clientIndex))
		return FMRES_IGNORED;
	if(equal(szCMD, "lastinv"))
			return FMRES_SUPERCEDE;

	return FMRES_IGNORED;
}

public client_authorized(clientIndex)
{    
    set_user_info(clientIndex, "_vgui_menus", "0")
    
    client_cmd(clientIndex, "setinfo _vgui_menus 0")
    client_cmd(clientIndex, "unbind b")
    client_cmd(clientIndex, "bind b buy")
}

public OnCheckVisibility(entityIndex, pset)
{
	if(entityIndex == muzzleFlashENTITY || entityIndex == muzzleFlashENTITY2)
	{
		forward_return(FMV_CELL, 1);
		return FMRES_SUPERCEDE;
	}
	
	return FMRES_IGNORED;
}


public Color_Chat(const clientIndex, const print_team, const message[], any:...)
{
	static szMessage[256]; vformat(szMessage, charsmax(szMessage), message, 4);

	replace_all(szMessage, charsmax(szMessage), "!g", "^x04");
	replace_all(szMessage, charsmax(szMessage), "!n", "^x01");
	replace_all(szMessage, charsmax(szMessage), "!t", "^x03");

	client_print_color(clientIndex, print_team, szMessage);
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


stock GetEyePosition(const clientIndex, Float:vecEyeLevel[3])
{
	static Float:vecOrigin[3]; get_entvar(clientIndex, var_origin, vecOrigin);
	static Float:vecViewOfs[3]; get_entvar(clientIndex, var_view_ofs, vecViewOfs);

	xs_vec_add(vecOrigin, vecViewOfs, vecEyeLevel);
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


PlaySound(const clientIndex, const szSound[])
{
	if(equal(szSound[strlen(szSound)-4], ".mp3")) 
	{ 
		client_cmd(clientIndex, "mp3 play ^"sound/%s^"", szSound);
	} else client_cmd(clientIndex, "spk ^"%s^"", szSound);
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
	Array_playerALIVE = valo_array_alive();
}
