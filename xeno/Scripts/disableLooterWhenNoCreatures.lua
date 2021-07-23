Module.New("DisableLooter", function(module)
	local count = 0
	for i = CREATURES_LOW, CREATURES_HIGH do
		local creature = Creature.GetFromIndex(i)
		if creature:isValid() and creature:ID() ~= Self.ID() then
			if creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isReachable() then
				count = count + 1
			end
		end
	end
	if count > 0 then
		Looter.Start()
	else
		Looter.Stop()
	end
	module:Delay(1000)
end)