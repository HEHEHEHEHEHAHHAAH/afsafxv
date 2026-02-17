--[[
    ModuleScript: CardDatabase
    Location: ReplicatedStorage
    
    Contains all K-Pop Idol data organized by Generation.
    Each idol has stats, rarity, concept, and visual data.
]]

local CardDatabase = {}

CardDatabase.Idols = {
    -- GENERATION 2 (2nd Gen K-Pop: 2003-2012)
    {
        Id = 1,
        Name = "Taeyeon",
        Group = "Girls' Generation",
        Generation = "Gen 2",
        Rarity = "Legendary",
        Concept = "Elegant",
        Stats = {
            HP = 95,
            Vocal = 98,
            Dance = 85,
            Charisma = 92
        },
        Image = "rbxassetid://0",
        Description = "Leader and main vocalist of SNSD"
    },
    {
        Id = 2,
        Name = "G-Dragon",
        Group = "BIGBANG",
        Generation = "Gen 2",
        Rarity = "Mythic",
        Concept = "Girl Crush",
        Stats = {
            HP = 88,
            Vocal = 90,
            Dance = 94,
            Charisma = 99
        },
        Image = "rbxassetid://0",
        Description = "King of K-Pop"
    },
    {
        Id = 3,
        Name = "Taemin",
        Group = "SHINee",
        Generation = "Gen 2",
        Rarity = "Epic",
        Concept = "Elegant",
        Stats = {
            HP = 82,
            Vocal = 88,
            Dance = 97,
            Charisma = 90
        },
        Image = "rbxassetid://0",
        Description = "Dance legend and soloist"
    },
    
    -- GENERATION 3 (3rd Gen K-Pop: 2012-2018)
    {
        Id = 4,
        Name = "Jennie",
        Group = "BLACKPINK",
        Generation = "Gen 3",
        Rarity = "Mythic",
        Concept = "Girl Crush",
        Stats = {
            HP = 92,
            Vocal = 87,
            Dance = 91,
            Charisma = 98
        },
        Image = "rbxassetid://0",
        Description = "Human Chanel and BLACKPINK member"
    },
    {
        Id = 5,
        Name = "Jungkook",
        Group = "BTS",
        Generation = "Gen 3",
        Rarity = "Legendary",
        Concept = "Girl Crush",
        Stats = {
            HP = 94,
            Vocal = 95,
            Dance = 96,
            Charisma = 97
        },
        Image = "rbxassetid://0",
        Description = "Golden Maknae of BTS"
    },
    {
        Id = 6,
        Name = "Tzuyu",
        Group = "TWICE",
        Generation = "Gen 3",
        Rarity = "Rare",
        Concept = "Cute",
        Stats = {
            HP = 78,
            Vocal = 75,
            Dance = 82,
            Charisma = 94
        },
        Image = "rbxassetid://0",
        Description = "Visual queen of TWICE"
    },
    
    -- GENERATION 4 (4th Gen K-Pop: 2018-2023)
    {
        Id = 7,
        Name = "Wonyoung",
        Group = "IVE",
        Generation = "Gen 4",
        Rarity = "Legendary",
        Concept = "Elegant",
        Stats = {
            HP = 89,
            Vocal = 84,
            Dance = 88,
            Charisma = 96
        },
        Image = "rbxassetid://0",
        Description = "Center and face of IVE"
    },
    {
        Id = 8,
        Name = "Karina",
        Group = "aespa",
        Generation = "Gen 4",
        Rarity = "Mythic",
        Concept = "Girl Crush",
        Stats = {
            HP = 91,
            Vocal = 89,
            Dance = 93,
            Charisma = 95
        },
        Image = "rbxassetid://0",
        Description = "AI-enhanced leader of aespa"
    },
    {
        Id = 9,
        Name = "Yunjin",
        Group = "LE SSERAFIM",
        Generation = "Gen 4",
        Rarity = "Epic",
        Concept = "Girl Crush",
        Stats = {
            HP = 85,
            Vocal = 91,
            Dance = 86,
            Charisma = 88
        },
        Image = "rbxassetid://0",
        Description = "Main vocalist with powerful presence"
    },
    
    -- GENERATION 5 (5th Gen K-Pop: 2023+)
    {
        Id = 10,
        Name = "Minji",
        Group = "NewJeans",
        Generation = "Gen 5",
        Rarity = "Legendary",
        Concept = "Cute",
        Stats = {
            HP = 87,
            Vocal = 86,
            Dance = 89,
            Charisma = 92
        },
        Image = "rbxassetid://0",
        Description = "Leader of Gen 5 revolution"
    },
    {
        Id = 11,
        Name = "Sullyoon",
        Group = "NMIXX",
        Generation = "Gen 5",
        Rarity = "Epic",
        Concept = "Elegant",
        Stats = {
            HP = 83,
            Vocal = 88,
            Dance = 84,
            Charisma = 90
        },
        Image = "rbxassetid://0",
        Description = "Visual center with ethereal beauty"
    },
    {
        Id = 12,
        Name = "Eunchae",
        Group = "LE SSERAFIM",
        Generation = "Gen 5",
        Rarity = "Rare",
        Concept = "Cute",
        Stats = {
            HP = 76,
            Vocal = 79,
            Dance = 83,
            Charisma = 85
        },
        Image = "rbxassetid://0",
        Description = "Adorable maknae with bright energy"
    },
    
    -- Additional cards for variety
    {
        Id = 13,
        Name = "Boa",
        Group = "Solo",
        Generation = "Gen 2",
        Rarity = "Common",
        Concept = "Elegant",
        Stats = {
            HP = 72,
            Vocal = 80,
            Dance = 85,
            Charisma = 78
        },
        Image = "rbxassetid://0",
        Description = "Queen of K-Pop"
    },
    {
        Id = 14,
        Name = "Lisa",
        Group = "BLACKPINK",
        Generation = "Gen 3",
        Rarity = "Common",
        Concept = "Girl Crush",
        Stats = {
            HP = 75,
            Vocal = 70,
            Dance = 99,
            Charisma = 93
        },
        Image = "rbxassetid://0",
        Description = "Dance machine of BLACKPINK"
    },
    {
        Id = 15,
        Name = "Ningning",
        Group = "aespa",
        Generation = "Gen 4",
        Rarity = "Common",
        Concept = "Girl Crush",
        Stats = {
            HP = 74,
            Vocal = 93,
            Dance = 80,
            Charisma = 82
        },
        Image = "rbxassetid://0",
        Description = "Main vocalist powerhouse"
    },
    {
        Id = 16,
        Name = "Wonhee",
        Group = "ILLIT",
        Generation = "Gen 5",
        Rarity = "Common",
        Concept = "Cute",
        Stats = {
            HP = 70,
            Vocal = 75,
            Dance = 78,
            Charisma = 80
        },
        Image = "rbxassetid://0",
        Description = "Rising rookie with charm"
    }
}

