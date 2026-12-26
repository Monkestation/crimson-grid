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
	desc = "A protective vest that the best money can buy, this one is for high tier PMC's or very beefed up private security"
	brand = "herculean"

/obj/item/clothing/head/vampire/darkpack_ert/swat_helmet/mercenary
	name = "\improper Mercenary Helmet"
	desc = "Top of the tier ballistic helmet, very expensive."
	brand = "herculean"

/obj/item/storage/belt/holster/detective/darkpack/m1911

/obj/item/storage/belt/holster/detective/darkpack/m1911/PopulateContents()
	new /obj/item/gun/ballistic/automatic/pistol/darkpack/m1911(src)
	new /obj/item/ammo_box/magazine/darkpack45acp(src)
	new /obj/item/ammo_box/magazine/darkpack45acp(src)
