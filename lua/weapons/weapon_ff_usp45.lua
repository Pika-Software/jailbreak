AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "HK USP .45"			
SWEP.Author				= "denomito"
SWEP.Slot				= 1
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "pistol"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_pist_usp.mdl")
SWEP.SkinModelView 		= Model("models/weapons/cstrike/c_pist_p228.mdl")
SWEP.WorldModel			= Model("models/weapons/w_pist_usp.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/usp45.png"
SWEP.KillfeedIconW = 1
SWEP.KillfeedIconH = 1

SWEP.IconLetter = "y"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.SoundTableAuto 		= {
	{
			time = 0.030242919921875,
			song = {"Weapon_USP.Slideback2"},
	},
				
	{
			time = 0.49627685546875,
			song = {"Weapon_USP.Clipout"},
	},
				
	{
			time = 1.1116638183594,
			song = {"Weapon_USP.Clipin"},
	},
				
	{
			time = 2.2588806152344,
			song = {"Weapon_USP.Sliderelease"},
	},

}

SWEP.Primary.Sound			= Sound( "Weapon_usp.Single" )
SWEP.Primary.SoundSilenced	= Sound( "Weapon_usp.SilencedShot" )
SWEP.Primary.Damage			= 40
SWEP.Primary.DamageMin		= 22
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 12
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_11.43x23"
SWEP.Primary.RPM 			= 500
SWEP.Primary.PunchScale		= 0.01
SWEP.Primary.DistanceMin	= 300
SWEP.Primary.DistanceMax	= 600
-- SWEP.ResetFireShotsTime		= 0.27

SWEP.Secondary.IsSilent 	= true
SWEP.ArmorScale				= .7

SWEP.KillReward 			= 500

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.5

SWEP.ShellModel 			= 0

SWEP.Secondary.Sound 		= Sound( "Weapon_usp.SilencedShot" )

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-3, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.5, 0, 0),
	Angle(-0.6, 0, 0),
	Angle(-0.7, 0, 0),
	Angle(-0.8, 0, 0),

}

SWEP.MoveAddSpreadAir = 0.03
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.05
SWEP.MoveAddSpreadSprinting = 0.03

SWEP.Primary.AddSpeadPerShot 	= 0.0026
SWEP.Primary.MaxSpread 			= 0.015


SWEP.ViewModelOffsetPos = Vector(3, 0, 2)