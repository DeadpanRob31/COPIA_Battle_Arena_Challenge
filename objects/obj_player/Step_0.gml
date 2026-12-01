if (current_time < shield_until) {
    stun_until = 0;
}

if (is_stunned()) {
	positionX = 0;
    positionY = 0;
    move_and_collide(0, 0, tilemap);

    // Mantener sprite idle acorde a la orientación actual
    if (sprite_index == spr_player_1_right) sprite_index = spr_player_1_right_idle;
    else if (sprite_index == spr_player_1_left) sprite_index = spr_player_1_left_idle;
    else if (sprite_index == spr_player_1_up) sprite_index = spr_player_1_up_idle;
    else if (sprite_index == spr_player_1_down) sprite_index = spr_player_1_down_idle;
}else{
	// Dirección de entrada: -1, 0 o 1
	positionX = keyboard_check(vk_right) - keyboard_check(vk_left);
	positionY = keyboard_check(vk_down) - keyboard_check(vk_up);

	// Desplazamiento en píxeles por frame
	// Dirección de entrada: -1, 0 o 1
	positionX = keyboard_check(vk_right) - keyboard_check(vk_left);
	positionY = keyboard_check(vk_down) - keyboard_check(vk_up);
	
	// Si el control físico está presionado, se sobrescribe la dirección
	var _ctrl = instance_find(obj_control, 0);
	if (_ctrl != noone) {
		if (_ctrl.control_right) positionX = 1;
		if (_ctrl.control_left)  positionX = -1;
		if (_ctrl.control_down)  positionY = 1;
		if (_ctrl.control_up)    positionY = -1;
	}

	// Velocidad dinámica según si el boost de botas está activo
	vel = get_move_speed();
	tilemap = layer_tilemap_get_id("Tiles_Col");
	var _dx = vel * positionX * move_enabled;
	var _dy = vel * positionY * move_enabled;

	// Diagonal a la misma velocidad que en línea recta
	if (_dx != 0 && _dy != 0) {
	    _dx *= 0.7071;
	    _dy *= 0.7071;
	}

	// move_and_collide ya mueve la instancia; no uses x += aquí
	move_and_collide(_dx, _dy, tilemap);

	// Selección de sprite según la dirección de entrada
	if (positionX != 0 || positionY != 0) {
	    if (positionY > 0) sprite_index = spr_player_1_down;
	    else if (positionY < 0) sprite_index = spr_player_1_up;
	    else if (positionX > 0) sprite_index = spr_player_1_right;
	    else sprite_index = spr_player_1_left;
		mediator.notify(id,"user_move")
	} else {
	    if (sprite_index == spr_player_1_right) sprite_index = spr_player_1_right_idle;
	    else if (sprite_index == spr_player_1_left) sprite_index = spr_player_1_left_idle;
	    else if (sprite_index == spr_player_1_up) sprite_index = spr_player_1_up_idle;
	    else if (sprite_index == spr_player_1_down) sprite_index = spr_player_1_down_idle;
	}

	//user_name = global.user.username;

	// Estrella: aturde al rival que toque (el rival decide si le afecta)
	// Estrella: aturde al rival que toque y desactiva el efecto
	// Estrella: aturde al rival que toque mientras el efecto siga activo
	// Cuando se acaba el tiempo del efecto, avisa una sola vez al client
	if (star_active && current_time >= star_until) {
	    star_active = false;
	    star_until = 0;
	    if (client != noone) {
	        client.starend(global.user);
	    }
	}	
}	