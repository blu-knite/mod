#include <amxmodx>
#include <amxmisc>
#include <fakemeta>
#include <hamsandwich>
#include <reapi>
#include <xs>
#include <cstrike>
#include <fun>
#include <valo_core>

#define VERSION "1.0"
#define AUTHOR "Jenessee"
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
new const ItemLANG[][] = 
{
	"MENU_ITEM_INVISIBLE_WALL", // 0	
	"MENU_ITEM_ATTACKER_ENERGY_BARRIER", // 1
	"MENU_ITEM_DEFENDER_ENERGY_BARRIER", // 2
	"MENU_ITEM_WEAPON_POINT", // 3
	"MENU_ITEM_HEALTH_POINT", // 4
	"MENU_ITEM_SPEED_POINT", // 5
	"MENU_ITEM_ATTACKER_POINT", // 6
	"MENU_ITEM_DEFENDER_POINT", // 7
	"MENU_ITEM_BOT_FOLLOW" // 8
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
new Array:Array_boxDISTANCE_Menu;
new Array:Array_itemANGLEY_Menu;
new Array:Array_itemORIGIN_Menu;
new Array:Array_itemTYPE_Menu;
new bool:bSearchPoint;
new closestPoint = NULLENT;
new laserBeam;
new playerUsingMenu = NULLENT;
new szFilepath[100];


public plugin_init()
{
	register_plugin("Valorant TDM - Item Editor", VERSION, AUTHOR);
	register_dictionary("valorant_tdm.txt");

	Array_itemORIGIN_Menu = ArrayCreate(3, 1);
	Array_itemANGLEY_Menu = ArrayCreate(1, 1);
	Array_itemTYPE_Menu = ArrayCreate(1, 1);
	Array_boxDISTANCE_Menu = ArrayCreate(1, 1);

	register_clcmd("item_menu", "Item_Menu");
}

public plugin_precache()
{
	laserBeam = precache_model("sprites/laserbeam.spr");
}

public plugin_cfg()
{
	Load_MapItems();
}

public plugin_end()
{
	ArrayDestroy(Array_itemORIGIN_Menu);
	ArrayDestroy(Array_itemANGLEY_Menu);
	ArrayDestroy(Array_itemTYPE_Menu);
	ArrayDestroy(Array_boxDISTANCE_Menu);
}

Editor_Release(const clientIndex)
{
	if(playerUsingMenu == clientIndex) playerUsingMenu = NULLENT;
	remove_task(clientIndex+TASK_CONFIG_MENU, 1);
}
public valo_player_spawn_post(const clientIndex) Editor_Release(clientIndex);
public valo_player_killed(victim, attacker, bool:headshot) Editor_Release(victim);
public client_disconnected(clientIndex) Editor_Release(clientIndex);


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

		

		ArrayPushArray(Array_itemORIGIN_Menu, vOrigin);
		ArrayPushCell(Array_itemANGLEY_Menu, str_to_num(data[3]));
		ArrayPushCell(Array_itemTYPE_Menu, str_to_num(data[4]));
		ArrayPushCell(Array_boxDISTANCE_Menu, str_to_num(data[5]));
	}

	if(file) fclose(file);
}

public Item_Menu(const clientIndex)
{
	if(!(get_user_flags(clientIndex) & ADMIN_RCON))
	{
		return;
	}
	if(playerUsingMenu != clientIndex && playerUsingMenu != NULLENT)
		return;

	if(playerUsingMenu == NULLENT)
	{
		playerUsingMenu = clientIndex;
		closestPoint = NULLENT;

		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		new params[1]; params[0] = clientIndex;
		Task_Show_Menu_Points(params, clientIndex+TASK_CONFIG_MENU);
	}
	
	bSearchPoint = true;

	new menuITEM[64]; formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_TITLE_ITEM_CONFIG"); 
	new menu = menu_create(menuITEM, "itemMenu_Handler");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_CHOOSE_PUT_ITEM"); 
	menu_additem(menu, menuITEM, "0");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_CHOOSE_EDIT_ITEM"); 
	menu_additem(menu, menuITEM, "1");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_CHOOSE_SAVE_ITEM"); 
	menu_additem(menu, menuITEM, "2");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_CHOOSE_RETURN_BACK_ORIGINAL"); 
	menu_additem(menu, menuITEM, "3");

	menu_setprop(menu, MPROP_EXITNAME, fmt("\w%L", clientIndex, "EXIT_MENU"));
	menu_display(clientIndex, menu, 0);	
}

