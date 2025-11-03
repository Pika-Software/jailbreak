ENT.Type 			= "anim"
ENT.Base 			= "base_anim"
ENT.PrintName		= "LAW Rocket"
ENT.Category		= "None"

ENT.Spawnable		= false
ENT.AdminSpawnable	= false

ENT.Model = Model("models/weapons/tfa_cscz/w_lawrocket.mdl")
ENT.MyModelScale = 1
ENT.Damage = 62

ENT.IsFragGrenade = true
ENT.DistanceMax = 200

if CLIENT then
	killicon.Add("cscz_lawrocket", "vgui/killicons/weapon_ff_law", color_white)
end

if killfeed then
	killfeed.AddIcon("cscz_lawrocket", Material("weapons/icons/law.png", "smooth mips noclamp"), 1, 1)
end

PrecacheParticleSystem("rocket_smoke_trail")
PrecacheParticleSystem("Explosion")
PrecacheParticleSystem("rpg7_smoke_full")
PrecacheParticleSystem("rpg7_muzzle_full")
	
if SERVER then

	AddCSLuaFile()

	function ENT:Initialize()
		self.ParticleTime = 0
		
		self:SetModel(self.Model)	
		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetMoveType(MOVETYPE_VPHYSICS)
		self:SetSolid(SOLID_VPHYSICS)
		self:DrawShadow(true)
		self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
		self:SetHealth(1)
        local phys = self:GetPhysicsObject()
		if IsValid(phys) then
			phys:Wake()
			phys:SetMass(1)
			phys:EnableDrag(false)
			phys:EnableGravity(false)
			phys:SetBuoyancyRatio(0)
		end
		
		local phys = self:GetPhysicsObject()
		
		if (phys:IsValid()) then
			phys:Wake()
		end

		timer.Simple(0, function() 
			if IsValid(self) then
				ParticleEffectAttach("rocket_smoke_trail",PATTACH_ABSORIGIN_FOLLOW, self, 0)
			end
		end)
		-- ParticleEffectAttach("rocket_smoke_trail", PATTACH_ABSORIGIN_FOLLOW, self, 1)
	end

	function ENT:PhysicsCollide(data, physobj)
		if !self.Exploded and IsValid(self) and SERVER then
			local owent = self:GetOwner() or self
			local dmginfo = DamageInfo()
			dmginfo:SetAttacker(owent)
			dmginfo:SetInflictor(self)
			dmginfo:SetDamage(90)
			dmginfo:SetDamageType(DMG_BLAST)
			util.BlastDamageInfo(dmginfo, self:GetPos(), self.DistanceMax)

			local effectdata = EffectData()
			effectdata:SetOrigin(self.Entity:GetPos())
			util.Effect("Explosion", effectdata)

			local ent = data.HitEntity 

			if IsValid(ent) then
				local dmginfo = DamageInfo()
				dmginfo:SetAttacker(self:GetOwner())
				dmginfo:SetInflictor(self)
				dmginfo:SetDamageType(DMG_DIRECT)
				dmginfo:SetDamage(65)

				ent:TakeDamageInfo(dmginfo)
			end

			self.Exploded = true
			self:Remove()
		end
	end

	function ENT:Think() 
		if CLIENT then
			self.ParticleTime = self.ParticleTime or 0
			local pos, CT = self:GetPos(), CurTime()
			local ang, forward = self:GetAngles(), self:GetForward()
			if CT > self.ParticleTime then
				ParticleEffect("rpg7_smoke_full", pos - forward * 7, ang, nil)
				ParticleEffect("rpg7_muzzle_full", pos - forward * 5, ang, nil)
				self.ParticleTime = CT + FrameTime() * 2
			end
		end					
	end
end

if CLIENT then	
	function ENT:Draw()
		self:DrawModel()
	end
end