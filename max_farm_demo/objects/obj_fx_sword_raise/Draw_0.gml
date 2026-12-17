// ===== МАКС ДОСТАЁТ МЕЧ (DRAW) — меч остриём вверх над головой, блик и искры =====
if (!instance_exists(obj_max)) exit;
var _k  = clamp(t / RISE, 0, 1), _e = 1 - power(1 - _k, 3);
var _top = obj_max.bbox_top;
var _sy  = lerp(_top + 10, _top - 34, _e);                 // центр меча
var _sc  = 2;
draw_sprite_ext(spr_item_hero_sword, 0, x - 15 * _sc, _sy - 15 * _sc, _sc, _sc, 0, c_white, min(1, _k * 2));
if (_k >= 1) {                                           // блик пробегает по клинку и искры вокруг
    var _ph = (t - RISE) mod 60;
    if (_ph < 20) {
        draw_set_alpha(1 - _ph / 20); draw_set_color(c_white);
        var _gx = x + 10 - _ph, _gy = _sy - 12 + _ph * 0.9;
        draw_line_width(_gx - 4, _gy - 4, _gx + 4, _gy + 4, 2);
    }
    for (var i = 0; i < 6; i++) {
        var _a = current_time / 8 + i * 60, _r = 22 + 4 * sin(current_time / 200 + i);
        draw_set_alpha(0.5 + 0.5 * sin(current_time / 150 + i * 2));
        draw_set_color(i mod 2 ? make_color_rgb(255, 240, 160) : make_color_rgb(200, 230, 255));
        var _px = x + lengthdir_x(_r, _a), _py = _sy + lengthdir_y(_r * 0.8, _a);
        draw_rectangle(_px, _py, _px + 1, _py + 1, false);
    }
    draw_set_alpha(1); draw_set_color(c_white);
}
