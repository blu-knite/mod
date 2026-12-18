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
enum 
{
	ASAMA_YOK = -1,
	ASAMA_1 = 0,
	ASAMA_2,
	ASAMA_3,
	ASAMA_FINAL
}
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
new Array:Array_playerALIVE;
new Array:Array_playerCONNECTED;
new selectedFinalBACKGROUND;
new szLOGNAME[64];
new Array:mapName;
new nextMAP[32];


public plugin_init()
{
	register_plugin("Valorant TDM - Stages", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");

	mapName = ArrayCreate(32);

	new maps_ini_file[64]; get_cvar_string("mapcyclefile", maps_ini_file, 63)
	if (loadSettings(maps_ini_file))
	{
		new MapName[32], szMapName[32]; get_mapname(szMapName, 31);
		new currentMapID = -1;
		for(new index = 0; index < ArraySize(mapName); index++)
		{
			ArrayGetString(mapName, index, MapName, 32);

			if(equal(MapName, szMapName))
			{
				currentMapID = index;
			}
		}

		if(currentMapID == -1 || (currentMapID+1) >= ArraySize(mapName))
		{
			if(ArraySize(mapName))
				ArrayGetString(mapName, 0, nextMAP, 32);
		} else {
			ArrayGetString(mapName, currentMapID+1, nextMAP, 32);
		}

		if (contain(szMapName, "fy_iceworld16") >= 0 && strlen(nextMAP))
		{
			new cfgdir[32]; get_configsdir(cfgdir, charsmax(cfgdir));
			server_cmd("exec %s/valorant_tdm.cfg", cfgdir);
			server_cmd("changelevel %s", nextMAP);
		}	
	}
	
	register_clcmd("say nextmap", "CMD_NextMAP");
}

public plugin_cfg() { Link_Shared(); }

public plugin_end()
{
	ArrayDestroy(mapName);
}

public valo_round_new()
{
	remove_task(TASK_ROUND_STATES, 1);
}

// freeze time ended: arm the stage / countdown / game end timers
public valo_round_start()
{
	set_task(93.0, "Task_Stage_2_Warning", TASK_ROUND_STATES);
	set_task(103.0, "Task_Stage_2", TASK_ROUND_STATES);

	set_task(168.0, "Task_Stage_3_Warning", TASK_ROUND_STATES);
	set_task(178.0, "Task_Stage_3", TASK_ROUND_STATES);

	set_task(243.0, "Task_Stage_FINAL_Warning", TASK_ROUND_STATES);
	set_task(253.0, "Task_Stage_FINAL", TASK_ROUND_STATES);

	set_task(540.0, "Task_Last_60_Seconds", TASK_ROUND_STATES);

	set_task(567.0, "Task_Quote", TASK_ROUND_STATES);

	set_task(570.0, "Task_Last_30_Seconds", TASK_ROUND_STATES);
	set_task(590.0, "Task_Last_10_Seconds", TASK_ROUND_STATES);

	set_task(600.0, "Task_Game_End", TASK_ROUND_STATES);

}


public Task_Stage_2_Warning()
{
	Log("%s/Task_Stage_2_Warning", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(11, 12)]);
}

public Task_Stage_2()
{
	Log("%s/Task_Stage_2", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(13, 14)]);

	valo_set_stage(ASAMA_2);
}

public Task_Stage_3_Warning()
{
	Log("%s/Task_Stage_3_Warning", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(11, 12)]);
}

public Task_Stage_3()
{
	Log("%s/Task_Stage_3", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(15, 16)]);

	valo_set_stage(ASAMA_3);
}

public Task_Stage_FINAL_Warning()
{
	Log("%s/Task_Stage_FINAL_Warning", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(11, 12)]);
}

public Task_Stage_FINAL()
{
	Log("%s/Task_Stage_FINAL", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(17, 18)]);

	valo_set_stage(ASAMA_FINAL);
}

public Task_Last_60_Seconds()
{
	Log("%s/Task_Last_60_Seconds", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(25, 26)]);
}

public Task_Quote()
{
	Log("%s/Task_Quote", PLUGIN);

	for(new arrayIndex = ArraySize(Array_playerALIVE)-1, clientIndex; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerALIVE, arrayIndex);

		valo_play_quote(clientIndex, QUOTE_ALMOST_WIN);
	}
}

public Task_Final_Background_Loop()
{
	Log("%s/Task_Final_Background_Loop", PLUGIN);

	PlaySound(0, Background_Musics[selectedFinalBACKGROUND]);
}

public Task_Last_30_Seconds()
{
	Log("%s/Task_Last_30_Seconds", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(22, 24)]);

	selectedFinalBACKGROUND = random_num(0, 2);

	set_task(0.5, "Task_Final_Background_Loop", TASK_ROUND_STATES);
}

public Task_Last_10_Seconds()
{
	Log("%s/Task_Last_10_Seconds", PLUGIN);

	valo_send_audio(0, Announcer_Sounds[random_num(19, 21)]);
}

