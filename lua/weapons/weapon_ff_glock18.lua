AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Glock 18"			
SWEP.Author				= "denomito"
SWEP.Slot				= 1
SWEP.SlotPos			= 1
SWEP.HoldType 			= "pistol"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_pist_glock18.mdl")
SWEP.WorldModel			= Model("models/weapons/w_pist_glock18.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.AutoSwitchTo				= false
SWEP.AutoSwitchFrom			= false
SWEP.KillfeedIcon 				= "weapons/icons/glock18.png"
SWEP.KillfeedIconW = 1
SWEP.KillfeedIconH = 1

SWEP.IconLetter = "c"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.FireModes = {
	{
		Name = "Single",
		Automatic = false,
		ShotCount = 1,
		Delay = 0,
	},
	{
		Name = "Burst",
		Burst = true,
		ShotCount = 3,
		Delay = 0.03,
		SpreadScale = 3,
		XScale = 1,
		LockTime = .6,
		XScale = 1,
	},
}

SWEP.SoundTableAuto = {
	{
		time = 0.043716430664063,
		song = {"Weapon_Glock.Slideback"},
	},
			
	{
		time = 0.44476318359375,
		song = {"Weapon_Glock.Clipout"},
	},
			
	{
		time = 1.1295928955078,
		song = {"Weapon_Glock.Clipin"},
	},
			
	{
		time = 1.8701782226563,
		song = {"Weapon_Glock.Sliderelease"},
	},

}


SWEP.Primary.Sound			= Sound( "Weapon_Glock.Single" )
SWEP.Primary.Damage			= 30
SWEP.Primary.DamageMin		= 24
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 18
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_9x19"
SWEP.Primary.RPM 			= 570
SWEP.Primary.PunchScale			= 0.04
SWEP.ArmorScale 			= .85

SWEP.KillReward 			= 500

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 400
SWEP.PenetrationDamageScale 	= 1

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 14
SWEP.PenetrationDamageScale 	= 0.5

SWEP.ShellModel 			= 0

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-0.2, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.15, 0, 0),
}

SWEP.MoveAddSpreadAir = 0.08
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.016
SWEP.MoveAddSpreadSprinting = 0.03

SWEP.Primary.AddSpeadPerShot 	= 0.003
SWEP.Primary.MaxSpread 			= 0.02

function SWEP:SecondaryAttack() 
	if IsFirstTimePredicted() then
		self:ToggleFireMode()
	end

	return false
end

SWEP.ViewModelOffsetPos = Vector(2, 0, 2)