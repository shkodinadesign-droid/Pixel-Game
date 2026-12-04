// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ПЛОЩАДКА С НАСТИЛОМ (DRAW): расщелина, корень, настил, верёвка, ящик =====
cave_draw_backdrop();
side_draw_solids();
// расщелина — тёмная, дна не видно
draw_set_color(make_color_rgb(8, 6, 12));
draw_rectangle(CH_X1, FLOOR_Y, CH_X2, room_height, false);
draw_set_color(make_color_rgb(40, 32, 46));
draw_rectangle(CH_X1, FLOOR_Y, CH_X1 + 3, room_height, false); draw_rectangle(CH_X2 - 3, FLOOR_Y, CH_X2, room_height, false);
// корень из левой стенки расщелины — за него держится Тиш
draw_set_color(make_color_rgb(92, 66, 44));
draw_line_width(CH_X1, FLOOR_Y + 8, CH_X1 + 18, FLOOR_Y + 12, 3);
draw_line_width(CH_X1 + 18, FLOOR_Y + 12, HANG_X + 4, FLOOR_Y + 14, 2);
draw_line_width(HANG_X + 4, FLOOR_Y + 14, HANG_X + 12, FLOOR_Y + 22, 1);
// камни-бортики у краёв (видимая граница)
draw_set_color(make_color_rgb(70, 64, 80));
draw_ellipse(CH_X1 - 14, FLOOR_Y - 8, CH_X1 + 2, FLOOR_Y + 2, false);
draw_ellipse(CH_X2 - 2, FLOOR_Y - 7, CH_X2 + 14, FLOOR_Y + 2, false);
// старый деревянный настил: целый -> трещит (прогибается) -> обломки по краям
var _wood = make_color_rgb(110, 80, 52), _wood_d = make_color_rgb(70, 50, 34);
if (crack < 2) {
    for (var _x = CH_X1 - 8; _x < CH_X2 + 8; _x += 24) {
        var _sag = (crack == 1) ? round(sin((_x - CH_X1) / (CH_X2 - CH_X1) * pi) * 5) : 0;
        draw_set_color(_wood); draw_rectangle(_x, FLOOR_Y - 6 + _sag, _x + 21, FLOOR_Y + 1 + _sag, false);
        draw_set_color(_wood_d); draw_rectangle(_x, FLOOR_Y + 1 + _sag, _x + 21, FLOOR_Y + 2 + _sag, false);
        draw_point(_x + 4, FLOOR_Y - 3 + _sag); draw_point(_x + 17, FLOOR_Y - 3 + _sag);
    }
} else {
    draw_set_color(_wood);                                   // обломки висят у краёв
    draw_triangle(CH_X1, FLOOR_Y - 6, CH_X1 + 22, FLOOR_Y - 2, CH_X1 + 4, FLOOR_Y + 14, false);
    draw_triangle(CH_X2, FLOOR_Y - 6, CH_X2 - 18, FLOOR_Y + 2, CH_X2 - 3, FLOOR_Y + 12, false);
}
for (var i = 0; i < array_length(planks); i++) {
    var p = planks[i];
    draw_set_color(_wood);
    var _dx = lengthdir_x(10, p.a), _dy = lengthdir_y(10, p.a);
    draw_line_width(p.x - _dx, p.y - _dy, p.x + _dx, p.y + _dy, 4);
}
cave_deco_draw();
// верёвка: на полу -> (у Макс — рисуется в Draw End) -> привязана к столбу, через ящик вниз к Тишу
var _rn = trial3_rescue_n();
if (_rn == 0) draw_sprite_ext(spr_barn_rope, 0, ROPE_X - 8, FLOOR_Y - 27, 0.8, 0.7, 0, c_white, 1);
// ящик (один фиксированный сдвиг к краю)
draw_sprite(spr_village_crate, 0, round(box_x), FLOOR_Y);
if (_rn >= 3 || rope_drop > 0) {
    var _rope = make_color_rgb(196, 168, 110);
    var _px = PILLAR_X, _py = FLOOR_Y - 44;                  // петля на столбе
    var _bx = box_x + 10, _by = FLOOR_Y - 26;                // через край ящика
    draw_set_color(_rope);
    draw_line_width(_px, _py, _bx, _by, 2);
    draw_ellipse(_px - 5, _py - 3, _px + 5, _py + 3, true);
    var _ex = CH_X1 + 6, _ey = _by + 4;
    draw_line_width(_bx, _by, _ex, _ey, 2);
    var _end_y;                                              // конец опускается к Тишу (или к поднятому Тишу)
    if (T3.tish_outcome == "rescued" && scene != "pull") _end_y = FLOOR_Y + 30;
    else _end_y = lerp(_ey, (scene == "pull") ? tish_fy - 26 : HANG_Y - 26, rope_drop);
    var _endx = (scene == "pull" || T3.tish_outcome != "rescued") ? lerp(_ex, tish_x, rope_drop) : _ex + 10;
    draw_line_width(_ex, _ey, _endx, _end_y, 2);
}
draw_set_color(c_white);
