--[[
	MainUIScript.lua
	Main LocalScript that initializes and manages the entire UI system
	This script should be a LocalScript in StarterGui
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Wait for modules to load
local DesignConstants = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("DesignConstants"))
local UIController = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("UI"):WaitForChild("UIController"))
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

-- Wait for UI modules
local MainMenuFrame = require(script.Parent:WaitForChild("MainMenuFrame"))
local SummonFrame = require(script.Parent:WaitForChild("SummonFrame"))
local InventoryFrame = require(script.Parent:WaitForChild("InventoryFrame"))
local ShopFrame = require(script.Parent:WaitForChild("ShopFrame"))
local BattleFrame = require(script.Parent:WaitForChild("BattleFrame"))
local PackOpeningFrame = require(script.Parent:WaitForChild("PackOpeningFrame"))

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MainUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Create all UI frames
print("Creating UI frames...")

local mainMenu = MainMenuFrame.Create(screenGui)
local summon = SummonFrame.Create(screenGui)
local inventory = InventoryFrame.Create(screenGui)
local shop = ShopFrame.Create(screenGui)
local battle = BattleFrame.Create(screenGui)
local packOpening = PackOpeningFrame.Create(screenGui)

print("UI frames created successfully!")

-- Initialize UI Controller
local controller = UIController.new(playerGui)

-- Navigation function
local function navigateTo(screenName)
	controller:SwitchScreen(screenName)
end

-- Setup Main Menu button navigation
local function setupMainMenuButtons()
	local mainMenuFrame = screenGui:FindFirstChild("MainMenuFrame")
	if not mainMenuFrame then return end
	
	local buttonContainer = mainMenuFrame:FindFirstChild("ButtonContainer")
	if not buttonContainer then return end
	
	for _, button in ipairs(buttonContainer:GetChildren()) do
		if button:IsA("TextButton") then
			local screenName = button:GetAttribute("ScreenName")
			if screenName then
				button.MouseButton1Click:Connect(function()
					UIAnimations.ButtonClick(button)
					task.wait(0.1)
					navigateTo(screenName)
				end)
			end
		end
	end
end

-- Setup back buttons for all screens
local function setupBackButtons()
	local frames = {summon, inventory, shop, battle}
	
	for _, frame in ipairs(frames) do
		local header = frame:FindFirstChild("Header")
		if header then
			local backButton = header:FindFirstChild("BackButton")
			if backButton then
				backButton.MouseButton1Click:Connect(function()
					UIAnimations.ButtonClick(backButton)
					task.wait(0.1)
					controller:BackToMainMenu()
				end)
			end
		end
	end
end

-- Setup summon pull buttons
local function setupSummonButtons()
	local summonFrame = screenGui:FindFirstChild("SummonFrame")
	if not summonFrame then return end
	
	local contentContainer = summonFrame:FindFirstChild("ContentContainer")
	if not contentContainer then return end
	
	for _, content in ipairs(contentContainer:GetChildren()) do
		if content:IsA("Frame") then
			-- Find pull buttons
			local infoPanel = content:FindFirstChild("InfoPanel")
			if infoPanel then
				local buttonContainer = infoPanel:FindFirstChild("ButtonContainer")
				if buttonContainer then
					local pullX1 = buttonContainer:FindFirstChild("PullX1Button")
					local pullX10 = buttonContainer:FindFirstChild("PullX10Button")
					
					if pullX1 then
						pullX1.MouseButton1Click:Connect(function()
							-- Show pack opening animation
							controller:SwitchScreen("PackOpening")
							task.wait(0.5)
							
							-- Play animation with random rarity
							local rarities = {"Common", "Rare", "Epic", "Legendary", "Mythic"}
							local weights = {50, 30, 15, 4, 1} -- Gacha rates
							
							local totalWeight = 0
							for _, weight in ipairs(weights) do
								totalWeight = totalWeight + weight
							end
							
							local random = math.random(1, totalWeight)
							local cumulativeWeight = 0
							local selectedRarity = "Common"
							
							for i, weight in ipairs(weights) do
								cumulativeWeight = cumulativeWeight + weight
								if random <= cumulativeWeight then
									selectedRarity = rarities[i]
									break
								end
							end
							
							PackOpeningFrame.PlayAnimation(packOpening, {
								Rarity = selectedRarity,
								Name = "Idol Card",
								Image = ""
							})
						end)
					end
					
					if pullX10 then
						pullX10.MouseButton1Click:Connect(function()
							-- For x10 pulls, you would show multiple cards
							-- For now, just show one as example
							controller:SwitchScreen("PackOpening")
							task.wait(0.5)
							
							PackOpeningFrame.PlayAnimation(packOpening, {
								Rarity = "Legendary",
								Name = "Featured Idol",
								Image = ""
							})
						end)
					end
				end
			end
		end
	end
end

-- Initialize everything
setupMainMenuButtons()
setupBackButtons()
setupSummonButtons()

print("K-Pop Idol Card Battle UI System initialized!")

-- Test: Show pack opening animation after 5 seconds (remove in production)
--[[
task.wait(5)
print("Testing pack opening animation...")
controller:SwitchScreen("PackOpening")
task.wait(0.5)
PackOpeningFrame.PlayAnimation(packOpening, {
	Rarity = "Mythic",
	Name = "Legendary Idol",
	Image = ""
})
]]--
