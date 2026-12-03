// ===== ВТОРОЕ ИСПЫТАНИЕ (DRAW): пол, стены, табличка, дверь, поле с ключом и плитами — под Макс =====
draw_set_color(c_black); draw_rectangle(0, 0, 960, 540, false);
// дальняя стена и боковые края — камень пещеры, холодный оттенок
side_tile_rect(spr_cave_wall, FLOOR_X1 - 32, 0, FLOOR_X2 + 32, FLOOR_Y1, make_color_rgb(150, 140, 190));
side_tile_rect(spr_cave_wall, FLOOR_X1 - 32, FLOOR_Y1, FLOOR_X1, FLOOR_Y2 + 8, make_color_rgb(110, 100, 150));
side_tile_rect(spr_cave_wall, FLOOR_X2, FLOOR_Y1, FLOOR_X2 + 32, FLOOR_Y2 + 8, make_color_rgb(110, 100, 150));
// пол
side_tile_rect(spr_cave_backwall, FLOOR_X1, FLOOR_Y1, FLOOR_X2, FLOOR_Y2, make_color_rgb(112, 124, 168));   // пол темнее и холоднее стены
side_tile_rect(spr_cave_backwall, ENT_X1, FLOOR_Y2, ENT_X2, 540, make_color_rgb(110, 118, 150));
draw_set_color(make_color_rgb(20, 16, 30)); draw_set_alpha(0.5);
draw_rectangle(FLOOR_X1, FLOOR_Y1, FLOOR_X2, FLOOR_Y1 + 6, false);           // тень у стены
draw_set_alpha(1);
// иней и замёрзший мох
for (var i = 0; i < array_length(frost); i++) {
    var f = frost[i];
    if (f.k == 0) { draw_set_color(make_color_rgb(190, 220, 240)); draw_rectangle(f.x, f.y, f.x + 1, f.y, false); }
    else if (f.k == 1) { draw_set_color(make_color_rgb(150, 190, 214)); draw_point(f.x, f.y); }
    else { draw_set_color(make_color_rgb(92, 128, 120)); draw_rectangle(f.x, f.y, f.x + 2, f.y + 1, false); draw_set_color(make_color_rgb(200, 230, 240)); draw_point(f.x + 1, f.y); }
}
// сосульки по кромке стены
draw_set_color(make_color_rgb(190, 222, 244));
for (var _x = FLOOR_X1 + 12; _x < FLOOR_X2; _x += 37) if (abs(_x - DOOR_X) > 40) draw_triangle(_x, FLOOR_Y1 - 2, _x + 5, FLOOR_Y1 - 2, _x + 2, FLOOR_Y1 + 6 + (_x mod 5), false);

// табличка-образец: тот же мастер-рисунок, в центре — знак ключа
draw_sprite(spr_trial2_hint_frame, 0, HX, HY);
draw_sprite(spr_trial2_pattern_master, 0, HX + 8, HY + 8);
draw_sprite(spr_trial2_silver_key, 0, HX + 8 + 48, HY + 8 + 48);

// серебряная дверь: 0 закрыта, 1 приоткрыта, 2 открыта
var _df = T2.door_open ? ((door_t < 25) ? 1 : 2) : 0;
draw_sprite(spr_trial2_door, _df, DOOR_X, DOOR_Y);

// поле: основание -> ключ -> ледяная корка -> плиты
draw_sprite(spr_trial2_board_base, 0, BX, BY);
var _kx = cell_x(4), _ky = cell_y(4);
if (!T2.key_collected) {
    draw_sprite(spr_trial2_silver_key, 0, _kx + 16, _ky + 16 + round(sin(flick / 30)));
    if ((flick div 8) mod 12 == 0) { draw_set_color(c_white); draw_point(_kx + 12, _ky + 12); draw_point(_kx + 13, _ky + 11); }   // блеск
}
if (!T2.solved) draw_sprite(spr_trial2_key_ice, 0, _kx, _ky);
else if (solve_t < 999) {
    var _fr = (solve_t < 30) ? 0 : ((solve_t < 40) ? 1 : ((solve_t < 50) ? 2 : 3));
    draw_sprite(spr_trial2_key_ice, _fr, _kx, _ky);
}
var _g = TRIAL2_GOAL;
for (var i = 0; i < 9; i++) {
    var _id = T2.board[i];
    if (_id == 0) continue;
    var _px = cell_x(i), _py = cell_y(i);
    if (!is_undefined(anim) && anim.id == _id) {
        var _k = anim.t / ANIM_LEN; _k = 1 - (1 - _k) * (1 - _k);           // мягкая остановка
        _px = round(lerp(cell_x(anim.from), cell_x(anim.to), _k));
        _py = round(lerp(cell_y(anim.from), cell_y(anim.to), _k));
    }
    var _gi = 0; for (var j = 0; j < 9; j++) if (_g[j] == _id) _gi = j;      // откуда в рисунке этот фрагмент
    draw_sprite(spr_trial2_ice_tile_base, 0, _px, _py);
    draw_sprite_part(spr_trial2_pattern_master, 0, (_gi mod 3) * 32, (_gi div 3) * 32, 32, 32, _px, _py);
}
draw_set_color(c_white);
