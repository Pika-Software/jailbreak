AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Colt M4A1"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_rif_m4a1.mdl")
SWEP.WorldModel			= Model("models/weapons/w_rif_m4a1.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/m4a1.png"

SWEP.IconLetter = "w"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.SoundTableAuto = {
	{
		time = 0.70791625976563,
		song = {"Weapon_M4A1.Clipout"},
	},
			
	{
		time = 1.4628601074219,
		song = {"Weapon_M4A1.Clipin"},
	},
			
	{
		time = 2.3989868164063,
		song = {"Weapon_M4A1.Boltpull"},
	},

}

SWEP.MoveSpeedMult = 0.92

SWEP.Primary.Sound			= Sound( "Weapon_M4A1.Single" )
SWEP.Primary.SoundSilenced	= Sound( "Weapon_M4a1.Silenced" )
SWEP.Primary.Damage			= 32
SWEP.Primary.DamageMin		= 25
SWEP.Primary.DistanceMin	= 300
SWEP.Primary.DistanceMax	= 700
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 30
SWEP.Primary.DefaultClip	= 120
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_556x45"
SWEP.Primary.RPM 			= 700
SWEP.ArmorScale 			= 0.8
SWEP.ViewPunchAnglesScale = 5

SWEP.Secondary.Sound 		= Sound( "Weapon_M4a1.Silenced" )
SWEP.Secondary.IsSilent 	= true

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-6.8, -4, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.1, 0, 0),
	Angle(-0.2, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, 0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, -0.2, 0),
	Angle(-0.3, 0, 0),


}

SWEP.Primary.AddSpeadPerShot 	= 0.004
SWEP.Primary.MaxSpread 			= 0.012

SWEP.ViewModelOffsetPos = Vector(0, 0, 2)