/obj/effect/decal/snow
	abstract_type = /obj/effect/decal/snow
	name = "snow"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	resistance_flags = NONE // Fire breaks these

/obj/effect/decal/snow/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/footstep_override, footstep = FOOTSTEP_SNOW)

	var/turf/open/my_turf = get_turf(src)
	if(istype(my_turf))
		// We cant even see these.
		// I would rather you could tho..
		my_turf.leave_footprints = FALSE

/obj/effect/decal/snow/Destroy(force)
	. = ..()

	var/turf/open/my_turf = get_turf(src)
	if(istype(my_turf))
		my_turf.leave_footprints = my_turf::leave_footprints
		// my_turf.clear_footprints() // If me make snow track footprints make sure to clear it when you destory it.

/obj/effect/decal/snow/covering
	name = "snow"
	icon = 'modular_darkpack/modules/walls/icons/floors.dmi'
	icon_state = "snow1"
	base_icon_state = "snow"
	layer = LOW_FLOOR_LAYER
	var/sprite_states = 14

/obj/effect/decal/snow/covering/Initialize(mapload)
	. = ..()
	var/turf/my_turf = get_turf(src)
	layer = my_turf.layer+0.001 // Replicates old behavoir
	if(sprite_states)
		icon_state = "[base_icon_state][rand(1, sprite_states)]"

/obj/effect/decal/snow/covering/rail
	icon_state = "snow_rails"
	base_icon_state= "snow_rails"
	sprite_states = null

/obj/effect/decal/snow/overlay
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "snow_overlay"
	alpha = 200


/obj/effect/decal/coastline
	name = "water"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "coastline"

/obj/effect/decal/coastline/corner
	icon_state = "coastline_corner"

/obj/effect/decal/shadow
	name = "shadow"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "shadow"

/obj/effect/decal/shadow/NeverShouldHaveComeHere(turf/here_turf)
	return FALSE

/obj/effect/decal/shadow/Initialize(mapload)
	. = ..()
	if(istype(loc, /turf/open/openspace))
		forceMove(get_step(src, NORTH))
		pixel_y = -32

/obj/effect/decal/shadow/low
	icon_state = "shadow_low"

/obj/effect/decal/support
	name = "support"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "support"

/obj/effect/decal/support/NeverShouldHaveComeHere(turf/here_turf)
	return FALSE

/obj/effect/decal/rugs
	name = "rugs"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "rugs"

/obj/effect/decal/rugs/Initialize(mapload)
	. = ..()
	icon_state = "rugs[rand(1, 11)]"

//CRIMSON GRID EDIT
/obj/effect/decal/rugs/wirecutter_act(mob/living/user, obj/item/tool)
	user.visible_message(span_notice("[user] cuts \the [src] apart."), \
						span_notice("You cut apart \the [src]."), \
						span_hear("You hear cutting."))
	playsound(src.loc, 'sound/items/tools/wirecutter.ogg', 75, TRUE)

	new /obj/item/stack/sheet/plastic/(drop_location(), 1)

	qdel(src)
	return ITEM_INTERACT_SUCCESS
//CRIMSON GRID EDIT END

// Turf decals, init behavoir is all before the parent call as the parent call is what bakes them into the turf so icon updates need to happen before that.

/obj/effect/turf_decal/asphalt
	name = "asphalt"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "decal1"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/effect/turf_decal/asphalt/Initialize(mapload)
	icon_state = "decal[rand(1, 24)]"
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			alpha = 25
	. = ..()

/obj/effect/turf_decal/asphaltline
	name = "asphalt"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "line"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	layer = TURF_DECAL_LAYER

/obj/effect/turf_decal/asphaltline/alt
	icon_state = "line_alt"

/obj/effect/turf_decal/asphaltline/alt/offset
	icon_state = "line_offset_alt"

/obj/effect/turf_decal/asphaltline/Initialize(mapload)
	icon_state = "[initial(icon_state)][rand(1, 3)]"
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)][rand(1, 3)]-snow"
	. = ..()

