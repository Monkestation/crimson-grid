/// if the bank vault got drilled open - opening it with the code doesnt count
/datum/roundend_check/bank_heist
	category = ROUNDEND_CATEGORY_CITY
	css_class = "roundend_heist"

/datum/roundend_check/bank_heist/get_text()
	for(var/obj/structure/vaultdoor/pincode/bank/vault in GLOB.vault_doors)
		if(vault.is_broken)
			return "The bank vault of [CITY_NAME] was cracked open, and a fortune vanished into the night - the Family will want a word with whoever did it!"
	return null
