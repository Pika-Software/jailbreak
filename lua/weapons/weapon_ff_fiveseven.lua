AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "FN FiveSeven"			
SWEP.Author				= "denomito"
SWEP.Slot				= 1
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "pistol"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_pist_fiveseven.mdl")
SWEP.WorldModel			= Model("models/weapons/w_pist_fiveseven.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/fiveseven.png"
SWEP.KillfeedIconW = 1
SWEP.KillfeedIconH = 1

SWEP.IconLetter = "u"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.SoundTableAuto 		= {
	{
		time = 0.029983520507813,
		song = {"Weapon_FiveSeven.Slideback"},
	},
			
	{
		time = 0.531982421875,
		song = {"Weapon_FiveSeven.Clipout"},
	},
			
	{
		time = 1.3993225097656,
		song = {"Weapon_FiveSeven.Clipin"},
	},
			
	{
		time = 2.53564453125,
		song = {"Weapon_FiveSeven.Sliderelease"},
	},
}

SWEP.Primary.Sound			= Sound( "Weapon_FiveSeven.Single" )
SWEP.Primary.Damage			= 30
SWEP.Primary.DamageMin		= 28
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 20
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_5.7x28"
SWEP.Primary.RPM 			= 500
SWEP.Primary.PunchScale		= 0.04
-- SWEP.ResetFireShotsTime		= 0.4
SWEP.ArmorScale				= .78
SWEP.WeaponBaseClass = "weapon_fiveseven"

SWEP.ShellModel 			= 0

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 32

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-0.5, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.4, 0, 0),

}

SWEP.MoveAddSpreadAir = 0.08
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.0156
SWEP.MoveAddSpreadSprinting = 0.03

SWEP.Primary.AddSpeadPerShot 	= 0.0025
SWEP.Primary.MaxSpread 			= 0.008

SWEP.ViewModelOffsetPos = Vector(3, 0, 2)