--[[
	GameClient LocalScript
	Purpose: Handles all client-side UI, animations, and user interactions
	Features:
		- Modern, mobile-friendly UI with procedural generation
		- Banner rotation display with countdown timer
		- Animated pack opening sequence (shake, flash, flip, reveal)
		- Card display matching Pokemon card style from reference image
		- Inventory system with filters
		- Pity counter display with visual feedback
	Location: StarterGui
	
	Setup Instructions:
	1. Place this script in StarterGui (or StarterPlayer.StarterPlayerScripts)
	2. Ensure RemoteFunctions exist in ReplicatedStorage:
	   - SummonCard
	   - GetRotationState
	   - GetPlayerData
	3. Ensure CardDatabase module is in ReplicatedStorage
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Load CardDatabase
local CardDatabase = require(ReplicatedStorage:WaitForChild("CardDatabase"))

-- Remote Functions
local SummonCardRemote = ReplicatedStorage:WaitForChild("SummonCard")
local GetRotationStateRemote = ReplicatedStorage:WaitForChild("GetRotationState")
local GetPlayerDataRemote = ReplicatedStorage:WaitForChild("GetPlayerData")

-- UI State
local CurrentScreen = "MainMenu"
local PlayerData = {
	Currency = 0,
	PityCounter = 0,
	OwnedCards = {}
}

-- Design System Constants
local COLORS = {
	Background = Color3.fromRGB(20, 22, 28),
	BackgroundLight = Color3.fromRGB(30, 33, 40),
	Primary = Color3.fromRGB(138, 80, 255),
	Secondary = Color3.fromRGB(255, 100, 150),
	Success = Color3.fromRGB(80, 255, 150),
	Warning = Color3.fromRGB(255, 200, 80),
	Text = Color3.fromRGB(255, 255, 255),
	TextDark = Color3.fromRGB(180, 180, 190),
	
	-- Rarity Colors (matching Pokemon card style)
	Common = Color3.fromRGB(180, 180, 180),
	Rare = Color3.fromRGB(100, 150, 255),
	Epic = Color3.fromRGB(180, 100, 255),
	Legendary = Color3.fromRGB(255, 200, 80),
	Mythic = Color3.fromRGB(255, 100, 255)
}

local CORNER_RADIUS = UDim.new(0, 12)

--[[
	UTILITY FUNCTIONS
]]

local function CreateCorner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = radius or CORNER_RADIUS
	corner.Parent = parent
	return corner
end

local function CreateGradient(parent, color1, color2, rotation)
	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, color1),
		ColorSequenceKeypoint.new(1, color2)
	})
	gradient.Rotation = rotation or 0
	gradient.Parent = parent
	return gradient
end

local function FormatTime(seconds)
	local minutes = math.floor(seconds / 60)
	local secs = seconds % 60
	return string.format("%02d:%02d", minutes, secs)
end

local function TweenObject(object, properties, duration, easingStyle, easingDirection)
	local tweenInfo = TweenInfo.new(
		duration or 0.3,
		easingStyle or Enum.EasingStyle.Quad,
		easingDirection or Enum.EasingDirection.Out
	)
	local tween = TweenService:Create(object, tweenInfo, properties)
	tween:Play()
	return tween
end

--[[
	MAIN UI CREATION
]]

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KPopGachaUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- Main Container
local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContainer"
MainContainer.Size = UDim2.fromScale(1, 1)
MainContainer.Position = UDim2.fromScale(0, 0)
MainContainer.BackgroundColor3 = COLORS.Background
MainContainer.BorderSizePixel = 0
MainContainer.Parent = ScreenGui

--[[
	TOP BAR (Stats Display)
]]

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.fromScale(1, 0.08)
TopBar.Position = UDim2.fromScale(0, 0)
TopBar.BackgroundColor3 = COLORS.BackgroundLight
TopBar.BorderSizePixel = 0
TopBar.Parent = MainContainer

local CurrencyLabel = Instance.new("TextLabel")
CurrencyLabel.Name = "CurrencyLabel"
CurrencyLabel.Size = UDim2.fromScale(0.3, 0.6)
CurrencyLabel.Position = UDim2.fromScale(0.05, 0.2)
CurrencyLabel.BackgroundColor3 = COLORS.Primary
CurrencyLabel.BorderSizePixel = 0
CurrencyLabel.Text = "💎 0"
CurrencyLabel.TextColor3 = COLORS.Text
CurrencyLabel.TextScaled = true
CurrencyLabel.Font = Enum.Font.GothamBold
CurrencyLabel.Parent = TopBar
CreateCorner(CurrencyLabel)

