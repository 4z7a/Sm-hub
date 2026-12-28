
--[[
    SMT 606 V7
    UI EDITION
    Created by Dotbhai
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.Name = "SMT606_V7"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310, 360)
Main.Position = UDim2.new(0.5, -155, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(18, 8, 8)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Border = Instance.new("UIStroke", Main)
Border.Color = Color3.fromRGB(255, 0, 0)
Border.Thickness = 2

-- TITLE
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(130, 0, 0)
Title.Text = "⚡ SMT 606 V7 ⚡"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 21
Title.Parent = Main

Instance.new("UICorner", Title)

-- DRAG
local dragging = false
local locked = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
    if locked then return end

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and not locked then
        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- BUTTON CREATOR
local function CreateButton(name, y, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.86, 0, 0, 42)
    Button.Position = UDim2.new(0.07, 0, 0, y)
    Button.BackgroundColor3 = Color3.fromRGB(105, 0, 0)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Text = name
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 15
    Button.Parent = Main

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 8)

    Button.MouseButton1Click:Connect(callback)

    return Button
end

-- FEATURES
local states = {
    Grab = false,
    Duel = false,
    Collect = false,
    Rebirth = false
}

local function Toggle(name, key)
    states[key] = not states[key]
    name.Text = key:upper() .. ": " ..
        (states[key] and "ON" or "OFF")
end

local GrabButton
local DuelButton
local CollectButton
local RebirthButton

GrabButton = CreateButton("AUTO GRAB: OFF", 65, function()
    Toggle(GrabButton, "Grab")
end)

DuelButton = CreateButton("AUTO DUEL: OFF", 115, function()
    Toggle(DuelButton, "Duel")
end)

CollectButton = CreateButton("AUTO COLLECT: OFF", 165, function()
    Toggle(CollectButton, "Collect")
end)

RebirthButton = CreateButton("AUTO REBIRTH: OFF", 215, function()
    Toggle(RebirthButton, "Rebirth")
end)

local LockButton = CreateButton("🔓 LOCK: OFF", 265, function()
    locked = not locked
    LockButton.Text = locked and
        "🔒 LOCK: ON" or "🔓 LOCK: OFF"
end)

CreateButton("CLOSE MENU", 315, function()
    Gui:Destroy()
end)

print("SMT 606 V7 Loaded Successfully!"). 
-- SMT 606 AUTO DUELS V2
-- UI controls only

local AutoQueue = false
local AutoReady = false

local function CreateDuelButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.86, 0, 0, 42)
    button.Position = UDim2.new(0.07, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(110, 0, 0)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = Main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)
    return button
end

local QueueButton
local ReadyButton

QueueButton = CreateDuelButton(
    "AUTO QUEUE: OFF", 65, function()
        AutoQueue = not AutoQueue
        QueueButton.Text = "AUTO QUEUE: " ..
            (AutoQueue and "ON" or "OFF")
    end
)

ReadyButton = CreateDuelButton(
    "AUTO READY: OFF", 115, function()
        AutoReady = not AutoReady
        ReadyButton.Text = "AUTO READY: " ..
            (AutoReady and "ON" or "OFF")
    end
)

print("SMT 606 AUTO DUELS V2 Loaded") -- صورة البرق الأحمر
local Lightning = Instance.new("ImageLabel")
Lightning.Name = "RedLightning"
Lightning.Parent = Main
Lightning.BackgroundTransparency = 1
Lightning.Size = UDim2.new(0, 85, 0, 85)
Lightning.Position = UDim2.new(0.5, -42, 0, 45)
Lightning.Image = "rbxassetid://PUT_IMAGE_ID_HERE"
Lightning.ScaleType = Enum.ScaleType.Fit 



local Lightning = Instance.new("ImageLabel")
Lightning.Name = "RedLightning"
Lightning.Parent = Main
Lightning.BackgroundTransparency = 1
Lightning.Size = UDim2.fromOffset(42, 42)
Lightning.Position = UDim2.new(1, -48, 0, 4)
Lightning.Image = "rbxassetid://105190996893676"
Lightning.ScaleType = Enum.ScaleType.Fit
Lightning.ZIndex = 3
