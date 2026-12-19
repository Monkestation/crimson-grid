/datum/ert
	/// Splat ID every member of this team is forced into on spawn. Null keeps each character's own splat.
	var/forced_splat
	/// If TRUE, members are told on spawn that they know about the supernatural.
	var/supernatural_aware = FALSE
	/// line shown at roundend screen
	var/roundend_text = "The kine sent their soldiers into " + CITY_NAME + " tonight, as the Kindred watched from the shadows..."
	/// color of the line at roundend screen
	var/roundend_color = "#b5b5b5"

/datum/ert/darkpack
	abstract_type = /datum/ert/darkpack
	forced_splat = SPLAT_NONE

/datum/ert/darkpack/swat
	leader_role = /datum/antagonist/ert/darkpack/swat/leader
	roles = list(/datum/antagonist/ert/darkpack/swat/medic, /datum/antagonist/ert/darkpack/swat/rifleman, /datum/antagonist/ert/darkpack/swat/negotiations)
	rename_team = "SWAT Unit"
	mission = "Assess the situation and assist the Police Department. Ensure that law and order is restored in the City."
	polldesc = "the City's Special Weapons and Tactics Unit"
	roundend_text = "SWAT rolled into " + CITY_NAME + " tonight, as the kine reached for rifles and riot shields..."
	roundend_color = "#5b8fd6"

/datum/ert/darkpack/national_guard
	leader_role = /datum/antagonist/ert/darkpack/national_guard/leader
	roles = list(/datum/antagonist/ert/darkpack/national_guard/medic, /datum/antagonist/ert/darkpack/national_guard/rifleman, /datum/antagonist/ert/darkpack/national_guard/explosives)
	rename_team = "National Guard Platoon"
	mission = "Stabilize the area. Establish a curfew. Disperse the riots. Ensure safety and restore order immediately - by any means."
	polldesc = "the National Guard Emergency Response Unit"
	roundend_text = "The National Guard marched into " + CITY_NAME + " - curfews, checkpoints and rifles on every corner..."
	roundend_color = "#8f9a5b"

/datum/ert/darkpack/pentex
	leader_role = /datum/antagonist/ert/darkpack/pentex/leader
	roles = list(/datum/antagonist/ert/darkpack/pentex/medic, /datum/antagonist/ert/darkpack/pentex/exterminator, /datum/antagonist/ert/darkpack/pentex/specialist)
	rename_team = "First Team"
	mission = "Liquidate all hostile anomolous entities"
	polldesc = "an elite FIRST Team"
	supernatural_aware = TRUE
	roundend_text = "A Pentex FIRST Team descended on " + CITY_NAME + ", as the servants of the Wyrm came to clean up the mess..."
	roundend_color = "#7fb03a"

/datum/ert/darkpack/pentex/budget
	leader_role = /datum/antagonist/ert/darkpack/pentex/budget_leader
	roles = list(/datum/antagonist/ert/darkpack/pentex/budget_intern, /datum/antagonist/ert/darkpack/pentex/budget_medic)
	rename_team = "First Team" //For when you need a death-squad on a budget
	mission = "Remove all hostile anomolous entities"
	polldesc = "an 'elite' FIRST Team"
	roundend_text = "Pentex sent a FIRST Team to " + CITY_NAME + " - or whatever was left in the budget after the last one!"
	roundend_color = "#b09a5b"

/datum/ert/darkpack/fbi
	leader_role = /datum/antagonist/ert/darkpack/fbi/leader
	roles = list(/datum/antagonist/ert/darkpack/fbi/medic, /datum/antagonist/ert/darkpack/fbi/rifleman, /datum/antagonist/ert/darkpack/fbi/marksman)
	rename_team = "FBI SWAT Unit"
	mission = "Assess the situation and assist the deployed FBI Special Agents."
	polldesc = "the FBI's Special Weapons and Tactics Unit"
	roundend_text = "The FBI took an interest in " + CITY_NAME + " tonight. Whispers abound about a potential connection to the Special Affairs Division..."
	roundend_color = "#9aa7c9"


/datum/ert/proc/apply_forced_splat(mob/living/carbon/human/operative)
	if(!forced_splat)
		return
	ADD_TRAIT(operative, TRAIT_NO_CANON, INNATE_TRAIT)
	if(forced_splat != SPLAT_NONE && operative.get_splat(GLOB.splat_list[forced_splat]))
		return
	QDEL_LAZYLIST(operative.splats)
	if(forced_splat != SPLAT_NONE)
		operative.add_splat(GLOB.splat_list[forced_splat])
