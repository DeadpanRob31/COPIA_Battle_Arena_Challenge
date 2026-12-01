draw_self()
draw_set_colour(c_yellow)
if (has_immunity_active) {
    var _cx = (bbox_left + bbox_right) / 2;
    var _cy = (bbox_top + bbox_bottom) / 2;

    draw_set_color(c_orange);
    for (var _i = 0; _i < 4; _i++) {
        var _a = current_time * 0.25 + _i * 90;
        draw_circle(_cx + lengthdir_x(26, _a), _cy + lengthdir_y(26, _a), 4, false);
    }

    draw_set_color(c_yellow);
    draw_set_alpha(1);
}