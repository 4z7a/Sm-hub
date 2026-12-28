
--[[
    SMT 606 V4
    Steal a Brainrot - UI Edition
    Created by Dotbhai
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SMT606"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(300, 320)
Main.Position = UDim2.new(0.5, -150, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(18, 8, 8)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 12)

local Border = Instance.new("UIStroke")
Border.Color = Color3.fromRGB(255, 0, 0)
Border.Thickness = 2
Border.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 55)
Title.BackgroundColor3 = Color3.fromRGB(130, 0, 0)
Title.Text = "⚡ SMT 606 V4 ⚡"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.Parent = Main

Instance.new("UICorner", Title).CornerRadius =
    UDim.new(0, 12)

local function CreateButton(text, position, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.86, 0, 0, 45)
    Button.Position = UDim2.new(0.07, 0, 0, position)
    Button.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Text = text
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 15
    Button.Parent = Main

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 8)

    Button.MouseButton1Click:Connect(callback)

    return Button
end

local AutoCollect = false
local AutoRebirth = false

CreateButton("AUTO COLLECT: OFF", 80, function()
    AutoCollect = not AutoCollect
    print("Auto Collect:", AutoCollect)
end)

CreateButton("AUTO REBIRTH: OFF", 140, function()
    AutoRebirth = not AutoRebirth
    print("Auto Rebirth:", AutoRebirth)
end)

CreateButton("HIDE MENU", 200, function()
    Main.Visible = false
end)

CreateButton("CLOSE", 260, function()
    ScreenGui:Destroy()
end)

local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(100, 40)
Open.Position = UDim2.new(0, 15, 0.5, 0)
Open.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
Open.Text = "SMT 606"
Open.TextColor3 = Color3.new(1, 1, 1)
Open.Font = Enum.Font.GothamBold
Open.Parent = ScreenGui

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
end)

print("SMT 606 V4 Loaded!")

