
--[[
    MOONDIETY HUB V1
    Educational Roblox Studio project
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "MoondietyHub"
gui.ResetOnSpawn = false

pcall(function()
    gui.Parent = CoreGui
end)

if not gui.Parent then
    gui.Parent = player:WaitForChild("PlayerGui")
end

local purple = Color3.fromRGB(125, 75, 220)
local dark = Color3.fromRGB(22, 18, 32)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 340)
main.Position = UDim2.new(0.5, -155, 0.5, -170)
main.BackgroundColor3 = dark
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = purple
stroke.Thickness = 2
stroke.Parent = main

-- Header
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -50, 0, 45)
header.Position = UDim2.fromOffset(12, 0)
header.BackgroundTransparency = 1
header.Text = "MOONDIETY HUB"
header.TextColor3 = Color3.fromRGB(205, 175, 255)
header.Font = Enum.Font.GothamBold
header.TextSize = 21
header.Parent = main

-- Minimize button
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 35)
minimize.Position = UDim2.new(1, -42, 0, 5)
minimize.Text = "-"
minimize.TextSize = 23
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = purple
minimize.Parent = main
Instance.new("UICorner", minimize).CornerRadius =
    UDim.new(0, 8)

-- Status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.fromOffset(10, 48)
status.BackgroundTransparency = 1
status.Text = "SELECT A MODULE"
status.TextColor3 = Color3.fromRGB(170, 150, 200)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.Parent = main

local function createButton(name, position, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 48)
    button.Position = UDim2.fromOffset(15, position)
    button.BackgroundColor3 = Color3.fromRGB(48, 34, 70)
    button.Text = name
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 15
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 9)

    button.MouseButton1Click:Connect(callback)
    return button
end

createButton("MOONDIETY", 85, function()
    status.Text = "MOONDIETY MODULE SELECTED"
end)

createButton("INFINITE YIELD", 145, function()
    status.Text = "INFINITE YIELD MODULE SELECTED"
end)

createButton("AIMBOT - DEMO", 205, function()
    status.Text = "AIMBOT EDUCATIONAL DEMO"
end)

createButton("CLOSE HUB", 265, function()
    gui:Destroy()
end)

-- Minimize functionality
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    for _, item in ipairs(main:GetChildren()) do
        if item ~= header and item ~= minimize
            and not item:IsA("UIStroke")
            and not item:IsA("UICorner") then
            item.Visible = not minimized
        end
    end

    main.Size = minimized
        and UDim2.fromOffset(310, 45)
        or UDim2.fromOffset(310, 340)

    minimize.Text = minimized and "+" or "-"
end)

-- Drag functionality
local UserInputService =
    game:GetService("UserInputService")

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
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

print("MOONDIETY HUB LOADED!")
