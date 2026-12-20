/datum/ert/darkpack/sad
	leader_role = /datum/antagonist/ert/darkpack/sad/leader
	roles = list(/datum/antagonist/ert/darkpack/sad/medic, /datum/antagonist/ert/darkpack/sad/operative, /datum/antagonist/ert/darkpack/sad/breacher)
	rename_team = "Special Affairs Department"
	mission = "Investiatigate and thwart all anomalous entities."
	polldesc = "an SAD Team"
	supernatural_aware = TRUE

/datum/ert/darkpack/trans_am
	leader_role = /datum/antagonist/ert/darkpack/trans_am/leader
	roles = list(/datum/antagonist/ert/darkpack/trans_am/sec)
	rename_team = "TransAM Back Up Team"
	mission = "Back up and assist the security of TransAM."
	polldesc = "an TransAM Back Up Team"
	supernatural_aware = TRUE
	forced_splat = SPLAT_GHOUL

/datum/ert/darkpack/trans_am/elite
	leader_role = /datum/antagonist/ert/darkpack/trans_am/leader_elite
	roles = list(/datum/antagonist/ert/darkpack/trans_am/sec_elite)
	rename_team = "TransAM Reinforcement Team"

/datum/ert/darkpack/blackwatch
	leader_role = /datum/antagonist/ert/darkpack/blackwatch/leader
	roles = list(/datum/antagonist/ert/darkpack/blackwatch/pmc)
	rename_team = "Blackwatch PMC"
	mission = "Assist in security and military matters for your contractor, whether that be Pentex, TransAM or another company or person."
	polldesc = "an Blackwatch PMC Team"
