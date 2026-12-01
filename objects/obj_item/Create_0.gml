if (global.next_item == -1) {
    // Si no hay un ítem predefinido, elige uno al azar de los tipos disponibles
    item = choose(item_botas,item_escudo, item_potion, item_star, item_resource);
} else {
    item = global.next_item;
    image_xscale = global.next_scale_x;
    image_yscale = global.next_scale_y;
    global.next_item = -1;
}


#region Re-factoring
inventario = instance_find(obj_inventory,0)
activator = true
itemA = undefined
slot_inst_id = array_create(5, noone);

function update_sprite(){
	switch (itemA.type) {
		case item_botas: sprite_index = spr_botas;    break;
		case item_escudo: sprite_index = spr_escudo;   break;
		case item_potion: sprite_index = spr_pocion; break;
		case item_star: sprite_index = spr_estrella; break;
		case item_bomb: sprite_index = spr_bomba;   break;
		case item_magnet: sprite_index = spr_iman;   break;
		case item_resource: sprite_index = spr_resource; break;
	}
	
}
#endregion
