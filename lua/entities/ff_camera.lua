AddCSLuaFile()
ENT.Type = "anim"
ENT.PrintName = "Camera"
ENT.Author = "Denomito"
ENT.Spawnable = false
ENT.Model = "models/dav0r/camera.mdl"

function ENT:SetupDataTables() 
	self:NetworkVar("Int", 0, "TeamOwn")
	self:SetTeamOwn(-1)
end

if CLIENT then
	function ENT:Draw()
		local dev = GetConVar("developer")

		if dev:GetInt() >= 2 and LocalPlayer():IsSuperAdmin() then 
			self:DrawModel()
		end	
	end
end

if SERVER then
	function ENT:Initialize()
	    if self.Model then
	        self:SetModel(self.Model)
	    end
	
	    self:SetMoveType(MOVETYPE_FLY)
	    self:SetSolid(SOLID_VPHYSICS)
	    self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
	    self:DrawShadow(false)

	    self:SetTeamOwn(-1)
	end
end