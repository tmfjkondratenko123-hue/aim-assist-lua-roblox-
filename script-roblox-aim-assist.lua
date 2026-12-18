local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local cam = workspace.CurrentCamera
local R, STRENGTH = 150, 35
local on = false

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Size = UDim2.fromOffset(60, 20)
label.Position = UDim2.fromOffset(8, 8)
label.BackgroundTransparency = 1
label.Font = Enum.Font.Arcade
label.TextSize = 32
label.TextXAlignment = Enum.TextXAlignment.Left
label.Text = "OFF"
label.TextColor3 = Color3.fromRGB(255, 50, 50)
label.Parent = gui

UIS.InputBegan:Connect(function(k, typing)
    if typing or k.KeyCode ~= Enum.KeyCode.Z then return end
    on = not on
    label.Text = on and "ON" or "OFF"
    label.TextColor3 = on and Color3.fromRGB(0, 255, 90) or Color3.fromRGB(255, 50, 50)
end)

RunService:BindToRenderStep("AimAssist", 201, function(dt)
    if not on then return end
    local center, target, best = cam.ViewportSize / 2, nil, R
    for _, p in Players:GetPlayers() do
        local head = p ~= Players.LocalPlayer and p.Character and p.Character:FindFirstChild("Head")
        if head then
            local pos, visible = cam:WorldToViewportPoint(head.Position)
            local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
            if visible and d < best then target, best = head, d end
        end
    end
    if target then
        local t = 1 - best / R
        local pull = 1 - math.exp(-STRENGTH * t * t * (3 - 2 * t) * dt)
        cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, target.Position), pull)
    end
end)
