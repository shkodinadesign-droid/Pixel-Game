// ===== ЛЯГУШОНОК С ПРЫГ-ПЕЧЕНЬЕМ (DRAW) — спрайты лягушонка 32x32 (начало 0,0); печенье и искорки у Макс =====
if (state == "hidden") exit;
var _a = (state == "leave") ? max(0, 1 - t / 34) : 1;
draw_set_alpha(0.25 * _a); draw_set_color(c_black); draw_ellipse(x - 8, y - 3, x + 8, y + 1, false); draw_set_alpha(1);
draw_sprite_ext(spr, (tt div 8) mod sprite_get_number(spr), x - 16, y - 32 - z, 1, 1, 0, c_white, _a);
// печенье: над лягушонком, пока он его протягивает; над Макс — пока она ест (уменьшается)
var _cx = x, _cy = y - 40 - z, _cs = 1;
if (state == "eat" && instance_exists(obj_max)) { _cx = obj_max.x; _cy = obj_max.y - 62; _cs = max(0, 1 - t / 70); }
if ((state == "talk1" || state == "eat") && _cs > 0) {
    var _r = 6 * _cs;
    draw_set_color(make_color_rgb(110, 60, 30)); draw_circle(_cx, _cy, _r + 1, false);
    draw_set_color(make_color_rgb(225, 165, 85)); draw_circle(_cx, _cy, _r, false);
    draw_set_color(make_color_rgb(90, 200, 110)); draw_rectangle(_cx - 2 * _cs, _cy - 2 * _cs, _cx - 1 * _cs, _cy - 1 * _cs, false);   // зелёные крапинки
    draw_rectangle(_cx + 2 * _cs, _cy + 1 * _cs, _cx + 3 * _cs, _cy + 2 * _cs, false);
}
if (state == "eat" && instance_exists(obj_max)) {               // искорки вокруг Макс
    for (var k = 0; k < 8; k++) {
        var _ang = t * 6 + k * 45, _rr = 10 + t / 4;
        var _sx = obj_max.x + lengthdir_x(_rr, _ang), _sy = obj_max.y - 24 + lengthdir_y(_rr * 0.7, _ang), _w = 1 + (k mod 2);
        draw_set_alpha(max(0, 1 - t / 80));
        draw_set_color(k mod 2 ? make_color_rgb(140, 240, 140) : make_color_rgb(255, 230, 120));
        draw_rectangle(_sx - _w, _sy, _sx + _w, _sy, false); draw_rectangle(_sx, _sy - _w, _sx, _sy + _w, false);
    }
    draw_set_alpha(1);
}
draw_set_color(c_white);
