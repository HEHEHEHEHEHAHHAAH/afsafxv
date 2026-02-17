--[[
	GameServer Script
	Purpose: Handles all server-side game logic including:
		- Banner rotation system (15-minute cycles through Gen 2-5)
		- Pity system (guarantees Legendary/Mythic at 70 pulls)
		- DataStore integration for player progress
		- Gacha pull logic with weighted randomness
	Location: ServerScriptService
	
	Setup Instructions:
	1. Create RemoteFunction in ReplicatedStorage named "SummonCard"
	2. Create RemoteFunction in ReplicatedStorage named "GetRotationState"
	3. Create RemoteFunction in ReplicatedStorage named "GetPlayerData"
	4. Ensure CardDatabase module is in ReplicatedStorage
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Load the CardDatabase module
local CardDatabase = require(ReplicatedStorage:WaitForChild("CardDatabase"))

-- DataStore setup
local PlayerDataStore = DataStoreService:GetDataStore("KPopGachaData_v1")

-- Constants
local BANNER_ROTATION_INTERVAL = 900 -- 15 minutes in seconds (900 seconds)
local MAX_PITY = 70
local STARTING_CURRENCY = 1000
local PULL_COST_SINGLE = 100
local PULL_COST_TEN = 900

-- Banner rotation generations (matching CardDatabase)
local GENERATION_CYCLE = {"Gen 2", "Gen 3", "Gen 4", "Gen 5"}

-- Player data cache (stored in memory during session)
local PlayerDataCache = {}

--[[
	BANNER ROTATION SYSTEM
	Uses math.floor(os.time() / 900) % 4 to determine current generation
	This creates a rotating banner every 15 minutes
]]

local function GetCurrentBannerGeneration()
	-- Calculate which generation is currently active
	local currentIndex = math.floor(os.time() / BANNER_ROTATION_INTERVAL) % #GENERATION_CYCLE
	return GENERATION_CYCLE[currentIndex + 1] -- Lua arrays are 1-indexed
end

local function GetTimeUntilNextRotation()
	-- Calculate seconds remaining until next rotation
	local currentTime = os.time()
	local nextRotationTime = math.ceil(currentTime / BANNER_ROTATION_INTERVAL) * BANNER_ROTATION_INTERVAL
	return nextRotationTime - currentTime
end

--[[
	PLAYER DATA MANAGEMENT
	Saves and loads player progress including currency, pity counter, and owned cards
]]

local function GetDefaultPlayerData()
	return {
		Currency = STARTING_CURRENCY,
		PityCounter = 0,
		OwnedCards = {}, -- Array of idol IDs
		SummonHistory = {}, -- For statistics
		LastLogin = os.time()
	}
end

local function LoadPlayerData(player)
	local success, data = pcall(function()
		return PlayerDataStore:GetAsync("Player_" .. player.UserId)
	end)
	
	if success and data then
		PlayerDataCache[player.UserId] = data
		print("Loaded data for player:", player.Name)
		return data
	else
		-- Create new player data
		local newData = GetDefaultPlayerData()
		PlayerDataCache[player.UserId] = newData
		print("Created new data for player:", player.Name)
		return newData
	end
end

local function SavePlayerData(player)
	local data = PlayerDataCache[player.UserId]
	if not data then return end
	
	local success, err = pcall(function()
		PlayerDataStore:SetAsync("Player_" .. player.UserId, data)
	end)
	
	if success then
		print("Saved data for player:", player.Name)
	else
		warn("Failed to save data for player:", player.Name, err)
	end
end

local function GetPlayerData(player)
	return PlayerDataCache[player.UserId] or LoadPlayerData(player)
end

--[[
	GACHA PULL SYSTEM
	Implements weighted random selection with pity system
]]

local function CalculateTotalWeight(weights)
	local total = 0
	for _, weight in pairs(weights) do
		total = total + weight
	end
	return total
end

local function GetRandomRarity(isPityPull)
	if isPityPull then
		-- Force Legendary or Mythic (50/50 split)
		return math.random() > 0.5 and "Legendary" or "Mythic"
	end
	
	-- Normal weighted random selection
	local weights = CardDatabase.RarityWeights
	local totalWeight = CalculateTotalWeight(weights)
	local randomValue = math.random() * totalWeight
	
	local cumulativeWeight = 0
	for rarity, weight in pairs(weights) do
		cumulativeWeight = cumulativeWeight + weight
		if randomValue <= cumulativeWeight then
			return rarity
		end
	end
	
	return "Common" -- Fallback
end

local function GetRandomIdolFromPool(generation, rarity)
	-- Get all idols matching the generation
	local generationPool = CardDatabase:GetIdolsByGeneration(generation)
	
	-- Filter by rarity
	local rarityPool = {}
	for _, idol in ipairs(generationPool) do
		if idol.Rarity == rarity then
			table.insert(rarityPool, idol)
		end
	end
	
	-- If no idols match (e.g., no Mythic in that gen), get from entire rarity pool
	if #rarityPool == 0 then
		rarityPool = CardDatabase:GetIdolsByRarity(rarity)
	end
	
	-- Select random idol from pool
	if #rarityPool > 0 then
		return rarityPool[math.random(1, #rarityPool)]
	end
	
	-- Fallback: return any idol from the generation
	return generationPool[math.random(1, #generationPool)]
end

local function PerformSummon(player, bannerType)
	local playerData = GetPlayerData(player)
	
	-- Check if player has enough currency
	if playerData.Currency < PULL_COST_SINGLE then
		return {
			Success = false,
			Message = "Not enough currency!",
			Currency = playerData.Currency
		}
	end
	
	-- Determine which generation pool to pull from
	local targetGeneration
	if bannerType == "Main" then
		targetGeneration = GetCurrentBannerGeneration()
	elseif bannerType == "Limited" then
		-- Limited banner can be customized (for now, use Gen 3 as example)
		targetGeneration = "Gen 3"
	else
		return {
			Success = false,
			Message = "Invalid banner type!"
		}
	end
	
	-- Increment pity counter
	playerData.PityCounter = playerData.PityCounter + 1
	
	-- Check if this is a pity pull
	local isPityPull = playerData.PityCounter >= MAX_PITY
	
	-- Determine rarity based on pity
	local pulledRarity = GetRandomRarity(isPityPull)
	
	-- Get random idol from the pool
	local pulledIdol = GetRandomIdolFromPool(targetGeneration, pulledRarity)
	
	-- Reset pity counter if Legendary or Mythic was pulled
	if pulledRarity == "Legendary" or pulledRarity == "Mythic" then
		playerData.PityCounter = 0
	end
	
	-- Deduct currency
	playerData.Currency = playerData.Currency - PULL_COST_SINGLE
	
	-- Add card to owned cards
	table.insert(playerData.OwnedCards, pulledIdol.Id)
	
	-- Add to summon history
	table.insert(playerData.SummonHistory, {
		IdolId = pulledIdol.Id,
		Timestamp = os.time(),
		Banner = bannerType
	})
	
	-- Save data
	SavePlayerData(player)
	
	-- Return result
	return {
		Success = true,
		Idol = pulledIdol,
		Currency = playerData.Currency,
		PityCounter = playerData.PityCounter,
		WasPityPull = isPityPull
	}
end

--[[
	REMOTE FUNCTION HANDLERS
]]

local function OnSummonCard(player, bannerType)
	return PerformSummon(player, bannerType)
end

local function OnGetRotationState(player)
	local currentGen = GetCurrentBannerGeneration()
	local timeRemaining = GetTimeUntilNextRotation()
	
	return {
		CurrentGeneration = currentGen,
		TimeRemaining = timeRemaining,
		NextGeneration = GENERATION_CYCLE[(math.floor(os.time() / BANNER_ROTATION_INTERVAL) % #GENERATION_CYCLE) + 2] or GENERATION_CYCLE[1]
	}
end

local function OnGetPlayerData(player)
	local data = GetPlayerData(player)
	return {
		Currency = data.Currency,
		PityCounter = data.PityCounter,
		OwnedCardsCount = #data.OwnedCards,
		OwnedCards = data.OwnedCards
	}
end

--[[
	PLAYER CONNECTION HANDLERS
]]

local function OnPlayerAdded(player)
	-- Load player data when they join
	LoadPlayerData(player)
	
	-- Create leaderstats for display
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player
	
	local currency = Instance.new("IntValue")
	currency.Name = "Crystals"
	currency.Value = PlayerDataCache[player.UserId].Currency
	currency.Parent = leaderstats
	
	local cards = Instance.new("IntValue")
	cards.Name = "Cards"
	cards.Value = #PlayerDataCache[player.UserId].OwnedCards
	cards.Parent = leaderstats
end

local function OnPlayerRemoving(player)
	-- Save player data when they leave
	SavePlayerData(player)
	PlayerDataCache[player.UserId] = nil
end

--[[
	INITIALIZATION
]]

-- Wait for RemoteFunctions to be created
local SummonCardRemote = ReplicatedStorage:WaitForChild("SummonCard", 10)
local GetRotationStateRemote = ReplicatedStorage:WaitForChild("GetRotationState", 10)
local GetPlayerDataRemote = ReplicatedStorage:WaitForChild("GetPlayerData", 10)

-- Bind RemoteFunction callbacks
if SummonCardRemote and SummonCardRemote:IsA("RemoteFunction") then
	SummonCardRemote.OnServerInvoke = OnSummonCard
	print("✓ SummonCard RemoteFunction connected")
else
	warn("✗ SummonCard RemoteFunction not found! Create it in ReplicatedStorage")
end

if GetRotationStateRemote and GetRotationStateRemote:IsA("RemoteFunction") then
	GetRotationStateRemote.OnServerInvoke = OnGetRotationState
	print("✓ GetRotationState RemoteFunction connected")
else
	warn("✗ GetRotationState RemoteFunction not found! Create it in ReplicatedStorage")
end

if GetPlayerDataRemote and GetPlayerDataRemote:IsA("RemoteFunction") then
	GetPlayerDataRemote.OnServerInvoke = OnGetPlayerData
	print("✓ GetPlayerData RemoteFunction connected")
else
	warn("✗ GetPlayerData RemoteFunction not found! Create it in ReplicatedStorage")
end

-- Connect player events
Players.PlayerAdded:Connect(OnPlayerAdded)
Players.PlayerRemoving:Connect(OnPlayerRemoving)

-- Handle existing players (in case script reloads)
for _, player in ipairs(Players:GetPlayers()) do
	OnPlayerAdded(player)
end

-- Auto-save loop (every 5 minutes)
task.spawn(function()
	while true do
		task.wait(300) -- 5 minutes
		for _, player in ipairs(Players:GetPlayers()) do
			SavePlayerData(player)
		end
		print("Auto-saved all player data")
	end
end)

print("🎮 K-Pop Gacha Game Server initialized!")
print("📅 Current Banner Generation:", GetCurrentBannerGeneration())
print("⏰ Time until rotation:", GetTimeUntilNextRotation(), "seconds")