public Task_Show_Menu_Points(params[], taskid)
{
	new clientIndex = params[0]; 

	new param[1]; param[0] = clientIndex;
	set_task(0.1, "Task_Show_Menu_Points", clientIndex+TASK_CONFIG_MENU, param, sizeof(param));

	new Float:vOrigin[3], Float:vAngle[3], pointType, Float:boxDISTANCE;
	if(bSearchPoint)
	{
		new Float:vPlayerOrigin[3], Float:fDistance, Float:fMinDistance = -1.0;
		get_entvar(clientIndex, var_origin, vPlayerOrigin);

		for(new arrayIndex = ArraySize(Array_itemTYPE_Menu)-1; arrayIndex >= 0; arrayIndex--)
		{
			ArrayGetArray(Array_itemORIGIN_Menu, arrayIndex, vOrigin, 3);
			fDistance = get_distance_f(vOrigin, vPlayerOrigin);
			if(fMinDistance == -1.0 || fMinDistance > fDistance)
			{
				closestPoint = arrayIndex;
				fMinDistance = fDistance;
			}
		}
	}

	new Float:vTarget[3], Float:vMins[3], Float:vMaxs[3], Color[3];
	for(new arrayIndex = ArraySize(Array_itemTYPE_Menu)-1; arrayIndex >= 0; arrayIndex--)
	{
		ArrayGetArray(Array_itemORIGIN_Menu, arrayIndex, vOrigin, 3);
		pointType = ArrayGetCell(Array_itemTYPE_Menu, arrayIndex);
		if(pointType == POINT_TYPE_ATTACKER_POINT || pointType == POINT_TYPE_DEFENDER_POINT || pointType == POINT_TYPE_BOT_FOLLOW) vOrigin[2] -= 36.0;

		if((vAngle[1] = float(ArrayGetCell(Array_itemANGLEY_Menu, arrayIndex))) == 1.0) vAngle[1] = 0.0;
	
		boxDISTANCE = float(ArrayGetCell(Array_boxDISTANCE_Menu, arrayIndex));

		vMins = vOrigin;
		vMaxs = vOrigin;

		if(arrayIndex == closestPoint)
		{
			Color[0] = 255;
			Color[1] = 0;
			Color[2] = 0;

			client_print(clientIndex, print_center, "%L", clientIndex, ItemLANG[pointType-1]);
			if(pointType == POINT_TYPE_INVISIBLE_WALL || pointType == POINT_TYPE_ATTACKER_ENERGY_BARRIER || pointType == POINT_TYPE_DEFENDER_ENERGY_BARRIER)
			{
				if(vAngle[1] == 0.0 || vAngle[1] == 180.0) {
					vMins[1] -= boxDISTANCE;
					vMaxs[1] += boxDISTANCE;

					vMins[0] -= 5.0;
					vMaxs[0] += 5.0;
				} else if(vAngle[1] == 90.0 || vAngle[1] == 270.0) {
					vMins[0] -= boxDISTANCE;
					vMaxs[0] += boxDISTANCE;

					vMins[1] -= 5.0;
					vMaxs[1] += 5.0;
				}

				vMaxs[2] += boxDISTANCE*2.0;
			} else if(pointType == POINT_TYPE_ATTACKER_POINT || pointType == POINT_TYPE_DEFENDER_POINT || pointType == POINT_TYPE_BOT_FOLLOW) {
				vMins[0] -= 16.0;
				vMins[1] -= 16.0;

				vMaxs[0] += 16.0;
				vMaxs[1] += 16.0;
				vMaxs[2] += boxDISTANCE;
			} else {
				vMins[0] -= boxDISTANCE;
				vMins[1] -= boxDISTANCE;

				vMaxs[0] += boxDISTANCE;
				vMaxs[1] += boxDISTANCE;
				vMaxs[2] += boxDISTANCE;
			}
		} else {
			switch(pointType)
			{
				case POINT_TYPE_INVISIBLE_WALL:
				{
					Color[0] = 255;
					Color[1] = 255;
					Color[2] = 255;
				}
				case POINT_TYPE_ATTACKER_ENERGY_BARRIER:
				{
					Color[0] = 42;
					Color[1] = 212;
					Color[2] = 255;
				}
				case POINT_TYPE_DEFENDER_ENERGY_BARRIER:
				{
					Color[0] = 42;
					Color[1] = 212;
					Color[2] = 255;
				}
				case POINT_TYPE_WEAPON_POINT:
				{
					Color[0] = 255;
					Color[1] = 0;
					Color[2] = 255;
				}
				case POINT_TYPE_HEALTH_POINT:
				{
					Color[0] = 42;
					Color[1] = 255;
					Color[2] = 42;
				}
				case POINT_TYPE_SPEED_POINT:
				{
					Color[0] = 255;
					Color[1] = 255;
					Color[2] = 0;
				}
				case POINT_TYPE_ATTACKER_POINT:
				{
					Color[0] = 255;
					Color[1] = 155;
					Color[2] = 0;
				}
				case POINT_TYPE_DEFENDER_POINT:
				{
					Color[0] = 0;
					Color[1] = 0;
					Color[2] = 255;
				}
				case POINT_TYPE_BOT_FOLLOW:
				{
					Color[0] = 0;
					Color[1] = 255;
					Color[2] = 255;
				}
			}
		}

		vAngle[1] -= 180.0;
		GetPosition(0, pointType == POINT_TYPE_INVISIBLE_WALL || pointType == POINT_TYPE_ATTACKER_ENERGY_BARRIER || pointType == POINT_TYPE_DEFENDER_ENERGY_BARRIER ? 50.0 : boxDISTANCE, 0.0, boxDISTANCE*0.5, vTarget, vAngle, true, vOrigin, true);
		draw_line(Color[0], Color[1], Color[2], vOrigin[0], vOrigin[1], vOrigin[2] + (boxDISTANCE*0.5), vTarget[0], vTarget[1], vTarget[2], true);

		if(arrayIndex == closestPoint)
		{
			draw_line(Color[0], Color[1], Color[2], vMaxs[0], vMaxs[1], vMaxs[2], vMins[0], vMaxs[1], vMaxs[2]);
			draw_line(Color[0], Color[1], Color[2], vMaxs[0], vMaxs[1], vMaxs[2], vMaxs[0], vMins[1], vMaxs[2]);
			draw_line(Color[0], Color[1], Color[2], vMaxs[0], vMaxs[1], vMaxs[2], vMaxs[0], vMaxs[1], vMins[2]);
			draw_line(Color[0], Color[1], Color[2], vMins[0], vMins[1], vMins[2], vMaxs[0], vMins[1], vMins[2]);
			draw_line(Color[0], Color[1], Color[2], vMins[0], vMins[1], vMins[2], vMins[0], vMaxs[1], vMins[2]);
			draw_line(Color[0], Color[1], Color[2], vMins[0], vMins[1], vMins[2], vMins[0], vMins[1], vMaxs[2]);
			draw_line(Color[0], Color[1], Color[2], vMins[0], vMaxs[1], vMaxs[2], vMins[0], vMaxs[1], vMins[2]);
			draw_line(Color[0], Color[1], Color[2], vMins[0], vMaxs[1], vMins[2], vMaxs[0], vMaxs[1], vMins[2]);
			draw_line(Color[0], Color[1], Color[2], vMaxs[0], vMaxs[1], vMins[2], vMaxs[0], vMins[1], vMins[2]);
			draw_line(Color[0], Color[1], Color[2], vMaxs[0], vMins[1], vMins[2], vMaxs[0], vMins[1], vMaxs[2]);
			draw_line(Color[0], Color[1], Color[2], vMaxs[0], vMins[1], vMaxs[2], vMins[0], vMins[1], vMaxs[2]);
			draw_line(Color[0], Color[1], Color[2], vMins[0], vMins[1], vMaxs[2], vMins[0], vMaxs[1], vMaxs[2]);
		}
	}
}

