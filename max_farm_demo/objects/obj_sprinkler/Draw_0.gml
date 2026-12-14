// ===== ПОЛИВАЛКА НА ГРЯДКЕ (DRAW) — утром (до 8:00) и сразу после установки крутится и брызгает =====
draw_self();
var _fresh = variable_instance_exists(id, "idx") && idx < array_length(global.sprinklers)
          && variable_struct_exists(global.sprinklers[idx], "spray") && global.sprinklers[idx].spray > 0;
var _on = _fresh || global.sprinkler_morning > 0
       || (instance_exists(obj_day_controller) && obj_day_controller.hour >= 6 && obj_day_controller.hour < 8);
if (!_on) exit;
for (var k = 0; k < 10; k++) {
    var _ph  = ((current_time / 9) + k * 37) mod 60;               // путь капли 0..60
    var _ang = (current_time / 6) + k * 36;
    var _d   = _ph * 0.9;
    var _px  = x + lengthdir_x(_d, _ang);
    var _py  = y - 22 + lengthdir_y(_d * 0.55, _ang) - sin(_ph / 60 * pi) * 12 + _ph * 0.25;
    draw_set_alpha(1 - _ph / 60);
    draw_set_color((k mod 2) ? make_color_rgb(120, 180, 235) : make_color_rgb(190, 225, 250));
    draw_rectangle(_px, _py, _px + 1, _py + 1, false);
}
draw_set_alpha(1); draw_set_color(c_white);
