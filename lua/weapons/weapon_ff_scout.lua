AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Steyer Scout"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/scout.png"
SWEP.SoundTableAuto 		= {
	{
		time = 0.45932006835938,
		song = {"Weapon_Scout.Clipout"},
	},
			
	{
		time = 1.2628784179688,
		song = {"Weapon_Scout.Clipin"},
	},
			
	{
		time = 1.76025390625,
		song = {"Weapon_Scout.Bolt"},
	},
}

SWEP.MoveSpeedMult = 1.04
SWEP.DelayShellDrop = 0.5
SWEP.ShellAttachment = "2"

SWEP.ViewModel			= Model("models/weapons/cstrike/c_snip_scout.mdl")
SWEP.WorldModel			= Model("models/weapons/w_snip_scout.mdl")

SWEP.IconLetter = "n"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound("Weapon_SCOUT.Single")
SWEP.Primary.Damage			= 65
SWEP.Primary.DamageMin		= 65
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 10
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 3
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_9.55x60"
SWEP.Primary.RPM 			= 52
SWEP.Primary.DistanceMin	= 400
SWEP.Primary.DistanceMax	= 800
SWEP.Primary.DamageMin 		= 52
SWEP.Primary.PunchScale = 0
SWEP.Primary.ImpactSounds	= {
	Sound("weapons/ricochet/crack1.wav"),
	Sound("weapons/ricochet/crack2.wav"),
	Sound("weapons/ricochet/crack3.wav"),
}
SWEP.ArmorScale 			= 1

SWEP.Secondary.ZoomNoCrosshair = true
SWEP.Secondary.ZoomNoDrawViewModel = true
SWEP.Secondary.ZoomDrawLines = true
if CLIENT then
	SWEP.Secondary.ScopeMaterial = surface.GetTextureID("sprites/scope")
	SWEP.Secondary.ScopeWScale = 1.2
	SWEP.Secondary.ScopeHScale = 1
	SWEP.Secondary.ScopeColor = color_black
end
SWEP.Secondary.ZoomMaxState = 2
SWEP.Secondary.ZoomTime 	= 0
SWEP.Secondary.ZoomUnZoomOnAttack = true
SWEP.Secondary.SpeadNoZoom = 0.04
SWEP.Secondary.SoundZoom = Sound("Default.Zoom")

SWEP.MoveAddSpreadWalk 			= 0.065
SWEP.MoveAddSpreadAir 			= 0.065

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

SWEP.Primary.UsePatternSpread 	= true
SWEP.Primary.PatternSpread	= {
	0,
}

SWEP.Primary.AddSpeadPerShot 	= 0
SWEP.Primary.MaxSpread 			= 0

function SWEP:SecondaryAttack() 
	self:ToggleScope() 

	self:SetNextSecondaryFire(CurTime() + 0.2)

	self:EmitSound(self.Secondary.SoundZoom)
	return false
end