-- Rarity weights for gacha pulls
CardDatabase.RarityWeights = {
    Common = 50.0,    -- 50%
    Rare = 30.0,      -- 30%
    Epic = 15.0,      -- 15%
    Legendary = 4.5,  -- 4.5%
    Mythic = 0.5      -- 0.5%
}

-- Get all idols from a specific generation
function CardDatabase:GetIdolsByGeneration(generation)
    local filtered = {}
    for _, idol in ipairs(self.Idols) do
        if idol.Generation == generation then
            table.insert(filtered, idol)
        end
    end
    return filtered
end

-- Get idol by ID
function CardDatabase:GetIdolById(id)
    for _, idol in ipairs(self.Idols) do
        if idol.Id == id then
            return idol
        end
    end
    return nil
end

-- Get all idols by rarity
function CardDatabase:GetIdolsByRarity(rarity)
    local filtered = {}
    for _, idol in ipairs(self.Idols) do
        if idol.Rarity == rarity then
            table.insert(filtered, idol)
        end
    end
    return filtered
end

-- Get random idol based on rarity weights and generation
function CardDatabase:GetRandomIdol(generation, forceLegendaryOrMythic)
    local pool = self:GetIdolsByGeneration(generation)
    
    if #pool == 0 then
        return nil
    end
    
    -- Force legendary/mythic for pity
    if forceLegendaryOrMythic then
        local highRarity = {}
        for _, idol in ipairs(pool) do
            if idol.Rarity == "Legendary" or idol.Rarity == "Mythic" then
                table.insert(highRarity, idol)
            end
        end
        if #highRarity > 0 then
            return highRarity[math.random(1, #highRarity)]
        end
    end
    
    -- Normal weighted random
    local totalWeight = 0
    for rarity, weight in pairs(self.RarityWeights) do
        totalWeight = totalWeight + weight
    end
    
    local roll = math.random() * totalWeight
    local currentWeight = 0
    local selectedRarity = "Common"
    
    for rarity, weight in pairs(self.RarityWeights) do
        currentWeight = currentWeight + weight
        if roll <= currentWeight then
            selectedRarity = rarity
            break
        end
    end
    
    -- Filter pool by selected rarity
    local rarityPool = {}
    for _, idol in ipairs(pool) do
        if idol.Rarity == selectedRarity then
            table.insert(rarityPool, idol)
        end
    end
    
    -- Fallback to full pool if no match
    if #rarityPool == 0 then
        return pool[math.random(1, #pool)]
    end
    
    return rarityPool[math.random(1, #rarityPool)]
end

return CardDatabase