local PityLabel = Instance.new("TextLabel")
PityLabel.Name = "PityLabel"
PityLabel.Size = UDim2.fromScale(0.3, 0.6)
PityLabel.Position = UDim2.fromScale(0.65, 0.2)
PityLabel.BackgroundColor3 = COLORS.Secondary
PityLabel.BorderSizePixel = 0
PityLabel.Text = "Pity: 0/70"
PityLabel.TextColor3 = COLORS.Text
PityLabel.TextScaled = true
PityLabel.Font = Enum.Font.GothamBold
PityLabel.Parent = TopBar
CreateCorner(PityLabel)

--[[
	BOTTOM NAVIGATION BAR
]]

local BottomBar = Instance.new("Frame")
BottomBar.Name = "BottomBar"
BottomBar.Size = UDim2.fromScale(1, 0.1)
BottomBar.Position = UDim2.fromScale(0, 0.9)
BottomBar.BackgroundColor3 = COLORS.BackgroundLight
BottomBar.BorderSizePixel = 0
BottomBar.Parent = MainContainer

local NavigationButtons = {"Battle", "Summon", "Inventory", "Shop"}
for i, buttonName in ipairs(NavigationButtons) do
	local navButton = Instance.new("TextButton")
	navButton.Name = buttonName .. "Button"
	navButton.Size = UDim2.fromScale(0.22, 0.7)
	navButton.Position = UDim2.fromScale(0.02 + (i - 1) * 0.24, 0.15)
	navButton.BackgroundColor3 = COLORS.Primary
	navButton.BorderSizePixel = 0
	navButton.Text = buttonName
	navButton.TextColor3 = COLORS.Text
	navButton.TextScaled = true
	navButton.Font = Enum.Font.GothamBold
	navButton.Parent = BottomBar
	CreateCorner(navButton)
	
	-- Button click effect
	navButton.MouseButton1Click:Connect(function()
		TweenObject(navButton, {BackgroundColor3 = COLORS.Secondary}, 0.1)
		task.wait(0.1)
		TweenObject(navButton, {BackgroundColor3 = COLORS.Primary}, 0.1)
		
		if buttonName == "Summon" then
			ShowSummonScreen()
		elseif buttonName == "Inventory" then
			ShowInventoryScreen()
		end
	end)
end

--[[
	CONTENT AREA (Dynamic screens)
]]

local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2.fromScale(0.95, 0.77)
ContentArea.Position = UDim2.fromScale(0.025, 0.1)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainContainer

--[[
	SUMMON SCREEN
]]

local SummonScreen = Instance.new("Frame")
SummonScreen.Name = "SummonScreen"
SummonScreen.Size = UDim2.fromScale(1, 1)
SummonScreen.BackgroundTransparency = 1
SummonScreen.Visible = false
SummonScreen.Parent = ContentArea

-- Banner Tabs
local BannerTabs = Instance.new("Frame")
BannerTabs.Name = "BannerTabs"
BannerTabs.Size = UDim2.fromScale(1, 0.08)
BannerTabs.Position = UDim2.fromScale(0, 0)
BannerTabs.BackgroundTransparency = 1
BannerTabs.Parent = SummonScreen

local MainBannerTab = Instance.new("TextButton")
MainBannerTab.Name = "MainBannerTab"
MainBannerTab.Size = UDim2.fromScale(0.48, 1)
MainBannerTab.Position = UDim2.fromScale(0, 0)
MainBannerTab.BackgroundColor3 = COLORS.Primary
MainBannerTab.BorderSizePixel = 0
MainBannerTab.Text = "Main Banner"
MainBannerTab.TextColor3 = COLORS.Text
MainBannerTab.TextScaled = true
MainBannerTab.Font = Enum.Font.GothamBold
MainBannerTab.Parent = BannerTabs
CreateCorner(MainBannerTab)

local LimitedBannerTab = Instance.new("TextButton")
LimitedBannerTab.Name = "LimitedBannerTab"
LimitedBannerTab.Size = UDim2.fromScale(0.48, 1)
LimitedBannerTab.Position = UDim2.fromScale(0.52, 0)
LimitedBannerTab.BackgroundColor3 = COLORS.BackgroundLight
LimitedBannerTab.BorderSizePixel = 0
LimitedBannerTab.Text = "Limited Banner"
LimitedBannerTab.TextColor3 = COLORS.TextDark
LimitedBannerTab.TextScaled = true
LimitedBannerTab.Font = Enum.Font.GothamBold
LimitedBannerTab.Parent = BannerTabs
CreateCorner(LimitedBannerTab)

