
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local p = Players.LocalPlayer
local g = Instance.new("ScreenGui")
g.Name = "MobileShotPredictor"
g.ResetOnSpawn = false
g.Parent = p:WaitForChild("PlayerGui")

local f = Instance.new("Frame")
f.Size = UDim2.new(0.85, 0, 0, 190)
f.Position = UDim2.new(0.075, 0, 0.35, 0)
f.BackgroundColor3 = Color3.fromRGB(20,20,30)
f.Parent = g

Instance.new("UICorner", f).CornerRadius = UDim.new(0,12)

local constraint = Instance.new("UISizeConstraint")
constraint.MaxSize = Vector2.new(340,220)
constraint.MinSize = Vector2.new(240,190)
constraint.Parent = f

local t = Instance.new("TextLabel")
t.Size = UDim2.new(1,0,0,50)
t.Text = "🎱 LONG SHOT PREDICTOR"
t.TextColor3 = Color3.fromRGB(0,255,220)
t.BackgroundTransparency = 1
t.TextScaled = true
t.Font = Enum.Font.GothamBold
t.Parent = f

local b = Instance.new("TextButton")
b.Position = UDim2.new(0.08,0,0.38,0)
b.Size = UDim2.new(0.84,0,0,55)
b.Text = "CALCULATE SHOT"
b.TextScaled = true
b.TextColor3 = Color3.new(1,1,1)
b.BackgroundColor3 = Color3.fromRGB(0,130,110)
b.Font = Enum.Font.GothamBold
b.Parent = f

Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)

local result = Instance.new("TextLabel")
result.Position = UDim2.new(0,0,0.75,0)
result.Size = UDim2.new(1,0,0,35)
result.BackgroundTransparency = 1
result.Text = "Ready to calculate"
result.TextColor3 = Color3.new(1,1,1)
result.TextScaled = true
result.Parent = f

b.Activated:Connect(function()
    result.Text = "ANGLE: 45° | POWER: 70%"
end)

-- Mobile drag support
local dragging = false
local dragStart, startPos

f.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = f.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        f.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
