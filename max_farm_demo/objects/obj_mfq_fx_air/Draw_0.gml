// ===== ФЕРМА: ЛЕТЯЩИЕ ЛИСТЬЯ, СВЕТ, ПЫЛИНКИ, ИСКОРКИ (DRAW), b94 =====
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
// фонари: жёлтое свечение вокруг стекла — днём мягкое, в сумерках и ночью ярче, чуть мерцает
var _dk = instance_exists(obj_day_controller) ? obj_day_controller.darkness : 0;
var _lk = 1 + 1.2 * clamp(_dk * 2, 0, 1);
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(lamps); i++) {
    var _fl = 1 + 0.08 * sin(t * 0.07 + i * 1.7) + 0.05 * sin(t * 0.29 + i);
    var _lx = lamps[i][0], _ly = lamps[i][1];
    draw_set_alpha(0.16 * _lk * _fl); draw_circle_color(_lx, _ly, 30, make_color_rgb(255, 200, 70), c_black, false);
    draw_set_alpha(0.30 * _lk * _fl); draw_circle_color(_lx, _ly, 13, make_color_rgb(255, 225, 110), c_black, false);
    draw_set_alpha(0.22 * _lk * _fl); draw_circle_color(_lx, _ly + 22, 16, make_color_rgb(255, 190, 60), c_black, false);   // пятно на земле под фонарём
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
if (!(!instance_exists(obj_day_controller) || (obj_day_controller.hour >= 6 && obj_day_controller.hour < 20))) exit;
var _warm = make_color_rgb(255, 226, 150);
// столбы света: трапеция от верха (вправо-вверх, гаснет) к пятну на земле; светлит (bm_add), дышит
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(beams); i++) {
    var _bx = beams[i][0], _by = beams[i][1], _a = 0.16 + 0.04 * sin(t * 0.012 + i * 2);
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex_color(_bx + 70 - 18, _by - 170, _warm, 0.02);
    draw_vertex_color(_bx + 70 + 18, _by - 170, _warm, 0.02);
    draw_vertex_color(_bx - 2, _by - 85, _warm, _a * 0.8);
    draw_vertex_color(_bx + 70 - 35 + 26, _by - 85, _warm, _a * 0.8);
    draw_vertex_color(_bx - 32, _by, _warm, _a);
    draw_vertex_color(_bx + 32, _by, _warm, _a);
    draw_primitive_end();
}
gpu_set_blendmode(bm_normal);
for (var i = 0; i < array_length(motes); i++) {
    var M = motes[i], _b = beams[M.b];
    var _cx = lerp(_b[0] + 70, _b[0], M.u), _hw = lerp(18, 32, M.u);
    var _mx = round(_cx + M.v * _hw), _my = round(lerp(_b[1] - 170, _b[1], M.u));
    var _tw = 0.5 + 0.5 * sin(t * 0.05 + M.ph);
    var _ma = (0.45 + 0.5 * _tw) * min(1, M.u * 4) * min(1, (1 - abs(M.v)) * 3);
    draw_set_alpha(_ma); draw_point_color(_mx, _my, make_color_rgb(255, 250, 220));
    if (_tw > 0.8) { draw_set_alpha(_ma * 0.45); draw_point_color(_mx + 1, _my, c_white); draw_point_color(_mx, _my + 1, c_white); }
}
// искорки
gpu_set_blendmode(bm_normal);
for (var i = 0; i < array_length(sparks); i++) {
    var _st = sparks[i][2];
    if (_st < 0) continue;
    var _k = sin(pi * _st / 40), _x = sparks[i][0], _y = sparks[i][1], _r = (_k > 0.6) ? 2 : 1;
    draw_set_alpha(0.9 * _k);
    draw_point_color(_x, _y, c_white);
    draw_line_color(_x - _r, _y, _x + _r + 1, _y, c_white, c_white);
    draw_line_color(_x, _y - _r, _x, _y + _r + 1, c_white, c_white);
}
draw_set_alpha(1);
