// /datum/status_effect/potence
// 	var/datum/component/windows_destruction/windows_destructioner

// /datum/status_effect/potence/on_apply()
// 	. = ..()

// 	if(src.level >= 5)
// 		windows_destructioner = owner.AddComponent(/datum/component/windows_destruction)

// /datum/status_effect/potence/on_remove()
// 	. = ..()

// 	if(owner.GetComponent(/datum/component/windows_destruction)) // its better to be trait, but its component, but its better to be TRAIT
// 		qdel(windows_destructioner)
