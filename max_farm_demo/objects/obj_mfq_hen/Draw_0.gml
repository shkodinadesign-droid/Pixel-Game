// ===== ФЕРМА: КУРИЦА / ЦЫПЛЁНОК (DRAW), b94 — клевок: голова на 1 px вниз =====
var _x = round(x), _y = round(y) + bob, _xs = face;
if (kind == 0) {
    var _px = _x - 12 * _xs, _py = _y - 26;                         // спрайт 24x27, ноги (12,26)
    if (dip == 0) draw_sprite_ext(spr_mfq_hen, 0, _px, _py, _xs, 1, 0, c_white, 1);
    else {
        draw_sprite_part_ext(spr_mfq_hen, 0, 0, 12, 24, 15, _px, _py + 12, _xs, 1, c_white, 1);
        draw_sprite_part_ext(spr_mfq_hen, 0, 0, 0, 11, 12, _px, _py, _xs, 1, c_white, 1);
        draw_sprite_part_ext(spr_mfq_hen, 0, 11, 0, 13, 12, _x + _xs * (11 - 12), _py + 1, _xs, 1, c_white, 1);
    }
} else {
    var _L = (part == 0) ? 0 : 12, _T = (part == 0) ? 0 : 2, _w = (part == 0) ? 12 : 13, _h = (part == 0) ? 13 : 12;
    draw_sprite_part_ext(spr_mfq_chicks, 0, _L, _T, _w, _h, _x - 6 * _xs, _y - (_h - 1) + dip, _xs, 1, c_white, 1);
}
