/datum/antagonist/ert/darkpack/sad/leader
	name = "SAD Lieutenant"
	outfit = /datum/outfit/job/vampire/sad/lieutenant
	role = "SAD Lieutenant"
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/sad/medic
	name = "SAD Field Medic"
	outfit = /datum/outfit/job/vampire/sad/medic
	role = "SAD Field Medic"
	antag_hud_name = "hudmedicalresponseofficer"

/datum/antagonist/ert/darkpack/sad/breacher
	name = "SAD Breacher"
	outfit = /datum/outfit/job/vampire/sad/breacher
	role = "SAD Breacher"

/datum/antagonist/ert/darkpack/sad/operative
	name = "SAD Operative"
	outfit = /datum/outfit/job/vampire/sad
	role = "SAD Operative"

/datum/antagonist/ert/darkpack/trans_am/sec
	name = "TransAM Security Back Up"
	outfit = /datum/outfit/job/vampire/trans_am
	role = "TransAM Security Back Up"

/datum/antagonist/ert/darkpack/trans_am/leader
	name = "TransAM Back Up Lead"
	outfit = /datum/outfit/job/vampire/trans_am/leader
	role = "TransAM Back Up Lead"
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/trans_am/sec_elite
	name = "TransAM Reinforcement"
	outfit = /datum/outfit/job/vampire/trans_am/elite
	role = "TransAM Reinforcement"

/datum/antagonist/ert/darkpack/trans_am/leader_elite
	name = "TransAM Reinforcement Lead"
	outfit = /datum/outfit/job/vampire/trans_am/elite/leader
	role = "TransAM Reinforcement Lead"
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/blackwatch/pmc
	name = "Blackwatch Operative"
	outfit = /datum/outfit/job/vampire/blackwatch
	role = "Blackwatch Operative"

/datum/antagonist/ert/darkpack/blackwatch/leader
	name = "Blackwatch Lieutenant"
	outfit = /datum/outfit/job/vampire/blackwatch/leader
	role = "Blackwatch Lieutenant"
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/inquisition/hunter
	name = "Hunter"
	outfit = /datum/outfit/job/vampire/hunter
	role = "Hunter"

/datum/antagonist/ert/darkpack/inquisition/leader
	name = "Lead Hunter"
	outfit = /datum/outfit/job/vampire/hunter/leader
	role = "Lead Hunter"
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/inquisition/rifleman
	name = "Hunter Rifleman"
	outfit = /datum/outfit/job/vampire/hunter/reinforcement_rifleman
	role = "Hunter Rifleman"

/datum/antagonist/ert/darkpack/inquisition/swordsman
	name = "Hunter Swordsman"
	outfit = /datum/outfit/job/vampire/hunter/reinforcement_swordsman
	role = "Hunter Swordsman"

/datum/antagonist/ert/darkpack/inquisition/flamethrower
	name = "Hunter Flamethrower"
	outfit = /datum/outfit/job/vampire/hunter/flamethrower
	role = "Hunter Flamethrower"

/datum/antagonist/ert/darkpack/inquisition/leader_reinforcement
	name = "Hunter Squad Leader"
	outfit = /datum/outfit/job/vampire/hunter/reinforcement_rifleman/leader
	role = "Hunter Squad Leader"
	antag_hud_name = "hudemergencyresponseteamcommander"

// ERT IFF, all members of the same ERT call can see a HUD icon next to them to quickly identify their teammates at a glance.

/datum/antagonist/ert/darkpack
	hud_icon = 'icons/mob/huds/hud.dmi'
	antag_hud_name = "hudsecurityresponseofficer"

/datum/antagonist/ert/darkpack/apply_innate_effects(mob/living/mob_override)
	. = ..()
	// only squad sees same icon because get_team() returns the /datum/team/ert for this instance
	add_team_hud(mob_override || owner.current, /datum/antagonist/ert/darkpack)

// DarkPack leader overrides for command icon

/datum/antagonist/ert/darkpack/swat/leader
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/fbi/leader
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/national_guard/leader
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/pentex/leader
	antag_hud_name = "hudemergencyresponseteamcommander"

/datum/antagonist/ert/darkpack/pentex/budget_leader
	antag_hud_name = "hudemergencyresponseteamcommander"

// DarkPack medic overrides for medic icon

/datum/antagonist/ert/darkpack/swat/medic
	antag_hud_name = "hudmedicalresponseofficer"

/datum/antagonist/ert/darkpack/fbi/medic
	antag_hud_name = "hudmedicalresponseofficer"

/datum/antagonist/ert/darkpack/national_guard/medic
	antag_hud_name = "hudmedicalresponseofficer"

/datum/antagonist/ert/darkpack/pentex/medic
	antag_hud_name = "hudmedicalresponseofficer"

/datum/antagonist/ert/darkpack/pentex/budget_medic
	antag_hud_name = "hudmedicalresponseofficer"

// ERT generic stat template. All ERT members spawn with max stats because it's assumed that they're very good at whatever it is they're doing.
// This prevents scenarios of an ERT medic who can't heal because 0 Medical skill, a rifleman with no skill in Firearms, etc.
// Strictly speaking not -every- stat is necessary but some ERTs allow different splats which need different stats for their abilities.
// Setting up different lists for different ERTs/splats is going to be a lot more effort than it's worth, so we generally assume ERT members are total badasses here.
// Can be set up differentially per splat/ERT later if deemed necessary.

/datum/antagonist/ert/darkpack/on_gain()
	. = ..()
	if(!isliving(owner.current))
		return
	// Use fresh stat datums here so the player's preference datums a (which the mob would usually share after spawning) are never touched.
	var/list/new_stats = create_new_stat_prefs(list())
	for(var/stat_path in subtypesof(/datum/st_stat/attribute) + subtypesof(/datum/st_stat/ability))
		var/datum/st_stat/stat = new_stats[stat_path]
		stat?.set_score(5)
	owner.current.replace_storyteller_stats(new_stats, TRUE) // TRUE recalculates max health from the updated Stamina
