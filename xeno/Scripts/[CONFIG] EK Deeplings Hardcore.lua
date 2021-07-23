--						[[ www.solid-scripts.com ]]

--						[[ BACKPACKS ]]
--			[1] Main Backpack
--			[2] Potions Backpack
--			[3] Stackable Backpack 
--			[4] Non-Stackable Backpack 
--			[5] Gold Backpack

--						[[ DEPOSIT ]]
--			[1] Backpack (Creature Products)
--			[2] Backpack (Rares)

--						[[ SETTINGS ]]

_tower = false			-- Do you want to hunt the tower in beginning?	
_library = true			-- Do you want to hunt the library top floor?
_coral = false			-- Do you want to hunt the coral spot?
_coralNorth = false		-- Do you want to hunt coral North +1 spot?	
_boxSpawn = false		-- Do you want to hunt where you get the boxes -spawn?

_sellItems = true		-- Do you want to sell items directly to NPC? >Strongly Recommended<

_stayNorth = false		-- Do you want to not return to start point for each round, instead stop at the big room?
_stayCoral = false		-- Do you want to stay at coral north if you have enough pots each round?

_mainBackpack = 'Brocade Backpack' 		-- name of main backpack
_suppliesBackpack = 'Grey Backpack'		-- name of mana backpack
_stackBackpack = 'Green Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Blue Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Golden Backpack' 			-- name of backpack for gold


_useManaPotions = true 				-- buy mana potions
_manaPotions = 'mana potion'		-- name or id
_manaMaximum = 1600 				-- how many mana potions to buy
_manaMinimum = 350					-- how many potions to leave the spawn


_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id >Necesarry to use UHP<
_healthMinimum = 50							-- how many health potions to buy
_healthMaximum = 200						-- how many potions to leave the spawn

_screenLevel = false					-- Shoot screenshot upon level!

_useSoftBoots = false 				-- use softboots
_normalBoots = 3079 				-- id of 'normal' boots to equip while not using soft boots

_withdrawFood = false 				-- withdraw brown mushrooms

_sortSupplies = true				-- puts your supplies into supply bp						-> Recommended
_refillMana = true 					-- refill mana to almost full when no monsters on screen 	-> Strongly Recommended (NECESARRY)
_dropVials = true 					-- drop empty vials on the floor when cap is below 200		-> Recommended

_minimumCap = 150 					-- minimum cap to leave spawn
_logoutStamina = 16 				-- how many hours of stamina to logout  [0 to disable]


--						[[SHOOTER SETTINGS]]					--
_lureMode = true			-- Cast spells only if target (recommended)
_utitoTempo = true 		-- Cast Utito Tempo before Exoris

_PvPSafe = false 			-- PvP Safe Mode for Hardcore Servers

--						[[ END OF SETTINGS ]]					--

