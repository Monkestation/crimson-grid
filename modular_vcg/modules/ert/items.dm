/obj/item/ammo_box/darkpack/c46pdw/silver_api
	name = "ammo box (4.6mm Silver AP-I)"
	ammo_type = /obj/item/ammo_casing/vampire/c46pdw/silver_api
	max_ammo = 200

/obj/item/ammo_casing/vampire/c46pdw/silver_api
	name = "4.6mm Silver AP-I round"
	desc = "A silver 4.6mm armor piercing incendiary round. Guaranteed to kill any and all monsters."
	projectile_type = /obj/projectile/bullet/darkpack/vamp46mm/silver_api

/obj/projectile/bullet/darkpack/vamp46mm/silver_api
	damage_type = BURN
	damage = 25
	armour_penetration = 50

/obj/projectile/bullet/darkpack/vamp46mm/silver_api/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	fera_silver_damage(target, 1) // this is pseudo deathsquad level ammo so block check isn't needed

/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api
	name = "4.6mm MP7 extended magazine (Silver AP-I)"
	ammo_type = /obj/item/ammo_casing/vampire/c46pdw/silver_api

/obj/item/ammo_box/magazine/glock45acp/wp
	name = "automatic pistol magazine (.45 ACP WP)"
	ammo_type = /obj/item/ammo_casing/vampire/c45acp/wp

/obj/item/ammo_box/magazine/glock45acp/silver
	name = "automatic pistol magazine (.45 ACP Silver)"
	ammo_type = /obj/item/ammo_casing/vampire/c45acp/silver

/obj/item/gun/ballistic/automatic/darkpack/mp7/sad
	spawn_magazine_type = /obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api

/obj/item/card/camarilla/ert
	name = "security response team badge"

/obj/item/card/sheriff/ert
	name = "security response team leader badge"
	shows_name = FALSE

/obj/item/clothing/suit/vampire/darkpack_ert/swat_armor/mercenary
	name = "\improper Mercenary vest"
	desc = "A protective vest that the best money can buy, this one is for high tier PMCs or very beefed up private security."
	brand = "herculean"

/obj/item/clothing/head/vampire/darkpack_ert/swat_helmet/mercenary
	name = "\improper Mercenary Helmet"
	desc = "Top tier ballistic helmet, very expensive."
	brand = "herculean"

/obj/item/storage/belt/holster/detective/darkpack/m1911

/obj/item/storage/belt/holster/detective/darkpack/m1911/PopulateContents()
	new /obj/item/gun/ballistic/automatic/pistol/darkpack/m1911(src)
	new /obj/item/ammo_box/magazine/darkpack45acp(src)
	new /obj/item/ammo_box/magazine/darkpack45acp(src)

/obj/item/radio/headset/darkpack/police/swat // Spawns autolinked to police network and shows a [SWAT] prefix instead of [Police] when sending messages.
	name = "\improper SWAT radio"
	desc = "A police radio preconfigured for use by tactical response teams. This one is linked to the police frequency and uses a special SWAT channel."
	channel_prefix_override = "SWAT"

/obj/item/radio/headset/darkpack/police/swat/Initialize(mapload)
	. = ..()
	radio_network = NETWORK_POLICE
	set_frequency(FREQ_POLICE)
	radio_id = rand(1000, 9999) // Unique range for ERTs, also prevents someone possibly unlinking someone else's radio if the IDs clash.

/obj/item/radio/headset/darkpack/police/swat/fbihrt // Spawns autolinked to police network and shows a [HRT] prefix instead of [Police] when sending messages.
	name = "\improper HRT radio"
	desc = "A police radio preconfigured for use by tactical response teams. This one is linked to the police frequency and uses a special HRT channel."
	channel_prefix_override = "HRT"

/obj/item/radio/headset/darkpack/police/swat/sad // Spawns autolinked to police network and shows a [SAD] prefix instead of [Police] when sending messages.
	name = "\improper SAD radio"
	desc = "A police radio preconfigured for use by tactical response teams. This one is linked to the police frequency and uses a special SAD channel."
	channel_prefix_override = "SAD"

/obj/item/radio/headset/darkpack/pmc/firstteam // Spawns autolinked to Endron network (via PMC parent) and shows a [First] prefix instead of [Endron] when sending messages.
	name = "\improper First Team radio"
	desc = "A radio preconfigured for use by tactical response teams. This one is linked to the Endron frequency and uses a special First Team channel."
	channel_prefix_override = "First"

/obj/item/radio/headset/darkpack/pmc/firstteam/Initialize(mapload)
	. = ..() // Autolinking is handled by the PMC radio type here.
	radio_id = rand(1000, 9999) // Unique range for ERTs, also prevents someone possibly unlinking someone else's radio if the IDs clash.

/obj/item/radio/headset/darkpack/transam // Spawns autolinked to Tower network and shows a [CorpSec] prefix instead of [Tower] when sending messages.
	name = "\improper TransAm Corporate Security radio"
	desc = "A radio preconfigured for use by tactical response teams. This one is linked to the Tower frequency and uses a special Corporate Security channel."
	channel_prefix_override = "CorpSec"

/obj/item/radio/headset/darkpack/transam/Initialize(mapload)
	. = ..()
	radio_network = NETWORK_CAMARILLA
	set_frequency(FREQ_CAMARILLA)
	radio_id = rand(1000, 9999) // Unique range for ERTs, also prevents someone possibly unlinking someone else's radio if the IDs clash.
