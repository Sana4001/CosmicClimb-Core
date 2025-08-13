-- UIManager.lua
local player = game.Players.LocalPlayer
local screen = script.Parent

function UpdateProgress(plr, data)
    for _, btn in ipairs(screen.PlanetMap:GetChildren()) do
        if btn:IsA("TextButton") then
            local unlocked = table.find(plr:GetAttribute("UnlockedPlanets") or {}, btn.Text)
            btn.Enabled = unlocked and true
            btn.BackgroundTransparency = unlocked and 0 or 0.7
        end
    end
end

function ShowFact(planet)
    local PlanetData = require(game.ReplicatedStorage.SharedModules.PlanetData)
    local fact = PlanetData[planet].description
    local frame = screen.FactPopup
    frame.Visible = true
    frame.Title.Text = "🌌 Fun Fact: " .. planet
    frame.Content.Text = fact
    task.delay(6, function() frame.Visible = false end)
end

function UpdateHUD(planet)
    local data = require(game.ReplicatedStorage.SharedModules.PlanetData)[planet]
    screen.HUD.Planet.Text = planet
    screen.HUD.Gravity.Text = "Gravity: " .. data.gravity .. "g"
    screen.HUD.Hazards.Text = "Hazards: " .. table.concat(data.hazards, ", ")
end

return {
    UpdateProgress = UpdateProgress,
    ShowFact = ShowFact,
    UpdateHUD = UpdateHUD
}