public itemMenu_Handler(const clientIndex, const iMenu, const item)
{
	if(playerUsingMenu != clientIndex) 
	{
		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		menu_destroy(iMenu);
		return;
	}

	if(item == MENU_EXIT)
	{
		playerUsingMenu = NULLENT;
		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		menu_destroy(iMenu);
		return;
	}
	
	switch(item)
	{
		case 0:
		{
			AddItem_Menu(clientIndex);
		}
		case 1:
		{
			if(closestPoint != NULLENT)
			{
				bSearchPoint = false;
				EditItem_Menu(clientIndex);
			} else {
				Item_Menu(clientIndex);
			}
		}
		case 2:
		{
			playerUsingMenu = NULLENT;
			remove_task(clientIndex+TASK_CONFIG_MENU, 1);
			Save_MapItems();
			Load_MapItems();
		}
		case 3:
		{
			Load_MapItems();

			closestPoint = NULLENT;
			remove_task(clientIndex+TASK_CONFIG_MENU, 1);
			new params[1]; params[0] = clientIndex;
			Task_Show_Menu_Points(params, clientIndex+TASK_CONFIG_MENU);
			Item_Menu(clientIndex);
		}
	}
	menu_destroy(iMenu);
}

stock AddItem_Menu(clientIndex, menuPages = 0)
{
	new menuITEM[64]; formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_TITLE_ADD_ITEM"); 
	new menu = menu_create(menuITEM, "itemAddMenu_Handler");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_GO_BACK"); 
	menu_additem(menu, menuITEM, "0");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_INVISIBLE_WALL"); 
	menu_additem(menu, menuITEM, "1");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_ATTACKER_ENERGY_BARRIER"); 
	menu_additem(menu, menuITEM, "2");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_DEFENDER_ENERGY_BARRIER"); 
	menu_additem(menu, menuITEM, "3");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_WEAPON_POINT"); 
	menu_additem(menu, menuITEM, "4");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_HEALTH_POINT"); 
	menu_additem(menu, menuITEM, "5");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_SPEED_POINT"); 
	menu_additem(menu, menuITEM, "6");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_ATTACKER_POINT"); 
	menu_additem(menu, menuITEM, "7");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_DEFENDER_POINT"); 
	menu_additem(menu, menuITEM, "8");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_BOT_FOLLOW"); 
	menu_additem(menu, menuITEM, "9");

	menu_setprop(menu, MPROP_EXIT, MEXIT_NEVER);
	menu_display(clientIndex, menu, menuPages);	
}

