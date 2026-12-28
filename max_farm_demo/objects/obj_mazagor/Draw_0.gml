// ===== МАЗАГОР (DRAW): слои автора в общем кадре =====
var _f = (t div fps_n) mod 8;
if (talking) draw_sprite(spr_mz_talk, 0, x, y); else draw_sprite(spr_mz_wizard, _f, x, y);
draw_sprite(spr_mz_back, 0, x, y);
draw_sprite(spr_mz_liquid, _f, x, y);
if (!talking) draw_sprite(spr_mz_stir, _f, x, y);
draw_sprite(spr_mz_front, 0, x, y);
draw_sprite(spr_mz_fire, _f, x, y);
if (pop_t >= 0) {
    var _pf = (pop_t < POP_HIT) ? min(5, pop_t div fx_n) : 6 + min(1, (pop_t - POP_HIT) div fx_n);
    if (pop_t < POP_HIT + fx_n * 2) draw_sprite(spr_mz_pop, _pf, x, y);
} else draw_sprite(spr_mz_bubbles, _f, x, y);
draw_sprite(spr_mz_steam, _f, x, y);
if (brew_t >= 0 && brew_t < fx_n * 8) draw_sprite(spr_mz_gift, min(7, brew_t div fx_n), x, y);
// пузырёк к Макс и искры (движение — в проекте)
if (brew_t >= fx_n * 8 && brew_t < fx_n * 8 + 44) {
    draw_set_color(make_color_rgb(110, 180, 55));  draw_circle(fly_x, fly_y, 5, false);
    draw_set_color(make_color_rgb(200, 250, 120)); draw_circle(fly_x, fly_y, 4, false);
    draw_set_color(c_white); draw_point(fly_x - 2, fly_y - 2);
}
for (var i = 0; i < array_length(sparks); i++) {
    var _s = sparks[i], _w = 1 + (i mod 2);
    draw_set_alpha(max(0, 1 - _s.t / 34));
    draw_set_color(_s.c == 0 ? make_color_rgb(255, 235, 120) : (_s.c == 1 ? make_color_rgb(160, 250, 140) : c_white));
    draw_rectangle(_s.x - _w, _s.y, _s.x + _w, _s.y, false); draw_rectangle(_s.x, _s.y - _w, _s.x, _s.y + _w, false);
}
draw_set_alpha(1); draw_set_color(c_white);
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice) && pop_t < 0 && brew_t < 0)
    draw_hint("[E] Заговорить с Мазагором", x + 52, y + 30, true);
