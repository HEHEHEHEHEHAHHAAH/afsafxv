--[[
    ServerScript: GameServer
    Location: ServerScriptService
    
    Handles:
    - Banner Rotation Logic (15-minute cycles)
    - Pity System (Max 70 pulls)
    - DataStore persistence
    - RemoteFunctions for client communication
]]

local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

-- Wait for CardDatabase module
local CardDatabase = require(ReplicatedStorage:WaitForChild("CardDatabase"))

-- DataStore setup
local PlayerDataStore = DataStoreService:GetDataStore("PlayerData_V1")

-- RemoteEvents/Functions folder
local RemotesFolder = Instance.new("Folder")
RemotesFolder.Name = "Remotes"
RemotesFolder.Parent = ReplicatedStorage

local SummonRemote = Instance.new("RemoteFunction")
SummonRemote.Name = "Summon"
SummonRemote.Parent = RemotesFolder

local GetRotationStateRemote = Instance.new("RemoteFunction")
GetRotationStateRemote.Name = "GetRotationState"
GetRotationStateRemote.Parent = RemotesFolder

local GetPlayerDataRemote = Instance.new("RemoteFunction")
GetPlayerDataRemote.Name = "GetPlayerData"
GetPlayerDataRemote.Parent = RemotesFolder

-- Player data cache
local PlayerDataCache = {}

-- Generation rotation order
local GENERATIONS = {"Gen 2", "Gen 3", "Gen 4", "Gen 5"}
local ROTATION_INTERVAL = 900 -- 15 minutes in seconds
local MAX_PITY = 70

-- Default player data structure
local function GetDefaultPlayerData()
    return {
        Currency = 1000,
        Gems = 500,
        PityCounter = 0,
        Inventory = {},
        LastLogin = os.time()
    }
end

-- Load player data from DataStore
local function LoadPlayerData(player)
    local userId = player.UserId
    local success, data = pcall(function()
        return PlayerDataStore:GetAsync("Player_" .. userId)
    end)
    
    if success and data then
        PlayerDataCache[userId] = data
        print("Loaded data for " .. player.Name)
    else
        PlayerDataCache[userId] = GetDefaultPlayerData()
        print("Created new data for " .. player.Name)
    end
    
    return PlayerDataCache[userId]
end

-- Save player data to DataStore
local function SavePlayerData(player)
    local userId = player.UserId
    local data = PlayerDataCache[userId]
    
    if not data then return end
    
    local success, err = pcall(function()
        PlayerDataStore:SetAsync("Player_" .. userId, data)
    end)
    
    if success then
        print("Saved data for " .. player.Name)
    else
        warn("Failed to save data for " .. player.Name .. ": " .. tostring(err))
    end
end

-- Get current active generation based on time rotation
local function GetCurrentGeneration()
    local currentTime = os.time()
    local cycleNumber = math.floor(currentTime / ROTATION_INTERVAL) % #GENERATIONS
    local genIndex = cycleNumber + 1
    return GENERATIONS[genIndex]
end

-- Get time remaining until next rotation
local function GetTimeUntilNextRotation()
    local currentTime = os.time()
    local elapsed = currentTime % ROTATION_INTERVAL
    local remaining = ROTATION_INTERVAL - elapsed
    return remaining
end

-- Add idol to player inventory
local function AddIdolToInventory(userId, idol)
    local data = PlayerDataCache[userId]
    if not data then return end
    
    table.insert(data.Inventory, {
        IdolId = idol.Id,
        Name = idol.Name,
        Rarity = idol.Rarity,
        AcquiredAt = os.time()
    })
end

-- Summon function handler
SummonRemote.OnServerInvoke = function(player, bannerType)
    local userId = player.UserId
    local data = PlayerDataCache[userId]
    
    if not data then
        return {Success = false, Message = "Data not loaded"}
    end
    
    -- Cost check
    local cost = 100 -- Currency cost per summon
    if data.Currency < cost then
        return {Success = false, Message = "Not enough currency"}
    end
    
    -- Deduct currency
    data.Currency = data.Currency - cost
    
    -- Determine banner and generation
    local generation
    if bannerType == "Main" then
        generation = GetCurrentGeneration()
    elseif bannerType == "Limited" then
        generation = "Gen 3" -- Valentine's Event locked to Gen 3
    else
        return {Success = false, Message = "Invalid banner type"}
    end
    
    -- Increment pity counter
    data.PityCounter = data.PityCounter + 1
    
    -- Check if pity triggers (70 pulls)
    local forceLegendaryOrMythic = data.PityCounter >= MAX_PITY
    
    -- Pull idol
    local idol = CardDatabase:GetRandomIdol(generation, forceLegendaryOrMythic)
    
    if not idol then
        return {Success = false, Message = "No idols available in this generation"}
    end
    
    -- Reset pity if legendary/mythic obtained
    if idol.Rarity == "Legendary" or idol.Rarity == "Mythic" then
        data.PityCounter = 0
    end
    
    -- Add to inventory
    AddIdolToInventory(userId, idol)
    
    -- Save data
    SavePlayerData(player)
    
    return {
        Success = true,
        Idol = idol,
        Currency = data.Currency,
        PityCounter = data.PityCounter,
        WasPityTriggered = forceLegendaryOrMythic
    }
end

-- Get rotation state handler
GetRotationStateRemote.OnServerInvoke = function(player)
    local currentGen = GetCurrentGeneration()
    local timeRemaining = GetTimeUntilNextRotation()
    
    return {
        CurrentGeneration = currentGen,
        TimeRemaining = timeRemaining
    }
end

-- Get player data handler
GetPlayerDataRemote.OnServerInvoke = function(player)
    local userId = player.UserId
    local data = PlayerDataCache[userId]
    
    if not data then
        return {Success = false}
    end
    
    return {
        Success = true,
        Currency = data.Currency,
        Gems = data.Gems,
        PityCounter = data.PityCounter,
        Inventory = data.Inventory
    }
end

-- Player added event
game.Players.PlayerAdded:Connect(function(player)
    LoadPlayerData(player)
end)

-- Player removing event (save data)
game.Players.PlayerRemoving:Connect(function(player)
    SavePlayerData(player)
    PlayerDataCache[player.UserId] = nil
end)

-- Auto-save every 5 minutes
spawn(function()
    while true do
        wait(300) -- 5 minutes
        for _, player in ipairs(game.Players:GetPlayers()) do
            SavePlayerData(player)
        end
        print("Auto-saved all player data")
    end
end)

print("GameServer initialized successfully")
print("Banner rotation: " .. ROTATION_INTERVAL .. " seconds per generation")