public itemAddMenu_Handler(const clientIndex, const iMenu, const item)
{
	if(playerUsingMenu != clientIndex) 
	{
		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		menu_destroy(iMenu);
		return;
	}

	if(item == MENU_EXIT)
	{
		playerUsingMenu = NULLENT;
		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		menu_destroy(iMenu);
		return;
	}

	switch(item)
	{
		case 0:
		{
			Item_Menu(clientIndex);
		}
		default:
		{
			new Float:vOrigin[3], Float:vAngle[3]; get_entvar(clientIndex, var_origin, vOrigin);
			if(get_entvar(clientIndex, var_flags) & FL_DUCKING) vOrigin[2] -= 18.0;
			else vOrigin[2] -= 36.0;
			get_entvar(clientIndex, var_v_angle, vAngle);

			vAngle[1] += 180.0;
			new output;
			for(new multiplier = 0, value1 = floatround(vAngle[1]), value2, value3, value4 = -1; multiplier <= 4; multiplier++)
			{
				value2 = multiplier*90;
				value3 = abs(value1 - value2);
				if(value4 == -1 || value4 > value3)
				{
					value4 = value3;
					if(multiplier == 4) output = 0;
					else output = multiplier;
				}
			}

			new boxDISTANCE;
			switch(item)
			{
				case POINT_TYPE_INVISIBLE_WALL: boxDISTANCE = 50;
				case POINT_TYPE_ATTACKER_ENERGY_BARRIER, POINT_TYPE_DEFENDER_ENERGY_BARRIER: boxDISTANCE = 50;
				case POINT_TYPE_WEAPON_POINT: boxDISTANCE = 8;
				case POINT_TYPE_HEALTH_POINT: boxDISTANCE = 8;
				case POINT_TYPE_SPEED_POINT: boxDISTANCE = 8;
				case POINT_TYPE_ATTACKER_POINT: boxDISTANCE = 72, vOrigin[2] += 36.0;
				case POINT_TYPE_DEFENDER_POINT: boxDISTANCE = 72, vOrigin[2] += 36.0;
				case POINT_TYPE_BOT_FOLLOW: boxDISTANCE = 72, vOrigin[2] += 36.0;
			} 

			output *= 90;
			ArrayPushArray(Array_itemORIGIN_Menu, vOrigin);
			ArrayPushCell(Array_itemANGLEY_Menu, output == 0 ? 1 : output);
			ArrayPushCell(Array_itemTYPE_Menu, item);


			ArrayPushCell(Array_boxDISTANCE_Menu, boxDISTANCE);

			closestPoint = NULLENT;
			remove_task(clientIndex+TASK_CONFIG_MENU, 1);
			new params[1]; params[0] = clientIndex;
			Task_Show_Menu_Points(params, clientIndex+TASK_CONFIG_MENU);
			AddItem_Menu(clientIndex, item <= 6 ? 0 : (item / 7));
		}
	}

	menu_destroy(iMenu);
}

