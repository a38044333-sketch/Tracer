local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local tracerEvent = ReplicatedStorage:WaitForChild("TracerControlEvent")

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == Enum.KeyCode.F then
        tracerEvent:FireServer("Fly")
    elseif input.KeyCode == Enum.KeyCode.T then
        tracerEvent:FireServer("TeleportPlace2")
    end
end)
