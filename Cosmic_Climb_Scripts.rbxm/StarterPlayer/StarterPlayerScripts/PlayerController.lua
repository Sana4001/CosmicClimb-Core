-- PlayerController.lua
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local PlanetData = require(game.ReplicatedStorage.SharedModules.PlanetData)

local Humanoid = Character:WaitForChild("Humanoid")
local currentPlanet = Player:GetAttribute("CurrentPlanet") or "Earth"
local data = PlanetData[currentPlanet]

Humanoid.WalkSpeed = 16 * data.gravity
Humanoid.JumpPower = 50 * data.gravity

require(game.StarterGui.MainScreenGui.UIManager).UpdateHUD(currentPlanet)