public EditItem_Menu(clientIndex)
{
	new menuITEM[64]; formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_TITLE_EDIT_ITEM"); 
	new menu = menu_create(menuITEM, "itemEditMenu_Handler");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_ITEM_GO_BACK"); 
	menu_additem(menu, menuITEM, "0");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_EDIT_ITEM_CHANGE_ORIGIN"); 
	menu_additem(menu, menuITEM, "1");

	formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_EDIT_ITEM_DELETE"); 
	menu_additem(menu, menuITEM, "2");

	if(closestPoint != NULLENT)
	{
		new pointType = ArrayGetCell(Array_itemTYPE_Menu, closestPoint);
		if(pointType == POINT_TYPE_INVISIBLE_WALL || pointType == POINT_TYPE_ATTACKER_ENERGY_BARRIER || pointType == POINT_TYPE_DEFENDER_ENERGY_BARRIER)
		{
			formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_EDIT_ITEM_INCREASE_SCALE"); 
			menu_additem(menu, menuITEM, "3");

			formatex(menuITEM, charsmax(menuITEM), "%L", clientIndex, "MENU_EDIT_ITEM_DECREASE_SCALE"); 
			menu_additem(menu, menuITEM, "4");
		}
	}
	menu_setprop(menu, MPROP_EXIT, MEXIT_NEVER);
	menu_display(clientIndex, menu, 0);	
}

