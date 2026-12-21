/turf/closed/wall/vampwall/airplane
	name = "fuselage"
	desc = "The inside wall of the cabin. Somewhere behind it there is a lot of sky."
	icon = 'modular_vcg/modules/airplane/icons/hull_wall.dmi'
	frill_icon = 'modular_vcg/modules/airplane/icons/hull_frill.dmi'
	baseturfs = /turf/open/airplane_sky

/turf/closed/wall/vampwall/airplane/window
	name = "cabin window"
	desc = "A small oval window. The view is mostly clouds and darkness."
	icon = 'modular_vcg/modules/airplane/icons/hull_window.dmi'
	opacity = FALSE

/turf/closed/wall/vampwall/airplane/lavatory
	name = "tiled wall"
	desc = "Wipe-clean plastic tiles. They have seen things."
	icon = 'modular_vcg/modules/airplane/icons/lavatory_wall.dmi'
	frill_icon = 'modular_vcg/modules/airplane/icons/lavatory_frill.dmi'

/turf/closed/wall/vampwall/airplane/wood
	name = "wood panelled wall"
	desc = "Real wood veneer, for the people who paid for real wood veneer."
	icon = 'modular_vcg/modules/airplane/icons/wood_wall.dmi'
	frill_icon = 'modular_vcg/modules/airplane/icons/wood_frill.dmi'

LOW_WALL_HELPER(airplane, 'modular_vcg/modules/airplane/icons/hull_lowwall.dmi')

/turf/closed/indestructible/airplane_cage
	name = "cage fence"
	desc = "Chain link bolted floor to ceiling. You can see right through it and reach none of it."
	icon = 'icons/obj/fence.dmi'
	icon_state = "straight"
	dir = NORTH
	opacity = FALSE

/turf/closed/indestructible/airplane_cage/Initialize(mapload)
	. = ..()
	underlays += mutable_appearance('icons/turf/floors.dmi', "darkfull", layer - 0.01, src)
