--[[
	ShopFrame.lua
	Shop UI with purchase tabs for Coins and Gems
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIBuilder = require(ReplicatedStorage.Modules.UI.UIBuilder)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local ShopFrame = {}

function ShopFrame.Create(parent)
	-- Main container
	local frame = UIBuilder.CreateFrame({
		Name = "ShopFrame",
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
		Text = "🛒 SHOP",
		Size = UDim2.new(0.4, 0, 1, 0),
		Position = UDim2.new(0, 20, 0, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.ExtraLarge,
		TextXAlignment = Enum.TextXAlignment.Left
	})
	title.Parent = header
	
	-- Currency display
	local currencyDisplay = UIBuilder.CreateFrame({
		Name = "CurrencyDisplay",
		Size = UDim2.new(0, 300, 0, 50),
		Position = UDim2.new(0.5, -150, 0, 15),
		BackgroundColor3 = DesignConstants.UIColors.Background
	})
	currencyDisplay.Parent = header
	
	-- Gems display
	local gemsLabel = UIBuilder.CreateTextLabel({
		Name = "GemsLabel",
		Text = "💎 1,500",
		Size = UDim2.new(0.48, 0, 1, 0),
		Position = UDim2.new(0, 5, 0, 0),
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Medium
	})
	gemsLabel.Parent = currencyDisplay
	
	-- Coins display
	local coinsLabel = UIBuilder.CreateTextLabel({
		Name = "CoinsLabel",
		Text = "🪙 25,000",
		Size = UDim2.new(0.48, 0, 1, 0),
		Position = UDim2.new(0.52, 0, 0, 0),
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Medium
	})
	coinsLabel.Parent = currencyDisplay
	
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
	
	-- Tab container
	local tabContainer = UIBuilder.CreateFrame({
		Name = "TabContainer",
		Size = UDim2.new(1, -40, 0, 60),
		Position = UDim2.new(0, 20, 0, 90),
		BackgroundTransparency = 1
	})
	tabContainer.Parent = frame
	
	-- Create tabs
	local tabs = {"💎 Gems", "🪙 Coins"}
	local tabButtons = {}
	
	for i, tabName in ipairs(tabs) do
		local tabButton = UIBuilder.CreateTab({
			Name = tabName .. "Tab",
			Text = tabName,
			Size = UDim2.new(0.48, 0, 1, 0),
			Position = UDim2.new((i-1) * 0.52, 0, 0, 0),
			Selected = (i == 1)
		})
		tabButton:SetAttribute("TabIndex", i)
		tabButton.Parent = tabContainer
		table.insert(tabButtons, tabButton)
	end
	
	-- Content container
	local contentContainer = UIBuilder.CreateFrame({
		Name = "ContentContainer",
		Size = UDim2.new(1, 0, 1, -170),
		Position = UDim2.new(0, 0, 0, 170),
		BackgroundTransparency = 1
	})
	contentContainer.Parent = frame
	
	-- Create shop contents for each tab
	local shopContents = {}
	
	-- Gems shop
	local gemsContent = ShopFrame.CreateGemsShop()
	gemsContent.Visible = true
	gemsContent.Parent = contentContainer
	table.insert(shopContents, gemsContent)
	
	-- Coins shop
	local coinsContent = ShopFrame.CreateCoinsShop()
	coinsContent.Visible = false
	coinsContent.Parent = contentContainer
	table.insert(shopContents, coinsContent)
	
	-- Tab switching logic
	for i, tabButton in ipairs(tabButtons) do
		tabButton.MouseButton1Click:Connect(function()
			-- Update tab appearance
			for j, btn in ipairs(tabButtons) do
				btn.BackgroundColor3 = (j == i) and DesignConstants.UIColors.Accent or DesignConstants.UIColors.Panel
			end
			
			-- Switch content
			for j, content in ipairs(shopContents) do
				content.Visible = (j == i)
			end
		end)
	end
	
	frame.Parent = parent
	return frame
end

-- Create Gems shop content
function ShopFrame.CreateGemsShop()
	local content = UIBuilder.CreateScrollFrame({
		Name = "GemsContent",
		Size = UDim2.new(1, -40, 1, 0),
		Position = UDim2.new(0, 20, 0, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0)
	})
	
	-- Gem packages
	local packages = {
		{Amount = 100, Price = "$0.99", Bonus = ""},
		{Amount = 500, Price = "$4.99", Bonus = "+50 Bonus"},
		{Amount = 1200, Price = "$9.99", Bonus = "+200 Bonus", Popular = true},
		{Amount = 2500, Price = "$19.99", Bonus = "+500 Bonus"},
		{Amount = 6500, Price = "$49.99", Bonus = "+1500 Bonus"},
		{Amount = 13000, Price = "$99.99", Bonus = "+3000 Bonus", BestValue = true}
	}
	
	local yPos = 10
	
	for i, package in ipairs(packages) do
		local packageFrame = ShopFrame.CreatePackageFrame(package, "Gems")
		packageFrame.Position = UDim2.new(0, 10, 0, yPos)
		packageFrame.Parent = content
		
		yPos = yPos + 130
	end
	
	-- Update canvas size
	content.CanvasSize = UDim2.new(0, 0, 0, yPos + 10)
	
	return content
end

-- Create Coins shop content
function ShopFrame.CreateCoinsShop()
	local content = UIBuilder.CreateScrollFrame({
		Name = "CoinsContent",
		Size = UDim2.new(1, -40, 1, 0),
		Position = UDim2.new(0, 20, 0, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0)
	})
	
	-- Coin packages (purchased with gems)
	local packages = {
		{Amount = 5000, Price = "💎 100", Bonus = ""},
		{Amount = 12000, Price = "💎 200", Bonus = "+2000 Bonus"},
		{Amount = 25000, Price = "💎 400", Bonus = "+5000 Bonus", Popular = true},
		{Amount = 60000, Price = "💎 900", Bonus = "+15000 Bonus"},
		{Amount = 150000, Price = "💎 2000", Bonus = "+50000 Bonus", BestValue = true}
	}
	
	local yPos = 10
	
	for i, package in ipairs(packages) do
		local packageFrame = ShopFrame.CreatePackageFrame(package, "Coins")
		packageFrame.Position = UDim2.new(0, 10, 0, yPos)
		packageFrame.Parent = content
		
		yPos = yPos + 130
	end
	
	-- Update canvas size
	content.CanvasSize = UDim2.new(0, 0, 0, yPos + 10)
	
	return content
end

-- Create a package purchase frame
function ShopFrame.CreatePackageFrame(package, currencyType)
	local packageFrame = UIBuilder.CreateFrame({
		Name = "Package",
		Size = UDim2.new(1, -20, 0, 120),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		Stroke = {
			Color = package.BestValue and DesignConstants.UIColors.Limited or 
			        package.Popular and DesignConstants.UIColors.Accent or 
			        DesignConstants.UIColors.Border,
			Thickness = package.BestValue and 4 or package.Popular and 3 or 2
		}
	})
	
	-- Special tag for popular/best value
	if package.Popular or package.BestValue then
		local tag = UIBuilder.CreateFrame({
			Name = "Tag",
			Size = UDim2.new(0, 120, 0, 30),
			Position = UDim2.new(0.5, -60, 0, -15),
			BackgroundColor3 = package.BestValue and DesignConstants.UIColors.Limited or DesignConstants.UIColors.Accent
		})
		tag.Parent = packageFrame
		
		local tagText = UIBuilder.CreateTextLabel({
			Text = package.BestValue and "BEST VALUE" or "POPULAR",
			Size = UDim2.new(1, 0, 1, 0),
			Font = Enum.Font.GothamBlack,
			TextSize = DesignConstants.FontSize.Small
		})
		tagText.Parent = tag
	end
	
	-- Icon
	local icon = UIBuilder.CreateTextLabel({
		Name = "Icon",
		Text = currencyType == "Gems" and "💎" or "🪙",
		Size = UDim2.new(0, 80, 0, 80),
		Position = UDim2.new(0, 20, 0.5, -40),
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Huge
	})
	icon.Parent = packageFrame
	
	-- Amount
	local amount = UIBuilder.CreateTextLabel({
		Name = "Amount",
		Text = string.format("%s %s", package.Amount, currencyType == "Gems" and "Gems" or "Coins"),
		Size = UDim2.new(0.4, 0, 0, 40),
		Position = UDim2.new(0, 110, 0, 20),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.Large,
		TextXAlignment = Enum.TextXAlignment.Left
	})
	amount.Parent = packageFrame
	
	-- Bonus
	if package.Bonus ~= "" then
		local bonus = UIBuilder.CreateTextLabel({
			Name = "Bonus",
			Text = package.Bonus,
			Size = UDim2.new(0.4, 0, 0, 30),
			Position = UDim2.new(0, 110, 0, 60),
			Font = Enum.Font.GothamBold,
			TextSize = DesignConstants.FontSize.Normal,
			TextColor3 = DesignConstants.UIColors.Success,
			TextXAlignment = Enum.TextXAlignment.Left
		})
		bonus.Parent = packageFrame
	end
	
	-- Buy button
	local buyButton = UIBuilder.CreateButton({
		Name = "BuyButton",
		Text = package.Price,
		Size = UDim2.new(0, 150, 0, 60),
		Position = UDim2.new(1, -170, 0.5, -30),
		BackgroundColor3 = package.BestValue and DesignConstants.UIColors.Limited or 
		                    package.Popular and DesignConstants.UIColors.Accent or 
		                    DesignConstants.ButtonColors.Shop,
		TextSize = DesignConstants.FontSize.Large,
		Font = Enum.Font.GothamBlack
	})
	buyButton.Parent = packageFrame
	
	-- Hover effect
	buyButton.MouseEnter:Connect(function()
		UIAnimations.CreateTween(buyButton, {
			Size = UDim2.new(0, 160, 0, 65)
		}, DesignConstants.AnimationTime.Fast):Play()
	end)
	
	buyButton.MouseLeave:Connect(function()
		UIAnimations.CreateTween(buyButton, {
			Size = UDim2.new(0, 150, 0, 60)
		}, DesignConstants.AnimationTime.Fast):Play()
	end)
	
	buyButton.MouseButton1Click:Connect(function()
		UIAnimations.ButtonClick(buyButton)
		-- Purchase logic would go here
	end)
	
	return packageFrame
end

return ShopFrame