/obj/effect/turf_decal/crosswalk
	name = "asphalt"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "crosswalk1"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/effect/turf_decal/crosswalk/Initialize(mapload)
	icon_state = "crosswalk[rand(1, 3)]"
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "crosswalk[rand(1, 3)]-snow"
	. = ..()

/obj/effect/turf_decal/stock
	name = "stock"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "stock"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/effect/turf_decal/bordur
	name = "sidewalk"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "border"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/effect/turf_decal/bordur/inverse
	name = "sidewalk"
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "border_inverse"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/effect/turf_decal/bordur/Initialize(mapload)
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)]-snow"
	. = ..()

/obj/effect/turf_decal/bordur/corner
	icon_state = "border_corner"

/obj/effect/turf_decal/bordur/corner/inverse
	icon_state = "border_corner_inverse"

/obj/effect/turf_decal/bordur/end
	icon_state = "border_end"

/*/obj/effect/turf_decal/bordur/end/inverse // DARKPACK TODO: Needs a sprite and a snow sprite
	icon_state = "border_end_inverse"*/

/obj/effect/turf_decal/darkpack
	name = "detail"
	abstract_type = /obj/effect/turf_decal/darkpack
	icon = 'modular_darkpack/modules/decor/icons/natural_turf_borders.dmi'
	// To pass checks
	icon_state = "vampdirt_side"

/obj/effect/turf_decal/darkpack/dirt
	icon_state = "vampdirt_side"

/obj/effect/turf_decal/darkpack/dirt/Initialize(mapload)
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)]-snow"
	. = ..()

/obj/effect/turf_decal/darkpack/dirt/corner
	icon_state = "vampdirt_corner"

/obj/effect/turf_decal/darkpack/sand
	icon_state = "vampbeach_side"

/obj/effect/turf_decal/darkpack/sand/Initialize(mapload)
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)]-snow"
	. = ..()

/obj/effect/turf_decal/darkpack/sand/corner
	icon_state = "vampbeach_corner"

/obj/effect/turf_decal/darkpack/grass
	icon_state = "vampgrass_side"

/obj/effect/turf_decal/darkpack/grass/Initialize(mapload)
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)]-snow"
	. = ..()

/obj/effect/turf_decal/darkpack/grass/corner
	icon_state = "vampgrass_corner"

/obj/effect/turf_decal/darkpack/rough
	icon_state = "rough_side"

/obj/effect/turf_decal/darkpack/rough/Initialize(mapload)
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)]-snow"
	. = ..()

/obj/effect/turf_decal/darkpack/rough/corner
	icon_state = "rough_corner"

/obj/effect/turf_decal/darkpack/cave
	icon_state = "cave_side"

/obj/effect/turf_decal/darkpack/cave/Initialize(mapload)
	if(check_holidays(FESTIVE_SEASON))
		var/area/my_area = get_area(src)
		if(istype(my_area) && my_area.outdoors)
			icon_state = "[initial(icon_state)]-snow"
	. = ..()

/obj/effect/turf_decal/darkpack/cave/corner
	icon_state = "cave_corner"

/obj/effect/turf_decal/darkpack/endron
	name = "Endron Logo"
	icon = 'modular_darkpack/modules/decor/icons/endronlogo.dmi'
	icon_state = "endron"
	alpha = 110
	color = "#439C1E"

/obj/effect/turf_decal/darkpack/endron/one
	icon_state = "endron1"

/obj/effect/turf_decal/darkpack/endron/two
	icon_state = "endron2"

/obj/effect/turf_decal/darkpack/endron/three
	icon_state = "endron3"

/obj/effect/turf_decal/darkpack/endron/four
	icon_state = "endron4"

/obj/effect/turf_decal/darkpack/endron/five
	icon_state = "endron5"

/obj/effect/turf_decal/darkpack/endron/six
	icon_state = "endron6"

/obj/effect/turf_decal/darkpack/endron/seven
	icon_state = "endron7"


