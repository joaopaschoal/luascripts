local summonName = "grovebeast"
local summonSpell = "utevo gran res dru"
local summonMana = 3000
while (true) do
	if Self.Mana() >= summonMana then
	    Self.Cast(summonSpell)
		wait(1000)
		hasSummoned = false
		for i = CREATURES_LOW, CREATURES_HIGH do
			local creature = Creature.GetFromIndex(i)
			if creature:isValid() and creature:ID() ~= Self.ID() then
				if creature:isOnScreen() and creature:isVisible() and creature:isAlive() then
					local name = creature:Name()
					if creature:Name():lower() == summonName then
						hasSummoned = true
					end
				end
			end
		end
		if hasSummoned then
			print("Summon detected, trying again in 5 minutes...")
			wait(300000)
		end
	end
	wait(10000)
end