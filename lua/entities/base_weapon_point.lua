ENT.Base = "base_point"
ENT.Type = "point"
ENT.WeaponClass = ""

--[[---------------------------------------------------------
	Name: Initialize
	Desc: First function called. Use to set up your entity
-----------------------------------------------------------]]
function ENT:Initialize()
	local ent = ents.Create(self.WeaponClass)
	if IsValid(ent) then
		ent:SetPos(self:GetPos())
		ent:SetAngles(self:GetAngles())
		ent:Spawn()
	else 
		print("base_weapon_point error! Unknown class:", self.WeaponClass)
	end
end
