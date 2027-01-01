/obj/item/mcobject/synthcomp
	name = "sound synthesizer component"
	base_icon_state = "comp_synth"
	icon_state = "comp_synth"

	COOLDOWN_DECLARE(cd)
	var/cooldown_time = 1 SECONDS

/obj/item/mcobject/synthcomp/Initialize(mapload)
	. = ..()
	MC_ADD_INPUT("input", talk)

/obj/item/mcobject/synthcomp/proc/talk(datum/mcmessage/input)
	if(!COOLDOWN_FINISHED(src, cd))
		return

	COOLDOWN_START(src, cd, cooldown_time)
	say(input.cmd)
	flick("[base_icon_state]1", src)
