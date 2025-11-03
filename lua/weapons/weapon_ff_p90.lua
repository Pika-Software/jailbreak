AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "FN P90"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_smg_p90.mdl")
SWEP.WorldModel			= Model("models/weapons/w_smg_p90.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/p90.png"
SWEP.SoundTableAuto = {
	{
		time = 0.45391845703125,
		song = {"Weapon_P90.Cliprelease"},
	},
			
	{
		time = 0.9105224609375,
		song = {"Weapon_P90.Clipout"},
	},
			
	{
		time = 1.9046630859375,
		song = {"Weapon_P90.Clipin"},
	},
			
	{
		time = 2.7368774414063,
		song = {"Weapon_P90.Boltpull"},
	},

}

SWEP.IconLetter = "m"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.MoveSpeedMult = 0.98

SWEP.Primary.Sound			= Sound( "Weapon_p90.Single" )
SWEP.Primary.Damage			= 28
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 50
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_5.7x28"
SWEP.Primary.RPM 			= 800
SWEP.Primary.DistanceMin	= 200
SWEP.Primary.DistanceMax	= 600
SWEP.Primary.DamageMin 		= 24
SWEP.Primary.PunchScale		= 0.031
SWEP.ArmorScale 			= .63

SWEP.KillReward 			= 600

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.8

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-4, -6, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0.3, 0),
	Angle(-0.3, 0.3, 0),
	Angle(-0.3, 0.3, 0),
	Angle(-0.3, 0.3, 0),	
	Angle(-0.3, 0.2, 0),	
	Angle(-0.3, 0.2, 0),	
	Angle(-0.3, 0.2, 0),	
	Angle(-0.3, 0.1, 0),	
	Angle(-0.3, 0.1, 0),	
	Angle(-0.3, 0.1, 0),	
	Angle(-0.3, 0.0, 0),	
	Angle(-0.3, -0.1, 0),	
	Angle(-0.3, -0.1, 0),	
	Angle(-0.3, -0.2, 0),	
	Angle(-0.3, -0.2, 0),	
	Angle(-0.3, -0.3, 0),	
	Angle(-0.3, -0.3, 0),	
	Angle(-0.3, -0.3, 0),	
	Angle(-0.3, -0.3, 0),	
	Angle(-0.3, -0.3, 0),	
	Angle(-0.3, -0.3, 0),	
	Angle(-0.3, 0, 0),	
}

SWEP.Primary.AddSpeadPerShot 	= 0.0032
SWEP.Primary.MaxSpread 			= 0.038