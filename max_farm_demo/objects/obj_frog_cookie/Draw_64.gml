// ===== ЛЯГУШОНОК (DRAW GUI) — подсказка про бег =====
if (hint_t <= 0) exit;
var _s = "Теперь Макс бегает. Shift - шагом";
draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_middle);
draw_set_alpha(min(1, hint_t / 40));
var _w = string_width(_s) + 40;
draw_set_color(make_color_rgb(40, 24, 50)); draw_roundrect_ext(480 - _w / 2, 70, 480 + _w / 2, 108, 8, 8, false);
draw_set_color(make_color_rgb(140, 240, 140)); draw_roundrect_ext(480 - _w / 2, 70, 480 + _w / 2, 108, 8, 8, true);
draw_set_color(make_color_rgb(255, 240, 200)); text_draw(480, 89, _s);
draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
