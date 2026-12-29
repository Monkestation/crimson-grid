// CG Modularized File: Modularizes Watch file so we can fix an yet not deeply exploited change - I got my eyes on you people

/obj/item/clothing/watch/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 4, "watch", FALSE) // CRIMSON EDIT ADDITION - Sell Valuables
