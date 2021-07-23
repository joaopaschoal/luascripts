Module.New("DisableLooter", function(module)
	local minCount = 4
	local count = 0
	for i = CREATURES_LOW, CREATURES_HIGH do
		local creature = Creature.GetFromIndex(i)
		if creature:isValid() and creature:ID() ~= Self.ID() then
			if creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isReachable() then
				count = count + 1
			end
		end
	end
	if count >= minCount then
		Looter.Start()
	else
		Looter.Stop()
	end
	module:Delay(300)
end)