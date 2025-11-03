AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "HK MP5A3"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_smg_mp5.mdl")
SWEP.WorldModel			= Model("models/weapons/w_smg_mp5.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/mp5a3.png"

FFCopySound("Weapon_MP5Navy.Clipout")
FFCopySound("Weapon_MP5Navy.Clipin")
FFCopySound("Weapon_MP5Navy.Slideback")

SWEP.SoundTableAuto = {
	{
			time = 0.33639526367188,
			song = {"FFWeapon_MP5Navy.Clipout"},
	},
				
	{
			time = 1.1866760253906,
			song = {"FFWeapon_MP5Navy.Clipin"},
	},
				
	{
			time = 2.2898254394531,
			song = {"FFWeapon_MP5Navy.Slideback"},
	},

}

SWEP.MuteSounds = {
	["Weapon_MP5Navy.Clipout"] = true,
	["Weapon_MP5Navy.Clipin"] = true,
	["Weapon_MP5Navy.Slideback"] = true,
}

SWEP.IconLetter = "x"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_MP5Navy.Single" )
SWEP.Primary.Damage			= 32
SWEP.Primary.DamageMin		= 23
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 30
SWEP.Primary.DefaultClip	= 120
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_9x19"
SWEP.Primary.RPM 			= 800
SWEP.Primary.DistanceMin	= 250
SWEP.Primary.DistanceMax	= 630
SWEP.Primary.DamageMin 		= 26
SWEP.Primary.PunchScale		= 0.028
SWEP.ArmorScale 			= 0.52

SWEP.KillReward 			= 700

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16
SWEP.PenetrationDamageScale 	= 0.67

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.FireModes = {
	{
		Name = "Automatic",
		Automatic = true,
		ShotCount = 1,
		Delay = 0,
	},

	{
		Name = "Burst",
		Burst = true,
		ShotCount = 2,
		Delay = 0.12,
		SpreadScale = 1.5,
		XScale = 0.8,
		XScale = 0.8,
	},
}

SWEP.Primary.MaxViewPunch 		= Angle(-3, -1, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, 0, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, -0.15, 0),
	Angle(-0.3, 0.15, 0),
	Angle(-0.3, 0.15, 0),
	Angle(-0.3, 0.15, 0),
	Angle(-0.3, 0.15, 0),
	Angle(-0.3, 0.15, 0),
	Angle(-0.3, 0, 0),
	
}

SWEP.Primary.AddSpeadPerShot 	= 0.0025
SWEP.Primary.MaxSpread 			= 0.03

function SWEP:SecondaryAttack() 
	if IsFirstTimePredicted() then
		self:ToggleFireMode()
	end

	return false
end

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)