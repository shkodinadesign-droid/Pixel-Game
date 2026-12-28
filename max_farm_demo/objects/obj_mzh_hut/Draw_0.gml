// ===== ХИЖИНА МАЗАГОРА (DRAW): утоптанная дорожка из плоских камней к двери (2 тайла) и сам дом =====
draw_set_alpha(0.45); draw_set_color(make_color_rgb(64, 50, 68));
draw_ellipse(x - 27, y - 6, x + 31, y + 64, false); draw_set_alpha(1);
var _st = [[-9, 8], [10, 19], [-6, 32], [11, 45], [-1, 58]];
for (var i = 0; i < array_length(_st); i++) {
    var _sx = x + 1 + _st[i][0], _sy = y + _st[i][1];
    draw_set_color(make_color_rgb(40, 30, 44)); draw_ellipse(_sx - 8, _sy - 4, _sx + 8, _sy + 4, false);
    draw_set_color(make_color_rgb(108, 96, 112)); draw_ellipse(_sx - 7, _sy - 4, _sx + 7, _sy + 2, false);
    draw_set_color(make_color_rgb(140, 128, 146)); draw_rectangle(_sx - 3, _sy - 3, _sx + 1, _sy - 3, false);
}
draw_set_color(c_white);
draw_self();
