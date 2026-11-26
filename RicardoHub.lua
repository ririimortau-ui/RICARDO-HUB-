
-- RICARDO HUB V1
-- SCRIPT UNICO DE INSTALACAO
-- Para usar na sua propria experiencia Roblox

local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local StarterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts")

-- SERVIDOR
local server = Instance.new("Script")
server.Name = "RicardoHubServer"
server.Source = [=[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = ReplicatedStorage:FindFirstChild("RicardoHubEvent")
if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "RicardoHubEvent"
    event.Parent = ReplicatedStorage
end

event.OnServerEvent:Connect(function(player, action)
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    if action == "Speed" then
        humanoid.WalkSpeed = 32
    elseif action == "ResetSpeed" then
        humanoid.WalkSpeed = 16
    elseif action == "Jump" then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = 70
    elseif action == "ResetJump" then
        humanoid.JumpPower = 50
    elseif action == "Invisible" then
        for _, object in ipairs(character:GetDescendants()) do
            if object:IsA("BasePart") then
                object.Transparency = 1
            elseif object:IsA("Decal") then
                object.Transparency = 1
            end
        end
    elseif action == "Visible" then
        for _, object in ipairs(character:GetDescendants()) do
            if object:IsA("BasePart") or object:IsA("Decal") then
                object.Transparency = 0
            end
        end
    end
end)
]=]

server.Parent = ServerScriptService

-- CLIENTE
local client = Instance.new("LocalScript")
client.Name = "RicardoHubClient"
client.Source = [=[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local event = ReplicatedStorage:WaitForChild("RicardoHubEvent")

local gui = Instance.new("ScreenGui")
gui.Name = "RicardoHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 260)
frame.Position = UDim2.new(0.5, -130, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(120, 0, 200)
title.Text = "RICARDO HUB V1"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Parent = frame

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 32)
    b.Position = UDim2.fromOffset(10, y)
    b.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.TextScaled = true
    b.Parent = frame
    b.MouseButton1Click:Connect(callback)
end

button("SUPER SPEED", 55, function()
    event:FireServer("Speed")
end)

button("RESET SPEED", 92, function()
    event:FireServer("ResetSpeed")
end)

button("SUPER JUMP", 129, function()
    event:FireServer("Jump")
end)

button("RESET JUMP", 166, function()
    event:FireServer("ResetJump")
end)

button("INVISIBLE", 203, function()
    event:FireServer("Invisible")
end)

]=]

client.Parent = StarterPlayerScripts

print("RICARDO HUB V1 instalado!")
