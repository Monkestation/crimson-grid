
/obj/item/petri_dish/cultured
	/// 4-length list of the cell line, virus table, cell line amount, and virus chance
	var/list/cell_line

/obj/item/petri_dish/cultured/Initialize(mapload)
	. = ..()
	if(LAZYLEN(cell_line) == 4)
		sample = new
		sample.GenerateSample(cell_line[1], cell_line[2], cell_line[3], cell_line[4])
		update_appearance()

/obj/item/petri_dish/cultured/mouse
	name = "mouse sample petri dish"
	cell_line = list(CELL_LINE_TABLE_MOUSE, CELL_VIRUS_TABLE_GENERIC_MOB, 1, 0)

/obj/item/petri_dish/cultured/chicken
	name = "chicken sample petri dish"
	cell_line = list(CELL_LINE_TABLE_CHICKEN, CELL_VIRUS_TABLE_GENERIC_MOB, 1, 0)