public itemEditMenu_Handler(const clientIndex, const iMenu, const item)
{
	if(playerUsingMenu != clientIndex) 
	{
		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		menu_destroy(iMenu);
		return;
	}

	if(item == MENU_EXIT)
	{
		playerUsingMenu = NULLENT;
		remove_task(clientIndex+TASK_CONFIG_MENU, 1);
		menu_destroy(iMenu);
		return;
	}

	switch(item)
	{
		case 0:
		{
			bSearchPoint = true;
			Item_Menu(clientIndex);
		}
		case 1:
		{
			if(closestPoint != NULLENT)
			{
				new Float:vOrigin[3], Float:vAngle[3]; get_entvar(clientIndex, var_origin, vOrigin);
				if(get_entvar(clientIndex, var_flags) & FL_DUCKING) vOrigin[2] -= 18.0;
				else vOrigin[2] -= 36.0;
				get_entvar(clientIndex, var_v_angle, vAngle);

				vAngle[1] += 180.0;
				new output;
				for(new multiplier = 0, value1 = floatround(vAngle[1]), value2, value3, value4 = -1; multiplier <= 4; multiplier++)
				{
					value2 = multiplier*90;
					value3 = abs(value1 - value2);
					if(value4 == -1 || value4 > value3)
					{
						value4 = value3;
						if(multiplier == 4) output = 0;
						else output = multiplier;
					}
				}

				if(ArrayGetCell(Array_itemTYPE_Menu, closestPoint) == POINT_TYPE_DEFENDER_POINT || ArrayGetCell(Array_itemTYPE_Menu, closestPoint) == POINT_TYPE_ATTACKER_POINT || ArrayGetCell(Array_itemTYPE_Menu, closestPoint) == POINT_TYPE_BOT_FOLLOW)
				{
					vOrigin[2] += 36.0;
				}

				output *= 90;
				ArraySetArray(Array_itemORIGIN_Menu, closestPoint, vOrigin);
				ArraySetCell(Array_itemANGLEY_Menu, closestPoint, output == 0 ? 1 : output);

				remove_task(clientIndex+TASK_CONFIG_MENU, 1);
				new params[1]; params[0] = clientIndex;
				Task_Show_Menu_Points(params, clientIndex+TASK_CONFIG_MENU);

				EditItem_Menu(clientIndex);
			} else {
				bSearchPoint = true;
				Item_Menu(clientIndex);
			}
		}
		case 2:
		{
			bSearchPoint = true;
			if(closestPoint != NULLENT)
			{
				ArrayDeleteItem(Array_itemORIGIN_Menu, closestPoint);
				ArrayDeleteItem(Array_itemANGLEY_Menu, closestPoint);
				ArrayDeleteItem(Array_itemTYPE_Menu, closestPoint);
				ArrayDeleteItem(Array_boxDISTANCE_Menu, closestPoint);

				closestPoint = NULLENT;

				remove_task(clientIndex+TASK_CONFIG_MENU, 1);
				new params[1]; params[0] = clientIndex;
				Task_Show_Menu_Points(params, clientIndex+TASK_CONFIG_MENU);
			} 
			
			Item_Menu(clientIndex);
		}
		case 3, 4:
		{
			if(closestPoint != NULLENT)
			{
				new boxDISTANCE = ArrayGetCell(Array_boxDISTANCE_Menu, closestPoint);
				if(item == 4) boxDISTANCE -= 10, boxDISTANCE = max(10, boxDISTANCE);
				else boxDISTANCE += 10;
				ArraySetCell(Array_boxDISTANCE_Menu, closestPoint, boxDISTANCE);

				remove_task(clientIndex+TASK_CONFIG_MENU, 1);
				new params[1]; params[0] = clientIndex;
				Task_Show_Menu_Points(params, clientIndex+TASK_CONFIG_MENU);

				EditItem_Menu(clientIndex);
			} else {
				bSearchPoint = true;
				Item_Menu(clientIndex);
			}
		}
	}

	menu_destroy(iMenu);
}

Save_MapItems()
{
 	if(file_exists(szFilepath)) delete_file(szFilepath);

   	new mapname[32], line[128]; get_mapname(mapname, charsmax(mapname));
   	formatex(line, charsmax(line) ,"/* originx, originy, originz, angley, pointType, boxDISTANCE */ %s", mapname);
   	write_file(szFilepath, line, -1);

	new Float:vOrigin[3];
	new arraySize = ArraySize(Array_itemTYPE_Menu);
	for(new arrayIndex = 0; arrayIndex < arraySize; arrayIndex++)
	{
		ArrayGetArray(Array_itemORIGIN_Menu, arrayIndex, vOrigin);
		if(vOrigin[0] == 0.0 && vOrigin[1] == 0.0 && vOrigin[2] == 0.0)
			continue;

		formatex(line, charsmax(line), "%d %d %d %d %d %d", floatround(vOrigin[0]), floatround(vOrigin[1]), floatround(vOrigin[2]), 
		ArrayGetCell(Array_itemANGLEY_Menu, arrayIndex), ArrayGetCell(Array_itemTYPE_Menu, arrayIndex), ArrayGetCell(Array_boxDISTANCE_Menu, arrayIndex));
		write_file(szFilepath, line, -1);
	}
}

draw_line(const colorR, const colorG, const colorB, const Float:originx, const Float:originy, const Float:originz, const Float:origin2x, const Float:origin2y, const Float:origin2z, bool:bAngleBeam = false)
{
	message_begin(MSG_BROADCAST, SVC_TEMPENTITY);
	write_byte(TE_BEAMPOINTS);
	write_coord_f(originx);
	write_coord_f(originy);
	write_coord_f(originz);
	write_coord_f(origin2x);
	write_coord_f(origin2y);
	write_coord_f(origin2z);
	write_short(laserBeam);
	write_byte(0);
	write_byte(0);
	write_byte(2);
	write_byte(bAngleBeam ? 15 : 5);
	write_byte(0);
	write_byte(colorR);
	write_byte(colorG);
	write_byte(colorB);
	write_byte(255);
	write_byte(0);
	message_end();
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

stock Link_Shared()
{
}
