local ReplicatedStorage = game:GetService("ReplicatedStorage")
local tracerEvent = ReplicatedStorage:WaitForChild("TracerControlevent", 5)

if tracerEvent then
    tracerEvent.OnServerEvent:Connect(function(player, action)
        if action == "FPS" then
            print(player.Name .. " Run")
        elseif action == "Progress" then
            print(player.Name .. " Fly")
        end
    end)
end
