--[[
	MainMenuFrame.lua
	Main menu screen with navigation buttons
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIBuilder = require(ReplicatedStorage.Modules.UI.UIBuilder)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local MainMenuFrame = {}

function MainMenuFrame.Create(parent)
	-- Main container
	local frame = UIBuilder.CreateFrame({
		Name = "MainMenuFrame",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = DesignConstants.UIColors.Background,
		CornerRadius = false
	})
	
	-- Title
	local title = UIBuilder.CreateTextLabel({
		Name = "Title",
		Text = "K-POP IDOL BATTLE",
		Size = UDim2.new(0.8, 0, 0, 80),
		Position = UDim2.new(0.1, 0, 0.1, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.Huge,
		TextColor3 = DesignConstants.UIColors.Accent
	})
	title.Parent = frame
	
	-- Subtitle
	local subtitle = UIBuilder.CreateTextLabel({
		Name = "Subtitle",
		Text = "Collect • Battle • Dominate",
		Size = UDim2.new(0.8, 0, 0, 30),
		Position = UDim2.new(0.1, 0, 0.2, 0),
		Font = Enum.Font.Gotham,
		TextSize = DesignConstants.FontSize.Medium,
		TextColor3 = DesignConstants.UIColors.TextSecondary
	})
	subtitle.Parent = frame
	
	-- Button container
	local buttonContainer = UIBuilder.CreateFrame({
		Name = "ButtonContainer",
		Size = UDim2.new(0.8, 0, 0.5, 0),
		Position = UDim2.new(0.1, 0, 0.35, 0),
		BackgroundTransparency = 1
	})
	buttonContainer.Parent = frame
	
	-- Create navigation buttons
	local buttons = {
		{Name = "Battle", Icon = "🎴", Color = DesignConstants.ButtonColors.Battle, Screen = "Battle"},
		{Name = "Summon", Icon = "🎰", Color = DesignConstants.ButtonColors.Summon, Screen = "Summon"},
		{Name = "Inventory", Icon = "🎒", Color = DesignConstants.ButtonColors.Inventory, Screen = "Inventory"},
		{Name = "Shop", Icon = "🛒", Color = DesignConstants.ButtonColors.Shop, Screen = "Shop"},
		{Name = "Quests", Icon = "📜", Color = DesignConstants.ButtonColors.Quests, Screen = "Quests"}
	}
	
	local buttonHeight = 0.18
	local buttonSpacing = 0.02
	
	for i, buttonData in ipairs(buttons) do
		local button = UIBuilder.CreateButton({
			Name = buttonData.Name .. "Button",
			Text = buttonData.Icon .. "  " .. buttonData.Name,
			Size = UDim2.new(1, 0, buttonHeight, 0),
			Position = UDim2.new(0, 0, (i-1) * (buttonHeight + buttonSpacing), 0),
			BackgroundColor3 = buttonData.Color,
			TextSize = DesignConstants.FontSize.Large,
			CornerRadius = DesignConstants.CornerRadius.Large
		})
		
		-- Add shadow effect
		local shadow = UIBuilder.CreateFrame({
			Name = "Shadow",
			Size = UDim2.new(1, 0, 1, 4),
			Position = UDim2.new(0, 0, 0, 4),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0.7,
			ZIndex = button.ZIndex - 1
		})
		shadow.Parent = button
		
		-- Hover effects
		button.MouseEnter:Connect(function()
			UIAnimations.CreateTween(button, {
				Size = UDim2.new(1.05, 0, buttonHeight, 0)
			}, DesignConstants.AnimationTime.Fast):Play()
		end)
		
		button.MouseLeave:Connect(function()
			UIAnimations.CreateTween(button, {
				Size = UDim2.new(1, 0, buttonHeight, 0)
			}, DesignConstants.AnimationTime.Fast):Play()
		end)
		
		-- Store screen name for navigation
		button:SetAttribute("ScreenName", buttonData.Screen)
		
		button.Parent = buttonContainer
	end
	
	-- Add UIListLayout for automatic spacing
	local listLayout = Instance.new("UIListLayout")
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Padding = UDim.new(buttonSpacing, 0)
	listLayout.Parent = buttonContainer
	
	-- Version label
	local version = UIBuilder.CreateTextLabel({
		Name = "Version",
		Text = "v1.0.0",
		Size = UDim2.new(0, 100, 0, 30),
		Position = UDim2.new(1, -110, 1, -40),
		TextSize = DesignConstants.FontSize.Small,
		TextColor3 = DesignConstants.UIColors.TextSecondary
	})
	version.Parent = frame
	
	frame.Parent = parent
	return frame
end

return MainMenuFrame