-- Banner Display Area
local BannerDisplay = Instance.new("Frame")
BannerDisplay.Name = "BannerDisplay"
BannerDisplay.Size = UDim2.fromScale(1, 0.6)
BannerDisplay.Position = UDim2.fromScale(0, 0.1)
BannerDisplay.BackgroundColor3 = COLORS.BackgroundLight
BannerDisplay.BorderSizePixel = 0
BannerDisplay.Parent = SummonScreen
CreateCorner(BannerDisplay)
CreateGradient(BannerDisplay, COLORS.Primary, COLORS.Secondary, 45)

-- Current Era Label
local CurrentEraLabel = Instance.new("TextLabel")
CurrentEraLabel.Name = "CurrentEraLabel"
CurrentEraLabel.Size = UDim2.fromScale(0.8, 0.15)
CurrentEraLabel.Position = UDim2.fromScale(0.1, 0.1)
CurrentEraLabel.BackgroundTransparency = 1
CurrentEraLabel.Text = "Current Era: Gen 2"
CurrentEraLabel.TextColor3 = COLORS.Text
CurrentEraLabel.TextScaled = true
CurrentEraLabel.Font = Enum.Font.GothamBold
CurrentEraLabel.Parent = BannerDisplay

-- Countdown Timer
local CountdownLabel = Instance.new("TextLabel")
CountdownLabel.Name = "CountdownLabel"
CountdownLabel.Size = UDim2.fromScale(0.6, 0.12)
CountdownLabel.Position = UDim2.fromScale(0.2, 0.28)
CountdownLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
CountdownLabel.BackgroundTransparency = 0.5
CountdownLabel.BorderSizePixel = 0
CountdownLabel.Text = "⏰ Next Rotation: 14:59"
CountdownLabel.TextColor3 = COLORS.Text
CountdownLabel.TextScaled = true
CountdownLabel.Font = Enum.Font.Gotham
CountdownLabel.Parent = BannerDisplay
CreateCorner(CountdownLabel)

-- Featured Text
local FeaturedLabel = Instance.new("TextLabel")
FeaturedLabel.Name = "FeaturedLabel"
FeaturedLabel.Size = UDim2.fromScale(0.8, 0.3)
FeaturedLabel.Position = UDim2.fromScale(0.1, 0.5)
FeaturedLabel.BackgroundTransparency = 1
FeaturedLabel.Text = "Pull now for Gen 2 Legends!\n✨ Taeyeon • IU • Hyuna ✨"
FeaturedLabel.TextColor3 = COLORS.Text
FeaturedLabel.TextScaled = true
FeaturedLabel.Font = Enum.Font.Gotham
FeaturedLabel.Parent = BannerDisplay

-- Summon Buttons
local SummonSingleButton = Instance.new("TextButton")
SummonSingleButton.Name = "SummonSingleButton"
SummonSingleButton.Size = UDim2.fromScale(0.45, 0.12)
SummonSingleButton.Position = UDim2.fromScale(0.05, 0.75)
SummonSingleButton.BackgroundColor3 = COLORS.Success
SummonSingleButton.BorderSizePixel = 0
SummonSingleButton.Text = "Pull x1 (100 💎)"
SummonSingleButton.TextColor3 = COLORS.Text
SummonSingleButton.TextScaled = true
SummonSingleButton.Font = Enum.Font.GothamBold
SummonSingleButton.Parent = SummonScreen
CreateCorner(SummonSingleButton)

local SummonTenButton = Instance.new("TextButton")
SummonTenButton.Name = "SummonTenButton"
SummonTenButton.Size = UDim2.fromScale(0.45, 0.12)
SummonTenButton.Position = UDim2.fromScale(0.5, 0.75)
SummonTenButton.BackgroundColor3 = COLORS.Success
SummonTenButton.BorderSizePixel = 0
SummonTenButton.Text = "Pull x10 (900 💎)"
SummonTenButton.TextColor3 = COLORS.Text
SummonTenButton.TextScaled = true
SummonTenButton.Font = Enum.Font.GothamBold
SummonTenButton.Parent = SummonScreen
CreateCorner(SummonTenButton)

