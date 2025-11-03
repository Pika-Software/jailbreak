AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Benelli M3 Super 90"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "shotgun"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_shot_m3super90.mdl")
SWEP.WorldModel			= Model("models/weapons/w_shot_m3super90.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/m3super90.png"

SWEP.IconLetter = "k"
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

SWEP.MoveSpeedMult = 0.88

SWEP.Primary.Sound			= Sound( "Weapon_m3.Single" )

SWEP.ArmorScale 				= 0.6
SWEP.Primary.Damage			= 17
SWEP.Primary.DamageMin 		= 8
SWEP.Primary.NumShots		= 12
SWEP.Primary.ClipSize		= 8
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_12x70"
SWEP.Primary.PunchScale		= 0
SWEP.Primary.RPM 			= 80
SWEP.Primary.ScaleShotgunPatternX = 0.8
SWEP.Primary.ScaleShotgunPatternY = 0.8
SWEP.Primary.DistanceMin	= 400
SWEP.Primary.DistanceMax	= 550
SWEP.DelayShellDrop = 0.6
SWEP.WeaponBaseClass = "weapon_m3super90"

SWEP.DamageForce 				= 100

SWEP.ShotgunReloadLike = true

SWEP.ShellModel 			= 2

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.3

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-3, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-1, 0, 0),
}

SWEP.MoveAddSpreadAir = 0
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0
SWEP.MoveAddSpreadSprinting = 0

SWEP.Primary.AddSpeadPerShot 	= 0.05
SWEP.Primary.MaxSpread 			= 0.05

SWEP.IsShotgunPattern = true 

SWEP.Primary.ShotGunPattern = FFGenerageRandomShotgunPattern(7, SWEP.Primary.NumShots, -0.06, 0.06)
-- SWEP.Primary.ShotGunPattern = {
-- 	--center
-- 	Angle(0, 0, 0),	

-- 	--top left
-- 	Angle(0.03, 0.03, 0),	
-- 	--top right
-- 	Angle(-0.03, 0.03, 0),	

-- 	--bottom left
-- 	Angle(0.03, -0.03, 0),	
-- 	--bottom right
-- 	Angle(-0.03, -0.03, 0),	

-- 	--up center
-- 	Angle(0, 0.09, 0),	

-- 	--up left
-- 	Angle(0.05, 0.065, 0),	
-- 	--up right
-- 	Angle(-0.05, 0.065, 0),	

-- 	-- side left
-- 	Angle(0.08, 0, 0),	
-- 	--side right
-- 	Angle(-0.08, 0, 0),	

-- 	--up center
-- 	Angle(0, -0.09, 0),	

-- 	--up left
-- 	Angle(0.05, -0.065, 0),	
-- 	--up right
-- 	Angle(-0.05, -0.065, 0),	
-- }

SWEP.ViewModelOffsetPos = Vector(0, 0, 2)