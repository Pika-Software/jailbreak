AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Famas F1"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/famas_f1.png"

SWEP.SoundTableAuto 		= {
	{
		time = 0.56864929199219,
		song = {"Weapon_FAMAS.Clipout"},
	},
			
	{
		time = 1.5261993408203,
		song = {"Weapon_FAMAS.Clipin"},
	},
			
	{
		time = 2.402587890625,
		song = {"Weapon_FAMAS.Forearm"},
	},

}

SWEP.MoveSpeedMult = 0.88

SWEP.ViewModel			= Model("models/weapons/cstrike/c_rif_famas.mdl")
SWEP.WorldModel			= Model("models/weapons/w_rif_famas.mdl")

SWEP.IconLetter = "t"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_famas.Single" )
SWEP.Primary.Damage			= 28
SWEP.Primary.DamageMin		= 24
SWEP.ArmorScale 			= 0.74
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 25
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_556x45"
SWEP.Primary.RPM 			= 850
SWEP.Primary.ResetShotsScaleBurst 	= 4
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
		ShotCount = 3,
		Delay = 0.05,
		SpreadScale = 1.1,
		RPMScale = 0.1,
		XScale = 0.72,
		YScale = 0.72,
		LockTime = .4,
	},
}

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
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, .3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, -.3, 0),
	Angle(-0.5, .3, 0),

}

SWEP.Primary.AddSpeadPerShot 	= 0.005
SWEP.Primary.MaxSpread 			= 0.019


function SWEP:SecondaryAttack() 
	if IsFirstTimePredicted() then
		self:ToggleFireMode()
	end

	return false
end

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)