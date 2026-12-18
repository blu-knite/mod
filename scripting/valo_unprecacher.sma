#include <amxmodx>
#include <fakemeta>

new Array:ArModel, Array:ArSound
new GTempData[64]

new const UnPrecache_ModelList[][] = {
	"models/w_battery.mdl",
	"models/shield/p_shield_deagle.mdl",
	"models/shield/p_shield_fiveseven.mdl",
	"models/shield/p_shield_flashbang.mdl",
	"models/shield/p_shield_glock18.mdl",
	"models/shield/p_shield_hegrenade.mdl",
	"models/shield/p_shield_knife.mdl",
	"models/shield/p_shield_p228.mdl",
	"models/shield/p_shield_smokegrenade.mdl",
	"models/shield/p_shield_usp.mdl",
	"models/shield/v_shield_deagle.mdl",
	"models/shield/v_shield_fiveseven.mdl",
	"models/shield/v_shield_flashbang.mdl",
	"models/shield/v_shield_glock18.mdl",
	"models/shield/v_shield_hegrenade.mdl",
	"models/shield/v_shield_knife.mdl",
	"models/shield/v_shield_p228.mdl",
	"models/shield/v_shield_smokegrenade.mdl",
	"models/shield/v_shield_usp.mdl",
	"models/w_antidote.mdl",
	"models/w_security.mdl",
	"models/w_longjump.mdl",
	"models/v_shield.mdl",
	"models/p_shield.mdl",
	"models/w_shield.mdl",
	"models/v_shield_r.mdl",
	"models/p_shield_r.mdl",
	"models/w_shield_r.mdl",
	"models/v_aug.mdl",
	"models/p_aug.mdl",
	"models/v_c4.mdl",
	"models/p_c4.mdl",
	"models/p_famas.mdl",
	"models/v_famas.mdl",
	"models/p_galil.mdl",
	"models/v_galil.mdl",
	"models/p_glock18.mdl",
	"models/p_m4a1.mdl",
	"models/v_m4a1.mdl",
	"models/v_mac10.mdl",
	"models/p_mac10.mdl",
	"models/p_mp5.mdl",
	"models/v_mp5.mdl",
	"models/v_p228.mdl",
	"models/p_p228.mdl",
	"models/p_p90.mdl",
	"models/v_p90.mdl",
	"models/p_scout.mdl",
	"models/v_scout.mdl",
	"models/v_sg550.mdl",
	"models/p_sg550.mdl",
	"models/p_sg552.mdl",
	"models/v_sg552.mdl",
	"models/v_tmp.mdl",
	"models/p_tmp.mdl",
	"models/v_ump45.mdl",
	"models/p_ump45.mdl",
	"models/p_xm1014.mdl",
	"models/v_xm1014.mdl",
	
	"sprites/WXplo1.spr",
	"sprites/steam1.spr",
	"sprites/bubble.spr",
	"sprites/bloodspray.spr",
	"sprites/blood.spr",
	"sprites/smokepuff.spr",
	"sprites/eexplo.spr",
	"sprites/fexplo.spr",
	"sprites/fexplo1.spr",
	"sprites/b-tele1.spr",
	"sprites/c-tele1.spr",
	"sprites/ledglow.spr",
	"sprites/laserdot.spr",
	"sprites/explode1.spr",
	"sprites/zerogxplode.spr",
	"sprites/smoke.spr",
	"sprites/c4.spr",
	"sprites/ic4.spr",
	"sprites/ihostage.spr",
	"sprites/iplayerc4.spr",
	"sprites/iplayervip.spr",
	"sprites/ibackpack.spr",
}

