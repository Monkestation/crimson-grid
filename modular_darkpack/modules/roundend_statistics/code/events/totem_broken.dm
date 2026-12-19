/datum/roundend_event/totem_broken
	category = ROUNDEND_CATEGORY_CAERNS
	css_class = "roundend_totem"
	/// the totem that got broken
	var/totem_name

/datum/roundend_event/totem_broken/New(totem_name)
	. = ..()
	src.totem_name = format_text(totem_name)

/datum/roundend_event/totem_broken/get_text()
	return "The [totem_name] was shattered."
