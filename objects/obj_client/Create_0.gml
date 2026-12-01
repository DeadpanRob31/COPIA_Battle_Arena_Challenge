//Se encarga de conectarse a la red

/// Create Event: nothing is connected yet 
//Configuraciones del servidor
client = 0;
net_room = 0;
room_lst = ["test_waiting_room","test_server_room"]

//Variables para el inicio de sesión no def
password = ""
code = ""
mail = ""

#region multiplayer test
user_names = []

factories = {
    boots:  new factory_boots(),
    shield: new factory_shield(),
    potion: new factory_potion(),
    star:   new factory_star(),
    bomb:   new factory_bomb(),
    magnet: new factory_magnet(),
	resource: new factory_resource(),
	big_resource: new factory_Bigresource()
};

function create_object(_type){
	if (!struct_exists(factories, _type)) {
        show_error("Tipo de fábrica no válido: " + string(_type), true);
        return undefined;
    }
	
    return factories[$ _type];
}

function crear_mensaje_last_scores(_lista_jugadores) {
    var _updatedScores = [];

    if (!is_array(_lista_jugadores)) {
        return _updatedScores;
    }

    var _len = array_length(_lista_jugadores);
    for (var i = 0; i < _len; i++) {
        var _item = _lista_jugadores[i];

        if (is_struct(_item) && variable_struct_exists(_item, "username") && variable_struct_exists(_item, "score")) {
            array_push(_updatedScores, {
                username: string(_item.username),
                lastScore: real(_item.score)
            });
        }
    }

	show_debug_message(_updatedScores)
    if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "update_scores",json_stringify(_updatedScores))
	}
}

#region Funciones de Login y Sign-in:
//Iniciar sesión
function login(_username,_password){
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "login", {username: _username, password: _password});
	}
}
//Registrarse
function sign_in(_username, _password,_mail)	{
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "sign_in", {username: _username, password: _password, mail: _mail});
		//show_message($"En client{_username} {_password} {_mail}")
	}
}

//Verificar correo
function mailcode(_gmail){
	show_debug_message(_gmail)
	colyseus_send(net_room, "mailcode", {mail: _gmail});
}

//Verificar código
function verification(_code,_gmail,_password){
	colyseus_send(net_room, "verification", {code: _code,mail: _gmail,password: _password});
}

function play(_room){
	var _options = "{ \"username\": \""+global.user+"\", \"map\": "+string(global.mapa_idx)+"}";
	colyseus_room_leave(_room);
	net_room = colyseus_client_join_or_create(client, "queue", _options);
}

function cerrar_sesion(_room){
	net_room = colyseus_client_join_or_create(client, room_get_name(_room), {});	
}

function globalRanking(_room){
	var _options = "{ \"username\": \""+global.user+"\"}";
	net_room = colyseus_client_join_or_create(client, room_get_name(_room), {});	
}

#endregion 

#region misc
function get_player_data(_username){
	colyseus_send(net_room,"get_stats" , {username: _username});
}

function change_username(_new_username){
	colyseus_send(net_room,"change_username" , {username: global.user,newname: _new_username});
	global.user = _new_username
}
#endregion

#region game
function get_resource(){
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "resource_adquiered",{score:obj_player.points});
	}
}

function game_start(){
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "start_game", {});
	}	
}

//Si el jugador se mueve
function user_move(_username,_x,_y){
	if (colyseus_room_is_connected(net_room)) {
		//show_debug_message("Me estoy moviendo")
		colyseus_send(net_room, "move", {x: _x, y: _y,username: _username});
	}
}

function send_bomb(_username,_x,_y){
	if (colyseus_room_is_connected(net_room)) {
		//show_debug_message("Me estoy moviendo")
		colyseus_send(net_room, "bomb", {x: _x, y: _y,username: _username});
	}
}

function star(_username){
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "star", {username: _username});
	}	
}

function starend(_username){
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "starend", {username: _username});
	}	
}


// Manda un efecto a otro jugador. target = nombre del jugador, o "all" para todos.
function send_effect(_target, _effect, _value = 0, _x = 0, _y = 0, _mina = ""){
	if (colyseus_room_is_connected(net_room)) {
		colyseus_send(net_room, "effect", {
			target: _target,
			from: global.user,
			effect: _effect,
			value: _value,
			x: _x,
			y: _y,
			mina_id: _mina
		});
	}
}
#endregion