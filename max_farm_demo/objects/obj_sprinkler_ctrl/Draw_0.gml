// ===== ПОЛИВАЛКИ НА ФЕРМЕ — КОНТРОЛЛЕР (DRAW): зоны полива и призрак (только с поливалкой в руке / у поливалки) =====
if (room != rm_farm || !instance_exists(obj_max)) exit;
if (!obj_max.selected_sprinkler && !ghost_pick) exit;
var _r = SPRINKLER_RADIUS * SOIL_CELL + 2;
var _h = SOIL_CELL / 2;
// зоны стоящих поливалок — бледно-голубая рамка
draw_set_color(make_color_rgb(110, 180, 240));
for (var i = 0; i < array_length(global.sprinklers); i++) {
    var _s = global.sprinklers[i];
    draw_set_alpha(0.12); draw_rectangle(_s.x - _r - _h + 2, _s.y - _r - _h + 2, _s.x + _r + _h - 2, _s.y + _r + _h - 2, false);
    draw_set_alpha(0.6);  draw_rectangle(_s.x - _r - _h + 2, _s.y - _r - _h + 2, _s.x + _r + _h - 2, _s.y + _r + _h - 2, true);
}
// призрак: зона и клетка
if (ghost_on) {
    var _gx = ghost_x, _gy = ghost_y;
    draw_set_color(ghost_ok ? make_color_rgb(90, 170, 250) : make_color_rgb(230, 80, 80));
    draw_set_alpha(0.22); draw_rectangle(_gx - _r - _h + 2, _gy - _r - _h + 2, _gx + _r + _h - 2, _gy + _r + _h - 2, false);
    draw_set_alpha(0.9);  draw_rectangle(_gx - _r - _h + 2, _gy - _r - _h + 2, _gx + _r + _h - 2, _gy + _r + _h - 2, true);
    draw_set_alpha(0.55);
    draw_sprite_ext(spr_sprinkler, 0, _gx, _gy + 10, 1, 1, 0, ghost_ok ? c_white : c_red, 0.6);
}
// посадки вне полива (с учётом призрака) — красная рамка
draw_set_color(make_color_rgb(230, 70, 70));
with (obj_soil) {
    if (!has_seed) continue;
    var _cov = sprinkler_covers(x, y);
    if (!_cov && other.ghost_on && other.ghost_ok)
        _cov = abs(x - other.ghost_x) <= _r && abs(y - other.ghost_y) <= _r;
    if (!_cov) {
        draw_set_alpha(0.25); draw_rectangle(x - 15, y - 15, x + 14, y + 14, false);
        draw_set_alpha(0.9);  draw_rectangle(x - 15, y - 15, x + 14, y + 14, true);
    }
}
draw_set_alpha(1); draw_set_color(c_white);
