/mob/living/carbon/human/Topic(href, href_list)
	// DARKPACK TODO - reimplement in a sane way.
	if(href_list["masquerade_violation"])
		if(!ismundane(usr))
			return
		var/mob/living/carbon/human/reporter = usr
		if(IS_UNCONSCIOUS_OR_CRIT(reporter))
			return
		if(usr == src)
			return
		// CRIMSON EDIT ADDITION START - only allow recent examines
		var/datum/known_identity/our_identity = LAZYACCESS(reporter.mind?.guestbook?.known_identity_datums, src)
		if(!our_identity || world.time > (our_identity.last_examine_time + 1 MINUTES))
			to_chat(reporter, span_warning("You can't report someone unless you have examined them recently!"))
			return
		// CRIMSON EDIT ADDITION END
		var/reason = tgui_input_text(reporter, "Write a description of violation", "Spot a Masquerade violation", null, MAX_MESSAGE_LEN)
		if(!reason)
			return
		/* reason = sanitize(reason) */ // CRIMSON GRID REMOVAL - tgui_input_text already sanitizes
		if(!reporter.on_observed_violation(reporter, src))
			return
		message_admins("[ADMIN_LOOKUPFLW(reporter)] spotted [ADMIN_LOOKUPFLW(src)]'s Masquerade violation. Description: [reason]")
		log_game("[ADMIN_LOOKUPFLW(reporter)] spotted [ADMIN_LOOKUPFLW(src)]'s Masquerade violation. Description: [reason]")
		to_chat(src, span_danger("You were found to be violating the masquereade for: [reason]"))

	if(href_list["masquerade_reinforcement"])
		if(!ismundane(usr))
			return
		var/mob/living/carbon/human/reporter = usr
		if(IS_UNCONSCIOUS_OR_CRIT(reporter))
			return
		if(usr == src)
			return
		if(!reporter.on_masquerade_violation_reinforced(reporter, src))
			return
		message_admins("[ADMIN_LOOKUPFLW(reporter)] repaired [ADMIN_LOOKUPFLW(src)]'s Masquerade violation.")
		log_game("[ADMIN_LOOKUPFLW(reporter)] repaired [ADMIN_LOOKUPFLW(src)]'s Masquerade violation.")

	if(href_list["rename_minion"])
		if(usr != src)
			return
		rename_beastmaster_minion(locate(href_list["rename_minion"]) in beastmaster_minions)

	. = ..()

