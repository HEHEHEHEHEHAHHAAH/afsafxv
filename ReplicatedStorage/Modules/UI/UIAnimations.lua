--[[
	UIAnimations.lua
	Handles all UI animations and transitions
]]

local TweenService = game:GetService("TweenService")
local DesignConstants = require(game.ReplicatedStorage.Shared.DesignConstants)

local UIAnimations = {}

-- Create a tween with default settings
function UIAnimations.CreateTween(instance, properties, duration, easingStyle, easingDirection)
	duration = duration or DesignConstants.AnimationTime.Normal
	easingStyle = easingStyle or DesignConstants.EasingStyle.Default
	easingDirection = easingDirection or Enum.EasingDirection.Out
	
	local tweenInfo = TweenInfo.new(
		duration,
		easingStyle,
		easingDirection
	)
	
	return TweenService:Create(instance, tweenInfo, properties)
end

-- Fade in animation
function UIAnimations.FadeIn(frame, duration)
	frame.Visible = true
	frame.BackgroundTransparency = 1
	
	local tween = UIAnimations.CreateTween(frame, {
		BackgroundTransparency = 0
	}, duration)
	
	tween:Play()
	return tween
end

-- Fade out animation
function UIAnimations.FadeOut(frame, duration)
	local tween = UIAnimations.CreateTween(frame, {
		BackgroundTransparency = 1
	}, duration)
	
	tween:Play()
	tween.Completed:Connect(function()
		frame.Visible = false
	end)
	
	return tween
end

-- Scale in animation (pop effect)
function UIAnimations.ScaleIn(frame, duration)
	frame.Visible = true
	frame.Size = UDim2.new(0, 0, 0, 0)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	
	local targetSize = frame:GetAttribute("OriginalSize") or UDim2.new(0.8, 0, 0.8, 0)
	
	local tween = UIAnimations.CreateTween(frame, {
		Size = targetSize
	}, duration, Enum.EasingStyle.Back)
	
	tween:Play()
	return tween
end

-- Scale out animation
function UIAnimations.ScaleOut(frame, duration)
	local tween = UIAnimations.CreateTween(frame, {
		Size = UDim2.new(0, 0, 0, 0)
	}, duration, Enum.EasingStyle.Back)
	
	tween:Play()
	tween.Completed:Connect(function()
		frame.Visible = false
	end)
	
	return tween
end

-- Slide in from side
function UIAnimations.SlideIn(frame, direction, duration)
	direction = direction or "Left"
	frame.Visible = true
	
	local startPosition
	local targetPosition = frame.Position
	
	if direction == "Left" then
		startPosition = UDim2.new(-1, 0, targetPosition.Y.Scale, targetPosition.Y.Offset)
	elseif direction == "Right" then
		startPosition = UDim2.new(1, 0, targetPosition.Y.Scale, targetPosition.Y.Offset)
	elseif direction == "Top" then
		startPosition = UDim2.new(targetPosition.X.Scale, targetPosition.X.Offset, -1, 0)
	else -- Bottom
		startPosition = UDim2.new(targetPosition.X.Scale, targetPosition.X.Offset, 1, 0)
	end
	
	frame.Position = startPosition
	
	local tween = UIAnimations.CreateTween(frame, {
		Position = targetPosition
	}, duration)
	
	tween:Play()
	return tween
end

-- Button hover effect
function UIAnimations.ButtonHover(button, isHovering)
	local targetScale = isHovering and 1.1 or 1.0
	
	local tween = UIAnimations.CreateTween(button, {
		Size = UDim2.new(
			targetScale * button.Size.X.Scale,
			button.Size.X.Offset,
			targetScale * button.Size.Y.Scale,
			button.Size.Y.Offset
		)
	}, DesignConstants.AnimationTime.Fast)
	
	tween:Play()
	return tween
end

-- Button click effect
function UIAnimations.ButtonClick(button)
	local originalSize = button.Size
	
	-- Shrink
	local shrinkTween = UIAnimations.CreateTween(button, {
		Size = UDim2.new(
			0.9 * originalSize.X.Scale,
			originalSize.X.Offset,
			0.9 * originalSize.Y.Scale,
			originalSize.Y.Offset
		)
	}, DesignConstants.AnimationTime.Fast)
	
	shrinkTween:Play()
	
	-- Expand back
	shrinkTween.Completed:Connect(function()
		local expandTween = UIAnimations.CreateTween(button, {
			Size = originalSize
		}, DesignConstants.AnimationTime.Fast)
		expandTween:Play()
	end)
end

