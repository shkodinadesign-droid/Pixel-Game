// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ЗАЛ ХРАНИТЕЛЯ (DRAW END): свет, хранитель, сияние меча, подсказки =====
var _m = max_side;
light_surf = cave_light_begin(light_surf, make_color_rgb(160, 154, 172));
draw_rectangle_colour(room_width - 220, 0, room_width, room_height, c_black, make_color_rgb(90, 88, 80), make_color_rgb(90, 88, 80), c_black, false);   // дневной свет снаружи
if (instance_exists(_m) && global.has_lantern) {
    var _lx = cave_lantern_x(_m), _ly = cave_lantern_y(_m);
    cave_light_circle(_lx + _m.facing * 30, _ly, 250 + sin(flick / 9) * 3, make_color_rgb(90, 66, 34));
    cave_light_circle(_lx, _ly, 100, make_color_rgb(50, 36, 16));
}
if (!T3.sword_received) cave_light_circle(ALTAR_X, FLOOR_Y - 80, 90 + sin(flick / 20) * 6, make_color_rgb(60, 50, 90));
cave_deco_lights(flick);
cave_light_end(light_surf);
side_draw_edges(0.35);
cave_deco_glow(flick);
cave_draw_keeper(KEEPER_X, FLOOR_Y, keeper_alpha, cave_keeper_idle_frame());
if (!T3.sword_received) {
    gpu_set_blendmode(bm_add);
    draw_set_color(make_color_rgb(150, 160, 255)); draw_set_alpha(0.12 + 0.05 * sin(flick / 15));
    draw_circle(ALTAR_X, FLOOR_Y - 70, 22, false);
    gpu_set_blendmode(bm_normal); draw_set_alpha(1); draw_set_color(c_white);
}
cave_fx_draw();
if (near_altar) draw_hint("[E] Взять меч", ALTAR_X, FLOOR_Y - 120, true);
else if (near_keeper) draw_hint("[E] Хранитель", KEEPER_X, FLOOR_Y - 120, true);
if (float_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, float_t / 30));
    var _y = FLOOR_Y - 120 - (110 - float_t) * 0.25;
    draw_set_color(c_black); text_draw(ALTAR_X + 1, _y + 1, float_txt);
    draw_set_color(make_color_rgb(255, 224, 140)); text_draw(ALTAR_X, _y, float_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
}
