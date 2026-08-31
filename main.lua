-- IELHub UI
-- Sidebar navigation: Main / Info / Visuals / Player / Settings

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "IELHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

--==================================================
-- WINDOW
--==================================================

local window = Instance.new("Frame")
window.Size = UDim2.fromOffset(700, 450)
window.Position = UDim2.fromScale(0.5, 0.5)
window.AnchorPoint = Vector2.new(0.5, 0.5)
window.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
window.BorderSizePixel = 0
window.Parent = gui

local windowCorner = Instance.new("UICorner")
windowCorner.CornerRadius = UDim.new(0, 14)
windowCorner.Parent = window

--==================================================
-- HEADER
--==================================================

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 65)
header.BackgroundColor3 = Color3.fromRGB(19, 19, 24)
header.BorderSizePixel = 0
header.Parent = window

local title = Instance.new("TextLabel")
title.Size = UDim2.fromOffset(180, 65)
title.Position = UDim2.fromOffset(22, 0)
title.BackgroundTransparency = 1
title.Text = "IELHub"
title.TextColor3 = Color3.fromRGB(185, 105, 255)
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.fromOffset(300, 65)
subtitle.Position = UDim2.fromOffset(115, 0)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Premium • v1.0.0"
subtitle.TextColor3 = Color3.fromRGB(140, 140, 150)
subtitle.TextSize = 13
subtitle.Font = Enum.Font.Gotham
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(45, 45)
close.Position = UDim2.new(1, -55, 0, 10)
close.BackgroundTransparency = 1
close.Text = "×"
close.TextColor3 = Color3.fromRGB(230, 230, 235)
close.TextSize = 30
close.Font = Enum.Font.Gotham
close.Parent = header

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

--==================================================
-- SIDEBAR
--==================================================

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 180, 1, -65)
sidebar.Position = UDim2.fromOffset(0, 65)
sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
sidebar.BorderSizePixel = 0
sidebar.Parent = window

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 18)
sidePadding.PaddingLeft = UDim.new(0, 12)
sidePadding.PaddingRight = UDim.new(0, 12)
sidePadding.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 6)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

--==================================================
-- CONTENT
--==================================================

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -180, 1, -65)
content.Position = UDim2.fromOffset(180, 65)
content.BackgroundColor3 = Color3.fromRGB(13, 13, 17)
content.BorderSizePixel = 0
content.Parent = window

--==================================================
-- PAGE SYSTEM
--==================================================

local pages = {}
local buttons = {}

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = content

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 20)
    padding.PaddingLeft = UDim.new(0, 22)
    padding.PaddingRight = UDim.new(0, 22)
    padding.PaddingBottom = UDim.new(0, 20)
    padding.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(
            0,
            0,
            0,
            layout.AbsoluteContentSize.Y + 40
        )
    end)

    pages[name] = page

    return page
end

--==================================================
-- UI ELEMENTS
--==================================================

local function pageTitle(parent, text, description)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 58)
    holder.BackgroundTransparency = 1
    holder.Parent = parent

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, 0, 0, 28)
    t.BackgroundTransparency = 1
    t.Text = text
    t.TextColor3 = Color3.fromRGB(190, 105, 255)
    t.TextSize = 21
    t.Font = Enum.Font.GothamBold
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = holder

    local d = Instance.new("TextLabel")
    d.Size = UDim2.new(1, 0, 0, 25)
    d.Position = UDim2.fromOffset(0, 30)
    d.BackgroundTransparency = 1
    d.Text = description
    d.TextColor3 = Color3.fromRGB(130, 130, 140)
    d.TextSize = 12
    d.Font = Enum.Font.Gotham
    d.TextXAlignment = Enum.TextXAlignment.Left
    d.Parent = holder
end

local function createCard(parent, name, description)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 65)
    card.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    card.BorderSizePixel = 0
    card.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = card

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, -100, 0, 25)
    nameLabel.Position = UDim2.fromOffset(16, 8)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = name
    nameLabel.TextColor3 = Color3.fromRGB(240, 240, 245)
    nameLabel.TextSize = 15
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = card

    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(1, -100, 0, 22)
    descLabel.Position = UDim2.fromOffset(16, 34)
    descLabel.BackgroundTransparency = 1
    descLabel.Text = description
    descLabel.TextColor3 = Color3.fromRGB(140, 140, 150)
    descLabel.TextSize = 12
    descLabel.Font = Enum.Font.Gotham
    descLabel.TextXAlignment = Enum.TextXAlignment.Left
    descLabel.Parent = card

    return card
