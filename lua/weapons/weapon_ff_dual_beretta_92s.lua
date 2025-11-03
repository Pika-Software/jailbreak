AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Dual Beretta 92s"			
SWEP.Author				= "denomito"
SWEP.Slot				= 1
SWEP.SlotPos			= 1
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 			= "duel"
SWEP.Spawnable				= true
SWEP.ViewModel			= Model("models/weapons/cstrike/c_pist_elite.mdl")
SWEP.WorldModel			= Model("models/weapons/w_pist_elite.mdl")
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/dual.png"
SWEP.SoundTableAuto = {
	{
		time = 0.036224365234375,
		song = {"Weapon_ELITE.Reloadstart"},
	},
			
	{
		time = 0.50717163085938,
		song = {"Weapon_ELITE.Clipout"},
	},
			
	{
		time = 1.4676361083984,
		song = {"Weapon_ELITE.Rclipin"},
	},
			
	{
		time = 2.3955535888672,
		song = {"Weapon_ELITE.Lclipin"},
	},
			
	{
		time = 3.2716217041016,
		song = {"Weapon_ELITE.Sliderelease"},
	},

}

SWEP.IconLetter = "s"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Primary.Sound			= Sound( "Weapon_elite.Single" )
SWEP.Primary.Damage			= 33
SWEP.Primary.DamageMin		= 26
SWEP.Primary.NumShots		= 1
SWEP.Primary.ClipSize		= 24
SWEP.Primary.DefaultClip	= SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmoExt		= SWEP.Primary.ClipSize * 6
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "ammo_9x19"
SWEP.Primary.RPM 			= 600
SWEP.Primary.PunchScale		= 0.05
-- SWEP.ResetFireShotsTime		= 0.04
SWEP.ArmorScale				= .76

SWEP.ShellModel 			= 0

SWEP.PenetrationMax 			= 2
SWEP.PenetrationPower 			= 16

SWEP.HitGroupScale	= {
	[HITGROUP_HEAD] = 1,
	[HITGROUP_LEFTLEG] = 1,
	[HITGROUP_RIGHTLEG] = 1,
}

SWEP.Primary.MaxViewPunch 		= Angle(-0.5, -5, 0)
SWEP.Primary.UsePatternPunch 	= true
SWEP.Primary.PatternPunch		= {
	Angle(-0.3, 0, 0),

}

SWEP.MoveAddSpreadAir = 0.08
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.01
SWEP.MoveAddSpreadSprinting = 0.03

SWEP.Primary.AddSpeadPerShot 	= 0.01
SWEP.Primary.MaxSpread 			= 0.01

function SWEP:GetShellAttachment() 
	return self:GetIsLeftBarrel() and "1" or "4"
end
function SWEP:PrimaryAttack()
	local ply = self:GetOwner()
	local isleft = self:GetIsLeftBarrel()
	local _, _, x, y = self:GetDir()

	dir = LocalToWorld(Vector(0, x + (isleft and -0.01 or 0.01), y), Angle(), ply:GetAimVector(), ply:GetAngles())

	self:Attack1(dir, nil, nil, nil, nil, self:GetAkimboAttackAnim())

	-- if IsFirstTimePredicted() then
		self:SetIsLeftBarrel(!isleft)
	-- end
end

SWEP.ViewModelOffsetPos = Vector(1, 0, 2)