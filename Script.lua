local player = game.Players.LocalPlayer
local button = script.Parent
local noclip = false

button.MouseButton1Click:Connect(function()
	noclip = not noclip
	local char = player.Character or player.CharacterAdded:Wait()
	if char then
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = not noclip
			end
		end
	end
end)