-- Pity Display (larger, with glow effect)
local PityDisplayLabel = Instance.new("TextLabel")
PityDisplayLabel.Name = "PityDisplayLabel"
PityDisplayLabel.Size = UDim2.fromScale(0.95, 0.08)
PityDisplayLabel.Position = UDim2.fromScale(0.025, 0.9)
PityDisplayLabel.BackgroundColor3 = COLORS.BackgroundLight
PityDisplayLabel.BorderSizePixel = 0
PityDisplayLabel.Text = "Pity Counter: 0 / 70 - Guaranteed in 70 pulls!"
PityDisplayLabel.TextColor3 = COLORS.TextDark
PityDisplayLabel.TextScaled = true
PityDisplayLabel.Font = Enum.Font.Gotham
PityDisplayLabel.Parent = SummonScreen
CreateCorner(PityDisplayLabel)

--[[
	INVENTORY SCREEN
]]

local InventoryScreen = Instance.new("Frame")
InventoryScreen.Name = "InventoryScreen"
InventoryScreen.Size = UDim2.fromScale(1, 1)
InventoryScreen.BackgroundTransparency = 1
InventoryScreen.Visible = false
InventoryScreen.Parent = ContentArea

-- Filter Bar
local FilterBar = Instance.new("Frame")
FilterBar.Name = "FilterBar"
FilterBar.Size = UDim2.fromScale(1, 0.08)
FilterBar.Position = UDim2.fromScale(0, 0)
FilterBar.BackgroundColor3 = COLORS.BackgroundLight
FilterBar.BorderSizePixel = 0
FilterBar.Parent = InventoryScreen
CreateCorner(FilterBar)

local FilterLabel = Instance.new("TextLabel")
FilterLabel.Size = UDim2.fromScale(0.2, 0.8)
FilterLabel.Position = UDim2.fromScale(0.02, 0.1)
FilterLabel.BackgroundTransparency = 1
FilterLabel.Text = "Filter:"
FilterLabel.TextColor3 = COLORS.Text
FilterLabel.TextScaled = true
FilterLabel.Font = Enum.Font.GothamBold
FilterLabel.TextXAlignment = Enum.TextXAlignment.Left
FilterLabel.Parent = FilterBar

-- Card Grid
local CardScrollFrame = Instance.new("ScrollingFrame")
CardScrollFrame.Name = "CardScrollFrame"
CardScrollFrame.Size = UDim2.fromScale(1, 0.9)
CardScrollFrame.Position = UDim2.fromScale(0, 0.1)
CardScrollFrame.BackgroundTransparency = 1
CardScrollFrame.BorderSizePixel = 0
CardScrollFrame.ScrollBarThickness = 8
CardScrollFrame.Parent = InventoryScreen

local CardGrid = Instance.new("UIGridLayout")
CardGrid.CellSize = UDim2.fromScale(0.22, 0.35)
CardGrid.CellPadding = UDim2.fromScale(0.02, 0.02)
CardGrid.SortOrder = Enum.SortOrder.LayoutOrder
CardGrid.Parent = CardScrollFrame

--[[
	CARD CREATION (Pokemon Card Style)
	Based on the reference image with stats, element, and visual styling
]]

