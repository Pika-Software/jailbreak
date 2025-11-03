local GM = GM
GM.Name = "Jailbreak"
GM.Author = "Unknown Developer"
GM.TeamBased = true
local Jailbreak = Jailbreak or { }
_G.Jailbreak = Jailbreak
local TEAM_GUARD = 1
local TEAM_PRISONER = 2
local TEAM_SPECTATOR = 1002
_G.TEAM_GUARD = TEAM_GUARD
_G.TEAM_PRISONER = TEAM_PRISONER
_G.TEAM_SPECTATOR = TEAM_SPECTATOR
ROUND_WAITING_PLAYERS = 0
ROUND_PREPARING = 1
ROUND_RUNNING = 2
ROUND_FINISHED = 3
CHAT_TEXT = 0
CHAT_CONNECT = 1
CHAT_DISCONNECT = 2
CHAT_CONNECTED = 3
CHAT_NAMECHANGE = 4
CHAT_SERVERMESSAGE = 5
CHAT_CUSTOM = 6
CHAT_LOOC = 7
CHAT_OOC = 8
CHAT_EMOTION = 9
CHAT_WHISPER = 10
CHAT_ACHIEVEMENT = 11
PICKUP_OTHER = 0
PICKUP_WEAPON = 1
PICKUP_AMMO = 2
PICKUP_HEALTH = 3
PICKUP_ARMOR = 4
do
	CTAKE_DAMAGE_INFO = FindMetaTable("CTakeDamageInfo")
	IMATERIAL = FindMetaTable("IMaterial")
	CMOVEDATA = FindMetaTable("CMoveData")
	CUSERCMD = FindMetaTable("CUserCmd")
	PANEL_META = FindMetaTable("Panel")
	ENTITY = FindMetaTable("Entity")
	PLAYER = FindMetaTable("Player")
	WEAPON = FindMetaTable("Weapon")
	VECTOR = FindMetaTable("Vector")
	ANGLE = FindMetaTable("Angle")
end
local Colors
do
	local Color = Color
	Colors = {
		butterfly_bush = Color(112, 86, 154),
		vivid_orange = Color(255, 200, 50),
		spectators = Color(220, 220, 220),
		dark_white = Color(200, 200, 200),
		light_grey = Color(180, 180, 180),
		turquoise = Color(64, 224, 208),
		asparagus = Color(128, 154, 86),
		prisoners = Color(255, 89, 50),
		au_chico = Color(154, 98, 86),
		dark_grey = Color(33, 33, 33),
		horizon = Color(86, 142, 154),
		guards = Color(50, 185, 255),
		pink = Color(225, 50, 100),
		blue = Color(0, 190, 255),
		grey = Color(50, 50, 50),
		red = Color(255, 50, 50),
		black = Color(0, 0, 0),
		white = color_white
	}
	Jailbreak.Colors = Colors
end
Jailbreak.DefaultPlayerColor = Vector(0.25, 0.35, 0.4)
Jailbreak.Teams = {
	[TEAM_PRISONER] = true,
	[TEAM_GUARD] = true
}
do
	local FCVAR_SHARED = bit.bor(FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED, FCVAR_DONTRECORD)
	local CreateConVar = CreateConVar
	Jailbreak.PlayerSpawnTime = CreateConVar("jb_player_spawn_time", "1.5", FCVAR_SHARED, "Time to spawn a player in seconds.", 0, 300)
	Jailbreak.AllowCustomPlayerModels = CreateConVar("jb_allow_custom_player_models", "0", FCVAR_SHARED, "Allow custom player models.", 0, 1)
	Jailbreak.GuardsDiff = CreateConVar("jb_guards_diff", "4", FCVAR_SHARED, "Number of prisoners per guard.", 0, 1000)
	Jailbreak.AllowJoinToGuards = CreateConVar("jb_allow_join_to_guards", "1", FCVAR_SHARED, "If enabled, players can join as guards.", 0, 1)
	Jailbreak.VoiceFlexLess = CreateConVar("jb_voice_flex_less", "10", FCVAR_SHARED, "Flex less animations mode.", 0, 10)
	Jailbreak.VoiceForceFlexLess = CreateConVar("jb_voice_force_flex_less", "0", FCVAR_SHARED, "Forces flex less animations for all playermodels.", 0, 1)
	Jailbreak.StatusIcons = CreateConVar("jb_status_icons", "1", FCVAR_SHARED, "Show voice/chat icons on players.", 0, 1)
	Jailbreak.DeathNotice = CreateConVar("jb_death_notice", "1", FCVAR_SHARED, "Draw death notice.", 0, 1)
	Jailbreak.TargetID = CreateConVar("jb_targetid", "1", FCVAR_SHARED, "Draw target id.", 0, 1)
	Jailbreak.Markers = CreateConVar("jb_markers", "1", FCVAR_SHARED, "Allow players use markers.", 0, 1)
	Jailbreak.MarkersCount = CreateConVar("jb_markers_count", "3", FCVAR_SHARED, "Marker counts from marker lifetime.", 0, 100)
	Jailbreak.BuyZones = CreateConVar("jb_buy_zones", "0", FCVAR_SHARED, "Makes the purchase of items possible only in the buy zone.", 0, 1)
