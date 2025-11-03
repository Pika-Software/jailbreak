AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "AWM"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.Weight 			= 5
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/awm.png"

SWEP.SoundTableAutoAuto 		= {
	{
		time = 0.89111328125,
		song = {"Weapon_AWP.Clipout"},
	},
				
	{
		time = 1.6961669921875,
		song = {"Weapon_AWP.Clipin"},
	},
				
	{
		time = 2.9976806640625,
		song = {"Weapon_AWP.Bolt"},
	},
}


SWEP.MoveSpeedMult = 0.84
SWEP.DelayShellDrop = 0.8
SWEP.ShellAttachment = "2"

SWEP.ViewModel			= Model("models/weapons/cstrike/c_snip_awp.mdl")
SWEP.WorldModel			= Model("models/weapons/w_snip_awp.mdl")

SWEP.IconLetter = "r"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound("Weapon_awp.Single")
SWEP.Primary.Damage			= 150
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 10
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 3
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 5
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_8.6x70"
SWEP.Primary.RPM 			= 40
SWEP.Primary.DistanceMin	= 400
SWEP.Primary.DistanceMax	= 800
SWEP.Primary.DamageMin 		= 120
SWEP.Primary.PunchScale = 0
SWEP.Primary.ImpactSounds	= {
	Sound("weapons/ricochet/crack1.wav"),
	Sound("weapons/ricochet/crack2.wav"),
	Sound("weapons/ricochet/crack3.wav"),
}

SWEP.ArmorScale 			= 0.9

SWEP.Secondary.ZoomNoCrosshair = true
SWEP.Secondary.ZoomNoDrawViewModel = true
SWEP.Secondary.ZoomDrawLines = true
if CLIENT then
	SWEP.Secondary.ScopeMaterial = surface.GetTextureID("/sprites/scope")
	SWEP.Secondary.ScopeWScale = 1.2
	SWEP.Secondary.ScopeHScale = 1
	SWEP.Secondary.ScopeColor = color_black
end
SWEP.Secondary.ZoomMaxState = 2
SWEP.Secondary.ZoomTime 	= 0
SWEP.Secondary.ZoomUnZoomOnAttack = true
SWEP.Secondary.SpeadNoZoom = 0.08
SWEP.Secondary.SoundZoom = Sound("Default.Zoom")

SWEP.MoveAddSpreadWalk 			= 0.13
SWEP.MoveAddSpreadAir 			= 0.13

SWEP.PenetrationMax 			= 4
SWEP.PenetrationPower 			= 164

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-7, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.5, 0, 0),
}

SWEP.Primary.AddSpeadPerShot 	= 0
SWEP.Primary.MaxSpread 			= 0

SWEP.Primary.AddSpeadPerShot 	= 0

function SWEP:SecondaryAttack() 
	self:ToggleScope() 

	self:SetNextSecondaryFire(CurTime() + 0.2)

	self:EmitSound(self.Secondary.SoundZoom)
	return false
end