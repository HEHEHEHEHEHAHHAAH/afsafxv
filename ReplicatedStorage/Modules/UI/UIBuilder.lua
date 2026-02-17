--[[
	UIBuilder.lua
	Utility functions for creating UI elements with consistent styling
]]

local DesignConstants = require(game.ReplicatedStorage.Shared.DesignConstants)

local UIBuilder = {}

-- Create a styled frame
function UIBuilder.CreateFrame(properties)
	local frame = Instance.new("Frame")
	
	-- Default properties
	frame.BackgroundColor3 = properties.BackgroundColor3 or DesignConstants.UIColors.Panel
	frame.BorderSizePixel = 0
	frame.Size = properties.Size or UDim2.new(1, 0, 1, 0)
	frame.Position = properties.Position or UDim2.new(0, 0, 0, 0)
	
	-- Apply custom properties
	for prop, value in pairs(properties) do
		if prop ~= "CornerRadius" and prop ~= "Stroke" then
			frame[prop] = value
		end
	end
	
	-- Add corner radius
	if properties.CornerRadius ~= false then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = properties.CornerRadius or DesignConstants.CornerRadius.Medium
		corner.Parent = frame
	end
	
	-- Add stroke
	if properties.Stroke then
		local stroke = Instance.new("UIStroke")
		stroke.Color = properties.Stroke.Color or DesignConstants.UIColors.Border
		stroke.Thickness = properties.Stroke.Thickness or DesignConstants.BorderThickness.Normal
		stroke.Parent = frame
	end
	
	return frame
end

-- Create a styled button
function UIBuilder.CreateButton(properties)
	local button = Instance.new("TextButton")
	
	-- Default properties
	button.BackgroundColor3 = properties.BackgroundColor3 or DesignConstants.UIColors.Accent
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextColor3 = properties.TextColor3 or DesignConstants.UIColors.Text
	button.TextSize = properties.TextSize or DesignConstants.FontSize.Normal
	button.Text = properties.Text or "Button"
	button.Size = properties.Size or UDim2.new(0, 200, 0, 50)
	button.Position = properties.Position or UDim2.new(0, 0, 0, 0)
	button.AutoButtonColor = false
	
	-- Apply custom properties
	for prop, value in pairs(properties) do
		if prop ~= "CornerRadius" and prop ~= "Stroke" and prop ~= "Icon" then
			pcall(function()
				button[prop] = value
			end)
		end
	end
	
	-- Add corner radius
	if properties.CornerRadius ~= false then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = properties.CornerRadius or DesignConstants.CornerRadius.Medium
		corner.Parent = button
	end
	
	-- Add stroke
	if properties.Stroke then
		local stroke = Instance.new("UIStroke")
		stroke.Color = properties.Stroke.Color or DesignConstants.UIColors.Border
		stroke.Thickness = properties.Stroke.Thickness or DesignConstants.BorderThickness.Normal
		stroke.Parent = button
	end
	
	-- Add icon if specified
	if properties.Icon then
		local icon = Instance.new("ImageLabel")
		icon.Name = "Icon"
		icon.Size = UDim2.new(0, 24, 0, 24)
		icon.Position = UDim2.new(0, 10, 0.5, 0)
		icon.AnchorPoint = Vector2.new(0, 0.5)
		icon.BackgroundTransparency = 1
		icon.Image = properties.Icon
		icon.Parent = button
		
		-- Adjust text position for icon
		button.TextXAlignment = Enum.TextXAlignment.Center
	end
	
	return button
end

-- Create a styled text label
function UIBuilder.CreateTextLabel(properties)
	local label = Instance.new("TextLabel")
	
	-- Default properties
	label.BackgroundTransparency = properties.BackgroundTransparency or 1
	label.BorderSizePixel = 0
	label.Font = properties.Font or Enum.Font.Gotham
	label.TextColor3 = properties.TextColor3 or DesignConstants.UIColors.Text
	label.TextSize = properties.TextSize or DesignConstants.FontSize.Normal
	label.Text = properties.Text or ""
	label.Size = properties.Size or UDim2.new(1, 0, 0, 30)
	label.Position = properties.Position or UDim2.new(0, 0, 0, 0)
	label.TextXAlignment = properties.TextXAlignment or Enum.TextXAlignment.Center
	label.TextYAlignment = properties.TextYAlignment or Enum.TextYAlignment.Center
	
	-- Apply custom properties
	for prop, value in pairs(properties) do
		pcall(function()
			label[prop] = value
		end)
	end
	
	return label
end

