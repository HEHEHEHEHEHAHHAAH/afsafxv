--[[
	CardDatabase Module
	Purpose: Contains all K-Pop Idol card data organized by Generation
	Location: ReplicatedStorage
	
	Structure:
	- Idols are categorized by Generation (Gen 2, 3, 4, 5)
	- Each idol has stats, rarity, concept, and visual data
	- Used by both client and server for card operations
]]

local CardDatabase = {}

-- Rarity weights for gacha pulls (used by server)
CardDatabase.RarityWeights = {
	Common = 50,    -- 50%
	Rare = 30,      -- 30%
	Epic = 15,      -- 15%
	Legendary = 4,  -- 4%
	Mythic = 1      -- 1%
}

-- Concept types for filtering and gameplay
CardDatabase.Concepts = {
	"Girl Crush",
	"Cute",
	"Elegant",
	"Powerful",
	"Fresh"
}

-- Generation data for banner rotation
CardDatabase.Generations = {
	"Gen 2",
	"Gen 3",
	"Gen 4",
	"Gen 5"
}

-- Main idol database
CardDatabase.Idols = {
	-- ========== GENERATION 2 (2nd Gen K-Pop: 2005-2011) ==========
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
			Charisma = 96
		},
		Image = "rbxassetid://0", -- Replace with actual asset ID
		Description = "Leader and main vocalist of the legendary Girls' Generation",
		Element = "Light",
		SpecialAbility = "Golden Voice - Boosts all allies' vocal stats by 20%"
	},
	{
		Id = 2,
		Name = "Dara",
		Group = "2NE1",
		Generation = "Gen 2",
		Rarity = "Epic",
		Concept = "Girl Crush",
		Stats = {
			HP = 88,
			Vocal = 82,
			Dance = 87,
			Charisma = 91
		},
		Image = "rbxassetid://0",
		Description = "2NE1's visual and variety queen",
		Element = "Fire",
		SpecialAbility = "Charisma Burst - Increases charisma by 30% for 3 turns"
	},
	{
		Id = 3,
		Name = "Hyuna",
		Group = "4Minute",
		Generation = "Gen 2",
		Rarity = "Mythic",
		Concept = "Girl Crush",
		Stats = {
			HP = 92,
			Vocal = 85,
			Dance = 96,
			Charisma = 99
		},
		Image = "rbxassetid://0",
		Description = "The original girl crush icon",
		Element = "Fire",
		SpecialAbility = "Red Aura - Deals damage equal to charisma stat"
	},
	{
		Id = 4,
		Name = "IU",
		Group = "Solo",
		Generation = "Gen 2",
		Rarity = "Legendary",
		Concept = "Cute",
		Stats = {
			HP = 90,
			Vocal = 97,
			Dance = 80,
			Charisma = 95
		},
		Image = "rbxassetid://0",
		Description = "Nation's Little Sister",
		Element = "Light",
		SpecialAbility = "Nation's Love - Heals all allies for 50 HP"
	},
	
	-- ========== GENERATION 3 (3rd Gen K-Pop: 2012-2017) ==========
	{
		Id = 5,
		Name = "Jennie",
		Group = "BLACKPINK",
		Generation = "Gen 3",
		Rarity = "Mythic",
		Concept = "Girl Crush",
		Stats = {
			HP = 94,
			Vocal = 90,
			Dance = 94,
			Charisma = 99
		},
		Image = "rbxassetid://0",
		Description = "BLACKPINK's ace and fashion icon",
		Element = "Dark",
		SpecialAbility = "Human Chanel - All stats increased by 25%"
	},
	{
		Id = 6,
		Name = "Nayeon",
		Group = "TWICE",
		Generation = "Gen 3",
		Rarity = "Legendary",
		Concept = "Cute",
		Stats = {
			HP = 91,
			Vocal = 89,
			Dance = 88,
			Charisma = 94
		},
		Image = "rbxassetid://0",
		Description = "TWICE's center and lead vocalist",
		Element = "Light",
		SpecialAbility = "Bunny Charm - Stuns one enemy for 2 turns"
	},
	{
		Id = 7,
		Name = "Chungha",
		Group = "Solo",
		Generation = "Gen 3",
		Rarity = "Epic",
		Concept = "Elegant",
		Stats = {
			HP = 87,
			Vocal = 88,
			Dance = 95,
			Charisma = 90
		},
		Image = "rbxassetid://0",
		Description = "The dancing queen of 3rd gen",
		Element = "Water",
		SpecialAbility = "Gotta Go - Increases speed by 50%"
	},
	{
		Id = 8,
		Name = "Irene",
		Group = "Red Velvet",
		Generation = "Gen 3",
		Rarity = "Legendary",
		Concept = "Elegant",
		Stats = {
			HP = 93,
			Vocal = 86,
			Dance = 91,
			Charisma = 98
		},
		Image = "rbxassetid://0",
		Description = "Red Velvet's leader and visual",
		Element = "Ice",
		SpecialAbility = "Visual Queen - Reduces enemy accuracy by 40%"
	},
	
	-- ========== GENERATION 4 (4th Gen K-Pop: 2018-2022) ==========
	{
		Id = 9,
		Name = "Wonyoung",
		Group = "IVE",
		Generation = "Gen 4",
		Rarity = "Mythic",
		Concept = "Elegant",
		Stats = {
			HP = 95,
			Vocal = 87,
			Dance = 92,
			Charisma = 100
		},
		Image = "rbxassetid://0",
		Description = "IVE's center and former IZ*ONE center",
		Element = "Light",
		SpecialAbility = "Eleven - Summons a mirror clone for 3 turns"
	},
	{
		Id = 10,
		Name = "Karina",
		Group = "aespa",
		Generation = "Gen 4",
		Rarity = "Legendary",
		Concept = "Girl Crush",
		Stats = {
			HP = 92,
			Vocal = 88,
			Dance = 94,
			Charisma = 96
		},
		Image = "rbxassetid://0",
		Description = "aespa's leader and all-rounder",
		Element = "Digital",
		SpecialAbility = "SYNK - Connects to the FLAT for bonus damage"
	},
	{
		Id = 11,
		Name = "Yeji",
		Group = "ITZY",
		Generation = "Gen 4",
		Rarity = "Epic",
		Concept = "Girl Crush",
		Stats = {
			HP = 89,
			Vocal = 85,
			Dance = 96,
			Charisma = 93
		},
		Image = "rbxassetid://0",
		Description = "ITZY's leader and main dancer",
		Element = "Fire",
		SpecialAbility = "WANNABE - Copies enemy's strongest ability"
	},
	{
		Id = 12,
		Name = "Sullyoon",
		Group = "NMIXX",
		Generation = "Gen 4",
		Rarity = "Rare",
		Concept = "Fresh",
		Stats = {
			HP = 84,
			Vocal = 90,
			Dance = 86,
			Charisma = 92
		},
		Image = "rbxassetid://0",
		Description = "NMIXX's visual and vocalist",
		Element = "Water",
		SpecialAbility = "O.O - Confuses enemies, random effect"
	},
	
	-- ========== GENERATION 5 (5th Gen K-Pop: 2023-Present) ==========
	{
		Id = 13,
		Name = "Minji",
		Group = "NewJeans",
		Generation = "Gen 5",
		Rarity = "Legendary",
		Concept = "Fresh",
		Stats = {
			HP = 90,
			Vocal = 89,
			Dance = 90,
			Charisma = 95
		},
		Image = "rbxassetid://0",
		Description = "NewJeans' leader and visual",
		Element = "Wind",
		SpecialAbility = "Ditto - All stats become equal to highest stat"
	},
	{
		Id = 14,
		Name = "Jiwoo",
		Group = "NMIXX",
		Generation = "Gen 5",
		Rarity = "Epic",
		Concept = "Cute",
		Stats = {
			HP = 86,
			Vocal = 87,
			Dance = 91,
			Charisma = 88
		},
		Image = "rbxassetid://0",
		Description = "NMIXX's energetic main dancer",
		Element = "Electric",
		SpecialAbility = "Love Me Like This - Gains energy every turn"
	},
	{
		Id = 15,
		Name = "Wonhee",
		Group = "ILLIT",
		Generation = "Gen 5",
		Rarity = "Rare",
		Concept = "Fresh",
		Stats = {
			HP = 82,
			Vocal = 84,
			Dance = 88,
			Charisma = 89
		},
		Image = "rbxassetid://0",
		Description = "ILLIT's center and visual",
		Element = "Light",
		SpecialAbility = "Magnetic - Pulls enemies closer, higher crit chance"
	},
	{
		Id = 16,
		Name = "Yunah",
		Group = "ILLIT",
		Generation = "Gen 5",
		Rarity = "Common",
		Concept = "Cute",
		Stats = {
			HP = 78,
			Vocal = 82,
			Dance = 85,
			Charisma = 86
		},
		Image = "rbxassetid://0",
		Description = "ILLIT's eldest member and vocalist",
		Element = "Light",
		SpecialAbility = "Lucky Girl - Small chance to avoid all damage"
	},
	
	-- Additional cards for variety (more Gen 2-5 examples)
	{
		Id = 17,
		Name = "Bom",
		Group = "2NE1",
		Generation = "Gen 2",
		Rarity = "Rare",
		Concept = "Powerful",
		Stats = {
			HP = 86,
			Vocal = 96,
			Dance = 79,
			Charisma = 87
		},
		Image = "rbxassetid://0",
		Description = "2NE1's main vocalist with powerful voice",
		Element = "Sound",
		SpecialAbility = "You And I - Heals based on vocal stat"
	},
	{
		Id = 18,
		Name = "Soyeon",
		Group = "(G)I-DLE",
		Generation = "Gen 3",
		Rarity = "Legendary",
		Concept = "Girl Crush",
		Stats = {
			HP = 91,
			Vocal = 87,
			Dance = 89,
			Charisma = 97
		},
		Image = "rbxassetid://0",
		Description = "(G)I-DLE's leader, rapper, and producer",
		Element = "Fire",
		SpecialAbility = "Queencard - Increases all stats when HP is low"
	},
	{
		Id = 19,
		Name = "Minnie",
		Group = "(G)I-DLE",
		Generation = "Gen 3",
		Rarity = "Common",
		Concept = "Elegant",
		Stats = {
			HP = 80,
			Vocal = 91,
			Dance = 83,
			Charisma = 85
		},
		Image = "rbxassetid://0",
		Description = "(G)I-DLE's Thai vocalist",
		Element = "Wind",
		SpecialAbility = "My Bag - Steals currency from enemies"
	},
	{
		Id = 20,
		Name = "Hanni",
		Group = "NewJeans",
		Generation = "Gen 5",
		Rarity = "Epic",
		Concept = "Fresh",
		Stats = {
			HP = 85,
			Vocal = 88,
			Dance = 89,
			Charisma = 91
		},
		Image = "rbxassetid://0",
		Description = "NewJeans' Vietnamese-Australian member",
		Element = "Wind",
		SpecialAbility = "OMG - Increases team speed by 35%"
	}
}

-- Helper function to get idols by generation
function CardDatabase:GetIdolsByGeneration(generation)
	local filtered = {}
	for _, idol in ipairs(self.Idols) do
		if idol.Generation == generation then
			table.insert(filtered, idol)
		end
	end
	return filtered
end

-- Helper function to get idol by ID
function CardDatabase:GetIdolById(id)
	for _, idol in ipairs(self.Idols) do
		if idol.Id == id then
			return idol
		end
	end
	return nil
end

-- Helper function to get idols by rarity
function CardDatabase:GetIdolsByRarity(rarity)
	local filtered = {}
	for _, idol in ipairs(self.Idols) do
		if idol.Rarity == rarity then
			table.insert(filtered, idol)
		end
	end
	return filtered
end

-- Helper function to get total idol count
function CardDatabase:GetTotalIdolCount()
	return #self.Idols
end

return CardDatabase
