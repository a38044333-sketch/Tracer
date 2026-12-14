local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- पुरानी GUI हो तो हटा दें
local oldGui = playerGui:FindFirstChild("TracerNoClipGui")
if oldGui then
	oldGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TracerNoClipGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local button = Instance.new("TextButton")
button.Name = "ToggleNoClip"
button.Size = UDim2.new(0, 150, 0, 45)
button.Position = UDim2.new(0, 20, 0.5, -22)
button.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 14
button.Text = "NoClip: OFF"
button.Parent = screenGui

local noclipEnabled = false

local function setCharacterCollision(state)
	local char = player.Character
	if not char then return end
	for _, obj in ipairs(char:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.CanCollide = state
		end
	end
end

-- जब NoClip ऑन हो तो हर स्टेप में कोलिजन ऑफ रखें
RunService.Stepped:Connect(function()
	if noclipEnabled then
		setCharacterCollision(false)
	end
end)

-- रिस्पॉन होने पर स्टेट बनाए रखें
player.CharacterAdded:Connect(function()
	task.wait(0.2)
	if noclipEnabled then
		setCharacterCollision(false)
	end
end)

button.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled
	button.Text = noclipEnabled and "NoClip: ON" or "NoClip: OFF"
	if not noclipEnabled then
		setCharacterCollision(true)
	end
end)
