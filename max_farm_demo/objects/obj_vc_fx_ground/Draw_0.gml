// ===== ДЕРЕВНЯ: БЛИКИ НА РЕКЕ И ЛИСТЬЯ НА ЗЕМЛЕ (DRAW) =====
for (var i = 0; i < array_length(glints); i++) {
    var g = glints[i];
    var _ga = sin(g.t / g.life * pi);
    draw_set_alpha(_ga * 0.5); draw_set_color(make_color_rgb(120, 205, 240));   // голубой перелив под бликом
    draw_rectangle(round(g.x) - 1, round(g.y) + 1, round(g.x) + g.w, round(g.y) + 1, false);
    draw_set_alpha(_ga * 0.95); draw_set_color(g.c);
    draw_rectangle(round(g.x), round(g.y), round(g.x) + g.w - 1, round(g.y), false);
    if (g.w >= 4) draw_point(round(g.x) + 1, round(g.y) - 1);   // искорка над длинным бликом
}
draw_set_alpha(1); draw_set_color(c_white);
if (instance_exists(obj_vc_fx_air)) with (obj_vc_fx_air)
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st != "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
    }
