--// Script PvP Crack By Zeus TopTop : lionelronado17
--// Giao diện đẹp + Toggle 👻 + Hiệu ứng Tween

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZeusPvPGUI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Nút 👻 Toggle
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 45, 0, 45)
ToggleButton.Position = UDim2.new(1, -60, 0, 20)
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ToggleButton.Text = "👻"
ToggleButton.TextSize = 26
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 127)
ToggleButton.Parent = ScreenGui
ToggleButton.BorderSizePixel = 0
Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)
ToggleButton.Active = true
ToggleButton.Draggable = true

-- Khung menu
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 180, 0, 180)
MainFrame.Position = UDim2.new(1, 200, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 2
UIStroke.Color = Color3.fromRGB(0, 255, 127)
UIStroke.Parent = MainFrame

-- Tiêu đề
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundTransparency = 1
Title.Text = "⚔ PvP Menu - Zeus"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextColor3 = Color3.fromRGB(0, 255, 127)

-- Container chứa nút
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Size = UDim2.new(1, -20, 1, -45)
ButtonContainer.Position = UDim2.new(0, 10, 0, 40)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.FillDirection = Enum.FillDirection.Vertical
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ButtonContainer

-- Hàm tạo nút
local function createButton(name, emoji)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = emoji .. " " .. name .. ": OFF"
    btn.TextSize = 14
    btn.Font = Enum.Font.Gotham
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = ButtonContainer

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    return btn
end

-- Các nút
local AutoClickBtn = createButton("Click", "⚔")
local SpinBtn      = createButton("Xoay", "🔄")
local SpeedBtn     = createButton("Tốc độ", "🏃‍♂️")

-- Trạng thái
local autoClick = false
local spinActive = false
local speedBoost = false
local spinSpeed = 2500
local attackDelay = 0.08
local normalSpeed = 16
local boostedSpeed = 32

-- AutoClick
AutoClickBtn.MouseButton1Click:Connect(function()
    autoClick = not autoClick
    AutoClickBtn.Text = "⚔ Click: " .. (autoClick and "ON" or "OFF")
end)

task.spawn(function()
    while true do
        if autoClick then
            VirtualUser:ClickButton1(Vector2.new())
        end
        task.wait(attackDelay)
    end
end)

-- Spin
SpinBtn.MouseButton1Click:Connect(function()
    spinActive = not spinActive
    SpinBtn.Text = "🔄 Xoay: " .. (spinActive and "ON" or "OFF")
end)

RunService.RenderStepped:Connect(function(dt)
    if spinActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame *= CFrame.Angles(0, math.rad(spinSpeed * dt), 0)
    end
end)

-- SpeedBoost
SpeedBtn.MouseButton1Click:Connect(function()
    speedBoost = not speedBoost
    SpeedBtn.Text = "🏃‍♂️ Tốc độ: " .. (speedBoost and "ON" or "OFF")

    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = speedBoost and boostedSpeed or normalSpeed
    end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid").WalkSpeed = speedBoost and boostedSpeed or normalSpeed
end)

-- Toggle Menu 👻
local menuVisible = false
ToggleButton.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    if menuVisible then
        MainFrame.Visible = true
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {Position = UDim2.new(1, -200, 0.3, 0)}):Play()
    else
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3), {Position = UDim2.new(1, 200, 0.3, 0)})
        tween:Play()
        tween.Completed:Connect(function()
            MainFrame.Visible = false
        end)
    end
end)
