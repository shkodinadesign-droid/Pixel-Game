// ===== НАХОДКА: СТАРЫЙ СВИТОК (DRAW GUI) =====
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
draw_set_alpha(min(0.55, t / 30)); draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(1); draw_set_color(c_white);
var _fr = (t < 18) ? 0 : ((t < 34) ? 1 : 2);
var _s  = 1.7 * min(1, 0.6 + t / 30);
var _f  = gpu_get_texfilter(); gpu_set_texfilter(true);
draw_sprite_ext(spr_forest_scroll, _fr, _gw / 2, DIALOG_Y + DIALOG_H + (_gh - DIALOG_Y - DIALOG_H) / 2, _s, _s, 0, c_white, 1);
gpu_set_texfilter(_f);
dialog_draw_simple("Макс:", ["Старый свиток... Тут нарисовано дерево.", "Кто-то спрятал его здесь нарочно. Возьму с собой."], "Хорошо");
