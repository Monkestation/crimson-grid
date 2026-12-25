// phone_subtypes undefines these at end of file, so we need to redefine them for a bit
#define NETWORK_ID 1
#define OUR_ROLE 2
#define USE_JOB_TITLE 3

/obj/item/smartphone/senior_hound
	contact_networks_pre_init = list(
		alist(NETWORK_ID = MILLENIUM_TOWER_NETWORK, OUR_ROLE = "Tower Security Coordinator", USE_JOB_TITLE = FALSE)
		)

#undef NETWORK_ID
#undef OUR_ROLE
#undef USE_JOB_TITLE
