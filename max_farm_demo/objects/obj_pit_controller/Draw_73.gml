// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (DRAW END): свет — день из отверстия, фонарь, камни светятся =====
var _m = max_side;
var _amb = global.has_lantern ? make_color_rgb(178, 172, 186) : make_color_rgb(158, 152, 168);   // неглубоко — светлее старой пещеры
light_surf = cave_light_begin(light_surf, _amb);
var _day = make_color_rgb(110, 104, 84);
draw_primitive_begin(pr_trianglestrip);                                         // столб света из отверстия, расширяется книзу
draw_vertex_color(HOLE_X1, 0, _day, 1); draw_vertex_color(HOLE_X2, 0, _day, 1);
draw_vertex_color(HOLE_X1 - 50, FLOOR_Y, _day, 0.6); draw_vertex_color(HOLE_X2 + 50, FLOOR_Y, _day, 0.6);
draw_primitive_end();
cave_light_circle((HOLE_X1 + HOLE_X2) / 2, FLOOR_Y - 10, 110, make_color_rgb(70, 66, 50));
if (instance_exists(_m) && global.has_lantern) {
    var _lx = cave_lantern_x(_m), _ly = cave_lantern_y(_m);
    cave_light_circle(_lx + _m.facing * 30, _ly, 220 + sin(flick / 9) * 3, make_color_rgb(90, 66, 34));
    cave_light_circle(_lx, _ly, 90, make_color_rgb(50, 36, 16));
}
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i]; if (g.got) continue;
    cave_light_circle(g.x, g.y - 8, 40 + sin(flick / 20 + i) * 3, (g.kind == "ruby") ? make_color_rgb(110, 30, 40) : make_color_rgb(110, 70, 20));
}
cave_deco_lights(flick);
cave_light_end(light_surf);
side_draw_edges(0.35);
cave_deco_glow(flick);
// пылинки в столбе света и искорки камней
gpu_set_blendmode(bm_add);
draw_set_color(make_color_rgb(255, 236, 180));
for (var i = 0; i < 14; i++) {
    var _u = frac(i * 0.137 + flick * 0.0007 * (1 + (i mod 3))), _px = lerp(HOLE_X1 + 8, HOLE_X1 - 30, _u) + ((i * 37) mod 90) * lerp(0.5, 1.3, _u);
    draw_set_alpha(0.35 + 0.35 * sin(flick / 25 + i)); draw_point(round(_px), round(_u * FLOOR_Y));
}
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i]; if (g.got) continue;
    var _k = 0.5 + 0.5 * sin(flick / 14 + i * 2);
    draw_set_alpha(0.12 + 0.1 * _k); draw_set_color((g.kind == "ruby") ? make_color_rgb(255, 80, 100) : make_color_rgb(255, 170, 60));
    draw_circle(g.x, g.y - 8, 9, false);
    if (_k > 0.85) { draw_set_alpha(0.9); draw_set_color(c_white); draw_point(g.x - 3, g.y - 12); draw_point(g.x - 4, g.y - 12); draw_point(g.x - 3, g.y - 13); }
}
gpu_set_blendmode(bm_normal); draw_set_alpha(1); draw_set_color(c_white);
cave_fx_draw();
if (ladder_near) draw_hint("[E] Вылезти", LADDER_X + 10, max_side.y - 14, true);
if (pick_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, pick_t / 20)); draw_set_color(make_color_rgb(255, 236, 170));
    text_draw(pick_x, pick_y - (70 - pick_t) * 0.3, pick_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white); draw_set_font(-1);
}
