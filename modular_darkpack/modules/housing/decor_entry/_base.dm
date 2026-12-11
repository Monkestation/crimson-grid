/datum/home_decor_entry
	/// Stable key stored in account files.
	//!NEVER RENAME THIS ONCE DONE OR THEY LOSE THEM
	var/id
	var/name = "decor"
	var/desc = ""
	var/category = "Furniture"
	var/atom/item_path
	/// Price. With unlimited, this is a one-time unlock price (0 = free from the start).
	var/cost = 10
	/// Cap on how many copies one account may own. Ignored when unlimited.
	var/max_owned = 20
	/// Unlimited entries have no stock: once unlocked, you can place as many as the plot's object cap allows.
	var/unlimited = FALSE
	var/anchor = FALSE
