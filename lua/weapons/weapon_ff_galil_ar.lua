AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Galil AR"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/galil.png"

SWEP.SoundTableAuto 		= {
	{
		time = 0.46922302246094,
		song = {"Weapon_Galil.ClipOut"},
	},
			
	{
		time = 1.7093048095703,
		song = {"Weapon_Galil.ClipIn"},
	},
			
	{
		time = 2.1175689697266,
		song = {"Weapon_Galil.BoltPull"},
	},

}

SWEP.MoveSpeedMult = 0.86

SWEP.ViewModel			= Model("models/weapons/cstrike/c_rif_galil.mdl")
SWEP.WorldModel			= Model("models/weapons/w_rif_galil.mdl")

SWEP.IconLetter = "v"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_galil.Single" )
SWEP.Primary.Damage			= 30
SWEP.Primary.DamageMin		= 26
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 35
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_556x45"
SWEP.Primary.RPM 			= 700
SWEP.Primary.DistanceMin	= 350
SWEP.Primary.DistanceMax	= 750
SWEP.Primary.DamageMin 		= 24
SWEP.ArmorScale 			= 0.76

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 64

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-7, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, -0.3, 0),
	Angle(-0.5, -0.3, 0),
	Angle(-0.5, -0.3, 0),
	Angle(-0.5, -0.3, 0),
	Angle(-0.5, -0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, -0.3, 0),

}

SWEP.Primary.AddSpeadPerShot 	= 0.0045
SWEP.Primary.MaxSpread 			= 0.02
SWEP.ViewModelOffsetPos = Vector(2, 0, 2)