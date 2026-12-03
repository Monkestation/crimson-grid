//! YOU NEED A UNIQUE TYPE FOR EACH AREA
/area/vtm/interior/home_plot
	name = "Home Plot"
	/// Stable identifier used in the owner index and the pristine snapshot path. If null it is derived from
	/// the type path. Subtypes inherit this, so every plot subtype must set its own.
	var/plot_id
	/// Plots with the same layout_id share save files (per owner). Defaults to plot_id. Plots sharing a
	/// layout_id must have identical shape and fixture positions, which is checked at init.
	var/layout_id

/area/vtm/interior/home_plot/Exited(atom/movable/gone, direction)
	. = ..()
	if(QDELETED(gone) || !SShome_plots?.initialized)
		return
	var/datum/home_plot/plot = SShome_plots.plot_for_area(src)
	if(!plot || plot.busy)
		return
	var/turf/destination_turf = get_turf(gone)
	if(destination_turf && get_area(destination_turf) == src)
		return // only moved around inside the plot, or into somebody's bag inside it
	for(var/atom/movable/thing as anything in SShome_plots.home_collect_contents(gone))
		if(QDELETED(thing) || !HAS_TRAIT(thing, TRAIT_HOME_FURNISHING))
			continue
		thing.forceMove(plot.return_turf)

/area/vtm/interior/home_plot/test
	plot_id = "test"
	layout_id = "test"

/area/vtm/interior/home_plot/test/second
	plot_id = "test_2"

