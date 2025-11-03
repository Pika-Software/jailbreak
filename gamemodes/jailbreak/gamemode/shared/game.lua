local ENTITY, PLAYER = ENTITY, PLAYER
local Jailbreak = Jailbreak
local GM = GM
local GetClass, GetTable, WaterLevel, IsOnGround, IsValid, GetNW2Bool, IsFlagSet = ENTITY.GetClass, ENTITY.GetTable, ENTITY.WaterLevel, ENTITY.IsOnGround, ENTITY.IsValid, ENTITY.GetNW2Bool, ENTITY.IsFlagSet
local Length = VECTOR.Length
local Alive = PLAYER.Alive
local CLIENT = CLIENT
local Run = hook.Run
local TEAM_GUARD = TEAM_GUARD
local TEAM_PRISONER = TEAM_PRISONER

do
	local IsRoundPreparing, GuardsFriendlyFire = Jailbreak.IsRoundPreparing, Jailbreak.GuardsFriendlyFire
	local HasGodMode = PLAYER.HasGodMode
	GM.CanPlayerTakeDamage = function(self, ply, damageInfo, teamID)
		if HasGodMode(ply) or not Alive(ply) then
			return false
		end

		local attacker = damageInfo:GetAttacker()
		if not (IsValid(attacker) and attacker:IsPlayer()) then
			return true
		end

		if attacker == ply then
			return true
		end

		if IsRoundPreparing() then
			return false
		end

		if teamID == TEAM_GUARD and teamID == attacker:Team() then
			return false
		end

		if teamID == TEAM_PRISONER and teamID == attacker:Team() then
			return false
		end

		return true
	end
end
do
	local SetPlaybackRate = ENTITY.SetPlaybackRate
	GM.UpdateAnimation = function(self, ply, velocity, maxSeqGroundSpeed)
		local speed = Length(velocity)
		local rate = 1.0
		if GetTable(ply).m_bWasNoclipping or GetNW2Bool(ply, "in-flight") then
			rate = speed < 32 and 0.25 or 0
		elseif WaterLevel(ply) > 1 then
			rate = 0.5
		else
			if speed > 0.2 then
				rate = speed / maxSeqGroundSpeed
			end
			if rate > 2 then
				rate = 2
			end
			if WaterLevel(ply) >= 2 then
				if rate < 0.5 then
					rate = 0.5
				end
			elseif not IsOnGround(ply) and speed >= 1000 then
				rate = 0.1
			end
		end
		SetPlaybackRate(ply, rate)
		if CLIENT and not ply:IsBot() then
			if not ply:IsLocalPlayer() then
				Run("PerformPlayerVoice", ply)
			end
			if Alive(ply) then
				Run("MouthMoveAnimation", ply)
				return Run("GrabEarAnimation", ply)
			end
		end
	end
end
GM.ShouldCollide = function(self, entity, ply)
	if not (ply:IsPlayer() and Alive(ply)) then
		return
	end
	if GetClass(entity) == "func_respawnroomvisualizer" and not entity:IsDisabled() then
		return ply:Team() ~= entity:Team()
	end
end
do
	local PlayerSlowWalkSpeed = Jailbreak.PlayerSlowWalkSpeed
	GM.PlayerFootstep = function(self, ply, pos, foot, soundPath, volume, recipientFilter)
		if IsFlagSet(ply, 4) or Length(ply:GetVelocity()) < 100 then
			return true
		end
	end
end
do
	local HITGROUP_HEAD = HITGROUP_HEAD
	local hitGroups = {
		[HITGROUP_GENERIC] = 1,
		[HITGROUP_HEAD] = 1.5,
		[HITGROUP_CHEST] = 1,
		[HITGROUP_STOMACH] = 1,
		[HITGROUP_LEFTARM] = 1,
		[HITGROUP_RIGHTARM] = 1,
		[HITGROUP_LEFTLEG] = 1,
		[HITGROUP_RIGHTLEG] = 1,
		[HITGROUP_GEAR] = 1
	}
	local jb_instant_kill_on_headshot = nil
	do
		local FCVAR_FLAGS = bit.bor(FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED)
		local CreateConVar = CreateConVar
		local AddChangeCallback = cvars.AddChangeCallback
		local tostring = tostring
		local tonumber = tonumber
		jb_instant_kill_on_headshot = CreateConVar("jb_instant_kill_on_headshot", "0", FCVAR_FLAGS, "If true, players will always be instantly killed on headshots.", 0, 1)
		for index, default in pairs(hitGroups) do
			local conVarName = "jb_hitgroup" .. index .. "_scale"
			hitGroups[index] = CreateConVar(conVarName, tostring(default), FCVAR_FLAGS, "https://wiki.facepunch.com/gmod/Enums/HITGROUP", 0, 1000):GetFloat()
			AddChangeCallback(conVarName, function(_, __, str)
				hitGroups[index] = tonumber(str) or 0
			end, "Jailbreak::HitGroups")
		end
	end
	do
		local isnumber = isnumber
		local damageScale = 0
		GM.ScaleHitGroupDamage = function(self, hitGroup, damageInfo)
			damageScale = hitGroups[hitGroup]
			if isnumber(damageScale) then
				return damageInfo:ScaleDamage(damageScale)
			end
		end
	end
	GM.ScalePlayerDamage = function(self, ply, hitGroup, damageInfo)
		if hitGroup == HITGROUP_HEAD and jb_instant_kill_on_headshot:GetBool() then
			damageInfo:SetDamage(ply:Health() + 1)
		else
			Run("ScaleHitGroupDamage", hitGroup, damageInfo)
		end
		if CLIENT and Run("CanPlayerTakeDamage", ply, damageInfo, ply:Team()) ~= true then
			return true
		end
	end
end
do
	local sv_cheats, host_timescale = GetConVar("sv_cheats"), GetConVar("host_timescale")
	local GetDemoPlaybackTimeScale = engine.GetDemoPlaybackTimeScale
	local GetTimeScale = game.GetTimeScale
	local Clamp = math.Clamp
	GM.EntityEmitSound = function(self, data)
		local pitch = data.Pitch
		local timeScale = GetTimeScale()
		if timeScale ~= 1 then
			pitch = pitch * timeScale
		end
		timeScale = sv_cheats:GetBool() and host_timescale:GetFloat() or 1
		if timeScale ~= 1 then
			pitch = pitch * timeScale
		end
		local entity = data.Entity
		if IsValid(entity) then
			if entity:IsPlayer() then
				local result = Run("PlayerEmitSound", entity, data)
				if result ~= nil then
					return result
				end
			else
				local result = Run("ValidEntityEmitSound", entity, data)
				if result ~= nil then
					return result
				end
			end
		elseif entity:IsWorld() then
			local result = Run("WorldEmitSound", entity, data)
			if result ~= nil then
				return result
			end
		end
		if pitch ~= data.Pitch then
			data.Pitch = Clamp(pitch, 0, 255)
			return true
		end
		if CLIENT then
			timeScale = GetDemoPlaybackTimeScale()
			if timeScale ~= 1 then
				data.Pitch = Clamp(data.Pitch * timeScale, 0, 255)
				return true
			end
		end
	end
end

hook.Add("InitPostEntity", "SetCrowbarDamageAfterMapLoad", function()
    RunConsoleCommand("sk_plr_dmg_crowbar", "25")
end)