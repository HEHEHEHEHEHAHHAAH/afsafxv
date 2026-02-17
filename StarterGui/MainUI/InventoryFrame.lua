--[[
	InventoryFrame.lua
	Inventory UI with grid layout, filters, and card detail panel
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIBuilder = require(ReplicatedStorage.Modules.UI.UIBuilder)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local InventoryFrame = {}

function InventoryFrame.Create(parent)
	-- Main container
	local frame = UIBuilder.CreateFrame({
		Name = "InventoryFrame",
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
		Text = "🎒 INVENTORY",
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
	
	-- Filter and sort bar
	local filterBar = UIBuilder.CreateFrame({
		Name = "FilterBar",
		Size = UDim2.new(1, -40, 0, 60),
		Position = UDim2.new(0, 20, 0, 90),
		BackgroundColor3 = DesignConstants.UIColors.Panel
	})
	filterBar.Parent = frame
	
	-- Filter dropdown
	local filterLabel = UIBuilder.CreateTextLabel({
		Name = "FilterLabel",
		Text = "Filter:",
		Size = UDim2.new(0, 60, 0, 40),
		Position = UDim2.new(0, 10, 0, 10),
		TextXAlignment = Enum.TextXAlignment.Left,
		Font = Enum.Font.GothamBold
	})
	filterLabel.Parent = filterBar
	
	local filterOptions = {"All", "Common", "Rare", "Epic", "Legendary", "Mythic"}
	local filterDropdown = InventoryFrame.CreateDropdown("FilterDropdown", filterOptions, UDim2.new(0, 150, 0, 40), UDim2.new(0, 80, 0, 10))
	filterDropdown.Parent = filterBar
	
	-- Sort dropdown
	local sortLabel = UIBuilder.CreateTextLabel({
		Name = "SortLabel",
		Text = "Sort:",
		Size = UDim2.new(0, 50, 0, 40),
		Position = UDim2.new(0, 250, 0, 10),
		TextXAlignment = Enum.TextXAlignment.Left,
		Font = Enum.Font.GothamBold
	})
	sortLabel.Parent = filterBar
	
	local sortOptions = {"Power", "Level", "Newest", "Rarity"}
	local sortDropdown = InventoryFrame.CreateDropdown("SortDropdown", sortOptions, UDim2.new(0, 150, 0, 40), UDim2.new(0, 310, 0, 10))
	sortDropdown.Parent = filterBar
	
	-- Card count
	local cardCount = UIBuilder.CreateTextLabel({
		Name = "CardCount",
		Text = "Cards: 0 / 500",
		Size = UDim2.new(0, 200, 0, 40),
		Position = UDim2.new(1, -210, 0, 10),
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Medium
	})
	cardCount.Parent = filterBar
	
	-- Scrolling grid container
	local scrollFrame = UIBuilder.CreateScrollFrame({
		Name = "CardGrid",
		Size = UDim2.new(1, -40, 1, -180),
		Position = UDim2.new(0, 20, 0, 160),
		CanvasSize = UDim2.new(0, 0, 0, 0) -- Will be calculated
	})
	scrollFrame.Parent = frame
	
	-- Grid layout
	local gridLayout = Instance.new("UIGridLayout")
	gridLayout.Name = "GridLayout"
	gridLayout.CellSize = DesignConstants.InventoryGrid.CellSize
	gridLayout.CellPadding = DesignConstants.InventoryGrid.CellPadding
	gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	gridLayout.Parent = scrollFrame
	
	-- Update canvas size when grid changes
	gridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		scrollFrame.CanvasSize = UDim2.new(0, 0, 0, gridLayout.AbsoluteContentSize.Y + 20)
	end)
	
	-- Add some example cards
	for i = 1, 20 do
		local rarity = DesignConstants.RarityOrder[math.random(1, #DesignConstants.RarityOrder)]
		local card = UIBuilder.CreateCard(rarity, {
			Name = "Card" .. i,
			CardName = "Idol " .. i,
			Image = ""
		})
		
		-- Make cards clickable
		local button = Instance.new("TextButton")
		button.Name = "CardButton"
		button.Size = UDim2.new(1, 0, 1, 0)
		button.BackgroundTransparency = 1
		button.Text = ""
		button.ZIndex = card.ZIndex + 1
		button.Parent = card
		
		button.MouseButton1Click:Connect(function()
			InventoryFrame.ShowDetailPanel(frame, {
				Name = "Idol " .. i,
				Rarity = rarity,
				Level = math.random(1, 50),
				HP = math.random(1000, 5000),
				Vocal = math.random(100, 500),
				Dance = math.random(100, 500),
				Charisma = math.random(100, 500),
				Image = ""
			})
		end)
		
		card.Parent = scrollFrame
	end
	
	-- Detail panel (initially hidden)
	local detailPanel = InventoryFrame.CreateDetailPanel()
	detailPanel.Parent = frame
	
	frame.Parent = parent
	return frame
end

-- Create a dropdown menu
function InventoryFrame.CreateDropdown(name, options, size, position)
	local dropdown = UIBuilder.CreateButton({
		Name = name,
		Text = options[1] .. " ▼",
		Size = size,
		Position = position,
		BackgroundColor3 = DesignConstants.UIColors.Background,
		TextSize = DesignConstants.FontSize.Normal
	})
	
	dropdown:SetAttribute("SelectedOption", options[1])
	
	-- Dropdown menu (hidden by default)
	local menu = UIBuilder.CreateFrame({
		Name = "DropdownMenu",
		Size = UDim2.new(1, 0, 0, #options * 40),
		Position = UDim2.new(0, 0, 1, 5),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		Visible = false,
		ZIndex = DesignConstants.ZIndex.Popup
	})
	menu.Parent = dropdown
	
	-- Create option buttons
	for i, option in ipairs(options) do
		local optionButton = UIBuilder.CreateButton({
			Name = "Option" .. i,
			Text = option,
			Size = UDim2.new(1, 0, 0, 40),
			Position = UDim2.new(0, 0, 0, (i-1) * 40),
			BackgroundColor3 = DesignConstants.UIColors.Background,
			TextSize = DesignConstants.FontSize.Normal,
			ZIndex = menu.ZIndex + 1
		})
		
		optionButton.MouseButton1Click:Connect(function()
			dropdown.Text = option .. " ▼"
			dropdown:SetAttribute("SelectedOption", option)
			menu.Visible = false
		end)
		
		optionButton.Parent = menu
	end
	
	-- Toggle menu on click
	dropdown.MouseButton1Click:Connect(function()
		menu.Visible = not menu.Visible
	end)
	
	return dropdown
end

-- Create card detail panel
function InventoryFrame.CreateDetailPanel()
	local panel = UIBuilder.CreateFrame({
		Name = "DetailPanel",
		Size = UDim2.new(0.4, 0, 0.7, 0),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		Visible = false,
		ZIndex = DesignConstants.ZIndex.Popup,
		Stroke = {
			Color = DesignConstants.UIColors.Border,
			Thickness = DesignConstants.BorderThickness.Thick
		}
	})
	
	-- Close button
	local closeButton = UIBuilder.CreateButton({
		Name = "CloseButton",
		Text = "✕",
		Size = UDim2.new(0, 40, 0, 40),
		Position = UDim2.new(1, -50, 0, 10),
		BackgroundColor3 = DesignConstants.UIColors.Error,
		TextSize = DesignConstants.FontSize.Large,
		ZIndex = panel.ZIndex + 1
	})
	closeButton.Parent = panel
	
	-- Card image
	local cardImage = Instance.new("ImageLabel")
	cardImage.Name = "CardImage"
	cardImage.Size = UDim2.new(0.6, 0, 0.4, 0)
	cardImage.Position = UDim2.new(0.2, 0, 0.05, 0)
	cardImage.BackgroundTransparency = 1
	cardImage.ScaleType = Enum.ScaleType.Fit
	cardImage.ZIndex = panel.ZIndex + 1
	cardImage.Parent = panel
	
	-- Card name
	local cardName = UIBuilder.CreateTextLabel({
		Name = "CardName",
		Text = "Idol Name",
		Size = UDim2.new(0.9, 0, 0, 40),
		Position = UDim2.new(0.05, 0, 0.47, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.Large,
		ZIndex = panel.ZIndex + 1
	})
	cardName.Parent = panel
	
	-- Stats container
	local statsContainer = UIBuilder.CreateFrame({
		Name = "StatsContainer",
		Size = UDim2.new(0.9, 0, 0.3, 0),
		Position = UDim2.new(0.05, 0, 0.54, 0),
		BackgroundColor3 = DesignConstants.UIColors.Background,
		ZIndex = panel.ZIndex + 1
	})
	statsContainer.Parent = panel
	
	-- Create stat labels
	local stats = {"HP", "Vocal", "Dance", "Charisma", "Level", "Rarity"}
	local statLabels = {}
	
	for i, stat in ipairs(stats) do
		local row = math.floor((i - 1) / 2)
		local col = (i - 1) % 2
		
		local statLabel = UIBuilder.CreateTextLabel({
			Name = stat .. "Label",
			Text = stat .. ": 0",
			Size = UDim2.new(0.48, 0, 0.3, 0),
			Position = UDim2.new(col * 0.52, 0, row * 0.33, 0),
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.GothamBold,
			TextSize = DesignConstants.FontSize.Normal,
			ZIndex = statsContainer.ZIndex + 1
		})
		statLabel.Parent = statsContainer
		statLabels[stat] = statLabel
	end
	
	-- Action buttons
	local upgradeButton = UIBuilder.CreateButton({
		Name = "UpgradeButton",
		Text = "⬆ Upgrade",
		Size = UDim2.new(0.43, 0, 0, 50),
		Position = UDim2.new(0.05, 0, 0.88, 0),
		BackgroundColor3 = DesignConstants.UIColors.Success,
		ZIndex = panel.ZIndex + 1
	})
	upgradeButton.Parent = panel
	
	local setActiveButton = UIBuilder.CreateButton({
		Name = "SetActiveButton",
		Text = "★ Set Active",
		Size = UDim2.new(0.43, 0, 0, 50),
		Position = UDim2.new(0.52, 0, 0.88, 0),
		BackgroundColor3 = DesignConstants.UIColors.Accent,
		ZIndex = panel.ZIndex + 1
	})
	setActiveButton.Parent = panel
	
	return panel
end

-- Show detail panel with card data
function InventoryFrame.ShowDetailPanel(frame, cardData)
	local detailPanel = frame:FindFirstChild("DetailPanel")
	if not detailPanel then return end
	
	-- Update card image
	local cardImage = detailPanel:FindFirstChild("CardImage")
	if cardImage then
		cardImage.Image = cardData.Image or ""
	end
	
	-- Update card name
	local cardName = detailPanel:FindFirstChild("CardName")
	if cardName then
		cardName.Text = cardData.Name
	end
	
	-- Update stats
	local statsContainer = detailPanel:FindFirstChild("StatsContainer")
	if statsContainer then
		local stats = {
			HP = cardData.HP,
			Vocal = cardData.Vocal,
			Dance = cardData.Dance,
			Charisma = cardData.Charisma,
			Level = cardData.Level,
			Rarity = cardData.Rarity
		}
		
		for stat, value in pairs(stats) do
			local label = statsContainer:FindFirstChild(stat .. "Label")
			if label then
				label.Text = stat .. ": " .. tostring(value)
			end
		end
	end
	
	-- Update border color based on rarity
	local stroke = detailPanel:FindFirstChild("UIStroke")
	if stroke and cardData.Rarity then
		local rarityColor = DesignConstants.RarityColors[cardData.Rarity]
		if rarityColor then
			stroke.Color = rarityColor
		end
	end
	
	-- Show panel with animation
	detailPanel.Visible = true
	UIAnimations.ScaleIn(detailPanel, DesignConstants.AnimationTime.Normal)
	
	-- Close button functionality
	local closeButton = detailPanel:FindFirstChild("CloseButton")
	if closeButton then
		closeButton.MouseButton1Click:Connect(function()
			UIAnimations.ScaleOut(detailPanel, DesignConstants.AnimationTime.Normal)
		end)
	end
end

return InventoryFrame
