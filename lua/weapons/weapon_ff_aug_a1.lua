AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "AUG A1"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/aug_a1.png"

SWEP.SoundTableAuto 		= {
	{
		time = 0.31101989746094,
		song = {"Weapon_AUG.Boltpull"},
	},
			
	{
		time = 1.453498840332,
		song = {"Weapon_AUG.Clipout"},
	},
			
	{
		time = 2.5479202270508,
		song = {"Weapon_AUG.Clipin"},
	},
			
	{
		time = 3.231330871582,
		song = {"Weapon_AUG.Boltslap"},
	},

}

SWEP.MoveSpeedMult = 0.884

SWEP.ViewModel			= Model("models/weapons/cstrike/c_rif_aug.mdl")
SWEP.WorldModel			= Model("models/weapons/w_rif_aug.mdl")

SWEP.IconLetter = "e"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "weapon_aug.Single" )
SWEP.Primary.Damage			= 32
SWEP.Primary.DamageMin 		= 28
SWEP.ArmorScale 			= 0.82
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 30
SWEP.Primary.DefaultClip	= 120
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_556x45"
SWEP.Primary.RPM 			= 700
SWEP.Primary.DistanceMin	= 400
SWEP.Primary.DistanceMax	= 1200

SWEP.Secondary.ZoomNoCrosshair = false
SWEP.Secondary.ZoomNoDrawViewModel = false
SWEP.Secondary.Zoom = {0.8}


SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-5, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, -0.2, 0),
	Angle(-0.5, -0.2, 0),
	Angle(-0.5, -0.2, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0.3, 0),
	Angle(-0.5, 0, 0),
}

SWEP.Primary.AddSpeadPerShot 	= 0.004
SWEP.Primary.MaxSpread 			= 0.018

SWEP.Secondary.ZoomRPMScale = 1.6

function SWEP:SecondaryAttack() 
	self:ToggleScope() 
	return false
end

SWEP.ViewModelOffsetPos = Vector(2, 0, 1)