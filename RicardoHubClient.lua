
-- RICARDO HUB V1
-- CLIENT SCRIPT

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

local event = ReplicatedStorage:WaitForChild("RicardoHubEvent")

local gui = Instance.new("ScreenGui")
gui.Name = "RicardoHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 260)
main.Position = UDim2.new(0.5, -160, 0.5, -130)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(120, 0, 200)
title.Text = "RICARDO HUB V1"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Parent = main

local function createButton(name, position, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 140, 0, 40)
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextScaled = true
    button.Text = name
    button.Parent = main
    button.MouseButton1Click:Connect(callback)
    return button
end

createButton("SPEED", UDim2.new(0, 10, 0, 55), function()
    event:FireServer("Speed", 50)
end)

createButton("JUMP", UDim2.new(0, 165, 0, 55), function()
    event:FireServer("Jump", 100)
end)

createButton("INVISIBLE", UDim2.new(0, 10, 0, 105), function()
    event:FireServer("Invisible", true)
end)

createButton("RESET SPEED", UDim2.new(0, 165, 0, 105), function()
    event:FireServer("Speed", 16)
end)

createButton("RESET JUMP", UDim2.new(0, 10, 0, 155), function()
    event:FireServer("Jump", 50)
end)

createButton("RESET AVATAR", UDim2.new(0, 165, 0, 155), function()
    event:FireServer("ResetAvatar")
end)

print("RICARDO HUB CLIENT carregado!")
