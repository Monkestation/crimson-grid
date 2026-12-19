/**
 * something we check once the round ends, shown under Whispers of the Night
 */
/datum/roundend_check
	abstract_type = /datum/roundend_check
	/// ROUNDEND_CATEGORY_* heading this check goes under
	var/category
	/// css class from roundend.css for this check's lines
	var/css_class

/// returns the line to show, or null if theres nothing to report
/datum/roundend_check/proc/get_text()
	return null

/// returns the lines shown for this check
/datum/roundend_check/proc/summarize()
	var/text = get_text()
	if(!text)
		return list()
	return list(css_class ? "<span class='[css_class]'>[text]</span>" : text)
