
/datum/storage/storage_component
	max_specific_storage = WEIGHT_CLASS_BULKY
	max_total_storage = 50
	max_slots = 50

/datum/storage/storage_component/New(atom/parent, max_slots, max_specific_storage, max_total_storage, rustle_sound, remove_rustle_sound)
	. = ..()
	set_locked(STORAGE_SOFT_LOCKED)
