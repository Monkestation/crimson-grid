/obj/item/mcobject/led
	name = "LED component"
	base_icon_state = "comp_led"
	icon_state = "comp_led"

	light_on = FALSE
	light_power = 0.75
	light_range = MINIMUM_USEFUL_LIGHT_RANGE

	var/flash_time = -1
	var/datum/timedevent/flash_timer

/obj/item/mcobject/led/Initialize(mapload)
	. = ..()
	MC_ADD_INPUT("Toggle", toggle)
	MC_ADD_INPUT("Activate", activate)
	MC_ADD_INPUT("Deactivate", deactivate)
	MC_ADD_INPUT("Input Color", set_color)
	MC_ADD_INPUT("Input Ranger", input_range)
	MC_ADD_INPUT("Input Flash Time", input_flash_time)
	MC_ADD_CONFIG("Set Color", set_color_config)
	MC_ADD_CONFIG("Set Range", set_range_config)
	MC_ADD_CONFIG("Set Flash Time", set_flash_time)

/obj/item/mcobject/led/set_light_on(new_value)
	. = ..()
	if(!light_on)
		deltimer(flash_timer)
	else if(flash_time > 0)
		flash_timer = addtimer(CALLBACK(src, PROC_REF(deactivate), null), flash_time, TIMER_UNIQUE|TIMER_OVERRIDE|TIMER_STOPPABLE|TIMER_DELETE_ME)

/obj/item/mcobject/led/proc/toggle(datum/mcmessage/input)
	set_light(l_on = !light_on)

/obj/item/mcobject/led/proc/activate(datum/mcmessage/input)
	set_light(l_on = TRUE)

/obj/item/mcobject/led/proc/deactivate(datum/mcmessage/input)
	set_light(l_on = FALSE)

/obj/item/mcobject/led/proc/set_color(datum/mcmessage/input)
	var/col = input.cmd
	if(length(col) != 7 || copytext(col, 1, 2) != "#")
		return

	col = sanitize_hexcolor(col)
	set_light(l_color = col)
	color = col

/obj/item/mcobject/led/proc/set_color_config(mob/user, obj/item/tool)
	var/col = tgui_color_picker(user, "Select a color", "Configure Component", light_color)
	if(!col)
		return

	col = sanitize_hexcolor(col)
	set_light(l_color = col)
	color = col
	to_chat(user, span_notice("You set [src] to the color [light_color]."))
	return TRUE

/obj/item/mcobject/led/proc/input_range(datum/mcmessage/input)
	var/range = input.cmd
	if(!IS_SAFE_NUM(range))
		return
	set_light_range(clamp(range, MINIMUM_USEFUL_LIGHT_RANGE, 5))

/obj/item/mcobject/led/proc/set_range_config(mob/user, obj/item/tool)
	var/range = tgui_input_number(user, "Input a brightness", "Configure Range", light_range, max_value = 5, min_value = MINIMUM_USEFUL_LIGHT_RANGE)
	if(!range)
		return
	range = clamp(range, MINIMUM_USEFUL_LIGHT_RANGE, 5)

	set_light(range)
	to_chat(user, span_notice("You set the range of [src] to [range]."))
	return TRUE

/obj/item/mcobject/led/proc/input_flash_time(datum/mcmessage/input)
	var/time = input.cmd
	if(!IS_SAFE_NUM(time))
		return
	flash_time = time
	say("Light will stay on [flash_time > 0 ? "for [flash_time / 10] seconds" : "forever"]")

/obj/item/mcobject/led/proc/set_flash_time(mob/user, obj/item/tool)
	var/time = tgui_input_number(user, "Input a time (deciseconds)", "Configure Flash Time", flash_time, min_value = -1)
	if(!time)
		return
	flash_time = time
	balloon_alert(user, "stays on [flash_time > 0 ? "for [flash_time / 10] seconds" : "forever"]")
