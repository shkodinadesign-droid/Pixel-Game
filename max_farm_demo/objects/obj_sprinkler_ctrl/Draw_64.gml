// ===== ПОЛИВАЛКИ НА ФЕРМЕ — КОНТРОЛЛЕР (DRAW GUI): подсказка над панелью =====
if (room != rm_farm || !instance_exists(obj_max) || global.control_locked) exit;
var _t = "";
if (ghost_pick) _t = "[E] Снять поливалку";
else if (ghost_on) _t = ghost_ok ? "[E] Поставить поливалку" : ghost_msg;
if (_t == "") exit;
var _u = sprinkler_uncovered();
if (ghost_on && _u > 0) _t += "\nНе под поливом грядок: " + string(_u);
draw_set_font(fnt_ui);
var _w = string_width(_t) + 28, _hh = string_height(_t) + 12;
var _x = display_get_gui_width() / 2 - _w / 2, _y = display_get_gui_height() - 120 - _hh;
ui_plate(_x, _y, _x + _w, _y + _hh);
draw_set_alpha(1); draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(UI_PLATE_INK);
text_draw(_x + _w / 2, _y + _hh / 2, _t);
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
