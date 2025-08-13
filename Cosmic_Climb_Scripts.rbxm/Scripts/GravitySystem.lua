-- GravitySystem.lua
local Players = game:GetService("Players")
local PlanetData = require(game.ReplicatedStorage.SharedModules.PlanetData)

local DEFAULT_WALK_SPEED = 16
local DEFAULT_JUMP_POWER = 50

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        local humanoid = char:WaitForChild("Humanoid")
        local currentPlanet = player:GetAttribute("CurrentPlanet") or "Earth"
        local data = PlanetData[currentPlanet]

        humanoid.WalkSpeed = DEFAULT_WALK_SPEED * data.gravity
        humanoid.JumpPower = DEFAULT_JUMP_POWER * data.gravity

        if data.atmosphere == "none" or data.atmosphere == "thin" then
            humanoid.AutomaticControlEnabled = false
        end
    end)
end)