-- Shake animation (for pack opening)
function UIAnimations.Shake(frame, intensity, duration)
	intensity = intensity or 10
	duration = duration or 0.5
	
	local originalPosition = frame.Position
	local shakeCount = 10
	local shakeInterval = duration / shakeCount
	
	for i = 1, shakeCount do
		task.wait(shakeInterval)
		local offsetX = math.random(-intensity, intensity)
		local offsetY = math.random(-intensity, intensity)
		
		frame.Position = UDim2.new(
			originalPosition.X.Scale,
			originalPosition.X.Offset + offsetX,
			originalPosition.Y.Scale,
			originalPosition.Y.Offset + offsetY
		)
	end
	
	frame.Position = originalPosition
end

-- Rotate animation
function UIAnimations.Rotate(frame, rotations, duration)
	rotations = rotations or 1
	duration = duration or 1
	
	local tween = UIAnimations.CreateTween(frame, {
		Rotation = frame.Rotation + (360 * rotations)
	}, duration, Enum.EasingStyle.Linear)
	
	tween:Play()
	return tween
end

-- Glow pulse animation (for pity counter)
function UIAnimations.PulseGlow(frame, color, duration)
	duration = duration or 1
	
	-- Find or create ImageLabel for glow
	local glow = frame:FindFirstChild("GlowEffect")
	if not glow then
		glow = Instance.new("ImageLabel")
		glow.Name = "GlowEffect"
		glow.Size = UDim2.new(1.2, 0, 1.2, 0)
		glow.Position = UDim2.new(0.5, 0, 0.5, 0)
		glow.AnchorPoint = Vector2.new(0.5, 0.5)
		glow.BackgroundTransparency = 1
		glow.Image = "rbxasset://textures/ui/Glow.png"
		glow.ImageColor3 = color
		glow.ZIndex = frame.ZIndex - 1
		glow.Parent = frame
	end
	
	-- Pulse animation
	local tween1 = UIAnimations.CreateTween(glow, {
		ImageTransparency = 0.3
	}, duration / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	
	tween1:Play()
	tween1.Completed:Connect(function()
		local tween2 = UIAnimations.CreateTween(glow, {
			ImageTransparency = 1
		}, duration / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		tween2:Play()
	end)
end

-- Rainbow gradient animation (for Mythic rarity)
function UIAnimations.RainbowGradient(frame)
	local gradient = frame:FindFirstChild("UIGradient") or Instance.new("UIGradient")
	gradient.Name = "UIGradient"
	gradient.Parent = frame
	
	local colorSequence = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 127, 0)),
		ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 255, 0)),
		ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 0, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(139, 0, 255))
	})
	
	gradient.Color = colorSequence
	
	-- Animate gradient rotation
	task.spawn(function()
		while frame and frame.Parent do
			local tween = UIAnimations.CreateTween(gradient, {
				Rotation = gradient.Rotation + 360
			}, 3, Enum.EasingStyle.Linear)
			tween:Play()
			tween.Completed:Wait()
		end
	end)
end

-- Sparkle effect (for limited banners)
function UIAnimations.CreateSparkles(frame)
	for i = 1, 5 do
		local sparkle = Instance.new("ImageLabel")
		sparkle.Name = "Sparkle" .. i
		sparkle.Size = UDim2.new(0, 20, 0, 20)
		sparkle.BackgroundTransparency = 1
		sparkle.Image = "rbxasset://textures/ui/Sparkle.png"
		sparkle.ImageColor3 = Color3.fromRGB(255, 255, 150)
		sparkle.ZIndex = DesignConstants.ZIndex.Animation
		sparkle.Parent = frame
		
		-- Random position
		sparkle.Position = UDim2.new(
			math.random(0, 100) / 100,
			0,
			math.random(0, 100) / 100,
			0
		)
		
		-- Animate sparkle
		task.spawn(function()
			while sparkle and sparkle.Parent do
				-- Fade in and out
				local fadeIn = UIAnimations.CreateTween(sparkle, {
					ImageTransparency = 0
				}, math.random(5, 10) / 10)
				fadeIn:Play()
				fadeIn.Completed:Wait()
				
				local fadeOut = UIAnimations.CreateTween(sparkle, {
					ImageTransparency = 1
				}, math.random(5, 10) / 10)
				fadeOut:Play()
				fadeOut.Completed:Wait()
				
				-- Move to new random position
				sparkle.Position = UDim2.new(
					math.random(0, 100) / 100,
					0,
					math.random(0, 100) / 100,
					0
				)
			end
		end)
	end
end

return UIAnimations
