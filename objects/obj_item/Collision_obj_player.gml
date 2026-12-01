if (keyboard_check(ord("E"))) {
    var _type   = itemA.type;
    var _item   = itemA;
    var _sprite = sprite_index;

    with (obj_inventory) {
        var _slot = 0; // Único espacio del inventario

        // Verifica si el espacio está vacío (sin ítem y sin cantidad)
        var _is_empty = (item_array[item_type] == item_none) && (item_array[item_amount] <= 0);

        if (_is_empty) {
            item_array[item_scale_x] = other.image_xscale;
            item_array[item_scale_y] = other.image_yscale;
            item_array[item_struct]   = _item;
            item_array[item_type]     = _type;
            item_array[item_sprite]   = _sprite;
            item_array[item_amount]   = 1;

            // Destruye la instancia del ítem en el suelo
            with (other) {
                instance_destroy();
            }
        }
        // Si ya hay algo en _slot (incluso del mismo tipo), no hace nada y rechaza la recogida
    }
}