public Task_Game_End()
{
	Log("%s/Task_Game_End", PLUGIN);

	remove_task(TASK_ROUND_STATES);
	set_task(2.0, "Task_Game_End_Sound", TASK_ROUND_STATES);
	if(strlen(nextMAP)) set_task(6.0, "Task_Game_ChangeLevel", TASK_ROUND_STATES);

	new bool:bAttackerWin, bool:bDraw;
	if(get_member_game(m_iNumTerroristWins) > get_member_game(m_iNumCTWins)) bAttackerWin = true;
	if(get_member_game(m_iNumTerroristWins) == get_member_game(m_iNumCTWins)) bDraw = true;
	if(get_member_game(m_iNumCTWins) > get_member_game(m_iNumTerroristWins)) bAttackerWin = false;

	if(!bDraw)
	{
		if(bAttackerWin)
		{
			PlaySound(0, Announcer_Sounds[27]);
		} else {
			PlaySound(0, Announcer_Sounds[28]);
		}
	}
}

public Task_Game_End_Sound()
{
	Log("%s/Task_Game_End_Sound", PLUGIN);

	new bool:bAttackerWin, bool:bDraw;
	if(get_member_game(m_iNumTerroristWins) > get_member_game(m_iNumCTWins)) bAttackerWin = true;
	if(get_member_game(m_iNumTerroristWins) == get_member_game(m_iNumCTWins)) bDraw = true;
	if(get_member_game(m_iNumCTWins) > get_member_game(m_iNumTerroristWins)) bAttackerWin = false;

	for(new arrayIndex = ArraySize(Array_playerCONNECTED)-1, clientIndex; arrayIndex >= 0; arrayIndex--)
	{
		clientIndex = ArrayGetCell(Array_playerCONNECTED, arrayIndex);
		CMD_NextMAP(clientIndex);
		if(bDraw)
		{
			PlaySound(clientIndex, Background_Musics[10]);
			continue;
		}
		if(bAttackerWin)
		{
			if(valo_get_user_team(clientIndex) == TEAM_ATTACKERS)
			{
				valo_play_quote(clientIndex, QUOTE_WIN);
				PlaySound(clientIndex, Background_Musics[10]);
			} else {
				PlaySound(clientIndex, Background_Musics[9]);
			}
		} else {
			if(valo_get_user_team(clientIndex) == TEAM_DEFENDERS)
			{
				valo_play_quote(clientIndex, QUOTE_WIN);
				PlaySound(clientIndex, Background_Musics[10]);
			} else {
				PlaySound(clientIndex, Background_Musics[9]);
			}
		}
	}
}

public Task_Game_ChangeLevel()
{
	Log("%s/Task_Game_ChangeLevel", PLUGIN);
	server_cmd("changelevel %s", nextMAP);
}

public CMD_NextMAP(const clientIndex)
{
	if(strlen(nextMAP))
	{
		Color_Chat(clientIndex, 0, "!g[%s]!n %L", PLUGIN, clientIndex, "INFO_NEXT_MAP", nextMAP);	
		return PLUGIN_HANDLED;
	}

	return PLUGIN_CONTINUE;
}

loadSettings(filename[])
{
	if (!file_exists(filename))
		return 0

	new szText[32];
	new buff[256];
	new fp=fopen(filename,"r");
	
	while (!feof(fp))
	{
		buff[0]='^0';
		szText[0]='^0';
		
		fgets(fp, buff, charsmax(buff));
		
		parse(buff, szText, charsmax(szText));
		
		if (szText[0] != ';' && ValidMap(szText))
		{
			ArrayPushString(mapName, szText);
		}
	}
	
	fclose(fp);

	return ArraySize(mapName);
}

stock bool:ValidMap(mapname[])
{
	if ( is_map_valid(mapname) )
	{
		return true;
	}
	// If the is_map_valid check failed, check the end of the string
	new len = strlen(mapname) - 4;
	
	// The mapname was too short to possibly house the .bsp extension
	if (len < 0)
	{
		return false;
	}
	if ( equali(mapname[len], ".bsp") )
	{
		// If the ending was .bsp, then cut it off.
		// the string is byref'ed, so this copies back to the loaded text.
		mapname[len] = '^0';
		
		// recheck
		if ( is_map_valid(mapname) )
		{
			return true;
		}
	}
	
	return false;
}


public Color_Chat(const clientIndex, const print_team, const message[], any:...)
{
	static szMessage[256]; vformat(szMessage, charsmax(szMessage), message, 4);

	replace_all(szMessage, charsmax(szMessage), "!g", "^x04");
	replace_all(szMessage, charsmax(szMessage), "!n", "^x01");
	replace_all(szMessage, charsmax(szMessage), "!t", "^x03");

	client_print_color(clientIndex, print_team, szMessage);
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

stock Link_Shared()
{
	Array_playerALIVE = valo_array_alive();
	Array_playerCONNECTED = valo_array_connected();
}
