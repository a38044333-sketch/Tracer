if input.KeyCode == Enum.KeyCode.F then
	if tracerEvent then
		tracerEvent:FireServer("Fly")
	end
elseif input.KeyCode == Enum.KeyCode.T then
	if tracerEvent then
		tracerEvent:FireServer("TeleportPlace2")
		
	end

end
