--[[
	PackOpeningFrame.lua
	Pack opening animation system with rarity-based effects
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIBuilder = require(ReplicatedStorage.Modules.UI.UIBuilder)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local PackOpeningFrame = {}

function PackOpeningFrame.Create(parent)
	-- Main container (full screen overlay)
	local frame = UIBuilder.CreateFrame({
		Name = "PackOpeningFrame",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.5,
		CornerRadius = false,
		Visible = false,
		ZIndex = DesignConstants.ZIndex.Animation
	})
	
	-- Pack container (center)
	local packContainer = UIBuilder.CreateFrame({
		Name = "PackContainer",
		Size = UDim2.new(0, 300, 0, 400),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		ZIndex = DesignConstants.ZIndex.Animation + 1
	})
	packContainer.Parent = frame
	
	-- Pack image
	local packImage = Instance.new("ImageLabel")
	packImage.Name = "PackImage"
	packImage.Size = UDim2.new(0.8, 0, 0.8, 0)
	packImage.Position = UDim2.new(0.1, 0, 0.1, 0)
	packImage.BackgroundTransparency = 1
	packImage.Image = "" -- Placeholder for pack image
	packImage.ZIndex = packContainer.ZIndex + 1
	packImage.Parent = packContainer
	
	-- Card reveal container
	local cardReveal = UIBuilder.CreateFrame({
		Name = "CardReveal",
		Size = UDim2.new(0, 350, 0, 500),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		Visible = false,
		ZIndex = DesignConstants.ZIndex.Animation + 2
	})
	cardReveal.Parent = frame
	
	-- Card image in reveal
	local cardImage = Instance.new("ImageLabel")
	cardImage.Name = "CardImage"
	cardImage.Size = UDim2.new(0.9, 0, 0.7, 0)
	cardImage.Position = UDim2.new(0.05, 0, 0.05, 0)
	cardImage.BackgroundTransparency = 1
	cardImage.Image = "" -- Will be set dynamically
	cardImage.ScaleType = Enum.ScaleType.Fit
	cardImage.ZIndex = cardReveal.ZIndex + 1
	cardImage.Parent = cardReveal
	
	-- Card name
	local cardName = UIBuilder.CreateTextLabel({
		Name = "CardName",
		Text = "Card Name",
		Size = UDim2.new(1, 0, 0.12, 0),
		Position = UDim2.new(0, 0, 0.76, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.Large,
		ZIndex = cardReveal.ZIndex + 1
	})
	cardName.Parent = cardReveal
	
	-- Rarity label
	local rarityLabel = UIBuilder.CreateTextLabel({
		Name = "RarityLabel",
		Text = "LEGENDARY",
		Size = UDim2.new(1, 0, 0.12, 0),
		Position = UDim2.new(0, 0, 0.88, 0),
		Font = Enum.Font.GothamBlack,
		TextSize = DesignConstants.FontSize.ExtraLarge,
		ZIndex = cardReveal.ZIndex + 1
	})
	rarityLabel.Parent = cardReveal
	
	-- Skip button
	local skipButton = UIBuilder.CreateButton({
		Name = "SkipButton",
		Text = "Skip >>",
		Size = UDim2.new(0, 120, 0, 40),
		Position = UDim2.new(1, -140, 1, -60),
		BackgroundColor3 = DesignConstants.UIColors.Panel,
		TextSize = DesignConstants.FontSize.Normal,
		ZIndex = DesignConstants.ZIndex.Animation + 3
	})
	skipButton.Parent = frame
	
	frame.Parent = parent
	return frame
end

-- Play pack opening animation
function PackOpeningFrame.PlayAnimation(frame, cardData)
	cardData = cardData or {
		Rarity = "Legendary",
		Name = "Test Idol",
		Image = ""
	}
	
	local packContainer = frame:FindFirstChild("PackContainer")
	local cardReveal = frame:FindFirstChild("CardReveal")
	local skipButton = frame:FindFirstChild("SkipButton")
	
	-- Reset states
	packContainer.Visible = true
	cardReveal.Visible = false
	frame.Visible = true
	frame.BackgroundTransparency = 1
	
	local skipped = false
	
	-- Skip button functionality
	local skipConnection
	skipConnection = skipButton.MouseButton1Click:Connect(function()
		skipped = true
		if skipConnection then
			skipConnection:Disconnect()
		end
	end)
	
	-- Sequence of animations
	task.spawn(function()
		-- 1. Darken screen
		UIAnimations.CreateTween(frame, {
			BackgroundTransparency = 0.2
		}, DesignConstants.AnimationTime.Normal):Play()
		
		task.wait(DesignConstants.AnimationTime.Normal)
		if skipped then return PackOpeningFrame.ShowCard(frame, cardData) end
		
		-- 2. Pack appears in center (scale in)
		packContainer.Size = UDim2.new(0, 0, 0, 0)
		UIAnimations.CreateTween(packContainer, {
			Size = UDim2.new(0, 300, 0, 400)
		}, DesignConstants.AnimationTime.Slow, Enum.EasingStyle.Back):Play()
		
		task.wait(DesignConstants.AnimationTime.Slow)
		if skipped then return PackOpeningFrame.ShowCard(frame, cardData) end
		
		-- 3. Shake animation
		task.spawn(function()
			UIAnimations.Shake(packContainer, 15, 1)
		end)
		
		task.wait(1)
		if skipped then return PackOpeningFrame.ShowCard(frame, cardData) end
		
		-- 4. Flash light effect
		local flash = Instance.new("Frame")
		flash.Name = "Flash"
		flash.Size = UDim2.new(1, 0, 1, 0)
		flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		flash.BorderSizePixel = 0
		flash.ZIndex = DesignConstants.ZIndex.Animation + 5
		flash.Parent = frame
		
		UIAnimations.CreateTween(flash, {
			BackgroundTransparency = 1
		}, 0.5):Play()
		
		task.wait(0.5)
		flash:Destroy()
		if skipped then return PackOpeningFrame.ShowCard(frame, cardData) end
		
		-- 5. Show card reveal
		PackOpeningFrame.ShowCard(frame, cardData)
		
		if skipConnection then
			skipConnection:Disconnect()
		end
	end)
end

-- Show the revealed card with rarity effects
function PackOpeningFrame.ShowCard(frame, cardData)
	local packContainer = frame:FindFirstChild("PackContainer")
	local cardReveal = frame:FindFirstChild("CardReveal")
	local cardImage = cardReveal:FindFirstChild("CardImage")
	local cardName = cardReveal:FindFirstChild("CardName")
	local rarityLabel = cardReveal:FindFirstChild("RarityLabel")
	
	-- Hide pack
	packContainer.Visible = false
	
	-- Set card data
	cardImage.Image = cardData.Image
	cardName.Text = cardData.Name
	rarityLabel.Text = cardData.Rarity:upper()
	
	-- Get rarity color
	local rarityColor = DesignConstants.RarityColors[cardData.Rarity] or DesignConstants.RarityColors.Common
	local glowColor = DesignConstants.GlowColors[cardData.Rarity] or DesignConstants.GlowColors.Common
	
	rarityLabel.TextColor3 = rarityColor
	
	-- Update card border
	local stroke = cardReveal:FindFirstChild("UIStroke")
	if not stroke then
		stroke = Instance.new("UIStroke")
		stroke.Parent = cardReveal
	end
	stroke.Color = rarityColor
	stroke.Thickness = 5
	
	-- Show card with flip animation
	cardReveal.Visible = true
	cardReveal.Size = UDim2.new(0, 50, 0, 500)
	cardReveal.Rotation = 90
	
	-- Flip animation
	local flipTween = UIAnimations.CreateTween(cardReveal, {
		Size = UDim2.new(0, 350, 0, 500),
		Rotation = 0
	}, DesignConstants.AnimationTime.CardReveal, Enum.EasingStyle.Back)
	flipTween:Play()
	
	-- Add glow effect based on rarity
	local glow = Instance.new("ImageLabel")
	glow.Name = "GlowEffect"
	glow.Size = UDim2.new(1.3, 0, 1.3, 0)
	glow.Position = UDim2.new(0.5, 0, 0.5, 0)
	glow.AnchorPoint = Vector2.new(0.5, 0.5)
	glow.BackgroundTransparency = 1
	glow.Image = "rbxasset://textures/ui/Glow.png"
	glow.ImageColor3 = glowColor
	glow.ImageTransparency = 0.3
	glow.ZIndex = cardReveal.ZIndex - 1
	glow.Parent = cardReveal
	
	-- Pulse glow
	task.spawn(function()
		for i = 1, 3 do
			UIAnimations.PulseGlow(cardReveal, glowColor, 1)
			task.wait(1)
		end
	end)
	
	-- Rainbow gradient for Mythic
	if cardData.Rarity == "Mythic" then
		UIAnimations.RainbowGradient(stroke)
		
		-- Extra sparkles for mythic
		UIAnimations.CreateSparkles(cardReveal)
	end
	
	-- Add particles for high rarities
	if cardData.Rarity == "Legendary" or cardData.Rarity == "Mythic" then
		PackOpeningFrame.CreateParticles(cardReveal, rarityColor)
	end
	
	-- Wait before allowing close
	task.wait(3)
	
	-- Add click to close
	local closeButton = UIBuilder.CreateButton({
		Name = "CloseButton",
		Text = "Tap to Continue",
		Size = UDim2.new(0.8, 0, 0, 50),
		Position = UDim2.new(0.1, 0, 1.05, 0),
		BackgroundColor3 = DesignConstants.UIColors.Accent,
		ZIndex = cardReveal.ZIndex + 1
	})
	closeButton.Parent = cardReveal
	
	closeButton.MouseButton1Click:Connect(function()
		PackOpeningFrame.Close(frame)
	end)
end

-- Create particle effects for high rarity cards
function PackOpeningFrame.CreateParticles(parent, color)
	for i = 1, 20 do
		local particle = Instance.new("Frame")
		particle.Name = "Particle"
		particle.Size = UDim2.new(0, math.random(3, 8), 0, math.random(3, 8))
		particle.BackgroundColor3 = color
		particle.BorderSizePixel = 0
		particle.Position = UDim2.new(0.5, 0, 0.5, 0)
		particle.ZIndex = parent.ZIndex + 2
		particle.Parent = parent
		
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = particle
		
		-- Random direction and distance
		local angle = math.rad(math.random(0, 360))
		local distance = math.random(100, 300)
		local endX = 0.5 + (math.cos(angle) * distance / parent.AbsoluteSize.X)
		local endY = 0.5 + (math.sin(angle) * distance / parent.AbsoluteSize.Y)
		
		-- Animate outward
		task.spawn(function()
			local moveTween = UIAnimations.CreateTween(particle, {
				Position = UDim2.new(endX, 0, endY, 0),
				BackgroundTransparency = 1
			}, 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			moveTween:Play()
			
			moveTween.Completed:Wait()
			particle:Destroy()
		end)
	end
end

-- Close the pack opening animation
function PackOpeningFrame.Close(frame)
	UIAnimations.FadeOut(frame, DesignConstants.AnimationTime.Normal)
	
	-- Clean up particles and effects
	task.wait(DesignConstants.AnimationTime.Normal)
	local cardReveal = frame:FindFirstChild("CardReveal")
	if cardReveal then
		-- Remove all particles
		for _, child in ipairs(cardReveal:GetChildren()) do
			if child.Name == "Particle" or child.Name == "Sparkle" then
				child:Destroy()
			end
		end
		
		-- Remove close button
		local closeButton = cardReveal:FindFirstChild("CloseButton")
		if closeButton then
			closeButton:Destroy()
		end
	end
end

return PackOpeningFrame
