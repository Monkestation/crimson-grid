/turf/open/airplane_sky
	name = "open sky"
	desc = "Thirty thousand feet of absolutely nothing."
	icon = 'modular_vcg/modules/airplane/icons/sky.dmi'
	icon_state = "sky_0_0"
	baseturfs = /turf/open/airplane_sky

/turf/open/airplane_sky/Initialize(mapload)
	. = ..()
	// the cloud texture is 8x8 tiles, each tile shows its own piece so the clouds line up
	icon_state = "sky_[x % 8]_[7 - (y % 8)]"
	var/datum/component/chasm/fall = AddComponent(/datum/component/chasm, null, mapload)
	fall.oblivion_message = "You tumble out into the night sky. The city lights are very, very far below."

/turf/open/airplane_sky/can_cross_safely(atom/movable/crossing)
	return HAS_TRAIT(src, TRAIT_CHASM_STOPPED) || HAS_TRAIT(crossing, TRAIT_MOVE_FLYING)
