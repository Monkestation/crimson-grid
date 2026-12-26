ADMIN_VERB(report_crime, R_ADMIN, "Report Crime", "Report a crime to be happening.", ADMIN_CATEGORY_SECOND_CITY)
	var/answer = tgui_input_list(
		user,
		"What kind of crime?",
		"Crime",
		list(
			CRIME_GUNSHOTS,
			CRIME_FIREFIGHT,
			CRIME_BATTERY,
			CRIME_MURDER,
			CRIME_BURGLARY,
			CRIME_OPEN_CARRYING,
			CRIME_ATM_TAMPERING,
			CRIME_EMERGENCY,
			)
		)
	if(!answer)
		return
	var/datum/crime_report/crime = new(answer, get_turf(user))
	SEND_SIGNAL(SSdcs, COMSIG_GLOB_REPORT_CRIME, crime)
	to_chat(user, span_adminnotice("Crime reported: [answer]!"))

	BLACKBOX_LOG_ADMIN_VERB("Report Crime")
