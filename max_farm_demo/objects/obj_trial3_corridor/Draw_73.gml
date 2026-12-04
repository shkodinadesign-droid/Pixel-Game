// ===== ТРЕТЬЕ ИСПЫТАНИЕ — КОРИДОР (DRAW END): свет фонаря, Тиш, капли, пылинки =====
var _m = max_side;
light_surf = cave_light_begin(light_surf, make_color_rgb(150, 146, 162));   // темнее зала, но силуэты читаются
if (instance_exists(_m) && global.has_lantern) {
    var _lx = cave_lantern_x(_m), _ly = cave_lantern_y(_m);
    var _r = 250 + sin(flick / 9) * 3;
    cave_light_circle(_lx + _m.facing * 30, _ly, _r, make_color_rgb(90, 66, 34));
    cave_light_circle(_lx, _ly, _r * 0.4, make_color_rgb(50, 36, 16));
}
cave_deco_lights(flick);
cave_light_end(light_surf);
side_draw_edges(0.35);
cave_deco_glow(flick);
// Тиш — поверх света (силуэт видно и без подсказки)
if (tish_state == "sit") {
    tish_draw(TISH_X, FLOOR_Y, ((tish_anim div 40) mod 4 == 3) ? 1 : 0, tish_face);   // машет лапой — «вдох»
    if (instance_exists(_m) && abs(_m.x + SIDE_BW * 0.5 - TISH_X) < 60 && !global.control_locked) draw_hint("[E] Поговорить", TISH_X, FLOOR_Y - 40, true);
} else if (tish_state == "follow") {
    tish_draw(tish_x, tish_fy, tish_run ? 2 + ((tish_anim div 6) mod 2) : (tish_anim div 30) mod 2, tish_face);
}
cave_fx_draw();
