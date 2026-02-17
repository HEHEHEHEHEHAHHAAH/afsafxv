--[[
	BattleFrame.lua
	Battle UI placeholder (can be expanded based on game mechanics)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIBuilder = require(ReplicatedStorage.Modules.UI.UIBuilder)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local BattleFrame = {}

function BattleFrame.Create(parent)
	-- Main container
	local frame = UIBuilder.CreateFrame({
		Name = "BattleFrame",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = DesignConstants.UIColors.Background,
		CornerRadius = false,
		Visible = false
	})
	
	-- Header
	local header = UIBuilder.CreateFrame({
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 80),
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = DesignConstants.UIColors.Panel
	})
	header.Parent = frame
	
	-- Title
	local title = UIBuilder.CreateTextLabel({
		Name = "Title",
		Text = "🎴 BATTLE",
		Size = UDim2.new(0.4, 0, 1, 0),
		Position = UDim2.new(0, 20, 0, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.ExtraLarge,
		TextXAlignment = Enum.TextXAlignment.Left
	})
	title.Parent = header
	
	-- Back button
	local backButton = UIBuilder.CreateButton({
		Name = "BackButton",
		Text = "← Back",
		Size = UDim2.new(0, 120, 0, 50),
		Position = UDim2.new(1, -140, 0, 15),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		Stroke = {
			Color = DesignConstants.UIColors.Border,
			Thickness = DesignConstants.BorderThickness.Normal
		}
	})
	backButton.Parent = header
	
	-- Content area
	local content = UIBuilder.CreateFrame({
		Name = "Content",
		Size = UDim2.new(1, -40, 1, -100),
		Position = UDim2.new(0, 20, 0, 90),
		BackgroundTransparency = 1
	})
	content.Parent = frame
	
	-- Coming soon message
	local comingSoon = UIBuilder.CreateTextLabel({
		Name = "ComingSoon",
		Text = "⚔️\n\nBATTLE SYSTEM\n\nComing Soon!",
		Size = UDim2.new(0.6, 0, 0.4, 0),
		Position = UDim2.new(0.2, 0, 0.3, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.ExtraLarge,
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		BackgroundTransparency = 0
	})
	comingSoon.Parent = content
	
	-- Battle modes placeholder
	local modesContainer = UIBuilder.CreateFrame({
		Name = "ModesContainer",
		Size = UDim2.new(0.8, 0, 0.3, 0),
		Position = UDim2.new(0.1, 0, 0.1, 0),
		BackgroundTransparency = 1
	})
	modesContainer.Parent = content
	
	local modes = {"PvE Story", "PvP Arena", "Raid Boss"}
	
	for i, mode in ipairs(modes) do
		local modeButton = UIBuilder.CreateButton({
			Name = mode .. "Button",
			Text = mode,
			Size = UDim2.new(0.3, -10, 0, 80),
			Position = UDim2.new((i-1) * 0.33 + 0.015, 0, 0, 0),
			BackgroundColor3 = DesignConstants.ButtonColors.Battle,
			TextSize = DesignConstants.FontSize.Medium
		})
		modeButton.Parent = modesContainer
		
		-- Hover effect
		modeButton.MouseEnter:Connect(function()
			UIAnimations.CreateTween(modeButton, {
				Size = UDim2.new(0.3, -10, 0, 85)
			}, DesignConstants.AnimationTime.Fast):Play()
		end)
		
		modeButton.MouseLeave:Connect(function()
			UIAnimations.CreateTween(modeButton, {
				Size = UDim2.new(0.3, -10, 0, 80)
			}, DesignConstants.AnimationTime.Fast):Play()
		end)
	end
	
	frame.Parent = parent
	return frame
end

return BattleFrame
