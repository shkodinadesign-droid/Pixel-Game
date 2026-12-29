// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ПЛОЩАДКА С НАСТИЛОМ (DRAW END): один фонарь и один свет, Тиш, подсказки =====
var _m = max_side;
light_surf = cave_light_begin(light_surf, make_color_rgb(146, 142, 160));   // без фонаря темнее, но край и маршрут видны
// где сейчас фонарь — там и свет
var _lx = -1, _ly = -1;
if (lamp_mode == "max" && instance_exists(_m) && global.has_lantern) { _lx = cave_lantern_x(_m) + _m.facing * 30; _ly = cave_lantern_y(_m); }
else if (lamp_mode == "tish") { _lx = tish_x + tish_face * 7; _ly = tish_fy - 14; }
else if (lamp_mode == "fly" || lamp_mode == "ground") { _lx = lamp_x; _ly = lamp_y - 6; }
if (_lx >= 0) {
    var _r = 250 + sin(flick / 9) * 3;
    cave_light_circle(_lx, _ly, _r, make_color_rgb(90, 66, 34));
    cave_light_circle(_lx, _ly, _r * 0.4, make_color_rgb(50, 36, 16));
}
cave_deco_lights(flick);
cave_light_end(light_surf);
side_draw_edges(0.35);
cave_deco_glow(flick);

// Тиш (поверх света — читается и без звука)
var _show = !(T3.theft_done && T3.tish_outcome == "left");          // после ухода — висящего Тиша больше нет
if (_show) {
    if (T3.theft_done && T3.tish_outcome == "pending" && scene != "pull") {
        tish_draw(HANG_X + sin(tish_anim / 40) * 1.5, HANG_Y, tish_frame, -1);   // тихо раскачивается
    } else tish_draw(tish_x, tish_fy, tish_frame, tish_face);
}
// фонарь не у Макс — в лапах у Тиша, в полёте, на полу
if (lamp_mode == "tish") trial3_lantern_draw(tish_x + tish_face * 7, tish_fy - 6, flick);
else if (lamp_mode == "fly" || lamp_mode == "ground") trial3_lantern_draw(lamp_x, lamp_y, flick);
// верёвка у Макс (взята, ещё не закреплена) — моток на плече
if (instance_exists(_m) && (T3.rescue_step == "rope_taken" || T3.rescue_step == "box_placed")) {
    draw_set_color(make_color_rgb(196, 168, 110));
    draw_ellipse(_m.x + SIDE_BW * 0.5 - _m.facing * 4 - 5, _m.y + 12, _m.x + SIDE_BW * 0.5 - _m.facing * 4 + 5, _m.y + 22, true);
    draw_set_color(c_white);
}
cave_fx_draw();
if (hint_txt != "" && is_undefined(choice) && !global.control_locked) draw_hint(hint_txt, hint_x, FLOOR_Y - 52, true);
if (float_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, float_t / 30));
    var _fy = FLOOR_Y - 60 - (80 - float_t) * 0.3;
    draw_set_color(c_black); text_draw(ROPE_X + 1, _fy + 1, float_txt);
    draw_set_color(make_color_rgb(250, 238, 210)); text_draw(ROPE_X, _fy, float_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
}
