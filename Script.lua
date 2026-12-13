local ReplicatedStorage = game:GetService("ReplicatedStorage")
local tracerEvent = ReplicatedStorage:WaitForChild("TracerControlEvent", 5)

if tracerEvent then
    tracerEvent.OnServerEvent:Connect(function(player, action, value)
        if action == "Fly" then
            print(player.Name .. " activated Fly")
        elseif action == "TeleportPlace2" then
            print(player.Name .. " Teleporting")
        end
    end)
end```

