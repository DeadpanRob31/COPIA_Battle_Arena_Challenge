var _player = instance_find(obj_player, 0);
if (_player != noone && _player.is_stunned()) {
    exit; // No puede usar ítems mientras está aturdido
}

if item_array[item_type] != item_none{
	if item_array[item_type] == item_resource{
		var _factory = client.create_object("resource")
		var _obj = instance_create_layer(obj_player.x,obj_player.y+30,"Instances",obj_item)
		_obj.itemA = _factory.create_object();
	}
	
		
	item_array[item_struct].action()	
	item_array[item_struct] = item_none
	item_array[item_type] = item_none;
	item_array[item_sprite] = -1;
	item_array[item_scale_x] = 1;
	item_array[item_scale_y] = 1;
	item_array[item_amount]   = 0;
}