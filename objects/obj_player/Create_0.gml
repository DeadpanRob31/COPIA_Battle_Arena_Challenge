user_name = global.user;
vel = 2;
positionX = 0;
positionY = 0;
tilemap = layer_tilemap_get_id("Tiles_Col");
move_enabled = 0
sprite_index = spr_player_1_down_idle;

//Agregados nuevos
depth = -999
points = 0
mediator = instance_find(obj_game_mannager,0)

// ---------- Efectos de items (cada uno guarda hasta cuando dura, en ms) ----------
boost_until   = 0;     // botas: mas velocidad
shield_until  = 0;     // escudo: inmune
star_until    = 0;     // estrella: aturde al rival que toque
stun_until    = 0;     // aturdido: no se puede mover
double_until  = 0;     // pocion: recursos valen el doble
star_cooldown = 0;     // para no aturdir al mismo rival en cada frame
magnet_range  = 350;   // alcance del iman (px)

client = instance_find(obj_client, 0);

base_vel = 3.5;
boost_vel = 5.5; // Velocidad mientras duren las botas (ajusta a gusto)
vel = base_vel;

// Helper para activar las botas por X milisegundos (ej. 5000 = 5 segundos)
activate_boost = function(_duration_ms = 5000) {
    boost_until = max(boost_until, current_time + _duration_ms);
};

// Devuelve la velocidad actual considerando si el boost está activo
get_move_speed = function() {
    if (current_time < boost_until) {
        return boost_vel;
    }
    return base_vel;
};

// Activa el x2 de pocion por X milisegundos (ej. 8000 = 8 segundos)
activate_potion = function(_duration_ms = 8000) {
    double_until = max(double_until, current_time + _duration_ms);
};

// Devuelve true si el x2 de la pocion esta activo
has_double_points = function() {
    return (current_time < double_until);
};

// Mina terrestre (item bomba): la deja en el suelo y avisa a los rivales
place_mine = function() {
    var _b = instance_create_layer(x, y, "Instances", obj_mina);
	_b.sender_username = global.user;
	_b.mina_id         = string(global.user) + "_" + string(current_time);
	_b.duracion_ms     = 5000;
	_b.expirar_en      = current_time + _b.duracion_ms;
	client.send_bomb(global.user,x,y)
};

star_active = false; // true mientras el efecto está corriendo
// Activa la inmunidad por X milisegundos (ej. 5000 = 5 segundos)
activate_immunity = function(_duration_ms = 5000) {
    star_until = max(star_until, current_time + _duration_ms);
    star_active = true;
};

// Indica si el jugador tiene inmunidad activa
has_immunity = function() {
    return (current_time < star_until);
};

#region
// Iman (item iman): roba el recurso del rival mas cercano
use_magnet = function() {
    var _rival = instance_nearest(x, y, obj_npc);
    if (_rival != noone && point_distance(x, y, _rival.x, _rival.y) <= magnet_range) {
        client.send_effect(_rival.username, "steal");
    }
    else {
        show_debug_message("Iman: no hay rivales cerca");
    }
};

// Efectos que llegan de otros jugadores (los reenvia obj_client)
apply_effect = function(_efecto, _desde, _datos) {
    switch (_efecto) {

        case "star_stun":
            // El escudo protege; y si el que recibe tambien tiene estrella, no pasa nada
            if (current_time < shield_until || current_time < star_until) break;
            stun_until = max(stun_until, current_time + 3000);
            break;

        case "steal":
            // El escudo protege. Si lleva un recurso, se lo quitan y se lo mandan al ladron
            if (current_time < shield_until) break;
            var _pts = obj_inventory.take_resource();
            if (_pts > 0) client.send_effect(_desde, "give_resource", _pts);
            break;

        case "give_resource":
            obj_inventory.receive_resource(_datos.value);
            break;

        case "mine_placed":
            var _m = instance_create_layer(_datos.x, _datos.y, "Instances", obj_mina);
            _m.propietario = _desde;
            _m.mina_id = _datos.mina_id;
            break;

        case "mine_exploded":
            var _id_mina = _datos.mina_id;
            with (obj_mina) {
                if (mina_id == _id_mina) instance_destroy();
            }
            break;
    }
};
#endregion
