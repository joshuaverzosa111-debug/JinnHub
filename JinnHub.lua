
--[[
    JINN HUB
    Anime Pixel Legends GUI Prototype
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "JinnHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(340, 300)
main.Position = UDim2.new(0.5, -170, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(8, 12, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "🌌 JINN HUB"
title.TextColor3 = Color3.fromRGB(80, 190, 255)
title.TextSize = 26
title.Font = Enum.Font.GothamBold
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 25)
subtitle.Position = UDim2.fromOffset(0, 45)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ANIME PIXEL LEGENDS"
subtitle.TextColor3 = Color3.fromRGB(180, 190, 220)
subtitle.TextSize = 11
subtitle.Font = Enum.Font.Gotham
subtitle.Parent = main

local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.88, 0, 0, 40)
    button.Position = UDim2.new(0.06, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(24, 43, 85)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 9)
    c.Parent = button

    return button
end

local summon = createButton("AUTO SUMMON - DEMO", 85)
local inventory = createButton("INVENTORY", 135)
local units = createButton("MY UNITS", 185)
local close = createButton("CLOSE HUB", 235)

local function notify(message)
    print("[JINN HUB] " .. message)
end

summon.MouseButton1Click:Connect(function()
    notify("Auto Summon demo selected")
end)

inventory.MouseButton1Click:Connect(function()
    notify("Inventory demo selected")
end)

units.MouseButton1Click:Connect(function()
    notify("My Units demo selected")
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
