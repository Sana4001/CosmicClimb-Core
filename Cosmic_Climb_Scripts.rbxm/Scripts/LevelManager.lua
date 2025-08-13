-- LevelManager.lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local levelCompleted = ReplicatedStorage:WaitForChild("Signals"):WaitForChild("LevelCompleted")
local planetUnlocked = ReplicatedStorage:WaitForChild("Signals"):WaitForChild("PlanetUnlocked")

local DataStoreService = game:GetService("DataStoreService")
local ProgressStore = DataStoreService:GetDataStore("PlayerProgress_V1")

local Planets = {"Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune"}

game.Players.PlayerAdded:Connect(function(player)
    local key = "Progress_" .. player.UserId
    local data = { CurrentPlanet = "Mercury", CurrentLevel = 1, UnlockedPlanets = {"Mercury"} }

    local success, saved = pcall(function()
        return ProgressStore:GetAsync(key)
    end)

    if success and saved then
        data = saved
    end

    player:SetAttribute("CurrentPlanet", data.CurrentPlanet)
    player:SetAttribute("CurrentLevel", data.CurrentLevel)
    player:SetAttribute("UnlockedPlanets", data.UnlockedPlanets)

    require(game.StarterGui.MainScreenGui.UIManager).UpdateProgress(player, data)
end)

game.Players.PlayerRemoving:Connect(function(player)
    local key = "Progress_" .. player.UserId
    local data = {
        CurrentPlanet = player:GetAttribute("CurrentPlanet"),
        CurrentLevel = player:GetAttribute("CurrentLevel"),
        UnlockedPlanets = player:GetAttribute("UnlockedPlanets")
    }
    pcall(function()
        ProgressStore:SetAsync(key, data)
    end)
end)

levelCompleted.OnServerEvent:Connect(function(player, planet, levelNum, stars)
    local currentPlanet = player:GetAttribute("CurrentPlanet")
    local currentLevel = player:GetAttribute("CurrentLevel")

    if planet ~= currentPlanet or levelNum ~= currentLevel then return end

    if levelNum < 8 then
        player:SetAttribute("CurrentLevel", levelNum + 1)
    else
        local idx = table.find(Planets, currentPlanet)
        if idx and idx < #Planets then
            local nextPlanet = Planets[idx + 1]
            local unlocked = player:GetAttribute("UnlockedPlanets") or {}
            if not table.find(unlocked, nextPlanet) then
                table.insert(unlocked, nextPlanet)
                player:SetAttribute("UnlockedPlanets", unlocked)
                player:SetAttribute("CurrentPlanet", nextPlanet)
                player:SetAttribute("CurrentLevel", 1)
                planetUnlocked:FireClient(player, nextPlanet)
            end
        end
    end
end)