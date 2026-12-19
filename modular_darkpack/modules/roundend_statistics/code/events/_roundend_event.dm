/// events recorded during the round for the roundend report, an alist of event type -> events
GLOBAL_ALIST_EMPTY(roundend_events)

/// records an event, keeping every other event of its type
/proc/add_roundend_event(datum/roundend_event/event)
	LAZYADD(GLOB.roundend_events[event.type], event)

/// records an event, replacing any other event of its type
/proc/set_roundend_event(datum/roundend_event/event)
	GLOB.roundend_events[event.type] = list(event)

/// returns the first recorded event of a type
/proc/get_roundend_event(event_type)
	RETURN_TYPE(/datum/roundend_event)
	return LAZYACCESS(GLOB.roundend_events[event_type], 1)

/**
 * something that happened during the round, shown under Whispers of the Night
 * only stores text and numbers so we never hold refs to atoms - no hard dels
 */
/datum/roundend_event
	abstract_type = /datum/roundend_event
	/// ROUNDEND_CATEGORY_* heading this event goes under
	var/category
	/// css class from roundend.css for this event's lines
	var/css_class
	/// most lines of this type we show, picked at random - shows all of them if null
	var/max_shown

/// returns the line shown for this event
/datum/roundend_event/proc/get_text()
	return ""

/// returns the line shown before the picked lines when some get cut, or null for none
/datum/roundend_event/proc/get_overflow_text(count)
	return null

/// returns the lines shown for every recorded event of this type
/datum/roundend_event/proc/summarize(list/events)
	var/list/texts = list()
	for(var/datum/roundend_event/event as anything in events)
		texts |= event.get_text()
	var/total = length(texts)
	if(max_shown && total > max_shown)
		shuffle_inplace(texts)
		texts.Cut(max_shown + 1)
		var/overflow_text = get_overflow_text(total)
		if(overflow_text)
			texts.Insert(1, overflow_text)
	if(css_class)
		for(var/i in 1 to length(texts))
			texts[i] = "<span class='[css_class]'>[texts[i]]</span>"
	return texts
