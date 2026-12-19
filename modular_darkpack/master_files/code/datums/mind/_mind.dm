/datum/mind
	/// Guestbook datum, in case we actually make use of the guestbook mechanics
	var/datum/guestbook/guestbook
	/// assigned when a player takes a job with a splat slot, stores the splat ID so if this var is non-null on cryo, we can increment the job datum's splat slots by one for this ID
	var/splat_slot_id
	/// stats for this round shown on the roundend report, an alist of ROUND_STAT_* define -> stat
	var/alist/round_stats

/datum/mind/New(_key)
	. = ..()
	guestbook = new()
	if(current?.real_name)
		LAZYADDASSOC(guestbook.known_names, current.real_name, current.real_name)

/datum/mind/Destroy()
	QDEL_NULL(guestbook)
	return ..()

/**
 * adds to one of this mind's ROUND_STAT_* stats
 *
 * arguments:
 * * stat - ROUND_STAT_* key
 * * amount - how much we add
 * * subkey - if set, the stat is a list and amount gets added to this key of it instead
 */
/datum/mind/proc/add_round_stat(stat, amount = 1, subkey)
	round_stats ||= alist()
	if(isnull(subkey))
		round_stats[stat] += amount
		return
	var/alist/sub_stats = round_stats[stat]
	if(!sub_stats)
		sub_stats = alist()
		round_stats[stat] = sub_stats
	sub_stats[subkey] += amount

/// sets one of this mind's ROUND_STAT_* stats to a value, replacing it
/datum/mind/proc/set_round_stat(stat, value)
	round_stats ||= alist()
	round_stats[stat] = value
