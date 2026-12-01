/*
if (item_array[item_pos][item_type] != item_none) {
	if (item_array[item_pos][item_type] == item_resource) {
		return
    }
	
    var _type = item_array[item_pos][item_type];

    global.next_item = _type;
    global.next_scale_x = item_array[item_pos][item_scale_x];
    global.next_scale_y = item_array[item_pos][item_scale_y];

    item_array[item_pos][item_amount] -= 1;
    //var _inst = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_item);
	item_array[item_pos][item_struct].action()
	
	
    if (item_array[item_pos][item_amount] < 1) {
		item_array[item_pos][item_struct] = item_none
        item_array[item_pos][item_type] = item_none;
        item_array[item_pos][item_sprite] = -1;
        item_array[item_pos][item_scale_x] = 1;
        item_array[item_pos][item_scale_y] = 1;
    }
}
*/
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