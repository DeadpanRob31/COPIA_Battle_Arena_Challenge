if (explotada) exit;

var _dx = x - (sprite_get_width(spr_bomba) / 2 - sprite_get_xoffset(spr_bomba)) * esc;
var _dy = y - (sprite_get_height(spr_bomba) / 2 - sprite_get_yoffset(spr_bomba)) * esc;

draw_sprite_ext(spr_bomba, 0, _dx, _dy, esc, esc, 0, c_red, 1);