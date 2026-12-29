// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (DRAW): фон, поверхности, лестница, камни =====
cave_draw_backdrop();
// столб дневного света из отверстия (под светом — чтобы стенка за лестницей была видна)
side_draw_solids();
cave_deco_draw();
// лестница: две жерди и перекладины от пола до отверстия
var _lx = LADDER_X;
draw_set_color(make_color_rgb(70, 46, 28)); draw_rectangle(_lx, -10, _lx + 2, FLOOR_Y - 1, false); draw_rectangle(_lx + 18, -10, _lx + 20, FLOOR_Y - 1, false);
draw_set_color(make_color_rgb(150, 104, 60)); draw_rectangle(_lx + 1, -10, _lx + 1, FLOOR_Y - 1, false); draw_rectangle(_lx + 19, -10, _lx + 19, FLOOR_Y - 1, false);
for (var _ry = 6; _ry < FLOOR_Y - 4; _ry += 22) {
    draw_set_color(make_color_rgb(138, 94, 54)); draw_rectangle(_lx + 3, _ry, _lx + 17, _ry + 1, false);
    draw_set_color(make_color_rgb(80, 54, 32)); draw_rectangle(_lx + 3, _ry + 2, _lx + 17, _ry + 2, false);
}
// камни: иконка в половину размера, покачивается на 1 px
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i]; if (g.got) continue;
    var _spr = (g.kind == "ruby") ? spr_ruby_icon : spr_amber_icon;
    var _by = round(sin(g.ph) * 1);
    draw_set_alpha(0.35); draw_set_color(c_black); draw_ellipse(g.x - 6, g.y - 2, g.x + 6, g.y + 1, false); draw_set_alpha(1);
    draw_sprite_ext(_spr, 0, g.x - 8, g.y - 14 + _by, 0.5, 0.5, 0, c_white, 1);
}
draw_set_color(c_white);
// во время подъёма Макс рисуется спиной (поднимается по лестнице)
if (climb && instance_exists(max_side)) {
    max_side.visible = false;
    draw_sprite(spr_max_walk_up, (flick div 8) mod sprite_get_number(spr_max_walk_up), max_side.x - 9, max_side.y - 7);
}
