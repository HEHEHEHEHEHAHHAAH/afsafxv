--[[
	UIController.lua
	Main controller for managing all UI screens and navigation
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DesignConstants = require(ReplicatedStorage.Shared.DesignConstants)
local UIAnimations = require(ReplicatedStorage.Modules.UI.UIAnimations)

local UIController = {}
UIController.__index = UIController

-- Initialize the UI Controller
function UIController.new(playerGui)
	local self = setmetatable({}, UIController)
	
	self.PlayerGui = playerGui
	self.MainUI = playerGui:WaitForChild("MainUI")
	self.CurrentScreen = nil
	self.BlurEffect = nil
	
	-- Cache all frames
	self.Frames = {
		MainMenu = self.MainUI:WaitForChild("MainMenuFrame"),
		Summon = self.MainUI:WaitForChild("SummonFrame"),
		Inventory = self.MainUI:WaitForChild("InventoryFrame"),
		Shop = self.MainUI:WaitForChild("ShopFrame"),
		Battle = self.MainUI:WaitForChild("BattleFrame"),
		PackOpening = self.MainUI:WaitForChild("PackOpeningFrame")
	}
	
	-- Create blur effect
	self:CreateBlurEffect()
	
	-- Initialize
	self:Initialize()
	
	return self
end

-- Create blur effect for overlays
function UIController:CreateBlurEffect()
	local lighting = game:GetService("Lighting")
	local blur = lighting:FindFirstChild("UIBlur")
	
	if not blur then
		blur = Instance.new("BlurEffect")
		blur.Name = "UIBlur"
		blur.Size = 0
		blur.Parent = lighting
	end
	
	self.BlurEffect = blur
end

-- Initialize UI
function UIController:Initialize()
	-- Hide all frames except main menu
	for name, frame in pairs(self.Frames) do
		if name ~= "MainMenu" then
			frame.Visible = false
		end
	end
	
	self.CurrentScreen = "MainMenu"
	self.Frames.MainMenu.Visible = true
end

-- Switch to a different screen
function UIController:SwitchScreen(screenName, skipAnimation)
	if self.CurrentScreen == screenName then
		return
	end
	
	local currentFrame = self.Frames[self.CurrentScreen]
	local newFrame = self.Frames[screenName]
	
	if not newFrame then
		warn("Screen not found:", screenName)
		return
	end
	
	-- Hide current screen
	if currentFrame and not skipAnimation then
		UIAnimations.FadeOut(currentFrame, DesignConstants.AnimationTime.Fast)
	elseif currentFrame then
		currentFrame.Visible = false
	end
	
	-- Show new screen
	if not skipAnimation then
		UIAnimations.FadeIn(newFrame, DesignConstants.AnimationTime.Normal)
	else
		newFrame.Visible = true
	end
	
	self.CurrentScreen = screenName
	
	-- Update blur based on screen
	self:UpdateBlur(screenName)
end

-- Update blur effect
function UIController:UpdateBlur(screenName)
	if screenName == "PackOpening" then
		self:EnableBlur()
	else
		self:DisableBlur()
	end
end

-- Enable blur effect
function UIController:EnableBlur()
	if self.BlurEffect then
		UIAnimations.CreateTween(self.BlurEffect, {
			Size = DesignConstants.BlurSize
		}, DesignConstants.AnimationTime.Normal):Play()
	end
end

-- Disable blur effect
function UIController:DisableBlur()
	if self.BlurEffect then
		UIAnimations.CreateTween(self.BlurEffect, {
			Size = 0
		}, DesignConstants.AnimationTime.Normal):Play()
	end
end

-- Show popup overlay
function UIController:ShowOverlay(frame)
	self:EnableBlur()
	frame.Visible = true
	UIAnimations.ScaleIn(frame, DesignConstants.AnimationTime.Normal)
end

-- Hide popup overlay
function UIController:HideOverlay(frame)
	self:DisableBlur()
	UIAnimations.ScaleOut(frame, DesignConstants.AnimationTime.Normal)
end

-- Back to main menu
function UIController:BackToMainMenu()
	self:SwitchScreen("MainMenu")
end

return UIController
