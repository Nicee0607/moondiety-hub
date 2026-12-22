
--[[
    MOONDIETY HUB V2
    Premium Purple Edition
    Roblox Studio - LocalScript
]]

-- SERVICES
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- REMOVE OLD GUI
local old = PlayerGui:FindFirstChild("MoondietyHub")
if old then
    old:Destroy()
end

-- CONFIG
local Config = {
    Name = "MOONDIETY HUB",
    Version = "2.0.0",
    Accent = Color3.fromRGB(165, 105, 255),
    Background = Color3.fromRGB(17, 14, 24),
    Panel = Color3.fromRGB(27, 21, 38),
    Card = Color3.fromRGB(39, 29, 54),
    Text = Color3.fromRGB(245, 239, 255),
    Muted = Color3.fromRGB(165, 150, 185)
}

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "MoondietyHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 20
Gui.Parent = PlayerGui

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(590, 420)
Main.Position = UDim2.new(0.5, -295, 0.5, -210)
Main.BackgroundColor3 = Config.Background
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Config.Accent
MainStroke.Transparency = 0.35
MainStroke.Thickness = 1.5
MainStroke.Parent = Main

-- TWEEN HELPER
local function Tween(object, properties, duration)
    local info = TweenInfo.new(
        duration or 0.25,
        Enum.EasingStyle.Quart,
        Enum.EasingDirection.Out
    )

    local animation = TweenService:Create(
        object,
        info,
        properties
    )

    animation:Play()
    return animation
end

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 58)
Header.BackgroundColor3 = Config.Panel
Header.BorderSizePixel = 0
Header.Parent = Main

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0, 250, 1, 0)
Logo.Position = UDim2.fromOffset(18, 0)
Logo.BackgroundTransparency = 1
Logo.Text = "☾  MOONDIETY"
Logo.TextColor3 = Config.Accent
Logo.TextSize = 21
Logo.Font = Enum.Font.GothamBold
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Header

local Version = Instance.new("TextLabel")
Version.Size = UDim2.fromOffset(65, 20)
Version.Position = UDim2.new(0, 235, 0.5, -10)
Version.BackgroundColor3 = Config.Card
Version.Text = "V2.0"
Version.TextColor3 = Config.Text
Version.Font = Enum.Font.GothamBold
Version.TextSize = 10
Version.Parent = Header

Instance.new("UICorner", Version).CornerRadius =
    UDim.new(0, 5)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(32, 30)
Minimize.Position = UDim2.new(1, -75, 0.5, -15)
Minimize.BackgroundColor3 = Config.Card
Minimize.Text = "—"
Minimize.TextColor3 = Config.Text
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 17
Minimize.Parent = Header

Instance.new("UICorner", Minimize).CornerRadius =
    UDim.new(0, 7)

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(32, 30)
Close.Position = UDim2.new(1, -37, 0.5, -15)
Close.BackgroundColor3 = Color3.fromRGB(105, 45, 70)
Close.Text = "×"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 20
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 7)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 155, 1, -58)
Sidebar.Position = UDim2.fromOffset(0, 58)
Sidebar.BackgroundColor3 = Config.Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 9)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 18)
SidePadding.PaddingLeft = UDim.new(0, 8)
SidePadding.PaddingRight = UDim.new(0, 8)
SidePadding.Parent = Sidebar

-- CONTENT
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -155, 1, -58)
Content.Position = UDim2.fromOffset(155, 58)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}
local CurrentPage = nil

local function CreatePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Config.Accent
    page.CanvasSize = UDim2.new()
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 12)
    layout.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 20)
    padding.PaddingBottom = UDim.new(0, 20)
    padding.PaddingLeft = UDim.new(0, 20)
    padding.PaddingRight = UDim.new(0, 20)
    padding.Parent = page

    Pages[name] = page
    return page
end

-- UI HELPERS
local function Label(parent, text, size, color)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, size or 28)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color or Config.Text
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextWrapped = true
    label.Parent = parent
    return label
end

local function Card(parent, height)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, height or 70)
    frame.BackgroundColor3 = Config.Card
    frame.BorderSizePixel = 0
    frame.Parent = parent

    Instance.new("UICorner", frame).CornerRadius =
        UDim.new(0, 10)

    return frame
end

