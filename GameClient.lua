--[[
    LocalScript: GameClient
    Location: StarterGui (inside ScreenGui)
    
    Handles:
    - Modern UI generation
    - Pack opening animations
    - Inventory display
    - User input
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Wait for modules and remotes
local CardDatabase = require(ReplicatedStorage:WaitForChild("CardDatabase"))
local RemotesFolder = ReplicatedStorage:WaitForChild("Remotes")
local SummonRemote = RemotesFolder:WaitForChild("Summon")
local GetRotationStateRemote = RemotesFolder:WaitForChild("GetRotationState")
local GetPlayerDataRemote = RemotesFolder:WaitForChild("GetPlayerData")

-- UI References (will be set after finding elements)
local ScreenGui = script.Parent
local CurrencyLabel
local GemsLabel
local PityLabel
local SummonButton
local LimitedSummonButton
local InventoryButton
local CurrentEraLabel
local TimerLabel
local CardDisplayFrame
local InventoryFrame
local FilterGenDropdown
local FilterRarityDropdown

-- Player data cache
local PlayerData = {
    Currency = 0,
    Gems = 0,
    PityCounter = 0,
    Inventory = {}
}

-- Current rotation state
local RotationState = {
    CurrentGeneration = "Gen 2",
    TimeRemaining = 0
}

-- Colors
local COLORS = {
    Background = Color3.fromRGB(20, 22, 28),
    Primary = Color3.fromRGB(100, 80, 255),
    Secondary = Color3.fromRGB(255, 100, 180),
    Accent = Color3.fromRGB(50, 200, 255),
    Text = Color3.fromRGB(240, 240, 240),
    
    -- Rarity colors
    Common = Color3.fromRGB(150, 150, 150),
    Rare = Color3.fromRGB(100, 150, 255),
    Epic = Color3.fromRGB(180, 100, 255),
    Legendary = Color3.fromRGB(255, 200, 50),
    Mythic = Color3.fromRGB(255, 100, 255)
}

-- Helper: Create UICorner
local function AddCorner(frame, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 12)
    corner.Parent = frame
    return corner
end

-- Helper: Create UIGradient
local function AddGradient(frame, color1, color2, rotation)
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(color1, color2)
    gradient.Rotation = rotation or 0
    gradient.Parent = frame
    return gradient
end

-- Helper: Format time as MM:SS
local function FormatTime(seconds)
    local minutes = math.floor(seconds / 60)
    local secs = seconds % 60
    return string.format("%02d:%02d", minutes, secs)
end

-- Fetch player data from server
local function UpdatePlayerData()
    local success, result = pcall(function()
        return GetPlayerDataRemote:InvokeServer()
    end)
    
    if success and result.Success then
        PlayerData.Currency = result.Currency
        PlayerData.Gems = result.Gems
        PlayerData.PityCounter = result.PityCounter
        PlayerData.Inventory = result.Inventory
        
        -- Update UI
        if CurrencyLabel then
            CurrencyLabel.Text = "💰 " .. PlayerData.Currency
        end
        if GemsLabel then
            GemsLabel.Text = "💎 " .. PlayerData.Gems
        end
        if PityLabel then
            PityLabel.Text = "Pity: " .. PlayerData.PityCounter .. "/70"
            
            -- Add glow effect if pity > 60
            if PlayerData.PityCounter > 60 then
                PityLabel.TextColor3 = COLORS.Legendary
                PityLabel.Font = Enum.Font.GothamBold
            else
                PityLabel.TextColor3 = COLORS.Text
                PityLabel.Font = Enum.Font.Gotham
            end
        end
    end
end

-- Fetch rotation state from server
local function UpdateRotationState()
    local success, result = pcall(function()
        return GetRotationStateRemote:InvokeServer()
    end)
    
    if success then
        RotationState.CurrentGeneration = result.CurrentGeneration
        RotationState.TimeRemaining = result.TimeRemaining
        
        -- Update UI
        if CurrentEraLabel then
            CurrentEraLabel.Text = "Current Era: " .. RotationState.CurrentGeneration
        end
    end
end

-- Create pack opening animation
local function PlayPackOpeningAnimation(idolData, callback)
    -- Create overlay
    local overlay = Instance.new("Frame")
    overlay.Name = "PackOverlay"
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.Position = UDim2.fromScale(0, 0)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 1
    overlay.ZIndex = 100
    overlay.Parent = ScreenGui
    
    -- Fade in overlay
    TweenService:Create(overlay, TweenInfo.new(0.5), {BackgroundTransparency = 0.7}):Play()
    
    -- Create pack image
    local pack = Instance.new("ImageLabel")
    pack.Name = "Pack"
    pack.Size = UDim2.fromScale(0.3, 0.4)
    pack.Position = UDim2.fromScale(0.5, 0.5)
    pack.AnchorPoint = Vector2.new(0.5, 0.5)
    pack.BackgroundColor3 = COLORS.Primary
    pack.Image = "rbxassetid://0" -- Placeholder
    pack.Parent = overlay
    AddCorner(pack, 20)
    
    -- Shake animation
    wait(0.5)
    for i = 1, 5 do
        local shakeTween = TweenService:Create(pack, TweenInfo.new(0.1), {Rotation = math.random(-10, 10)})
        shakeTween:Play()
        shakeTween.Completed:Wait()
    end
    
    -- White flash
    local flash = Instance.new("Frame")
    flash.Size = UDim2.fromScale(1, 1)
    flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    flash.BackgroundTransparency = 1
    flash.ZIndex = 101
    flash.Parent = overlay
    
    TweenService:Create(flash, TweenInfo.new(0.2), {BackgroundTransparency = 0}):Play()
    wait(0.2)
    TweenService:Create(flash, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    
    -- Remove pack, show card
    pack:Destroy()
    
    -- Create card
    local card = CreateIdolCard(idolData, overlay)
    card.Size = UDim2.fromScale(0, 0)
    card.Position = UDim2.fromScale(0.5, 0.5)
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    
    -- Flip and scale animation
    local flipTween = TweenService:Create(card, TweenInfo.new(0.8, Enum.EasingStyle.Elastic), {
        Size = UDim2.fromScale(0.4, 0.6),
        Rotation = 360
    })
    flipTween:Play()
    
    -- Add particles for legendary/mythic
    if idolData.Rarity == "Legendary" or idolData.Rarity == "Mythic" then
        -- Create particle effect
        local particles = Instance.new("Frame")
        particles.Size = UDim2.fromScale(1, 1)
        particles.BackgroundTransparency = 1
        particles.ZIndex = 99
        particles.Parent = card
        
        if idolData.Rarity == "Mythic" then
            -- Rainbow gradient animation
            local gradient = AddGradient(card, COLORS.Mythic, COLORS.Legendary, 0)
            spawn(function()
                local connection
                connection = RunService.RenderStepped:Connect(function()
                    if not card or not card.Parent then
                        connection:Disconnect()
                        return
                    end
                    gradient.Rotation = (gradient.Rotation + 2) % 360
                end)
            end)
        end
    end
    
    -- Close button
    wait(1)
    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.fromScale(0.2, 0.08)
    closeButton.Position = UDim2.fromScale(0.5, 0.85)
    closeButton.AnchorPoint = Vector2.new(0.5, 0.5)
    closeButton.BackgroundColor3 = COLORS.Primary
    closeButton.Text = "Continue"
    closeButton.TextColor3 = COLORS.Text
    closeButton.Font = Enum.Font.GothamBold
    closeButton.TextScaled = true
    closeButton.ZIndex = 102
    closeButton.Parent = overlay
    AddCorner(closeButton)
    
    closeButton.MouseButton1Click:Connect(function()
        overlay:Destroy()
        if callback then callback() end
    end)
end

-- Create idol card (Pokemon-style)
function CreateIdolCard(idolData, parent)
    local cardFrame = Instance.new("Frame")
    cardFrame.Name = "IdolCard"
    cardFrame.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
    cardFrame.BorderSizePixel = 0
    cardFrame.Parent = parent
    AddCorner(cardFrame, 16)
    
    -- Border based on rarity
    local border = Instance.new("Frame")
    border.Size = UDim2.fromScale(1, 1)
    border.BackgroundTransparency = 1
    border.BorderSizePixel = 4
    border.BorderColor3 = COLORS[idolData.Rarity] or COLORS.Common
    border.ZIndex = cardFrame.ZIndex + 1
    border.Parent = cardFrame
    AddCorner(border, 16)
    
    -- Header section
    local header = Instance.new("Frame")
    header.Size = UDim2.fromScale(0.9, 0.12)
    header.Position = UDim2.fromScale(0.5, 0.08)
    header.AnchorPoint = Vector2.new(0.5, 0.5)
    header.BackgroundColor3 = COLORS[idolData.Rarity]
    header.Parent = cardFrame
    AddCorner(header, 8)
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.fromScale(0.9, 0.8)
    nameLabel.Position = UDim2.fromScale(0.5, 0.5)
    nameLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = idolData.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextScaled = true
    nameLabel.Parent = header
    
    -- Image section
    local imageFrame = Instance.new("ImageLabel")
    imageFrame.Size = UDim2.fromScale(0.8, 0.45)
    imageFrame.Position = UDim2.fromScale(0.5, 0.38)
    imageFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    imageFrame.BackgroundColor3 = Color3.fromRGB(200, 220, 255)
    imageFrame.Image = idolData.Image
    imageFrame.ScaleType = Enum.ScaleType.Fit
    imageFrame.Parent = cardFrame
    AddCorner(imageFrame, 12)
    
    -- Stats section
    local statsFrame = Instance.new("Frame")
    statsFrame.Size = UDim2.fromScale(0.9, 0.25)
    statsFrame.Position = UDim2.fromScale(0.5, 0.75)
    statsFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    statsFrame.BackgroundColor3 = Color3.fromRGB(30, 40, 60)
    statsFrame.Parent = cardFrame
    AddCorner(statsFrame, 12)
    
    local statsLayout = Instance.new("UIGridLayout")
    statsLayout.CellSize = UDim2.fromScale(0.48, 0.45)
    statsLayout.CellPadding = UDim2.fromScale(0.02, 0.05)
    statsLayout.Parent = statsFrame
    
    -- HP, Vocal, Dance, Charisma
    local statNames = {"HP", "Vocal", "Dance", "Charisma"}
    for _, statName in ipairs(statNames) do
        local statLabel = Instance.new("TextLabel")
        statLabel.BackgroundTransparency = 1
        statLabel.Text = statName .. ": " .. idolData.Stats[statName]
        statLabel.TextColor3 = COLORS.Text
        statLabel.Font = Enum.Font.Gotham
        statLabel.TextScaled = true
        statLabel.Parent = statsFrame
    end
    
    -- Footer with group and generation
    local footerLabel = Instance.new("TextLabel")
    footerLabel.Size = UDim2.fromScale(0.9, 0.08)
    footerLabel.Position = UDim2.fromScale(0.5, 0.93)
    footerLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    footerLabel.BackgroundTransparency = 1
    footerLabel.Text = idolData.Group .. " • " .. idolData.Generation
    footerLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
    footerLabel.Font = Enum.Font.Gotham
    footerLabel.TextScaled = true
    footerLabel.Parent = cardFrame
    
    return cardFrame
end

-- Summon button handler
local function OnSummonClicked(bannerType)
    -- Disable button during animation
    if SummonButton then SummonButton.Active = false end
    if LimitedSummonButton then LimitedSummonButton.Active = false end
    
    local success, result = pcall(function()
        return SummonRemote:InvokeServer(bannerType)
    end)
    
    if success and result.Success then
        -- Play animation
        PlayPackOpeningAnimation(result.Idol, function()
            -- Update data after animation
            UpdatePlayerData()
            
            -- Re-enable buttons
            if SummonButton then SummonButton.Active = true end
            if LimitedSummonButton then LimitedSummonButton.Active = true end
        end)
    else
        warn("Summon failed: " .. tostring(result.Message))
        -- Re-enable buttons
        if SummonButton then SummonButton.Active = true end
        if LimitedSummonButton then LimitedSummonButton.Active = true end
    end
end

-- Display inventory
local function ShowInventory()
    if not InventoryFrame then return end
    
    InventoryFrame.Visible = true
    
    -- Clear existing cards
    for _, child in ipairs(InventoryFrame:GetChildren()) do
        if child:IsA("Frame") and child.Name == "IdolCard" then
            child:Destroy()
        end
    end
    
    -- Create grid
    local scrollFrame = InventoryFrame:FindFirstChild("ScrollFrame")
    if not scrollFrame then return end
    
    for i, inventoryItem in ipairs(PlayerData.Inventory) do
        local idol = CardDatabase:GetIdolById(inventoryItem.IdolId)
        if idol then
            local card = CreateIdolCard(idol, scrollFrame)
            card.Size = UDim2.fromScale(0.22, 0.35)
        end
    end
end

-- Timer update loop
spawn(function()
    while true do
        wait(1)
        if RotationState.TimeRemaining > 0 then
            RotationState.TimeRemaining = RotationState.TimeRemaining - 1
            if TimerLabel then
                TimerLabel.Text = "⏱️ " .. FormatTime(RotationState.TimeRemaining)
            end
        else
            -- Rotation ended, fetch new state
            UpdateRotationState()
        end
    end
end)

-- Initial data fetch
wait(1)
UpdatePlayerData()
UpdateRotationState()

-- Connect UI elements (assuming they exist in the ScreenGui)
-- You'll need to create these in Roblox Studio first
SummonButton = ScreenGui:FindFirstChild("SummonButton", true)
LimitedSummonButton = ScreenGui:FindFirstChild("LimitedSummonButton", true)
InventoryButton = ScreenGui:FindFirstChild("InventoryButton", true)
CurrencyLabel = ScreenGui:FindFirstChild("CurrencyLabel", true)
GemsLabel = ScreenGui:FindFirstChild("GemsLabel", true)
PityLabel = ScreenGui:FindFirstChild("PityLabel", true)
CurrentEraLabel = ScreenGui:FindFirstChild("CurrentEraLabel", true)
TimerLabel = ScreenGui:FindFirstChild("TimerLabel", true)
InventoryFrame = ScreenGui:FindFirstChild("InventoryFrame", true)

if SummonButton then
    SummonButton.MouseButton1Click:Connect(function()
        OnSummonClicked("Main")
    end)
end

if LimitedSummonButton then
    LimitedSummonButton.MouseButton1Click:Connect(function()
        OnSummonClicked("Limited")
    end)
end

if InventoryButton then
    InventoryButton.MouseButton1Click:Connect(function()
        ShowInventory()
    end)
end

print("GameClient initialized successfully")
