AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "SG-550"			
SWEP.Author				= "denomito"
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "ar2"
SWEP.Spawnable				= true
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/sg550.png"
SWEP.SoundTableAuto 		= {
	{
		time = 0.97787475585938,
		song = {"Weapon_SG550.Clipout"},
	},
			
	{
		time = 1.832275390625,
		song = {"Weapon_SG550.Clipin"},
	},
			
	{
		time = 3.1271667480469,
		song = {"Weapon_SG550.Boltpull"},
	},

}

SWEP.MoveSpeedMult = 0.94

SWEP.ViewModel			= Model("models/weapons/cstrike/c_snip_sg550.mdl")
SWEP.WorldModel			= Model("models/weapons/w_snip_sg550.mdl")

SWEP.IconLetter = "o"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound("Weapon_SG550.Single")
SWEP.Primary.Damage			= 52
SWEP.Primary.DamageMin			= 36
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 20
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 3
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 5
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "ammo_556x45"
SWEP.Primary.RPM 			= 250
SWEP.Primary.DistanceMin	= 400
SWEP.Primary.DistanceMax	= 800
SWEP.ArmorScale 			= 0.9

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
SWEP.Secondary.ZoomUnZoomOnAttack = false
SWEP.Secondary.SoundZoom = Sound("Default.Zoom")
SWEP.Secondary.SpeadNoZoom = 0.03

-- SWEP.ResetFireShotsTime			= 0.4
SWEP.MoveAddSpreadWalk 			= 0.065
SWEP.MoveAddSpreadAir 			= 0.065

SWEP.PenetrationMax 			= 3
SWEP.PenetrationPower 			= 128

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-1, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.5, 0, 0),
}

SWEP.Primary.AddSpeadPerShot 	= 0.0042
SWEP.Primary.MaxSpread 			= 0.01

function SWEP:SecondaryAttack() 
	self:ToggleScope() 

	self:SetNextSecondaryFire(CurTime() + 0.2)

	self:EmitSound(self.Secondary.SoundZoom)
	return false
end

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)