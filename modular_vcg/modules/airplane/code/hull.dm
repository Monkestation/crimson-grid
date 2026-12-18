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

/turf/closed/indestructible/airplane_wing
	name = "wing"
	desc = "Riveted aluminium, wet with cloud. It flexes more than you would like."
	icon = 'modular_vcg/modules/airplane/icons/airplane_wing.dmi'
	icon_state = "wing"
	opacity = FALSE
	baseturfs = /turf/open/airplane_sky

/turf/closed/indestructible/airplane_wing/engine
	name = "engine"
	desc = "A turbofan the size of a living room, roaring away under the wing."
	icon_state = "engine"

/turf/closed/indestructible/airplane_wing/fin
	name = "tail fin"
	desc = "The tall fin at the back of the plane, blinking red into the dark."
	icon_state = "fin"
