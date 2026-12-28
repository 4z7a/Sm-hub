
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local flying = false
local speed = 50
local vertical = 0
local velocity, gyro
local gui = Instance.new("ScreenGui")
gui.Name = "SimpleFly"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function makeButton(text, pos, size)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(150, 20, 20)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.TextScaled = true
    b.Parent = gui
    return b
end

local fly = makeButton("FLY: OFF",
    UDim2.new(1,-130,0.55,0), UDim2.new(0,115,0,42))

local up = makeButton("UP",
    UDim2.new(1,-130,0.55,48), UDim2.new(0,55,0,40))

local down = makeButton("DOWN",
    UDim2.new(1,-70,0.55,48), UDim2.new(0,55,0,40))

local box = Instance.new("TextBox")
box.Size = UDim2.new(0,115,0,40)
box.Position = UDim2.new(1,-130,0.55,94)
box.BackgroundColor3 = Color3.fromRGB(35,35,35)
box.TextColor3 = Color3.new(1,1,1)
box.Text = "50"
box.PlaceholderText = "SPEED"
box.TextScaled = true
box.Parent = gui

local function stopFly()
    flying = false
    vertical = 0
    fly.Text = "FLY: OFF"
    if velocity then velocity:Destroy() velocity = nil end
    if gyro then gyro:Destroy() gyro = nil end
    local hum = player.Character and
        player.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
end

local function startFly()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    flying = true
    fly.Text = "FLY: ON"
    hum.PlatformStand = true

    velocity = Instance.new("BodyVelocity")
    velocity.MaxForce = Vector3.new(1e6,1e6,1e6)
    velocity.Parent = root

    gyro = Instance.new("BodyGyro")
    gyro.MaxTorque = Vector3.new(1e6,1e6,1e6)
    gyro.P = 10000
    gyro.Parent = root
end

fly.MouseButton1Click:Connect(function()
    if flying then stopFly() else startFly() end
end)

local function setVertical(value)
    vertical = value
end

up.MouseButton1Down:Connect(function() setVertical(1) end)
up.MouseButton1Up:Connect(function() setVertical(0) end)
down.MouseButton1Down:Connect(function() setVertical(-1) end)
down.MouseButton1Up:Connect(function() setVertical(0) end)

box.FocusLost:Connect(function()
    local n = tonumber(box.Text)
    if n then
        speed = math.clamp(n,1,300)
        box.Text = tostring(speed)
    else
        box.Text = tostring(speed)
    end
end)

RunService.RenderStepped:Connect(function()
    if not flying or not velocity or not gyro then return end

    local camera = workspace.CurrentCamera
    local direction = Vector3.zero

    if UIS:IsKeyDown(Enum.KeyCode.W) then
        direction += camera.CFrame.LookVector
    end
    if UIS:IsKeyDown(Enum.KeyCode.S) then
        direction -= camera.CFrame.LookVector
    end
    if UIS:IsKeyDown(Enum.KeyCode.A) then
        direction -= camera.CFrame.RightVector
    end
    if UIS:IsKeyDown(Enum.KeyCode.D) then
        direction += camera.CFrame.RightVector
    end

    local horizontal = Vector3.new(direction.X,0,direction.Z)
    if horizontal.Magnitude > 0 then
        horizontal = horizontal.Unit * speed
    end

    velocity.Velocity = horizontal + Vector3.new(0,vertical*speed,0)
    gyro.CFrame = camera.CFrame
end)

player.CharacterAdded:Connect(function()
    stopFly()
end)
