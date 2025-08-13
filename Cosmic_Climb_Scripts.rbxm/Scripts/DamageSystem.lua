-- DamageSystem.lua
local function createDamageZone(hazardType, damageAmount, interval)
    for _, part in ipairs(workspace.Hazards:GetChildren()) do
        if part:FindFirstChild("HazardType") and part.HazardType.Value == hazardType then
            part.Touched:Connect(function(hit)
                local hum = hit.Parent:FindFirstChild("Humanoid")
                if hum then
                    hum.Health = hum.Health - damageAmount
                end
            end)
        end
    end
end

createDamageZone("Acid", 10, 1)
createDamageZone("Lava", 20, 0.5)
createDamageZone("Heat", 5, 2)
createDamageZone("Cold", 3, 2)

for _, part in ipairs(workspace.Hazards:GetChildren()) do
    if part:FindFirstChild("HazardType") and part.HazardType.Value == "SandPit" then
        part.Touched:Connect(function(hit)
            local char = hit.Parent
            local hum = char:FindFirstChild("Humanoid")
            local root = char:FindFirstChild("HumanoidRootPart")
            if hum and root then
                local originalSpeed = hum.WalkSpeed
                hum.WalkSpeed = originalSpeed * 0.4
                wait(3)
                if hum.WalkSpeed == originalSpeed * 0.4 then
                    hum.WalkSpeed = originalSpeed
                end
            end
        end)
    end
end