local function CreateCard(idol, parent)
	local cardFrame = Instance.new("Frame")
	cardFrame.Name = "Card_" .. idol.Id
	cardFrame.Size = UDim2.fromScale(0.95, 0.95)
	cardFrame.BackgroundColor3 = Color3.fromRGB(240, 235, 220) -- Card paper color
	cardFrame.BorderSizePixel = 3
	cardFrame.BorderColor3 = COLORS[idol.Rarity] or COLORS.Common
	cardFrame.Parent = parent
	CreateCorner(cardFrame, UDim.new(0, 8))
	
	-- Card Border Effect (double border like Pokemon cards)
	local innerBorder = Instance.new("Frame")
	innerBorder.Size = UDim2.fromScale(0.96, 0.96)
	innerBorder.Position = UDim2.fromScale(0.02, 0.02)
	innerBorder.BackgroundColor3 = Color3.fromRGB(250, 245, 230)
	innerBorder.BorderSizePixel = 2
	innerBorder.BorderColor3 = COLORS[idol.Rarity] or COLORS.Common
	innerBorder.Parent = cardFrame
	CreateCorner(innerBorder, UDim.new(0, 6))
	
	-- Name and Element Icon (Top Left)
	local nameContainer = Instance.new("Frame")
	nameContainer.Size = UDim2.fromScale(0.8, 0.08)
	nameContainer.Position = UDim2.fromScale(0.05, 0.02)
	nameContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	nameContainer.BorderSizePixel = 0
	nameContainer.Parent = innerBorder
	CreateCorner(nameContainer, UDim.new(0, 4))
	
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.fromScale(0.7, 1)
	nameLabel.Position = UDim2.fromScale(0, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = idol.Name
	nameLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	nameLabel.TextScaled = true
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.Parent = nameContainer
	
	local elementLabel = Instance.new("TextLabel")
	elementLabel.Size = UDim2.fromScale(0.25, 1)
	elementLabel.Position = UDim2.fromScale(0.75, 0)
	elementLabel.BackgroundTransparency = 1
	elementLabel.Text = "🔥" -- Element icon (can be customized)
	elementLabel.TextScaled = true
	elementLabel.Parent = nameContainer
	
	-- Image Container (Center)
	local imageContainer = Instance.new("Frame")
	imageContainer.Size = UDim2.fromScale(0.9, 0.45)
	imageContainer.Position = UDim2.fromScale(0.05, 0.12)
	imageContainer.BackgroundColor3 = Color3.fromRGB(100, 150, 200) -- Sky background
	imageContainer.BorderSizePixel = 2
	imageContainer.BorderColor3 = Color3.fromRGB(200, 200, 200)
	imageContainer.Parent = innerBorder
	CreateCorner(imageContainer, UDim.new(0, 4))
	
	-- Gradient background for image area
	CreateGradient(imageContainer, Color3.fromRGB(120, 180, 220), Color3.fromRGB(80, 120, 180), 180)
	
	-- Placeholder Image (replace with actual idol image)
	local idolImage = Instance.new("ImageLabel")
	idolImage.Size = UDim2.fromScale(0.95, 0.95)
	idolImage.Position = UDim2.fromScale(0.025, 0.025)
	idolImage.BackgroundTransparency = 1
	idolImage.Image = idol.Image
	idolImage.ScaleType = Enum.ScaleType.Fit
	idolImage.Parent = imageContainer
	
	-- If no image, show placeholder text
	if idol.Image == "rbxassetid://0" then
		local placeholderText = Instance.new("TextLabel")
		placeholderText.Size = UDim2.fromScale(1, 1)
		placeholderText.BackgroundTransparency = 1
		placeholderText.Text = "📸\n" .. idol.Name
		placeholderText.TextColor3 = COLORS.Text
		placeholderText.TextScaled = true
		placeholderText.Font = Enum.Font.GothamBold
		placeholderText.Parent = idolImage
	end
	
	-- Stats Container (Bottom)
	local statsContainer = Instance.new("Frame")
	statsContainer.Size = UDim2.fromScale(0.9, 0.28)
	statsContainer.Position = UDim2.fromScale(0.05, 0.59)
	statsContainer.BackgroundColor3 = Color3.fromRGB(30, 40, 60)
	statsContainer.BorderSizePixel = 2
	statsContainer.BorderColor3 = COLORS[idol.Rarity]
	statsContainer.Parent = innerBorder
	CreateCorner(statsContainer, UDim.new(0, 4))
	
	-- Stat display in 2 columns (like Pokemon card)
	local statLabels = {
		{name = "HP", value = idol.Stats.HP},
		{name = "Vocal", value = idol.Stats.Vocal},
		{name = "Dance", value = idol.Stats.Dance},
		{name = "Charm", value = idol.Stats.Charisma}
	}
	
	for i, stat in ipairs(statLabels) do
		local row = math.floor((i - 1) / 2)
		local col = (i - 1) % 2
		
		local statLabel = Instance.new("TextLabel")
		statLabel.Size = UDim2.fromScale(0.48, 0.22)
		statLabel.Position = UDim2.fromScale(0.02 + col * 0.5, 0.05 + row * 0.25)
		statLabel.BackgroundColor3 = Color3.fromRGB(50, 60, 80)
		statLabel.BorderSizePixel = 0
		statLabel.Text = "🎲 " .. stat.name .. ": " .. stat.value
		statLabel.TextColor3 = COLORS.Text
		statLabel.TextScaled = true
		statLabel.Font = Enum.Font.Gotham
		statLabel.Parent = statsContainer
		CreateCorner(statLabel, UDim.new(0, 3))
	end
	
	-- Concept/Type Label (Bottom Left)
	local conceptLabel = Instance.new("TextLabel")
	conceptLabel.Size = UDim2.fromScale(0.45, 0.15)
	conceptLabel.Position = UDim2.fromScale(0.05, 0.82)
	conceptLabel.BackgroundTransparency = 1
	conceptLabel.Text = idol.Concept
	conceptLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
	conceptLabel.TextScaled = true
	conceptLabel.Font = Enum.Font.GothamItalic
	conceptLabel.TextXAlignment = Enum.TextXAlignment.Left
	conceptLabel.Parent = statsContainer
	
	-- Rarity Badge (Bottom Right)
	local rarityBadge = Instance.new("Frame")
	rarityBadge.Size = UDim2.fromScale(0.25, 0.18)
	rarityBadge.Position = UDim2.fromScale(0.92, 0.88)
	rarityBadge.AnchorPoint = Vector2.new(1, 0.5)
	rarityBadge.BackgroundColor3 = COLORS[idol.Rarity]
	rarityBadge.BorderSizePixel = 0
	rarityBadge.Parent = innerBorder
	CreateCorner(rarityBadge, UDim.new(1, 0))
	
	-- Add rarity icon/emoji
	local rarityIcon = Instance.new("TextLabel")
	rarityIcon.Size = UDim2.fromScale(1, 1)
	rarityIcon.BackgroundTransparency = 1
	rarityIcon.Text = "⭐"
	rarityIcon.TextScaled = true
	rarityIcon.Parent = rarityBadge
	
	-- Generation Badge (Top Right)
	local genBadge = Instance.new("TextLabel")
	genBadge.Size = UDim2.fromScale(0.15, 0.06)
	genBadge.Position = UDim2.fromScale(0.83, 0.03)
	genBadge.BackgroundColor3 = COLORS.Primary
	genBadge.BorderSizePixel = 0
	genBadge.Text = idol.Generation
	genBadge.TextColor3 = COLORS.Text
	genBadge.TextScaled = true
	genBadge.Font = Enum.Font.GothamBold
	genBadge.Parent = innerBorder
	CreateCorner(genBadge, UDim.new(0, 3))
	
	-- Add holographic effect for Mythic cards
	if idol.Rarity == "Mythic" then
		local holoGradient = CreateGradient(imageContainer, 
			Color3.fromRGB(255, 100, 200), 
			Color3.fromRGB(100, 200, 255), 
			0)
		holoGradient.Transparency = NumberSequence.new(0.7)
		
		-- Animate the gradient
		task.spawn(function()
			local rotation = 0
			while cardFrame.Parent do
				rotation = (rotation + 2) % 360
				holoGradient.Rotation = rotation
				task.wait(0.05)
			end
		end)
	end
	
	return cardFrame
end

--[[
	PACK OPENING ANIMATION
]]

local function ShowPackOpeningAnimation(idol)
	-- Create overlay
	local overlay = Instance.new("Frame")
	overlay.Name = "PackOverlay"
	overlay.Size = UDim2.fromScale(1, 1)
	overlay.Position = UDim2.fromScale(0, 0)
	overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	overlay.BackgroundTransparency = 0.3
	overlay.BorderSizePixel = 0
	overlay.ZIndex = 100
	overlay.Parent = ScreenGui
	
	-- Create pack image
	local pack = Instance.new("Frame")
	pack.Name = "Pack"
	pack.Size = UDim2.fromScale(0.3, 0.4)
	pack.Position = UDim2.fromScale(0.35, 0.3)
	pack.BackgroundColor3 = COLORS.Primary
	pack.BorderSizePixel = 0
	pack.ZIndex = 101
	pack.Parent = overlay
	CreateCorner(pack, UDim.new(0, 20))
	CreateGradient(pack, COLORS.Primary, COLORS.Secondary, 45)
	
	local packLabel = Instance.new("TextLabel")
	packLabel.Size = UDim2.fromScale(0.8, 0.3)
	packLabel.Position = UDim2.fromScale(0.1, 0.35)
	packLabel.BackgroundTransparency = 1
	packLabel.Text = "K-POP\nGACHA"
	packLabel.TextColor3 = COLORS.Text
	packLabel.TextScaled = true
	packLabel.Font = Enum.Font.GothamBold
	packLabel.ZIndex = 102
	packLabel.Parent = pack
	
	-- Shake animation
	for i = 1, 6 do
		TweenObject(pack, {Rotation = 5}, 0.1, Enum.EasingStyle.Elastic)
		task.wait(0.1)
		TweenObject(pack, {Rotation = -5}, 0.1, Enum.EasingStyle.Elastic)
		task.wait(0.1)
	end
	TweenObject(pack, {Rotation = 0}, 0.1)
	task.wait(0.2)
	
	-- Flash effect
	local flash = Instance.new("Frame")
	flash.Size = UDim2.fromScale(1, 1)
	flash.Position = UDim2.fromScale(0, 0)
	flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	flash.BorderSizePixel = 0
	flash.ZIndex = 150
	flash.Parent = overlay
	
	TweenObject(flash, {BackgroundTransparency = 1}, 0.5)
	task.wait(0.5)
	flash:Destroy()
	
	-- Remove pack
	pack:Destroy()
	
	-- Show card with flip animation
	local cardContainer = Instance.new("Frame")
	cardContainer.Name = "CardReveal"
	cardContainer.Size = UDim2.fromScale(0.4, 0.7)
	cardContainer.Position = UDim2.fromScale(0.3, 0.15)
	cardContainer.BackgroundTransparency = 1
	cardContainer.ZIndex = 101
	cardContainer.Parent = overlay
	
	local card = CreateCard(idol, cardContainer)
	card.Size = UDim2.fromScale(1, 1)
	card.Position = UDim2.fromScale(0, 0)
	card.ZIndex = 101
	
	-- Flip animation (scale X to 0, then back)
	card.Size = UDim2.fromScale(0, 1)
	TweenObject(card, {Size = UDim2.fromScale(1, 1)}, 0.5, Enum.EasingStyle.Back)
	
	-- Scale up with elastic easing
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	TweenObject(card, {Size = UDim2.fromScale(1.2, 1.2)}, 0.3, Enum.EasingStyle.Elastic)
	task.wait(0.3)
	TweenObject(card, {Size = UDim2.fromScale(1, 1)}, 0.2)
	
	-- Add particle effect for Legendary/Mythic
	if idol.Rarity == "Legendary" or idol.Rarity == "Mythic" then
		-- Add glowing border
		card.BorderSizePixel = 5
		card.BorderColor3 = COLORS[idol.Rarity]
		
		-- Pulse animation
		task.spawn(function()
			for i = 1, 5 do
				TweenObject(card, {BorderSizePixel = 8}, 0.3)
				task.wait(0.3)
				TweenObject(card, {BorderSizePixel = 5}, 0.3)
				task.wait(0.3)
			end
		end)
	end
	
	-- Close button
	local closeButton = Instance.new("TextButton")
	closeButton.Name = "CloseButton"
	closeButton.Size = UDim2.fromScale(0.3, 0.08)
	closeButton.Position = UDim2.fromScale(0.35, 0.9)
	closeButton.BackgroundColor3 = COLORS.Success
	closeButton.BorderSizePixel = 0
	closeButton.Text = "Continue"
	closeButton.TextColor3 = COLORS.Text
	closeButton.TextScaled = true
	closeButton.Font = Enum.Font.GothamBold
	closeButton.ZIndex = 102
	closeButton.Parent = overlay
	CreateCorner(closeButton)
	
	closeButton.MouseButton1Click:Connect(function()
		TweenObject(overlay, {BackgroundTransparency = 1}, 0.3)
		TweenObject(cardContainer, {Position = UDim2.fromScale(0.3, -1)}, 0.5, Enum.EasingStyle.Back)
		task.wait(0.5)
		overlay:Destroy()
	end)
end

--[[
	NETWORK FUNCTIONS
]]

local function UpdatePlayerData()
	local success, data = pcall(function()
		return GetPlayerDataRemote:InvokeServer()
	end)
	
	if success and data then
		PlayerData.Currency = data.Currency
		PlayerData.PityCounter = data.PityCounter
		PlayerData.OwnedCards = data.OwnedCards
		
		CurrencyLabel.Text = "💎 " .. data.Currency
		PityLabel.Text = "Pity: " .. data.PityCounter .. "/70"
		PityDisplayLabel.Text = "Pity Counter: " .. data.PityCounter .. " / 70 - Guaranteed in " .. (70 - data.PityCounter) .. " pulls!"
		
		-- Add glow effect if pity > 60
		if data.PityCounter > 60 then
			PityLabel.BackgroundColor3 = COLORS.Warning
			PityDisplayLabel.BackgroundColor3 = COLORS.Warning
			
			-- Pulse animation
			task.spawn(function()
				while data.PityCounter > 60 and PityLabel.Parent do
					TweenObject(PityLabel, {BackgroundColor3 = COLORS.Legendary}, 0.5)
					TweenObject(PityDisplayLabel, {BackgroundColor3 = COLORS.Legendary}, 0.5)
					task.wait(0.5)
					TweenObject(PityLabel, {BackgroundColor3 = COLORS.Warning}, 0.5)
					TweenObject(PityDisplayLabel, {BackgroundColor3 = COLORS.Warning}, 0.5)
					task.wait(0.5)
				end
			end)
		else
			PityLabel.BackgroundColor3 = COLORS.Secondary
			PityDisplayLabel.BackgroundColor3 = COLORS.BackgroundLight
		end
	end
end

local function UpdateRotationState()
	local success, state = pcall(function()
		return GetRotationStateRemote:InvokeServer()
	end)
	
	if success and state then
		CurrentEraLabel.Text = "Current Era: " .. state.CurrentGeneration
		CountdownLabel.Text = "⏰ Next Rotation: " .. FormatTime(state.TimeRemaining)
		
		-- Update featured text based on generation
		local genIdols = CardDatabase:GetIdolsByGeneration(state.CurrentGeneration)
		local featuredNames = {}
		for i = 1, math.min(3, #genIdols) do
			table.insert(featuredNames, genIdols[i].Name)
		end
		FeaturedLabel.Text = "Pull now for " .. state.CurrentGeneration .. " Legends!\n✨ " .. table.concat(featuredNames, " • ") .. " ✨"
	end
end

local function PerformSummon(bannerType)
	-- Disable buttons during summon
	SummonSingleButton.Active = false
	SummonTenButton.Active = false
	
	local success, result = pcall(function()
		return SummonCardRemote:InvokeServer(bannerType)
	end)
	
	if success and result then
		if result.Success then
			-- Show pack opening animation
			ShowPackOpeningAnimation(result.Idol)
			
			-- Update player data
			UpdatePlayerData()
		else
			-- Show error message
			warn("Summon failed:", result.Message)
			-- TODO: Show UI error notification
		end
	else
		warn("Network error during summon")
	end
	
	-- Re-enable buttons
	SummonSingleButton.Active = true
	SummonTenButton.Active = true
end

--[[
	SCREEN NAVIGATION
]]

function ShowSummonScreen()
	SummonScreen.Visible = true
	InventoryScreen.Visible = false
	CurrentScreen = "Summon"
	UpdateRotationState()
end

function ShowInventoryScreen()
	SummonScreen.Visible = false
	InventoryScreen.Visible = true
	CurrentScreen = "Inventory"
	
	-- Clear existing cards
	for _, child in ipairs(CardScrollFrame:GetChildren()) do
		if child:IsA("Frame") and child.Name:match("Card_") then
			child:Destroy()
		end
	end
	
	-- Display owned cards
	for _, cardId in ipairs(PlayerData.OwnedCards) do
		local idol = CardDatabase:GetIdolById(cardId)
		if idol then
			CreateCard(idol, CardScrollFrame)
		end
	end
	
	-- Update canvas size
	CardScrollFrame.CanvasSize = UDim2.fromScale(0, math.ceil(#PlayerData.OwnedCards / 4) * 0.37)
end

--[[
	BUTTON CONNECTIONS
]]

SummonSingleButton.MouseButton1Click:Connect(function()
	PerformSummon("Main")
end)

SummonTenButton.MouseButton1Click:Connect(function()
	-- TODO: Implement 10-pull logic
	warn("10-pull not yet implemented")
end)

MainBannerTab.MouseButton1Click:Connect(function()
	MainBannerTab.BackgroundColor3 = COLORS.Primary
	MainBannerTab.TextColor3 = COLORS.Text
	LimitedBannerTab.BackgroundColor3 = COLORS.BackgroundLight
	LimitedBannerTab.TextColor3 = COLORS.TextDark
	UpdateRotationState()
end)

LimitedBannerTab.MouseButton1Click:Connect(function()
	LimitedBannerTab.BackgroundColor3 = COLORS.Primary
	LimitedBannerTab.TextColor3 = COLORS.Text
	MainBannerTab.BackgroundColor3 = COLORS.BackgroundLight
	MainBannerTab.TextColor3 = COLORS.TextDark
	
	-- Update display for limited banner
	CurrentEraLabel.Text = "💝 Valentine's Event 💝"
	CountdownLabel.Text = "⏰ Event Ends: 7 Days"
	FeaturedLabel.Text = "Limited Valentine Cards!\n✨ Special Love Themed Idols ✨"
	CreateGradient(BannerDisplay, Color3.fromRGB(255, 100, 150), Color3.fromRGB(255, 200, 100), 45)
end)

--[[
	AUTO-UPDATE LOOPS
]]

-- Update countdown timer every second
task.spawn(function()
	while true do
		if CurrentScreen == "Summon" then
			UpdateRotationState()
		end
		task.wait(1)
	end
end)

-- Initial data load
UpdatePlayerData()
ShowSummonScreen()

print("✨ K-Pop Gacha Client UI Loaded!")
