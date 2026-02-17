--[[
	SummonFrame.lua
	Summon/Banner UI with multiple tabs and pity system
	MOST IMPORTANT SCREEN
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIBuilder = require(ReplicatedStorage.Modules.UI.UIBuilder)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local SummonFrame = {}

function SummonFrame.Create(parent)
	-- Main container
	local frame = UIBuilder.CreateFrame({
		Name = "SummonFrame",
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
		Text = "🎰 SUMMON",
		Size = UDim2.new(0.5, 0, 1, 0),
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
	
	-- Tab container
	local tabContainer = UIBuilder.CreateFrame({
		Name = "TabContainer",
		Size = UDim2.new(1, -40, 0, 60),
		Position = UDim2.new(0, 20, 0, 90),
		BackgroundTransparency = 1
	})
	tabContainer.Parent = frame
	
	-- Create tabs
	local tabs = {"Main Banner", "Event Banner", "Standard Banner"}
	local tabButtons = {}
	
	for i, tabName in ipairs(tabs) do
		local tabButton = UIBuilder.CreateTab({
			Name = tabName .. "Tab",
			Text = tabName,
			Size = UDim2.new(0.32, 0, 1, 0),
			Position = UDim2.new((i-1) * 0.34, 0, 0, 0),
			Selected = (i == 1)
		})
		tabButton:SetAttribute("TabIndex", i)
		tabButton.Parent = tabContainer
		table.insert(tabButtons, tabButton)
	end
	
	-- Content containers for each banner
	local contentContainer = UIBuilder.CreateFrame({
		Name = "ContentContainer",
		Size = UDim2.new(1, 0, 1, -170),
		Position = UDim2.new(0, 0, 0, 170),
		BackgroundTransparency = 1
	})
	contentContainer.Parent = frame
	
	-- Create banner content for each tab
	local bannerContents = {}
	
	for i, tabName in ipairs(tabs) do
		local bannerContent = SummonFrame.CreateBannerContent(tabName, i)
		bannerContent.Visible = (i == 1)
		bannerContent.Parent = contentContainer
		table.insert(bannerContents, bannerContent)
	end
	
	-- Tab switching logic
	for i, tabButton in ipairs(tabButtons) do
		tabButton.MouseButton1Click:Connect(function()
			-- Update tab appearance
			for j, btn in ipairs(tabButtons) do
				btn.BackgroundColor3 = (j == i) and DesignConstants.UIColors.Accent or DesignConstants.UIColors.Panel
			end
			
			-- Switch content
			for j, content in ipairs(bannerContents) do
				content.Visible = (j == i)
			end
		end)
	end
	
	frame.Parent = parent
	return frame
end

function SummonFrame.CreateBannerContent(bannerType, index)
	local content = UIBuilder.CreateFrame({
		Name = bannerType .. "Content",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1
	})
	
	-- Featured card display
	local featuredCard = UIBuilder.CreateFrame({
		Name = "FeaturedCard",
		Size = UDim2.new(0.6, 0, 0.5, 0),
		Position = UDim2.new(0.2, 0, 0.05, 0),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		CornerRadius = DesignConstants.CornerRadius.Large
	})
	featuredCard.Parent = content
	
	-- Large card image placeholder
	local cardImage = Instance.new("ImageLabel")
	cardImage.Name = "CardImage"
	cardImage.Size = UDim2.new(0.8, 0, 0.8, 0)
	cardImage.Position = UDim2.new(0.1, 0, 0.1, 0)
	cardImage.BackgroundTransparency = 1
	cardImage.Image = "" -- Placeholder for featured idol card
	cardImage.ScaleType = Enum.ScaleType.Fit
	cardImage.Parent = featuredCard
	
	-- Featured idol label
	local featuredLabel = UIBuilder.CreateTextLabel({
		Name = "FeaturedLabel",
		Text = "★ FEATURED IDOL ★",
		Size = UDim2.new(1, 0, 0, 40),
		Position = UDim2.new(0, 0, 0, 10),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.Large,
		TextColor3 = DesignConstants.UIColors.Accent
	})
	featuredLabel.Parent = featuredCard
	
	-- Add special effects for Event Banner
	if index == 2 then
		-- LIMITED tag
		local limitedTag = UIBuilder.CreateFrame({
			Name = "LimitedTag",
			Size = UDim2.new(0, 150, 0, 50),
			Position = UDim2.new(1, -160, 0, 10),
			BackgroundColor3 = DesignConstants.UIColors.Limited,
			CornerRadius = DesignConstants.CornerRadius.Small,
			Rotation = 10
		})
		
		local limitedText = UIBuilder.CreateTextLabel({
			Text = "LIMITED",
			Size = UDim2.new(1, 0, 1, 0),
			Font = Enum.Font.GothamBlack,
			TextSize = DesignConstants.FontSize.Large,
			TextColor3 = Color3.fromRGB(0, 0, 0)
		})
		limitedText.Parent = limitedTag
		limitedTag.Parent = featuredCard
		
		-- Animated sparkles
		UIAnimations.CreateSparkles(featuredCard)
		
		-- Gold/red gradient border
		local gradient = Instance.new("UIGradient")
		gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 100, 100)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 215, 0))
		})
		
		local stroke = featuredCard:FindFirstChild("UIStroke")
		if not stroke then
			stroke = Instance.new("UIStroke")
			stroke.Thickness = 4
			stroke.Parent = featuredCard
		end
		gradient.Parent = stroke
	end
	
	-- Rate-up label
	local rateUpLabel = UIBuilder.CreateTextLabel({
		Name = "RateUpLabel",
		Text = "↑ RATE UP",
		Size = UDim2.new(0.3, 0, 0, 35),
		Position = UDim2.new(0.35, 0, 0.85, 0),
		BackgroundColor3 = DesignConstants.UIColors.Success,
		BackgroundTransparency = 0.2,
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Medium,
		CornerRadius = DesignConstants.CornerRadius.Small
	})
	rateUpLabel.Parent = featuredCard
	
	-- Info panel
	local infoPanel = UIBuilder.CreateFrame({
		Name = "InfoPanel",
		Size = UDim2.new(0.9, 0, 0.35, 0),
		Position = UDim2.new(0.05, 0, 0.6, 0),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		CornerRadius = DesignConstants.CornerRadius.Large
	})
	infoPanel.Parent = content
	
	-- Countdown timer
	local timerContainer = UIBuilder.CreateFrame({
		Name = "TimerContainer",
		Size = UDim2.new(0.45, 0, 0.4, 0),
		Position = UDim2.new(0.05, 0, 0.1, 0),
		BackgroundColor3 = DesignConstants.UIColors.Background
	})
	timerContainer.Parent = infoPanel
	
	local timerLabel = UIBuilder.CreateTextLabel({
		Name = "TimerLabel",
		Text = "Time Left:",
		Size = UDim2.new(1, 0, 0.4, 0),
		TextSize = DesignConstants.FontSize.Small,
		Font = Enum.Font.Gotham
	})
	timerLabel.Parent = timerContainer
	
	-- Create countdown (14 days from now as example)
	local endTime = os.time() + (14 * 24 * 60 * 60)
	local countdown = UIBuilder.CreateTimer(endTime)
	countdown.Size = UDim2.new(1, 0, 0.6, 0)
	countdown.Position = UDim2.new(0, 0, 0.4, 0)
	countdown.Parent = timerContainer
	
	-- Pity counter
	local pityMax = DesignConstants.PityCounts.MainBanner
	if index == 2 then
		pityMax = DesignConstants.PityCounts.EventBanner
	end
	
	local pityCounter = UIBuilder.CreatePityCounter(32, pityMax) -- Example: 32/70
	pityCounter.Size = UDim2.new(0.45, 0, 0.4, 0)
	pityCounter.Position = UDim2.new(0.52, 0, 0.1, 0)
	pityCounter.Parent = infoPanel
	
	-- Guaranteed featured indicator
	local guaranteedLabel = UIBuilder.CreateTextLabel({
		Name = "GuaranteedLabel",
		Text = "Next Legendary Guaranteed Featured",
		Size = UDim2.new(0.9, 0, 0.2, 0),
		Position = UDim2.new(0.05, 0, 0.6, 0),
		BackgroundColor3 = DesignConstants.UIColors.Warning,
		BackgroundTransparency = 0.3,
		Font = Enum.Font.GothamBold,
		TextSize = DesignConstants.FontSize.Medium,
		TextColor3 = Color3.fromRGB(255, 255, 255)
	})
	guaranteedLabel.Parent = infoPanel
	
	-- Add glow animation to guaranteed label
	task.spawn(function()
		while guaranteedLabel and guaranteedLabel.Parent do
			UIAnimations.PulseGlow(guaranteedLabel, DesignConstants.UIColors.Warning, 2)
			task.wait(2)
		end
	end)
	
	-- Pull buttons container
	local buttonContainer = UIBuilder.CreateFrame({
		Name = "ButtonContainer",
		Size = UDim2.new(0.9, 0, 0.15, 0),
		Position = UDim2.new(0.05, 0, 0.82, 0),
		BackgroundTransparency = 1
	})
	buttonContainer.Parent = infoPanel
	
	-- Pull x1 button
	local pullX1Button = UIBuilder.CreateButton({
		Name = "PullX1Button",
		Text = "Pull x1\n💎 150",
		Size = UDim2.new(0.48, 0, 1, 0),
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = DesignConstants.UIColors.Accent,
		TextSize = DesignConstants.FontSize.Large,
		CornerRadius = DesignConstants.CornerRadius.Large
	})
	pullX1Button.Parent = buttonContainer
	
	-- Pull x10 button
	local pullX10Button = UIBuilder.CreateButton({
		Name = "PullX10Button",
		Text = "Pull x10\n💎 1,500",
		Size = UDim2.new(0.48, 0, 1, 0),
		Position = UDim2.new(0.52, 0, 0, 0),
		BackgroundColor3 = DesignConstants.ButtonColors.Summon,
		TextSize = DesignConstants.FontSize.Large,
		CornerRadius = DesignConstants.CornerRadius.Large
	})
	pullX10Button.Parent = buttonContainer
	
	-- Add hover effects to pull buttons
	for _, button in ipairs({pullX1Button, pullX10Button}) do
		button.MouseEnter:Connect(function()
			UIAnimations.CreateTween(button, {
				Size = UDim2.new(button.Size.X.Scale * 1.05, 0, button.Size.Y.Scale, 0)
			}, DesignConstants.AnimationTime.Fast):Play()
		end)
		
		button.MouseLeave:Connect(function()
			UIAnimations.CreateTween(button, {
				Size = UDim2.new(0.48, 0, 1, 0)
			}, DesignConstants.AnimationTime.Fast):Play()
		end)
		
		button.MouseButton1Click:Connect(function()
			UIAnimations.ButtonClick(button)
		end)
	end
	
	return content
end

return SummonFrame
