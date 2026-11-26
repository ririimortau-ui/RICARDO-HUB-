-- RICARDO HUB V1
-- SERVER SCRIPT

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = ReplicatedStorage:FindFirstChild("RicardoHubEvent")

if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "RicardoHubEvent"
    event.Parent = ReplicatedStorage
end

local originalAvatars = {}

local function getHumanoid(player)
    local character = player.Character
    if not character then return nil end
    return character:FindFirstChildOfClass("Humanoid")
end

event.OnServerEvent:Connect(function(player, action, value)

    local humanoid = getHumanoid(player)
    if not humanoid then return end

    if action == "Speed" then
        humanoid.WalkSpeed = math.clamp(tonumber(value) or 16, 0, 1000)

    elseif action == "Jump" then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = math.clamp(tonumber(value) or 50, 0, 500)

    elseif action == "Invisible" then
        for _, obj in ipairs(player.Character:GetDescendants()) do
            if obj:IsA("BasePart") then
                obj.Transparency = value and 1 or 0
            end
        end

    elseif action == "CopyAvatar" then
        local target = Players:GetPlayerByUserId(tonumber(value) or 0)
        if not target then return end

        local success, description = pcall(function()
            return Players:GetHumanoidDescriptionFromUserIdAsync(target.UserId)
        end)

        if success and description then
            if not originalAvatars[player.UserId] then
                originalAvatars[player.UserId] =
                    Players:GetHumanoidDescriptionFromUserIdAsync(player.UserId)
            end

            humanoid:ApplyDescription(description)
        end

    elseif action == "ResetAvatar" then
        local original = originalAvatars[player.UserId]
        if original then
            humanoid:ApplyDescription(original)
        end
    end
end)

print("RICARDO HUB V1 carregado!")
