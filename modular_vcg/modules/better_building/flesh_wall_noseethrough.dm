/obj/structure/fleshwall

// no light through flesh walls
/obj/structure/fleshwall/Initialize(mapload)
	. = ..()
	set_opacity(TRUE)