end
do
	Jailbreak.Developer = cvars.Number("developer", 0) > 2
	cvars.AddChangeCallback("developer", function(_, __, value)
		Jailbreak.Developer = (tonumber(value) or 0) > 2
	end, "Jailbreak::Developer")
end
local GuardMaleModels = {
	"models/player/gasmask.mdl",
	"models/player/riot.mdl",
	"models/player/swat.mdl",
	"models/player/urban.mdl"
}
local GuardFemaleModels = {
	"models/player/police_fem.mdl"
}
do
	local SetUp, SetSpawnPoint
	do
		local _obj_0 = team
		SetUp, SetSpawnPoint = _obj_0.SetUp, _obj_0.SetSpawnPoint
	end
	GM.CreateTeams = function(self)
		SetUp(TEAM_PRISONER, "#jb.team." .. TEAM_PRISONER, Colors.prisoners, true)
		SetSpawnPoint(TEAM_PRISONER, {
			"info_player_zombiemaster",
			"info_survivor_position",
			"info_player_terrorist",
			"info_player_teamspawn",
			"diprip_start_team_red",
			"info_survivor_rescue",
			"info_player_pirate",
			"info_player_viking",
			"info_player_zombie",
			"info_player_rebel",
			"info_player_start",
			"gmod_player_start",
			"info_player_axis",
			"info_player_coop",
			"info_player_red",
			"dys_spawn_point",
			"ins_spawnpoint",
			"aoc_spawnpoint"
		})
		SetUp(TEAM_GUARD, "#jb.team." .. TEAM_GUARD, Colors.guards, true)
		SetSpawnPoint(TEAM_GUARD, {
			"info_player_counterterrorist",
			"info_player_zombiemaster",
			"diprip_start_team_blue",
			"info_survivor_position",
			"info_player_deathmatch",
			"info_player_teamspawn",
			"info_survivor_rescue",
			"info_player_combine",
			"info_player_knight",
			"info_player_allies",
			"info_player_start",
			"gmod_player_start",
			"info_player_human",
			"info_player_coop",
			"info_player_blue",
			"dys_spawn_point",
			"ins_spawnpoint",
			"aoc_spawnpoint"
		})
		return SetUp(TEAM_SPECTATOR, "#jb.team." .. TEAM_SPECTATOR, Colors.spectators, true)
	end
end
include("shared/utils.lua")
do
	local TranslateToPlayerModelName = player_manager.TranslateToPlayerModelName
	local FixModelPath = Jailbreak.FixModelPath
	local PrecacheModel = util.PrecacheModel
	local femaleGuards = { }
	for _index_0 = 1, #GuardFemaleModels do
		local str = GuardFemaleModels[_index_0]
		local modelPath = FixModelPath(str)
		PrecacheModel(modelPath)
		femaleGuards[#femaleGuards + 1] = modelPath
		femaleGuards[TranslateToPlayerModelName(modelPath)] = modelPath
	end
	local maleGuards = { }
	for _index_0 = 1, #GuardMaleModels do
		local str = GuardMaleModels[_index_0]
		local modelPath = FixModelPath(str)
		PrecacheModel(modelPath)
		maleGuards[#maleGuards + 1] = modelPath
		maleGuards[TranslateToPlayerModelName(modelPath)] = modelPath
	end
	local femalePrisoners = { }
	for i = 1, 6 do
		local modelPath = FixModelPath("models/player/group01/female_0" .. i .. ".mdl")
		PrecacheModel(modelPath)
		femalePrisoners[#femalePrisoners + 1] = modelPath
		femalePrisoners[TranslateToPlayerModelName(modelPath)] = modelPath
	end
	local malePrisoners = { }
	for i = 1, 9 do
		local modelPath = FixModelPath("models/player/group01/male_0" .. i .. ".mdl")
		PrecacheModel(modelPath)
		malePrisoners[#malePrisoners + 1] = modelPath
		malePrisoners[TranslateToPlayerModelName(modelPath)] = modelPath
	end
	for i = 2, 8, 2 do
		local modelPath = FixModelPath("models/player/group02/male_0" .. i .. ".mdl")
		PrecacheModel(modelPath)
		malePrisoners[#malePrisoners + 1] = modelPath
		malePrisoners[TranslateToPlayerModelName(modelPath)] = modelPath
	end
	Jailbreak.PlayerModels = {
		[TEAM_GUARD] = {
			[true] = femaleGuards,
			[false] = maleGuards
		},
		[TEAM_PRISONER] = {
			[true] = femalePrisoners,
			[false] = malePrisoners
		}
	}
end
include("shared/game.lua")
include("shared/weapons.lua")
include("shared/extra.lua")
return include("shared/properties.lua")
