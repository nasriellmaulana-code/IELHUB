--// IELHub UI
--// UI only

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "IELHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Main Window
local window = Instance.new("Frame")
window.Size = UDim2.new(0, 850, 0, 560)
window.Position = UDim2.new(0.5, -425, 0.5, -280)
window.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
window.BorderSizePixel = 0
window.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = window

-- Top Bar
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 75)
top.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
top.BorderSizePixel = 0
top.Parent = window

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 250, 1, 0)
title.Position = UDim2.new(0, 25, 0, 0)
title.BackgroundTransparency = 1
title.Text = "IELHub"
title.TextColor3 = Color3.fromRGB(180, 100, 255)
title.TextSize = 28
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local version = Instance.new("TextLabel")
version.Size = UDim2.new(0, 200, 1, 0)
version.Position = UDim2.new(0, 125, 0, 0)
version.BackgroundTransparency = 1
version.Text = "Premium"
version.TextColor3 = Color3.fromRGB(150, 150, 160)
version.TextSize = 15
version.Font = Enum.Font.Gotham
version.Parent = top

-- Close
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 50, 0, 50)
close.Position = UDim2.new(1, -60, 0, 12)
close.BackgroundTransparency = 1
close.Text = "×"
close.TextColor3 = Color3.fromRGB(255, 255, 255)
close.TextSize = 35
close.Font = Enum.Font.GothamBold
close.Parent = top

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 210, 1, -75)
sidebar.Position = UDim2.new(0, 0, 0, 75)
sidebar.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
sidebar.BorderSizePixel = 0
sidebar.Parent = window

local sideTitle = Instance.new("TextLabel")
sideTitle.Size = UDim2.new(1, -30, 0, 50)
sideTitle.Position = UDim2.new(0, 20, 0, 15)
sideTitle.BackgroundTransparency = 1
sideTitle.Text = "MENU"
sideTitle.TextColor3 = Color3.fromRGB(160, 160, 170)
sideTitle.TextSize = 13
sideTitle.Font = Enum.Font.GothamBold
sideTitle.TextXAlignment = Enum.TextXAlignment.Left
sideTitle.Parent = sidebar

local pages = {
    "⌂  Main",
    "ⓘ  Info",
    "◉  Visuals",
    "♙  Player",
    "◇  Teleport",
    "⚔  Weapon",
    "✣  Misc",
    "⚙  Settings"
}

local buttons = {}

for i, name in ipairs(pages) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -25, 0, 48)
    btn.Position = UDim2.new(0, 12, 0, 65 + ((i - 1) * 52))
    btn.BackgroundColor3 = i == 1 and Color3.fromRGB(35, 25, 45)
        or Color3.fromRGB(12, 12, 15)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = i == 1
        and Color3.fromRGB(190, 110, 255)
        or Color3.fromRGB(220, 220, 225)
    btn.TextSize = 16
    btn.Font = Enum.Font.GothamMedium
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = sidebar

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn

    buttons[i] = btn
end

-- User Card
local userCard = Instance.new("Frame")
userCard.Size = UDim2.new(1, -25, 0, 80)
userCard.Position = UDim2.new(0, 12, 1, -95)
userCard.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
userCard.BorderSizePixel = 0
userCard.Parent = sidebar

local userCorner = Instance.new("UICorner")
userCorner.CornerRadius = UDim.new(0, 10)
userCorner.Parent = userCard

local username = Instance.new("TextLabel")
username.Size = UDim2.new(1, -20, 0, 30)
username.Position = UDim2.new(0, 15, 0, 10)
username.BackgroundTransparency = 1
username.Text = player.DisplayName
username.TextColor3 = Color3.fromRGB(240, 240, 245)
username.TextSize = 16
username.Font = Enum.Font.GothamBold
username.TextXAlignment = Enum.TextXAlignment.Left
username.Parent = userCard

local premium = Instance.new("TextLabel")
premium.Size = UDim2.new(1, -20, 0, 25)
premium.Position = UDim2.new(0, 15, 0, 40)
premium.BackgroundTransparency = 1
premium.Text = "Premium User"
premium.TextColor3 = Color3.fromRGB(180, 100, 255)
premium.TextSize = 13
premium.Font = Enum.Font.Gotham
premium.TextXAlignment = Enum.TextXAlignment.Left
premium.Parent = userCard

-- Content
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -235, 1, -95)
content.Position = UDim2.new(0, 225, 0, 85)
content.BackgroundTransparency = 1
content.Parent = window

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, 0, 0, 45)
heading.BackgroundTransparency = 1
heading.Text = "Main Menu"
heading.TextColor3 = Color3.fromRGB(185, 105, 255)
heading.TextSize = 22
heading.Font = Enum.Font.GothamBold
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = content

-- Feature creator
local function createToggle(text, description, y)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -15, 0, 72)
    card.Position = UDim2.new(0, 0, 0, y)
    card.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    card.BorderSizePixel = 0
    card.Parent = content

    local cc = Instance.new("UICorner")
    cc.CornerRadius = UDim.new(0, 9)
    cc.Parent = card

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -100, 0, 28)
    name.Position = UDim2.new(0, 20, 0, 10)
    name.BackgroundTransparency = 1
    name.Text = text
    name.TextColor3 = Color3.fromRGB(245, 245, 250)
    name.TextSize = 17
    name.Font = Enum.Font.GothamBold
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = card

    local desc = Instance.new("TextLabel")
    desc.Size = UDim2.new(1, -100, 0, 22)
    desc.Position = UDim2.new(0, 20, 0, 38)
    desc.BackgroundTransparency = 1
    desc.Text = description
    desc.TextColor3 = Color3.fromRGB(145, 145, 155)
    desc.TextSize = 13
    desc.Font = Enum.Font.Gotham
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.Parent = card

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 58, 0, 30)
    toggle.Position = UDim2.new(1, -75, 0.5, -15)
    toggle.BackgroundColor3 = Color3.fromRGB(105, 50, 160)
    toggle.Text = "ON"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextSize = 12
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = card

    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = toggle

    local state = true

    toggle.MouseButton1Click:Connect(function()
        state = not state

        if state then
            toggle.Text = "ON"
            toggle.BackgroundColor3 = Color3.fromRGB(105, 50, 160)
        else
            toggle.Text = "OFF"
            toggle.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
        end
    end)
end

createToggle("Feature One", "Contoh fitur pertama", 50)
createToggle("Feature Two", "Contoh fitur kedua", 130)
createToggle("Feature Three", "Contoh fitur ketiga", 210)
createToggle("Feature Four", "Contoh fitur keempat", 290)

-- Footer
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -25, 0, 30)
footer.Position = UDim2.new(0, 225, 1, -38)
footer.BackgroundTransparency = 1
footer.Text = "IELHub Premium  |  Version 1.0.0"
footer.TextColor3 = Color3.fromRGB(130, 130, 140)
footer.TextSize = 12
footer.Font = Enum.Font.Gotham
footer.TextXAlignment = Enum.TextXAlignment.Left
footer.Parent = window