end

local function createToggle(parent, name, description)
    local card = createCard(parent, name, description)

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.fromOffset(48, 25)
    toggle.Position = UDim2.new(1, -64, 0.5, -12)
    toggle.BackgroundColor3 = Color3.fromRGB(60, 60, 68)
    toggle.Text = "○"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextSize = 17
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = card

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = toggle

    local enabled = false

    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled

        if enabled then
            toggle.BackgroundColor3 = Color3.fromRGB(155, 75, 235)
            toggle.Text = "●"
        else
            toggle.BackgroundColor3 = Color3.fromRGB(60, 60, 68)
            toggle.Text = "○"
        end
    end)
end

--==================================================
-- PAGES
--==================================================

local mainPage = createPage("Main")
pageTitle(mainPage, "Main Menu", "Selamat datang di IELHub")

createToggle(mainPage, "Feature One", "Contoh pengaturan fitur")
createToggle(mainPage, "Feature Two", "Contoh pengaturan tambahan")
createToggle(mainPage, "Visual Mode", "Contoh pengaturan visual")

local infoPage = createPage("Info")
pageTitle(infoPage, "Information", "Informasi tentang IELHub")

createCard(infoPage, "IELHub", "Custom Roblox UI")
createCard(infoPage, "Version", "Version 1.0.0")
createCard(infoPage, "Status", "UI successfully loaded")

local visualsPage = createPage("Visuals")
pageTitle(visualsPage, "Visuals", "Pengaturan tampilan")

createToggle(visualsPage, "ESP", "Visualisasi player")
createToggle(visualsPage, "Fullbright", "Mengatur pencahayaan")
createToggle(visualsPage, "Crosshair", "Menampilkan crosshair")

local playerPage = createPage("Player")
pageTitle(playerPage, "Player", "Pengaturan player")

createToggle(playerPage, "Auto Jump", "Contoh pengaturan movement")
createToggle(playerPage, "Custom Name", "Contoh pengaturan nama")

local settingsPage = createPage("Settings")
pageTitle(settingsPage, "Settings", "Pengaturan IELHub")

createToggle(settingsPage, "UI Animation", "Animasi UI")
createToggle(settingsPage, "Notifications", "Notifikasi UI")

--==================================================
-- SIDEBAR BUTTON
--==================================================

local function createSidebarButton(name, icon)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, 0, 0, 48)
    button.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    button.BorderSizePixel = 0
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = sidebar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.fromOffset(35, 48)
    iconLabel.Position = UDim2.fromOffset(8, 0)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = icon
    iconLabel.TextColor3 = Color3.fromRGB(220, 220, 225)
    iconLabel.TextSize = 20
    iconLabel.Font = Enum.Font.Gotham
    iconLabel.Parent = button

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -50, 1, 0)
    textLabel.Position = UDim2.fromOffset(45, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = name
    textLabel.TextColor3 = Color3.fromRGB(220, 220, 225)
    textLabel.TextSize = 14
    textLabel.Font = Enum.Font.GothamMedium
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.Parent = button

    buttons[name] = button

    return button
end

local mainButton = createSidebarButton("Main", "⌂")
local infoButton = createSidebarButton("Info", "ⓘ")
local visualsButton = createSidebarButton("Visuals", "◉")
local playerButton = createSidebarButton("Player", "♙")
local settingsButton = createSidebarButton("Settings", "⚙")

--==================================================
-- PAGE SWITCH
--==================================================

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = (pageName == name)
    end

    for buttonName, button in pairs(buttons) do
        if buttonName == name then
            button.BackgroundColor3 = Color3.fromRGB(55, 32, 75)
        else
            button.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
        end
    end
end

mainButton.MouseButton1Click:Connect(function()
    showPage("Main")
end)

infoButton.MouseButton1Click:Connect(function()
    showPage("Info")
end)

visualsButton.MouseButton1Click:Connect(function()
    showPage("Visuals")
end)

playerButton.MouseButton1Click:Connect(function()
    showPage("Player")
end)

settingsButton.MouseButton1Click:Connect(function()
    showPage("Settings")
end)

-- Buka Main
