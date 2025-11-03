AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "HK UMP-45"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_smg_ump45.mdl")
SWEP.WorldModel			= Model("models/weapons/w_smg_ump45.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/ump45.png"
SWEP.SoundTableAuto = {
	{
		time = 0.72784423828125,
		song = {"Weapon_UMP45.Clipout"},
	},
			
	{
		time = 1.8112182617188,
		song = {"Weapon_UMP45.Clipin"},
	},
			
	{
		time = 2.6382446289063,
		song = {"Weapon_UMP45.Boltslap"},
	},

}

SWEP.IconLetter = "q"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_ump45.Single" )
SWEP.Primary.Damage			= 36
SWEP.Primary.DamageMin		= 25
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 25
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_11.43x23"
SWEP.Primary.RPM 			= 600
SWEP.Primary.DistanceMin	= 230
SWEP.Primary.DistanceMax	= 630
SWEP.Primary.DamageMin 		= 26
SWEP.Primary.PunchScale		= 0.028
SWEP.ArmorScale 			= 0.55
SWEP.ShellAttachment = 2

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.6

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-3, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, 0.15, 0),
	Angle(-0.5, -0.15, 0),
	Angle(-0.5, -0.15, 0),
	Angle(-0.5, -0.15, 0),
	Angle(-0.5, 0, 0),
	
}

SWEP.Primary.AddSpeadPerShot 	= 0.003
SWEP.Primary.MaxSpread 			= 0.03

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)