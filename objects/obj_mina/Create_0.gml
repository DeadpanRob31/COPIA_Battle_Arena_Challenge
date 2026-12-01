sender_username = "";                 // username de quien envió/puso la bomba
mina_id         = "";                 // identificador único de la bomba
duracion_ms     = 5000;               // tiempo de vida antes de explotar sola (ms)
creada_en       = current_time;
expirar_en      = creada_en + duracion_ms;

explotada       = false;
radio_colision  = 24;
esc             = 1.5;
depth           = -999;

/// @function detonar()
detonar = function() {
    if (explotada) return;

    explotada = true;
    show_debug_message("exploté");
    instance_destroy();
};