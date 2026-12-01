//Esto está hardcodeado pero funciona

 var _pos = 0
 var _player = instance_find(obj_player, 0);

 with(obj_inventory){
	 if (item_array[item_type] == item_resource) {
		item_array[item_struct] = item_none;
		item_array[item_amount] = 0;
		item_array[item_type] = item_none;
		item_array[item_sprite] = -1;
		
		var _puntos = 10;
        if (_player != noone && current_time < _player.double_until) {
            _puntos *= 2;
        }

        mediator.notify(id, "get_point", { value: _puntos });
	 }

}