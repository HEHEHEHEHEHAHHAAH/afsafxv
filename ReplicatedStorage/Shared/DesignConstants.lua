--[[
	DesignConstants.lua
	Centralized design system for K-Pop Idol Card Battle Game
	Contains all colors, sizes, animations, and style constants
]]

local DesignConstants = {}

-- Rarity Colors
DesignConstants.RarityColors = {
	Common = Color3.fromRGB(128, 128, 128), -- Gray
	Rare = Color3.fromRGB(70, 130, 255), -- Blue
	Epic = Color3.fromRGB(150, 70, 255), -- Purple
	Legendary = Color3.fromRGB(255, 215, 0), -- Gold
	Mythic = Color3.fromRGB(255, 100, 255) -- Rainbow (base color)
}

-- Rarity Names
DesignConstants.RarityOrder = {"Common", "Rare", "Epic", "Legendary", "Mythic"}

-- Glow Colors for Pack Opening
DesignConstants.GlowColors = {
	Common = Color3.fromRGB(180, 180, 180),
	Rare = Color3.fromRGB(100, 180, 255),
	Epic = Color3.fromRGB(180, 100, 255),
	Legendary = Color3.fromRGB(255, 235, 100),
	Mythic = Color3.fromRGB(255, 150, 255)
}

-- UI Colors
DesignConstants.UIColors = {
	Background = Color3.fromRGB(20, 20, 30),
	Panel = Color3.fromRGB(30, 30, 45),
	Accent = Color3.fromRGB(255, 100, 150), -- K-Pop Pink
	AccentHover = Color3.fromRGB(255, 130, 170),
	Text = Color3.fromRGB(255, 255, 255),
	TextSecondary = Color3.fromRGB(200, 200, 220),
	Border = Color3.fromRGB(60, 60, 80),
	Success = Color3.fromRGB(80, 220, 120),
	Warning = Color3.fromRGB(255, 200, 80),
	Error = Color3.fromRGB(255, 80, 80),
	Limited = Color3.fromRGB(255, 200, 0) -- Gold for limited banners
}

-- Button Colors
DesignConstants.ButtonColors = {
	Battle = Color3.fromRGB(255, 100, 100),
	Summon = Color3.fromRGB(255, 150, 200),
	Inventory = Color3.fromRGB(150, 200, 255),
	Shop = Color3.fromRGB(150, 255, 150),
	Quests = Color3.fromRGB(255, 200, 100)
}

-- Corner Radius
DesignConstants.CornerRadius = {
	Small = UDim.new(0, 8),
	Medium = UDim.new(0, 12),
	Large = UDim.new(0, 16),
	ExtraLarge = UDim.new(0, 24)
}

-- Border Thickness
DesignConstants.BorderThickness = {
	Thin = 1,
	Normal = 2,
	Thick = 3,
	ExtraThick = 4
}

-- Font Sizes
DesignConstants.FontSize = {
	Small = 14,
	Normal = 16,
	Medium = 18,
	Large = 24,
	ExtraLarge = 32,
	Huge = 48
}

-- Animation Durations (seconds)
DesignConstants.AnimationTime = {
	Fast = 0.15,
	Normal = 0.3,
	Slow = 0.5,
	PackOpen = 2.0,
	CardReveal = 1.5
}

-- Easing Styles
DesignConstants.EasingStyle = {
	Default = Enum.EasingStyle.Quad,
	Bounce = Enum.EasingStyle.Bounce,
	Elastic = Enum.EasingStyle.Elastic,
	Smooth = Enum.EasingStyle.Sine
}

-- Z-Index Layers
DesignConstants.ZIndex = {
	Background = 1,
	Content = 2,
	Card = 3,
	Panel = 4,
	Overlay = 5,
	Animation = 6,
	Popup = 7,
	TopMost = 8
}

-- Pity System
DesignConstants.PityCounts = {
	MainBanner = 70,
	EventBanner = 70,
	FeaturedBanner = 50
}

-- Grid Layout
DesignConstants.InventoryGrid = {
	Columns = 4,
	CellPadding = UDim2.new(0, 10, 0, 10),
	CellSize = UDim2.new(0, 120, 0, 160)
}

-- Blur Effect
DesignConstants.BlurSize = 24

return DesignConstants
