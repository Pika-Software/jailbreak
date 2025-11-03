AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "AKM"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.Weight					= 5
SWEP.AutoSwitchTo				= false
SWEP.AutoSwitchFrom				= false
SWEP.KillfeedIcon 				= "weapons/icons/akm.png"

if CLIENT then
	SWEP.ViewModelCustomMaterial = "material/models/tfa_cso2/v/mach_m60/v_m60"
end

SWEP.SoundTableAuto 		= {
	{
		time = 0.455810546875,
		song = {"Weapon_AK47.Clipout"},
	},
				
	{
		time = 1.650634765625,
		song = {"Weapon_AK47.Clipin"},
	},
}

SWEP.MoveSpeedMult = 0.884

SWEP.ViewModel			= Model("models/weapons/cstrike/c_rif_ak47.mdl")
SWEP.WorldModel			= Model("models/weapons/w_rif_ak47.mdl")

SWEP.IconLetter = "b"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "weapon_ak47.single" )
SWEP.Primary.Damage			= 38
SWEP.Primary.DamageMin		= 32
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 30
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_762x39"
SWEP.Primary.RPM 			= 600
SWEP.Primary.DistanceMin	= 350
SWEP.Primary.DistanceMax	= 900
SWEP.ViewPunchAnglesScale 	= 4.7
SWEP.ArmorScale = 0.85
SWEP.WeaponBaseClass = "weapon_akm"

SWEP.PenetrationMax 			= 4
SWEP.PenetrationPower 			= 64
SWEP.PenetrationDamageScale 	= 1

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = .1,
	[HITGROUP_RIGHTLEG] = .1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-7, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-.2, 0, 0),
	Angle(-.45, 0, 0),
	Angle(-.5, 0, 0),
	Angle(-.5, 0, 0),
	Angle(-.5, 0, 0),
	Angle(-.5, -0.3, 0),
	Angle(-.5, -0.3, 0),
	Angle(-.5, -0.3, 0),
	Angle(-.5, -0.3, 0),
	Angle(-.5, -0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),
	Angle(-.5, 0.3, 0),


	Angle(-0.6, -0.3, 0),
}

SWEP.Primary.AddSpeadPerShot 	= 0.004
SWEP.Primary.MaxSpread 			= 0.015

SWEP.ViewModelOffsetPos = Vector(4, 0, 2)