local function Notify(message)
    local notification = Instance.new("Frame")
    notification.Size = UDim2.fromOffset(260, 55)
    notification.Position = UDim2.new(1, 280, 1, -80)
    notification.BackgroundColor3 = Config.Panel
    notification.BorderSizePixel = 0
    notification.Parent = Gui

    Instance.new("UICorner", notification).CornerRadius =
        UDim.new(0, 10)

    local outline = Instance.new("UIStroke")
    outline.Color = Config.Accent
    outline.Transparency = 0.3
    outline.Parent = notification

    local text = Label(notification, "☾  " .. message, 55)
    text.Position = UDim2.fromOffset(12, 0)
    text.Size = UDim2.new(1, -24, 1, 0)
    text.Font = Enum.Font.GothamMedium

    Tween(notification, {
        Position = UDim2.new(1, -280, 1, -80)
    }, 0.35)

    task.delay(3, function()
        if notification.Parent then
            Tween(notification, {
                Position = UDim2.new(1, 280, 1, -80)
            }, 0.3)

            task.wait(0.35)
            notification:Destroy()
        end
    end)
end

-- DASHBOARD
local Dashboard = CreatePage("Dashboard")

Label(Dashboard, "Welcome to Moondiety", 32, Config.Accent)
Label(Dashboard, "Your personal premium control center.", 25, Config.Muted)

local Welcome = Card(Dashboard, 100)

local WelcomeText = Label(
    Welcome,
    "MOONDIETY HUB V2\n\nWelcome, " .. Player.DisplayName ..
    "\nEnjoy your experience!",
    100
)
WelcomeText.Position = UDim2.fromOffset(15, 0)
WelcomeText.Font = Enum.Font.GothamMedium

Label(Dashboard, "Quick information", 28, Config.Accent)

local Info = Card(Dashboard, 75)
local InfoText = Label(Info, "Loading player information...", 75)
InfoText.Position = UDim2.fromOffset(15, 0)

-- PLAYER PAGE
local PlayerPage = CreatePage("Player")

Label(PlayerPage, "Player Information", 32, Config.Accent)
Label(PlayerPage, "Your current Roblox session.", 25, Config.Muted)

local PlayerCard = Card(PlayerPage, 150)
local PlayerInfo = Label(PlayerCard, "", 150)
PlayerInfo.Position = UDim2.fromOffset(15, 0)

local function UpdatePlayerInfo()
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    local health = humanoid and math.floor(humanoid.Health) or 0
    local speed = humanoid and humanoid.WalkSpeed or 0

    PlayerInfo.Text =
        "Username: " .. Player.Name ..
        "\nDisplay Name: " .. Player.DisplayName ..
        "\nUser ID: " .. Player.UserId ..
        "\nHealth: " .. health ..
        "\nWalkSpeed: " .. speed
end

-- SETTINGS PAGE
local Settings = CreatePage("Settings")

Label(Settings, "Settings", 32, Config.Accent)
Label(Settings, "Customize your hub experience.", 25, Config.Muted)

local animationsEnabled = true
local notificationsEnabled = true

local function ToggleSetting(parent, title, getValue, setValue)
    local row = Card(parent, 55)

    local name = Label(row, title, 55)
    name.Position = UDim2.fromOffset(14, 0)
    name.Size = UDim2.new(0.65, 0, 1, 0)

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(65, 30)
    button.Position = UDim2.new(1, -80, 0.5, -15)
    button.BackgroundColor3 = Config.Accent
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 11
    button.Parent = row

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    local function Refresh()
        button.Text = getValue() and "ON" or "OFF"
        button.BackgroundColor3 = getValue()
            and Config.Accent
            or Color3.fromRGB(75, 65, 85)
    end

    button.MouseButton1Click:Connect(function()
        setValue(not getValue())
        Refresh()
    end)

    Refresh()
end

ToggleSetting(
    Settings,
    "Animations",
    function() return animationsEnabled end,
    function(value) animationsEnabled = value end
)

ToggleSetting(
    Settings,
    "Notifications",
    function() return notificationsEnabled end,
    function(value) notificationsEnabled = value end
)

-- MODULES PAGE
local Modules = CreatePage("Modules")

Label(Modules, "Modules", 32, Config.Accent)
Label(Modules, "Search and explore available features.", 25, Config.Muted)

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(1, 0, 0, 40)
Search.BackgroundColor3 = Config.Card
Search.PlaceholderText = "Search modules..."
Search.PlaceholderColor3 = Config.Muted
Search.Text = ""
Search.TextColor3 = Config.Text
Search.Font = Enum.Font.Gotham
Search.TextSize = 13
Search.ClearTextOnFocus = false
Search.Parent = Modules

