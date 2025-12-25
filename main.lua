-- StarterPlayerScripts

local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local camera = workspace.CurrentCamera
local player = game.Players.LocalPlayer

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, 0, 0, 100)
textLabel.Position = UDim2.new(0, 0, 0.45, 0)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.TextStrokeTransparency = 0
textLabel.Font = Enum.Font.SourceSansBold
textLabel.TextSize = 50
textLabel.Text = "Script de Camellia"
textLabel.Parent = screenGui

task.delay(3, function()
	screenGui:Destroy()
end)

-- FOV suave
local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function setFOV(value)
	TweenService:Create(camera, tweenInfo, {FieldOfView = value}):Play()
end

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	if input.KeyCode == Enum.KeyCode.Z then
		setFOV(70)   -- normal
	elseif input.KeyCode == Enum.KeyCode.X then
		setFOV(120)  -- amplio
	end
end)