/obj/effect/turf_decal/siding/grey
	color = "#636363"

/obj/effect/turf_decal/siding/grey/corner
	icon_state = "siding_plain_corner"

/obj/effect/turf_decal/siding/grey/inner_corner
	icon_state = "siding_plain_corner_inner"

/obj/effect/turf_decal/siding/grey/end
	icon_state = "siding_plain_end"


/obj/effect/turf_decal/siding/dark_purple
	color = "#570090"

/obj/effect/turf_decal/siding/dark_purple/corner
	icon_state = "siding_plain_corner"

/obj/effect/turf_decal/siding/dark_purple/inner_corner
	icon_state = "siding_plain_corner_inner"

/obj/effect/turf_decal/siding/dark_purple/end
	icon_state = "siding_plain_end"


/obj/effect/turf_decal/siding/beige
	color = "#6e635a"

/obj/effect/turf_decal/siding/beige/corner
	icon_state = "siding_plain_corner"

/obj/effect/turf_decal/siding/beige/inner_corner
	icon_state = "siding_plain_corner_inner"

/obj/effect/turf_decal/siding/beige/end
	icon_state = "siding_plain_end"

/obj/effect/turf_decal/siding/tan
	color = "#9c8a67"

/obj/effect/turf_decal/siding/tan/corner
	icon_state = "siding_plain_corner"

/obj/effect/turf_decal/siding/tan/inner_corner
	icon_state = "siding_plain_corner_inner"

/obj/effect/turf_decal/siding/tan/end
	icon_state = "siding_plain_end"

/obj/effect/turf_decal/siding/dark_brown
	color = "#463227"

/obj/effect/turf_decal/siding/dark_brown/corner
	icon_state = "siding_plain_corner"

/obj/effect/turf_decal/siding/dark_brown/inner_corner
	icon_state = "siding_plain_corner_inner"

/obj/effect/turf_decal/siding/dark_brown/end
	icon_state = "siding_plain_end"

// wideplating

/obj/effect/turf_decal/siding/wideplating/red
	icon_state = "siding_wideplating"
	color = "#802d29"

/obj/effect/turf_decal/siding/wideplating/red/corner
	icon_state = "siding_wideplating_corner"

/obj/effect/turf_decal/siding/wideplating/red/end
	icon_state = "siding_wideplating_end"

/obj/effect/turf_decal/siding/wideplating/blue
	icon_state = "siding_wideplating"
	color = "#39537f"

/obj/effect/turf_decal/siding/wideplating/blue/corner
	icon_state = "siding_wideplating_corner"

/obj/effect/turf_decal/siding/wideplating/blue/end
	icon_state = "siding_wideplating_end"

/obj/effect/turf_decal/siding/wideplating/green
	icon_state = "siding_wideplating"
	color = "#004136"

/obj/effect/turf_decal/siding/wideplating/green/corner
	icon_state = "siding_wideplating_corner"

/obj/effect/turf_decal/siding/wideplating/green/end
	icon_state = "siding_wideplating_end"

/obj/effect/turf_decal/siding/wideplating/orange
	icon_state = "siding_wideplating"
	color = "#aa4f25"

/obj/effect/turf_decal/siding/wideplating/orange/corner
	icon_state = "siding_wideplating_corner"

/obj/effect/turf_decal/siding/wideplating/orange/end
	icon_state = "siding_wideplating_end"

/obj/effect/turf_decal/siding/wideplating/purple
	icon_state = "siding_wideplating"
	color = "#5a2355"

/obj/effect/turf_decal/siding/wideplating/purple/corner
	icon_state = "siding_wideplating_corner"

/obj/effect/turf_decal/siding/wideplating/purple/end
	icon_state = "siding_wideplating_end"

// wood siding

/obj/effect/turf_decal/siding/wood/rough
	color = "#665136"

/obj/effect/turf_decal/siding/wood/rough/corner
	icon_state = "siding_wood_corner"

/obj/effect/turf_decal/siding/wood/rough/end
	icon_state = "siding_wood_end"