Instance.new("UICorner", Search).CornerRadius =
    UDim.new(0, 8)

local moduleItems = {}

local function CreateModule(name, description, callback)
    local item = Card(Modules, 85)
    item.Name = name

    local title = Label(item, name, 25, Config.Accent)
    title.Position = UDim2.fromOffset(12, 8)

    local desc = Label(item, description, 23, Config.Muted)
    desc.Position = UDim2.fromOffset(12, 36)
    desc.TextSize = 11

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(65, 30)
    button.Position = UDim2.new(1, -78, 0.5, -15)
    button.BackgroundColor3 = Config.Accent
    button.Text = "OPEN"
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 10
    button.Parent = item

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)

    table.insert(moduleItems, {
        Frame = item,
        Name = string.lower(name)
    })
end

CreateModule(
    "MOONDIETY",
    "Hub information and dashboard.",
    function()
        Notify("Moondiety module selected")
    end
)

CreateModule(
    "PLAYER INFO",
    "View your current player information.",
    function()
        UpdatePlayerInfo()
        Notify("Player information updated")
    end
)

CreateModule(
    "AIM TRAINER DEMO",
    "Practice target tracking in your own test game.",
    function()
        Notify("Aim trainer demonstration selected")
    end
)

Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)

    for _, item in ipairs(moduleItems) do
        item.Frame.Visible =
            string.find(item.Name, query, 1, true) ~= nil
    end
end)

-- ABOUT PAGE
local About = CreatePage("About")

Label(About, "About Moondiety", 32, Config.Accent)

local AboutCard = Card(About, 130)
local AboutText = Label(
    AboutCard,
    "MOONDIETY HUB\n\nVersion: " .. Config.Version ..
    "\nEdition: Premium Purple\nPlatform: Roblox Studio\n\nCreated for educational purposes.",
    130
)

AboutText.Position = UDim2.fromOffset(14, 0)

-- NAVIGATION
local function CreateTab(name, icon, page)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 39)
    button.BackgroundColor3 = Config.Panel
    button.Text = icon .. "  " .. name
    button.TextColor3 = Config.Muted
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 12
    button.Parent = Sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do
            p.Visible = false
        end

        for _, child in ipairs(Sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                Tween(child, {
                    BackgroundColor3 = Config.Panel
                })
                child.TextColor3 = Config.Muted
            end
        end

        page.Visible = true
        CurrentPage = page

        Tween(button, {
            BackgroundColor3 = Config.Card
        })

        button.TextColor3 = Config.Accent
    end)

    return button
end

CreateTab("Dashboard", "⌂", Dashboard)
CreateTab("Player", "◉", PlayerPage)
CreateTab("Modules", "◇", Modules)
CreateTab("Settings", "⚙", Settings)
CreateTab("About", "ⓘ", About)

-- OPEN DASHBOARD
Dashboard.Visible = true

-- DASHBOARD INFO
local function UpdateDashboard()
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    InfoText.Text =
        "Player: " .. Player.DisplayName ..
        "\nHealth: " ..
        (humanoid and math.floor(humanoid.Health) or 0) ..
        "\nVersion: " .. Config.Version
end

UpdateDashboard()
UpdatePlayerInfo()

Player.CharacterAdded:Connect(function()
    task.wait(1)
    UpdateDashboard()
    UpdatePlayerInfo()
end)

-- DRAGGING
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MINIMIZE
local minimized = false
local normalSize = UDim2.fromOffset(590, 420)

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    Sidebar.Visible = not minimized
    Content.Visible = not minimized

    Tween(Main, {
        Size = minimized
            and UDim2.fromOffset(590, 58)
            or normalSize
    }, 0.25)

    Minimize.Text = minimized and "+" or "—"
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    Tween(Main, {
        Size = UDim2.fromOffset(0, 0)
    }, 0.25)

    task.wait(0.3)
    Gui:Destroy()
end)

-- ANIMATION
if animationsEnabled then
    Main.Size = UDim2.fromOffset(0, 0)

    Tween(Main, {
        Size = normalSize
    }, 0.45)
end

-- NOTIFICATION
if notificationsEnabled then
    task.delay(0.5, function()
        if Gui.Parent then
            Notify("MOONDIETY HUB loaded successfully!")
        end
    end)
end

print("MOONDIETY HUB V2 LOADED")
