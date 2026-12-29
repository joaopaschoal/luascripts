dofile('jpLib.lua')

----------- BP Setup ------------
mainBP = "Brocade Backpack"
suppliesBP = "Gray backpack"
stackBP = "Green backpack"
rareBP = "Blue backpack"
goldBP = "Golden Backpack"

----------- Supplies Setup -----------
potions = {
    { name = "mana potion", min = 30, max = 800, cost = 50 },
	{ name = "ultimate health potion", min = 15, max = 300, cost = 310 }
}
runes = {
}
food = {
	{ name = "fish", min = 0, max = 0, cost = 6 }
}


----------- Soft Boots -----------
flgEquipSoftBoots = true
manaToUp = 90
normalBoots = "Cobra Boots"


----------- Extra Settings -----------
minCap = 100
minStamina = 16 * 60
flgUseCoins = true
flgDropVials = true
flgOrganizeSupplies = true

--------------------------------------
--------------------------------------


Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("Looter: Plasma!")

wait(1000)

function onLabel(label)
	print(label)
end

if (flgDropVials) then
	Module.Start("dropVials")
end
if (flgKeepManaFull) then
	Module.Start("keepManaFull")
end
if (flgSummon) then
	Module.Start("summon")
end
if (flgEquipSoftBoots) then
	Module.Start("equipSoftBoots")
end
if (flgAttackHighestHpCreature) then
	Module.Start("attackHighestHpCreature")
end
if (flgUseCoins) then
	Module.Start("useCoins")
end
if (flgOrganizeSupplies) then
	Module.Start("organizeSupplies")
end