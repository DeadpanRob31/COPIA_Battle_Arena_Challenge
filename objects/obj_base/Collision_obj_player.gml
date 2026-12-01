//Esto está hardcodeado pero funciona

 var _pos = 0

 with(obj_inventory){
	 if (item_array[item_type] == item_resource) {
		item_array[item_struct] = item_none;
		item_array[item_amount] = 0;
		item_array[item_type] = item_none;
		item_array[item_sprite] = -1;
		mediator.notify(id,"get_point",{value:10})
	 }

}