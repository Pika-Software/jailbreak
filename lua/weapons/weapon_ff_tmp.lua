AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "TMP"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_smg_tmp.mdl")
SWEP.WorldModel			= Model("models/weapons/w_smg_tmp.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/tmp.png"
SWEP.KillfeedIconW = 1
SWEP.KillfeedIconH = 1

SWEP.SoundTableAuto = {
	{
		time = 0.50027465820313,
		song = {"Weapon_TMP.Clipout"},
	},
			
	{
		time = 1.2957458496094,
		song = {"Weapon_TMP.Clipin"},
	},

}

SWEP.IconLetter = "d"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_tmp.Single" )
SWEP.Primary.Damage			= 28
SWEP.Primary.Damage			= 22
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 30
SWEP.Primary.DefaultClip	= 120
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_9x19"
SWEP.Primary.RPM 			= 800
SWEP.Primary.DistanceMin	= 300
SWEP.Primary.DistanceMax	= 600
SWEP.Primary.DamageMin 		= 24
SWEP.Primary.PunchScale		= 0.032
SWEP.ArmorScale 			= 0.6
SWEP.ViewPunchAnglesScale 	= 4

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.67

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-3, -1.5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.32, 0, 0),
	Angle(-0.32, 0, 0),
	Angle(-0.32, 0, 0),
	Angle(-0.32, 0, 0),
	Angle(-0.32, 0, 0),
	Angle(-0.32, 0.15, 0),
	Angle(-0.32, 0.15, 0),
	Angle(-0.32, 0.15, 0),
	Angle(-0.32, 0.15, 0),
	Angle(-0.32, 0.15, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, 0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, 0.1, 0),
	Angle(-0.32, 0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, -0.1, 0),
	Angle(-0.32, 0, 0),


}

SWEP.Primary.AddSpeadPerShot 	= 0.0025
SWEP.Primary.MaxSpread 			= 0.04

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)