-- IELHub
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "IELHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Window
local window = Instance.new("Frame")
window.Size = UDim2.fromOffset(450, 300)
window.Position = UDim2.fromScale(0.5, 0.5)
window.AnchorPoint = Vector2.new(0.5, 0.5)
window.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
window.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = window

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 50)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "IELHub"
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(1, 1, 1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = window

-- Toggle
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.fromOffset(180, 45)
toggle.Position = UDim2.fromOffset(20, 75)
toggle.Text = "Feature: OFF"
toggle.TextSize = 16
toggle.Parent = window

local enabled = false

toggle.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        toggle.Text = "Feature: ON"
        print("Feature aktif")
    else
        toggle.Text = "Feature: OFF"
        print("Feature mati")
    end
end)