new const UnPrecache_SoundList[][] = {
	"items/suitcharge1.wav",
	"items/suitchargeno1.wav",
	"items/suitchargeok1.wav",
	"common/wpn_hudoff.wav",
	"common/wpn_hudon.wav",
	"common/wpn_moveselect.wav",
	"common/wpn_denyselect.wav",
	"player/geiger6.wav",
	"player/geiger5.wav",
	"player/geiger4.wav",
	"player/geiger3.wav",
	"player/geiger2.wav",
	"player/geiger1.wav",
	"weapons/bullet_hit1.wav",
	"weapons/bullet_hit2.wav",
	"items/weapondrop1.wav",
	"weapons/generic_reload.wav",
	"buttons/bell1.wav",
	"buttons/blip1.wav",
	"buttons/blip2.wav",
	"buttons/button11.wav",
	"buttons/latchunlocked2.wav",
	"buttons/lightswitch2.wav",
	"ambience/quail1.wav",
	"events/tutor_msg.wav",
	"events/enemy_died.wav",
	"events/friend_died.wav",
	"events/task_complete.wav",
	"items/kevlar.wav",
	"items/nvg_on.wav",
	"items/nvg_off.wav",
	"items/equip_nvg.wav",
	"ambience/Guit1.wav",
	"ambience/Opera.wav",
	"weapons/sg_explode.wav",
	"weapons/pinpull.wav",
	"radio/blow.wav",
	"radio/bombdef.wav",
	"radio/bombpl.wav",
	"radio/circleback.wav",
	"radio/clear.wav",
	"radio/com_followcom.wav",
	"radio/com_getinpos.wav",
	"radio/com_go.wav",
	"radio/com_reportin.wav",
	"radio/ct_affirm.wav",
	"radio/ct_backup.wav",
	"radio/ct_coverme.wav",
	"radio/ct_enemys.wav",
	"radio/ct_fireinhole.wav",
	"radio/ct_imhit.wav",
	"radio/ct_inpos.wav",
	"radio/ct_point.wav",
	"radio/ct_reportingin.wav",
	"radio/ctwin.wav",
	"radio/elim.wav",
	"radio/enemydown.wav",
	"radio/fallback.wav",
	"radio/fireassis.wav",
	"radio/flankthem.wav",
	"radio/followme.wav",
	"radio/getout.wav",
	"radio/hitassist.wav",
	"radio/hosdown.wav",
	"radio/letsgo.wav",
	"radio/locknload.wav",
	"radio/matedown.wav",
	"radio/meetme.wav",
	"radio/moveout.wav",
	"radio/negative.wav",
	"radio/position.wav",
	"radio/regroup.wav",
	"radio/rescued.wav",
	"radio/roger.wav",
	"radio/rounddraw.wav",
	"radio/sticktog.wav",
	"radio/stormfront.wav",
	"radio/takepoint.wav",
	"radio/terwin.wav",
	"radio/vip.wav",
	"hostage/hos1.wav",
	"hostage/hos2.wav",
	"hostage/hos3.wav",
	"hostage/hos4.wav",
	"hostage/hos5.wav",
	"items/tr_kevlar.wav",
	"player/breathe1.wav",
	"player/breathe2.wav",
	"player/pl_fallpain1.wav",
	"player/pl_fallpain2.wav",
	"player/pl_fallpain3.wav",
	"player/gasp1.wav",
	"player/gasp2.wav",
	"common/bodydrop3.wav",
	"common/bodydrop4.wav",

	// Weapon sounds
	"weapons/ak47_clipout.wav",
	"weapons/ak47_clipin.wav",
	"weapons/ak47_boltpull.wav",
	"weapons/aug_clipout.wav",
	"weapons/aug_clipin.wav",
	"weapons/aug_boltpull.wav",
	"weapons/aug_boltslap.wav",
	"weapons/aug_forearm.wav",
	"weapons/c4_click.wav",
	"weapons/c4_beep1.wav",
	"weapons/c4_beep2.wav",
	"weapons/c4_beep3.wav",
	"weapons/c4_beep4.wav",
	"weapons/c4_beep5.wav",
	"weapons/c4_explode1.wav",
	"weapons/c4_plant.wav",
	"weapons/c4_disarm.wav",
	"weapons/c4_disarmed.wav",
	"weapons/elite_reloadstart.wav",
	"weapons/elite_leftclipin.wav",
	"weapons/elite_clipout.wav",
	"weapons/elite_sliderelease.wav",
	"weapons/elite_rightclipin.wav",
	"weapons/elite_deploy.wav",
	"weapons/famas_clipout.wav",
	"weapons/famas_clipin.wav",
	"weapons/famas_boltpull.wav",
	"weapons/famas_boltslap.wav",
	"weapons/famas_forearm.wav",
	"weapons/g3sg1_slide.wav",
	"weapons/g3sg1_clipin.wav",
	"weapons/g3sg1_clipout.wav",
	"weapons/galil_clipout.wav",
	"weapons/galil_clipin.wav",
	"weapons/galil_boltpull.wav",
	"weapons/m4a1_clipin.wav",
	"weapons/m4a1_clipout.wav",
	"weapons/m4a1_boltpull.wav",
	"weapons/m4a1_deploy.wav",
	"weapons/m4a1_silencer_on.wav",
	"weapons/m4a1_silencer_off.wav",
	"weapons/m249_boxout.wav",
	"weapons/m249_boxin.wav",
	"weapons/m249_chain.wav",
	"weapons/m249_coverup.wav",
	"weapons/m249_coverdown.wav",
	"weapons/mac10_clipout.wav",
	"weapons/mac10_clipin.wav",
	"weapons/mac10_boltpull.wav",
	"weapons/mp5_clipout.wav",
	"weapons/mp5_clipin.wav",
	"weapons/mp5_slideback.wav",
	"weapons/p90_clipout.wav",
	"weapons/p90_clipin.wav",
	"weapons/p90_boltpull.wav",
	"weapons/p90_cliprelease.wav",
	"weapons/p228_clipout.wav",
	"weapons/p228_clipin.wav",
	"weapons/p228_sliderelease.wav",
	"weapons/p228_slidepull.wav",
	"weapons/scout_bolt.wav",
	"weapons/scout_clipin.wav",
	"weapons/scout_clipout.wav",
	"weapons/sg550_boltpull.wav",
	"weapons/sg550_clipin.wav",
	"weapons/sg550_clipout.wav",
	"weapons/sg552_clipout.wav",
	"weapons/sg552_clipin.wav",
	"weapons/sg552_boltpull.wav",
	"weapons/ump45_clipout.wav",
	"weapons/ump45_clipin.wav",
	"weapons/ump45_boltslap.wav",
	"weapons/usp_clipout.wav",
	"weapons/usp_clipin.wav",
	"weapons/usp_silencer_on.wav",
	"weapons/usp_silencer_off.wav",
	"weapons/usp_sliderelease.wav",
	"weapons/usp_slideback.wav",
	"weapons/fiveseven_slidepull.wav",
	"weapons/fiveseven_sliderelease.wav",
	"weapons/de_clipout.wav",
	"weapons/de_clipin.wav",
	"weapons/de_deploy.wav",
	"weapons/sliderelease1.wav",
	"weapons/slideback1.wav",
	"weapons/357_cock1.wav",
	"weapons/ak47-1.wav",
	"weapons/ak47-2.wav",
	"weapons/aug-1.wav",
	"weapons/awp1.wav",
	"weapons/deagle-1.wav",
	"weapons/deagle-2.wav",
	"weapons/famas-1.wav",
	"weapons/famas-2.wav",
	"weapons/famas-burst.wav",
	"weapons/fiveseven-1.wav",
	"weapons/fiveseven-2.wav",
	"weapons/fiveseven_clipin.wav",
	"weapons/fiveseven_clipout.wav",
	"weapons/flashbang-1.wav",
	"weapons/flashbang-2.wav",
	"weapons/g3sg1-1.wav",
	"weapons/galil-1.wav",
	"weapons/galil-2.wav",
	"weapons/glock18-1.wav",
	"weapons/glock18-2.wav",
	"weapons/knife_deploy1.wav",
	"weapons/knife_hit1.wav",
	"weapons/knife_hit2.wav",
	"weapons/knife_hit3.wav",
	"weapons/knife_hit4.wav",
	"weapons/knife_hitwall1.wav",
	"weapons/knife_slash1.wav",
	"weapons/knife_slash2.wav",
	"weapons/knife_stab.wav",
	"weapons/m3-1.wav",
	"weapons/m4a1-1.wav",
	"weapons/m4a1_unsil-1.wav",
	"weapons/m4a1_unsil-2.wav",
	"weapons/m249-1.wav",
	"weapons/m249-2.wav",
	"weapons/mac10-1.wav",
	"weapons/mp5-1.wav",
	"weapons/mp5-2.wav",
	"weapons/p90-1.wav",
	"weapons/p228-1.wav",
	"weapons/scout_fire-1.wav",
	"weapons/sg550-1.wav",
	"weapons/sg552-1.wav",
	"weapons/sg552-2.wav",
	"weapons/tmp-1.wav",
	"weapons/tmp-2.wav",
	"weapons/tmp_clipin.wav",
	"weapons/tmp_clipout.wav",
	"weapons/ump45-1.wav",
	"weapons/usp_unsil-1.wav",
	"weapons/usp_unsil-2.wav",
	"weapons/usp1.wav",
	"weapons/usp2.wav",
	"weapons/xm1014-1.wav",
	"weapons/awp_clipin.wav",
	"weapons/awp_clipout.wav",
	"weapons/awp_deploy.wav"
}

