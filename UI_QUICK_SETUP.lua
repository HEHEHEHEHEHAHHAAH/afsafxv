--[[
    UI QUICK SETUP SCRIPT
    
    This is a HELPER script to quickly generate the UI structure.
    
    HOW TO USE:
    1. Place this script in StarterGui as a LocalScript
    2. Run the game ONCE in Play Solo
    3. The UI will be created automatically
    4. STOP the game
    5. Copy the created ScreenGui to StarterGui in Studio
    6. DELETE this helper script
    7. Add the GameClient.lua script to the ScreenGui
    
    This is ONLY for initial setup to save time!
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Wait a moment
wait(1)

-- Create main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GachaGameUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Helper function to create UICorner
local function AddCorner(frame, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 12)
    corner.Parent = frame
end

-- ========================================
-- CURRENCY FRAME (Bottom Left)
-- ========================================
local currencyFrame = Instance.new("Frame")
currencyFrame.Name = "CurrencyFrame"
currencyFrame.Size = UDim2.fromScale(0.25, 0.08)
currencyFrame.Position = UDim2.fromScale(0.02, 0.9)
currencyFrame.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
currencyFrame.BorderSizePixel = 0
currencyFrame.Parent = screenGui
AddCorner(currencyFrame, 12)

local currencyLabel = Instance.new("TextLabel")
currencyLabel.Name = "CurrencyLabel"
currencyLabel.Size = UDim2.fromScale(0.48, 0.8)
currencyLabel.Position = UDim2.fromScale(0.02, 0.1)
currencyLabel.BackgroundTransparency = 1
currencyLabel.Text = "💰 1000"
currencyLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
currencyLabel.Font = Enum.Font.GothamBold
currencyLabel.TextScaled = true
currencyLabel.Parent = currencyFrame

local gemsLabel = Instance.new("TextLabel")
gemsLabel.Name = "GemsLabel"
gemsLabel.Size = UDim2.fromScale(0.48, 0.8)
gemsLabel.Position = UDim2.fromScale(0.5, 0.1)
gemsLabel.BackgroundTransparency = 1
gemsLabel.Text = "💎 500"
gemsLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
gemsLabel.Font = Enum.Font.GothamBold
gemsLabel.TextScaled = true
gemsLabel.Parent = currencyFrame

-- ========================================
-- LEFT BUTTONS (Left Side)
-- ========================================
local leftButtons = Instance.new("Frame")
leftButtons.Name = "LeftButtons"
leftButtons.Size = UDim2.fromScale(0.15, 0.4)
leftButtons.Position = UDim2.fromScale(0.02, 0.3)
leftButtons.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
leftButtons.BackgroundTransparency = 0.3
leftButtons.BorderSizePixel = 0
leftButtons.Parent = screenGui
AddCorner(leftButtons, 12)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 10)
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
listLayout.Parent = leftButtons

-- Summon Button
local summonButton = Instance.new("TextButton")
summonButton.Name = "SummonButton"
summonButton.Size = UDim2.fromScale(0.9, 0.28)
summonButton.BackgroundColor3 = Color3.fromRGB(100, 80, 255)
summonButton.Text = "Main Banner"
summonButton.TextColor3 = Color3.fromRGB(240, 240, 240)
summonButton.Font = Enum.Font.GothamBold
summonButton.TextScaled = true
summonButton.BorderSizePixel = 0
summonButton.Parent = leftButtons
AddCorner(summonButton, 10)

-- Limited Summon Button
local limitedSummonButton = Instance.new("TextButton")
limitedSummonButton.Name = "LimitedSummonButton"
limitedSummonButton.Size = UDim2.fromScale(0.9, 0.28)
limitedSummonButton.BackgroundColor3 = Color3.fromRGB(255, 100, 180)
limitedSummonButton.Text = "Limited Banner"
limitedSummonButton.TextColor3 = Color3.fromRGB(240, 240, 240)
limitedSummonButton.Font = Enum.Font.GothamBold
limitedSummonButton.TextScaled = true
limitedSummonButton.BorderSizePixel = 0
limitedSummonButton.Parent = leftButtons
AddCorner(limitedSummonButton, 10)

-- Inventory Button
local inventoryButton = Instance.new("TextButton")
inventoryButton.Name = "InventoryButton"
inventoryButton.Size = UDim2.fromScale(0.9, 0.28)
inventoryButton.BackgroundColor3 = Color3.fromRGB(50, 200, 255)
inventoryButton.Text = "Inventory"
inventoryButton.TextColor3 = Color3.fromRGB(240, 240, 240)
inventoryButton.Font = Enum.Font.GothamBold
inventoryButton.TextScaled = true
inventoryButton.BorderSizePixel = 0
inventoryButton.Parent = leftButtons
AddCorner(inventoryButton, 10)

-- ========================================
-- BANNER INFO (Top Center)
-- ========================================
local bannerInfo = Instance.new("Frame")
bannerInfo.Name = "BannerInfo"
bannerInfo.Size = UDim2.fromScale(0.4, 0.15)
bannerInfo.Position = UDim2.fromScale(0.5, 0.1)
bannerInfo.AnchorPoint = Vector2.new(0.5, 0.5)
bannerInfo.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
bannerInfo.BorderSizePixel = 0
bannerInfo.Parent = screenGui
AddCorner(bannerInfo, 12)

local currentEraLabel = Instance.new("TextLabel")
currentEraLabel.Name = "CurrentEraLabel"
currentEraLabel.Size = UDim2.fromScale(0.9, 0.3)
currentEraLabel.Position = UDim2.fromScale(0.5, 0.25)
currentEraLabel.AnchorPoint = Vector2.new(0.5, 0.5)
currentEraLabel.BackgroundTransparency = 1
currentEraLabel.Text = "Current Era: Gen 2"
currentEraLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
currentEraLabel.Font = Enum.Font.GothamBold
currentEraLabel.TextScaled = true
currentEraLabel.Parent = bannerInfo

local timerLabel = Instance.new("TextLabel")
timerLabel.Name = "TimerLabel"
timerLabel.Size = UDim2.fromScale(0.9, 0.25)
timerLabel.Position = UDim2.fromScale(0.5, 0.6)
timerLabel.AnchorPoint = Vector2.new(0.5, 0.5)
timerLabel.BackgroundTransparency = 1
timerLabel.Text = "⏱️ 14:59"
timerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
timerLabel.Font = Enum.Font.Gotham
timerLabel.TextScaled = true
timerLabel.Parent = bannerInfo

local pityLabel = Instance.new("TextLabel")
pityLabel.Name = "PityLabel"
pityLabel.Size = UDim2.fromScale(0.9, 0.25)
pityLabel.Position = UDim2.fromScale(0.5, 0.85)
pityLabel.AnchorPoint = Vector2.new(0.5, 0.5)
pityLabel.BackgroundTransparency = 1
pityLabel.Text = "Pity: 0/70"
pityLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
pityLabel.Font = Enum.Font.Gotham
pityLabel.TextScaled = true
pityLabel.Parent = bannerInfo

-- ========================================
-- INVENTORY FRAME (Full Screen Overlay)
-- ========================================
local inventoryFrame = Instance.new("Frame")
inventoryFrame.Name = "InventoryFrame"
inventoryFrame.Size = UDim2.fromScale(0.9, 0.85)
inventoryFrame.Position = UDim2.fromScale(0.5, 0.5)
inventoryFrame.AnchorPoint = Vector2.new(0.5, 0.5)
inventoryFrame.BackgroundColor3 = Color3.fromRGB(25, 28, 35)
inventoryFrame.BorderSizePixel = 0
inventoryFrame.Visible = false
inventoryFrame.ZIndex = 50
inventoryFrame.Parent = screenGui
AddCorner(inventoryFrame, 16)

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.fromScale(0.8, 0.08)
titleLabel.Position = UDim2.fromScale(0.5, 0.06)
titleLabel.AnchorPoint = Vector2.new(0.5, 0.5)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "My Collection"
titleLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextScaled = true
titleLabel.ZIndex = 51
titleLabel.Parent = inventoryFrame

-- Close Button
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.fromScale(0.08, 0.06)
closeButton.Position = UDim2.fromScale(0.95, 0.05)
closeButton.AnchorPoint = Vector2.new(1, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextScaled = true
closeButton.BorderSizePixel = 0
closeButton.ZIndex = 51
closeButton.Parent = inventoryFrame
AddCorner(closeButton, 8)

-- Close functionality
closeButton.MouseButton1Click:Connect(function()
    inventoryFrame.Visible = false
end)

-- Inventory open functionality
inventoryButton.MouseButton1Click:Connect(function()
    inventoryFrame.Visible = true
end)

-- Scroll Frame
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "ScrollFrame"
scrollFrame.Size = UDim2.fromScale(0.95, 0.8)
scrollFrame.Position = UDim2.fromScale(0.5, 0.55)
scrollFrame.AnchorPoint = Vector2.new(0.5, 0.5)
scrollFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 8
scrollFrame.ZIndex = 51
scrollFrame.Parent = inventoryFrame
AddCorner(scrollFrame, 12)

-- Grid Layout
local gridLayout = Instance.new("UIGridLayout")
gridLayout.CellSize = UDim2.fromScale(0.22, 0.35)
gridLayout.CellPadding = UDim2.fromScale(0.02, 0.02)
gridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
gridLayout.Parent = scrollFrame

print("✅ GachaGameUI created successfully!")
print("📝 Next steps:")
print("1. STOP the game")
print("2. Copy the 'GachaGameUI' ScreenGui to StarterGui")
print("3. DELETE this UI_QUICK_SETUP script")
print("4. Add GameClient.lua to the ScreenGui")
