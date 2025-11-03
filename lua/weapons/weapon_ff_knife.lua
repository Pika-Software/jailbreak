AddCSLuaFile()
SWEP.Base 				= "weapon_ff_base"
SWEP.PrintName			= "Knife"	
SWEP.DrawAmmo 			= false
SWEP.ViewModelFOV		= 60
SWEP.ViewModelFlip		= false
SWEP.CSMuzzleFlashes	= false
SWEP.NotAllowDrop 		= true
SWEP.Spawnable				= true
SWEP.Slot				= 2
SWEP.SlotPos			= 1
SWEP.IconLetter		= "j"
SWEP.Category 			= "[FF] Counter-Strike: Source Weapons"
SWEP.KillfeedIcon 				= "weapons/icons/knife.png"

SWEP.IconLetter = "j"
SWEP.KillIconAddFont = {"CSKillIcons", SWEP.IconLetter, color_white}

SWEP.Category				= "[FF] Counter-Strike: Source Weapons"

SWEP.HoldType			= "knife"

SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true

SWEP.ViewModel 				= Model("models/weapons/cstrike/c_knife_t.mdl")
SWEP.WorldModel 			= Model("models/weapons/w_knife_t.mdl")
SWEP.UseHands				= true

SWEP.Weight					= 5
SWEP.AutoSwitchTo			= false
SWEP.AutoSwitchFrom			= false
SWEP.DrawAmmo				= false
SWEP.IsMelee 				= true

SWEP.Primary.ClipSize			= -1
SWEP.Primary.Damage				= 35
SWEP.Primary.DefaultClip		= -1
SWEP.Primary.Automatic			= true
SWEP.Primary.Ammo			="none"

SWEP.KillReward 			= 1000


SWEP.Secondary.ClipSize			= -1
SWEP.Secondary.DefaultClip		= -1
SWEP.Secondary.Damage			= 100
SWEP.Secondary.Automatic		= true

SWEP.MissSound 				= Sound("Weapon_Knife.Slash")
SWEP.WallSound 				= Sound("weapons/knife/knife_hitwall1.wav")
SWEP.DeploySound 			= Sound("Weapon_Knife.Deploy")
SWEP.DeploySoundTime 		= 0

SWEP.DeployShotDelay		= .5

SWEP.KnifeAnimPrimary = ACT_VM_PRIMARYATTACK
SWEP.KnifeAnimSecondary = ACT_VM_SECONDARYATTACK

SWEP.KillfeedIcon 				= "weapons/icons/knife.png"

function SWEP:KnifeAttack(damage, secondary) 
	if hook.Run("FFWeaponDoFire", self) == false then
		return false
	end

	-- print(self:GetSequenceActivityName(self:LookupSequence("huntknife_stab")))		

	self:GetOwner():SetAnimation( PLAYER_ATTACK1 ) 
	self.Weapon:EmitSound( self.MissSound )

 	self.Weapon:SetNextPrimaryFire( CurTime() + 0.5 )
	self.Weapon:SetNextSecondaryFire( CurTime() + 1 )

	if not IsValid(self:GetOwner()) then return end

	self:GetOwner():LagCompensation(true)

	local spos = self:GetOwner():GetShootPos()
	local sdest = spos + (self:GetOwner():GetAimVector() * 70)

	local kmins = Vector(1,1,1) * -10
	local kmaxs = Vector(1,1,1) * 10

	local tr = util.TraceHull({start=spos, endpos=sdest, filter=self:GetOwner(), mask=MASK_SHOT_HULL, mins=kmins, maxs=kmaxs})

	if not IsValid(tr.Entity) then
		tr = util.TraceLine({start=spos, endpos=sdest, filter=self:GetOwner(), mask=MASK_SHOT_HULL})
	end

	local hitEnt = tr.Entity


	if self.KnifeAnimHit then
		if tr.HitWorld then
			self.Weapon:SendWeaponAnim( !secondary and self.KnifeAnimPrimary or self.KnifeAnimHit )
		else 
			self.Weapon:SendWeaponAnim( !secondary and self.KnifeAnimPrimary or self.KnifeAnimSecondary )
		end
	else
		self.Weapon:SendWeaponAnim( !secondary and self.KnifeAnimPrimary or self.KnifeAnimSecondary )
	end

	if IsValid(hitEnt) then
		local edata = EffectData()
		edata:SetStart(spos)
		edata:SetOrigin(tr.HitPos)
		edata:SetNormal(tr.Normal)
		edata:SetEntity(hitEnt)
		
		if hitEnt:IsPlayer() or hitEnt:GetClass() == "prop_ragdoll" or hitEnt:IsNPC() then
			util.Effect("BloodImpact", edata)
		end

		self.Weapon:EmitSound( self.WallSound )		
		util.Decal("ManhackCut", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)  	

		if SERVER then
			damage = damage or 35

			if hitEnt:IsPlayer() then
				local angle_ply = hitEnt:GetAngles().y - (self:GetOwner():GetPos() - hitEnt:GetPos()):Angle().y
			    angle_ply = math.abs(math.NormalizeAngle(angle_ply))

			    if angle_ply > 130 then
			    	damage = (damage) * 2
			    end
			end

			local oldvel = hitEnt:GetVelocity()
			
		    local dmg = DamageInfo()
		    dmg:SetDamage(damage)
		    dmg:SetAttacker(self:GetOwner())
		    dmg:SetInflictor(self.Weapon or self)
		    dmg:SetDamageForce(self:GetOwner():GetAimVector() * 1)
		    dmg:SetDamageType(DMG_SLASH)
		    dmg:SetDamagePosition(tr.HitPos)

		    local newvel = hitEnt:GetVelocity()
			hitEnt:SetVelocity( oldvel - newvel )

		    hitEnt:DispatchTraceAttack(dmg, spos + (self:GetOwner():GetAimVector() * 3), sdest)


		end

	    if hitEnt:IsPlayer() or hitEnt:GetClass() == "prop_ragdoll" or hitEnt:IsNPC() then
   	 		self.Weapon:EmitSound( "Weapon_Knife.Hit" ) 
   	 	else 
   	 		util.Decal("ManhackCut", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)     
   	 	end
   	else
   		if tr.HitWorld then
			self.Weapon:EmitSound( self.WallSound )	
			util.Decal("ManhackCut", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)         	
		end
	end		
	

   self:GetOwner():LagCompensation(false)
end

function SWEP:PrimaryAttack()
	self:KnifeAttack(35)
end

function SWEP:SecondaryAttack()
	self:KnifeAttack(60, true)
end