public plugin_init()
{
	register_plugin("Valo UnPrecacher", "1.1", "Sneaky");
	server_print("[Precache Manager]: Reserved Slots (Model: %i | Sound: %i)", 512 - ArraySize(ArModel), 512 - ArraySize(ArSound));
}

public plugin_precache()
{
    ArModel = ArrayCreate(64, 1) 
    ArSound = ArrayCreate(64, 1) 

    register_forward(FM_PrecacheModel, "fw_PrecacheModel") 
    register_forward(FM_PrecacheSound, "fw_PrecacheSound") 
    register_forward(FM_PrecacheModel, "fw_PrecacheModel_Post", 1) 
    register_forward(FM_PrecacheSound, "fw_PrecacheSound_Post", 1) 
}

public fw_PrecacheModel(const Model[])
{ 
    for(new i = 0; i < sizeof(UnPrecache_ModelList); i++)
    { 
        if(equal(Model, UnPrecache_ModelList[i])) 
            return FMRES_SUPERCEDE 
    } 
    
    return FMRES_IGNORED 
}

public fw_PrecacheModel_Post(const Model[])
{
    for(new i = 0; i < sizeof(UnPrecache_ModelList); i++)
    { 
        if(equal(Model, UnPrecache_ModelList[i])) 
            return FMRES_IGNORED 
    } 
    
    new Precached = 0 
    for(new i = 0; i < ArraySize(ArModel); i++)
    { 
        ArrayGetString(ArModel, i, GTempData, sizeof(GTempData)) 
        if(equal(GTempData, Model))
        {
            Precached = 1
            break
        } 
    } 
    
    if(!Precached)
        ArrayPushString(ArModel, Model) 
    
    return FMRES_IGNORED 
}

public fw_PrecacheSound(const Sound[])
{
    if(Sound[0] == 'h' && Sound[1] == 'o') 
        return FMRES_SUPERCEDE 
        
    for(new i = 0; i < sizeof(UnPrecache_SoundList); i++)
    { 
        if(equal(Sound, UnPrecache_SoundList[i])) 
            return FMRES_SUPERCEDE 
    } 
     
    return FMRES_HANDLED 
} 

public fw_PrecacheSound_Post(const Sound[])
{
    if(Sound[0] == 'h' && Sound[1] == 'o') 
        return FMRES_IGNORED 
        
    for(new i = 0; i < sizeof(UnPrecache_SoundList); i++)
    {
        if(equal(Sound, UnPrecache_SoundList[i]))
            return FMRES_IGNORED 
    } 
    
    new Precached = 0 
    for(new i = 0; i < ArraySize(ArSound); i++)
    { 
        ArrayGetString(ArSound, i, GTempData, sizeof(GTempData)) 
        if(equal(GTempData, Sound))
        {
            Precached = 1
            break
        } 
    } 
    
    static Line 
    
    if(!Precached)
    { 
        ArrayPushString(ArSound, Sound)
        Line++ 
    } 
    
    return FMRES_HANDLED 
}