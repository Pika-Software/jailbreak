AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Benelli M1014"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_shot_xm1014.mdl")
SWEP.WorldModel			= Model("models/weapons/w_shot_xm1014.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/m1014.png"


SWEP.IconLetter = "B"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

-- SWEP.SoundTableAuto 		= {
-- 	{
-- 			time = 0.030242919921875,
-- 			song = {"Weapon_USP.Slideback2"},
-- 	},
				
-- 	{
-- 			time = 0.49627685546875,
-- 			song = {"Weapon_USP.Clipout"},
-- 	},
				
-- 	{
-- 			time = 1.1116638183594,
-- 			song = {"Weapon_USP.Clipin"},
-- 	},
				
-- 	{
-- 			time = 2.2588806152344,
-- 			song = {"Weapon_USP.Sliderelease"},
-- 	},

-- }

SWEP.MoveSpeedMult = 0.96

SWEP.Primary.Sound			= Sound( "Weapon_xm1014.Single" )

SWEP.Primary.Damage			= 13
SWEP.Primary.DamageMin		= 5
SWEP.Primary.NumShots		= 9
SWEP.Primary.ClipSize		= 7
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_12x70"
SWEP.Primary.PunchScale		= 0
SWEP.Primary.RPM 			= 270
SWEP.ArmorScale 			= 0.75

SWEP.ShotgunReloadLike = true

SWEP.ShellModel 			= 2

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-3, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-2, 0, 0),
}

SWEP.MoveAddSpreadAir = 0
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0
SWEP.MoveAddSpreadSprinting = 0

SWEP.Primary.UsePatternSpread 	= true
SWEP.Primary.PatternSpread	= {
	0.08,
}

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.3

SWEP.Primary.DistanceMin	= 128
SWEP.Primary.DistanceMax	= 550
SWEP.Primary.ScaleShotgunPatternX = 0.65
SWEP.Primary.ScaleShotgunPatternY = 0.65
SWEP.IsShotgunPattern = true 
SWEP.Primary.ScaleShotgunPatternX = 0.9
SWEP.Primary.ScaleShotgunPatternY = 0.9
SWEP.Primary.ShotGunPattern = FFGenerageRandomShotgunPattern(128, SWEP.Primary.NumShots, -0.06, 0.06)