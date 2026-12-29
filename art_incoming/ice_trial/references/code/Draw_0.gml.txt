// ===== ВТОРОЕ ИСПЫТАНИЕ (DRAW): пол, стены, табличка, дверь, поле с ключом и плитами — под Макс =====
draw_set_color(c_black); draw_rectangle(0, 0, 960, 540, false);
// пещера — тайлы (сетка собрана в Create)
for (var i = 0; i < array_length(cave_tiles); i++) { var t = cave_tiles[i]; draw_sprite(spr_trial2_ice_cave, t[2], t[0], t[1]); }
// декор по краям (без коллизий, под Макс)
for (var i = 0; i < array_length(decor); i++) { var d = decor[i]; draw_sprite(d[0], 0, d[1], d[2]); }

// табличка-образец: тот же мастер-рисунок, в центре — знак ключа
draw_sprite(spr_trial2_hint_complete, 0, HX, HY);
draw_sprite(spr_trial2_silver_key, 0, HX + 56, HY + 56);

// серебряная дверь: 0 закрыта, 1 приоткрыта, 2 открыта
var _df = T2.door_open ? ((door_t < 13) ? 1 : 2) : 0;            // ~220 мс приоткрыта
draw_sprite(spr_trial2_door, _df, DOOR_X, DOOR_Y);

// поле: основание -> ключ -> ледяная корка -> плиты
draw_sprite(spr_trial2_board_base, 0, BX, BY);
var _kx = cell_x(4), _ky = cell_y(4);
if (!T2.key_collected) {
    draw_sprite(spr_trial2_silver_key, 0, _kx + 16, _ky + 16 + round(sin(flick / 30)));
    if ((flick div 8) mod 12 == 0) { draw_set_color(c_white); draw_point(_kx + 12, _ky + 12); draw_point(_kx + 13, _ky + 11); }   // блеск
}
// корка полупрозрачная (0.68) — ключ слегка виден подо льдом; раскол ~180 мс на кадр, один раз
if (!T2.solved) draw_sprite_ext(spr_trial2_key_ice, 0, _kx, _ky, 1, 1, 0, c_white, 0.68);
else if (solve_t < 999) {
    var _fr = (solve_t < 30) ? 0 : ((solve_t < 41) ? 1 : ((solve_t < 52) ? 2 : 3));
    if (_fr < 3) draw_sprite_ext(spr_trial2_key_ice, _fr, _kx, _ky, 1, 1, 0, c_white, 0.68);
}
for (var i = 0; i < 9; i++) {
    var _id = T2.board[i];
    if (_id == 0) continue;
    var _px = cell_x(i), _py = cell_y(i);
    if (!is_undefined(anim) && anim.id == _id) {
        var _k = anim.t / ANIM_LEN; _k = 1 - (1 - _k) * (1 - _k);           // мягкая остановка
        _px = round(lerp(cell_x(anim.from), cell_x(anim.to), _k));
        _py = round(lerp(cell_y(anim.from), cell_y(anim.to), _k));
    }
    draw_sprite(spr_trial2_ice_tiles, _id - 1, _px, _py);               // готовая плита: кадр = фрагмент - 1
}
draw_set_color(c_white);
