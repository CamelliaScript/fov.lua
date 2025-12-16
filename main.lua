-- StarterPlayerScripts

local UIS = game:GetService("UserInputService")
local camera = workspace.CurrentCamera
local player = game.Players.LocalPlayer


local screenGui = Instance.new("ScreenGui")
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

-- Teclas para cambiar FOV
UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.Z then
        camera.FieldOfView = 70 -- normal
    elseif input.KeyCode == Enum.KeyCode.X then
        camera.FieldOfView = 100 -- amplio
    end
end)
