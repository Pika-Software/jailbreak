AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Desert Eagle .50 AE"			
SWEP.Author				= "denomito"
SWEP.Slot				= 1
SWEP.SlotPos			= 1
SWEP.HoldType 			= "pistol"
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_pist_deagle.mdl")
SWEP.WorldModel			= Model("models/weapons/w_pist_deagle.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/deagle.png"
SWEP.KillfeedIconW = 1
SWEP.KillfeedIconH = 1

SWEP.SoundTableAuto = {
	{
		time = 0.042343139648438,
		song = {"Weapon_DEagle.Slideback"},
	},
			
	{
		time = 0.50141143798828,
		song = {"Weapon_DEagle.Clipout"},
	},
			
	{
		time = 1.1763687133789,
		song = {"Weapon_DEagle.Clipin"},
	},

}

SWEP.IconLetter = "f"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_Deagle.Single" )
SWEP.Primary.Damage			= 60
SWEP.Primary.DamageMin 		= 40
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 7
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_12.7x33"
SWEP.Primary.RPM 			= 300
SWEP.Primary.PunchScale		= 0.04
SWEP.Primary.DistanceMin	= 300
SWEP.Primary.DistanceMax	= 600
-- SWEP.ResetFireShotsTime		= 0.35

SWEP.ArmorScale				= .93

SWEP.PenetrationMax 			= 3
SWEP.PenetrationPower 			= 32

SWEP.Primary.MaxAmmo 				= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt 				= SWEP.Primary.ClipSize * 6

SWEP.ShellModel 			= 0
SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-1, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-1.8, 0, 0),
	Angle(-1.8, 0, 0),
	Angle(-1.8, 0, 0),
	Angle(-1.8, -.3, 0),
	Angle(-1.8, -.3, 0),
	Angle(-1.8, 0.3, 0),
	Angle(-1.8, 0.3, 0),
	Angle(-1.8, 0, 0),
}

SWEP.MoveAddSpreadAir = 0.08
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.04
SWEP.MoveAddSpreadSprinting = 0.03

SWEP.Primary.AddSpeadPerShot 	= 0.01
SWEP.Primary.MaxSpread 			= 0.015

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)