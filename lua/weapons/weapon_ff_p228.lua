AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "P228"			
SWEP.Author				= "denomito"
SWEP.Slot				= 1
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "pistol"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_pist_p228.mdl")
SWEP.WorldModel			= Model("models/weapons/w_pist_p228.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/usp45.png"
SWEP.KillfeedIconW = 1
SWEP.KillfeedIconH = 1

SWEP.IconLetter = "y"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.SoundTableAuto 		= {
	{
		time = 0.02642822265625,
		song = {"Weapon_P228.Slideback"},
	},
			
	{
		time = 0.71780395507813,
		song = {"Weapon_P228.Clipout"},
	},
			
	{
		time = 1.4350280761719,
		song = {"Weapon_P228.Clipin"},
	},
			
	{
		time = 2.3403015136719,
		song = {"Weapon_P228.Sliderelease"},
	},

}

SWEP.Primary.Sound			= Sound( "Weapon_p228.Single" )
SWEP.Primary.Damage			= 38

SWEP.Primary.DamageMin 		= 30
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 13
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_9x19"
SWEP.Primary.RPM 			= 500
SWEP.Primary.PunchScale		= 0.04
-- SWEP.ResetFireShotsTime		= 0.3
SWEP.ArmorScale				= .8

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.8

SWEP.ShellModel 			= 0

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-0.4, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.4, 0, 0),

}

SWEP.MoveAddSpreadAir = 0.08
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.016
SWEP.MoveAddSpreadSprinting = 0.03

SWEP.Primary.AddSpeadPerShot 	= 0.004
SWEP.Primary.MaxSpread 			= 0.03

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)