-- Create a card frame with rarity styling
function UIBuilder.CreateCard(rarity, properties)
	properties = properties or {}
	
	local rarityColor = DesignConstants.RarityColors[rarity] or DesignConstants.RarityColors.Common
	
	local card = UIBuilder.CreateFrame({
		Size = properties.Size or DesignConstants.InventoryGrid.CellSize,
		Position = properties.Position,
		BackgroundColor3 = properties.BackgroundColor3 or DesignConstants.UIColors.Panel,
		Stroke = {
			Color = rarityColor,
			Thickness = DesignConstants.BorderThickness.Thick
		},
		CornerRadius = DesignConstants.CornerRadius.Medium,
		Name = properties.Name or "Card",
		ZIndex = properties.ZIndex or DesignConstants.ZIndex.Card
	})
	
	-- Add card image
	local cardImage = Instance.new("ImageLabel")
	cardImage.Name = "CardImage"
	cardImage.Size = UDim2.new(1, -10, 0.7, -10)
	cardImage.Position = UDim2.new(0.5, 0, 0, 5)
	cardImage.AnchorPoint = Vector2.new(0.5, 0)
	cardImage.BackgroundTransparency = 1
	cardImage.Image = properties.Image or ""
	cardImage.ScaleType = Enum.ScaleType.Fit
	cardImage.Parent = card
	
	-- Add rarity indicator
	local rarityLabel = UIBuilder.CreateTextLabel({
		Name = "RarityLabel",
		Text = rarity,
		Size = UDim2.new(1, 0, 0.15, 0),
		Position = UDim2.new(0, 0, 0.7, 0),
		BackgroundColor3 = rarityColor,
		BackgroundTransparency = 0.3,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Small
	})
	rarityLabel.Parent = card
	
	-- Add name label
	if properties.CardName then
		local nameLabel = UIBuilder.CreateTextLabel({
			Name = "NameLabel",
			Text = properties.CardName,
			Size = UDim2.new(1, -10, 0.15, 0),
			Position = UDim2.new(0, 5, 0.85, 0),
			TextSize = DesignConstants.FontSize.Small,
			Font = Enum.Font.GothamBold,
			TextWrapped = true
		})
		nameLabel.Parent = card
	end
	
	return card
end

-- Create a tab button
function UIBuilder.CreateTab(properties)
	local tab = UIBuilder.CreateButton({
		Text = properties.Text or "Tab",
		Size = properties.Size or UDim2.new(0.3, -5, 1, 0),
		Position = properties.Position,
		BackgroundColor3 = properties.Selected and DesignConstants.UIColors.Accent or DesignConstants.UIColors.Panel,
		TextSize = DesignConstants.FontSize.Medium,
		Name = properties.Name or "Tab"
	})
	
	return tab
end

-- Create a scrolling frame
function UIBuilder.CreateScrollFrame(properties)
	local scrollFrame = Instance.new("ScrollingFrame")
	
	scrollFrame.Size = properties.Size or UDim2.new(1, 0, 1, 0)
	scrollFrame.Position = properties.Position or UDim2.new(0, 0, 0, 0)
	scrollFrame.BackgroundColor3 = properties.BackgroundColor3 or DesignConstants.UIColors.Background
	scrollFrame.BorderSizePixel = 0
	scrollFrame.ScrollBarThickness = properties.ScrollBarThickness or 8
	scrollFrame.ScrollBarImageColor3 = DesignConstants.UIColors.Accent
	scrollFrame.CanvasSize = properties.CanvasSize or UDim2.new(0, 0, 2, 0)
	
	if properties.CornerRadius ~= false then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = DesignConstants.CornerRadius.Medium
		corner.Parent = scrollFrame
	end
	
	return scrollFrame
end

-- Create a countdown timer label
function UIBuilder.CreateTimer(endTime)
	local timerLabel = UIBuilder.CreateTextLabel({
		Name = "TimerLabel",
		Text = "00d 00h 00m",
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Large,
		TextColor3 = DesignConstants.UIColors.Warning
	})
	
	-- Update timer every second
	task.spawn(function()
		while timerLabel and timerLabel.Parent do
			local timeLeft = endTime - os.time()
			
			if timeLeft <= 0 then
				timerLabel.Text = "ENDED"
				break
			end
			
			local days = math.floor(timeLeft / 86400)
			local hours = math.floor((timeLeft % 86400) / 3600)
			local minutes = math.floor((timeLeft % 3600) / 60)
			
			timerLabel.Text = string.format("%dd %02dh %02dm", days, hours, minutes)
			
			task.wait(60) -- Update every minute
		end
	end)
	
	return timerLabel
end

-- Create a pity counter display
function UIBuilder.CreatePityCounter(currentPity, maxPity)
	local pityFrame = UIBuilder.CreateFrame({
		Size = UDim2.new(0, 200, 0, 60),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		Name = "PityCounter"
	})
	
	local pityLabel = UIBuilder.CreateTextLabel({
		Name = "PityLabel",
		Text = string.format("Pity: %d / %d", currentPity, maxPity),
		Size = UDim2.new(1, 0, 0.5, 0),
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Medium
	})
	pityLabel.Parent = pityFrame
	
	-- Progress bar
	local progressBg = UIBuilder.CreateFrame({
		Name = "ProgressBg",
		Size = UDim2.new(0.9, 0, 0.3, 0),
		Position = UDim2.new(0.05, 0, 0.6, 0),
		BackgroundColor3 = DesignConstants.UIColors.Background
	})
	progressBg.Parent = pityFrame
	
	local progressBar = UIBuilder.CreateFrame({
		Name = "ProgressBar",
		Size = UDim2.new(currentPity / maxPity, 0, 1, 0),
		BackgroundColor3 = DesignConstants.UIColors.Accent,
		CornerRadius = DesignConstants.CornerRadius.Small
	})
	progressBar.Parent = progressBg
	
	-- Glow when close to pity
	if currentPity >= maxPity * 0.8 then
		local UIAnimations = require(game.ReplicatedStorage.Modules.UI.UIAnimations)
		task.spawn(function()
			while pityFrame and pityFrame.Parent do
				UIAnimations.PulseGlow(pityFrame, DesignConstants.UIColors.Accent, 1.5)
				task.wait(1.5)
			end
		end)
	end
	
	return pityFrame
end

return UIBuilder
