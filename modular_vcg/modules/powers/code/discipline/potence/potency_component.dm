/datum/component/windows_destruction
	dupe_mode = COMPONENT_DUPE_HIGHLANDER

/datum/component/windows_destruction/Initialize()

/datum/component/proficient_miner/RegisterWithParent()
	RegisterSignal()

/datum/component/proficient_miner/UnregisterFromParent()

/datum/component/windows_destruction/proc/on_unarmed_attack()
	SIGNAL_HANDLER
