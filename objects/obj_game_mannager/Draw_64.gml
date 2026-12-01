var _total_seg = max(0, floor(time));
var _min = _total_seg div 60;
var _seg = _total_seg mod 60;

var _seg_texto = (_seg < 10) ? ("0" + string(_seg)) : string(_seg);

draw_text(view_get_wport(view_camera[0]) - 50, 10, $"{_min}:{_seg_texto}");

if (instance_exists(obj_player)) {
    draw_text(view_get_wport(view_camera[0]) - 150, 10, $"Score: {obj_player.points}");
}