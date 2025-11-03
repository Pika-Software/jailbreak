AddCSLuaFile()
ENT.Type = "anim"
ENT.PrintName = "Defuse kit"
ENT.Author = "Denomito"
ENT.Spawnable = false
ENT.Model = "models/weapons/w_defuser.mdl"
ENT.FindRadius = 30
ENT.SoundPickup = Sound("items/ammopickup.wav")


if CLIENT then
	function ENT:Draw()
		self:DrawModel()
	end
end


if SERVER then
	function ENT:Initialize()
	    if self.Model then
	        self:SetModel(self.Model)
	    end
	
	    self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_VPHYSICS )
		self:AddSolidFlags( FSOLID_TRIGGER )
		self:SetCollisionGroup( COLLISION_GROUP_WEAPON )
		self:UseTriggerBounds( true, 24 )

	    self:PhysWake()
	end

	function ENT:Use(ply) 
		if hook.Run("DoPickupDefuseKit", self, ply) != false and !ply:GetNWBool("DefuseKit", false) then
			ply:SetNWBool("DefuseKit", true)

			local rp = RecipientFilter()
			rp:AddPlayer(ply)

			ply:EmitSound(self.SoundPickup, 50, nil, .5, nil, nil, nil, rp)
			self:Remove()
			ply:PrintMessage(HUD_PRINTCENTER, "#YouPickupDefuseKit")
		end
	end 

	function ENT:Touch(ent) 
		if IsValid(ent) and ent:IsPlayer() then
			self:Use(ent)
		end
	end

	hook.Add("DoDefuseKitPickup", "NoPickupBomber", function(ply) 
		if ply.GetTeam and !ply:GetTeam().IsDufuser then
			return true
		end
	end)

	local function removedefuse(ply)
		ply:SetNWBool("DefuseKit", false)
	end

	hook.Add("PostPlayerDeath", "DefuseKit", removedefuse)
	hook.Add("PostChangeTeam", "DefuseKit", removedefuse)

	local vec_up = Vector( 0, 0, 32768 )
	hook.Add("DoPlayerDeath", "DropDefuse", function(ply) 
		if ply:GetNWBool("DefuseKit", false) then
			local filter_tbl = {}

			for _, v in player.Iterator() do 
				table.insert(filter_tbl, v)
			end

			local trace = { }
			trace.start = ply:GetPos()
			trace.endpos = trace.start - vec_up
			trace.mask = MASK_ALL
			trace.filter = filter_tbl

			local tr = util.TraceLine( trace )

			local ent = ents.Create("ff_defusekit")
			ent:SetPos(ply:WorldSpaceCenter())
			ent:SetAngles(Angle(0, 0, 0))
			ent:Spawn()

			ply:SetNWBool("DefuseKit", false)
		end
	end)
end