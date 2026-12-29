// b98: в Роще свет и сумрак рисует obj_mfqwood_decor — здесь только живые светлячки
// ВСТАВКА в начало существующего Draw End. Штатный код ниже оставить без изменений.
// С новыми слоями сохраняем штатных подвижных светлячков и пропускаем второй сумрак.
// b99: та же ветка — и для боевой тропы с obj_mpb_decor (свет и сумрак рисует контроллер)
if ((room == rm_mystic_forest && instance_exists(obj_mfqwood_decor)) ||
    (room == rm_magic_path && instance_exists(obj_mpb_decor))) {
    var _mf_cam = view_camera[0];
    var _mf_x = camera_get_view_x(_mf_cam), _mf_y = camera_get_view_y(_mf_cam);
    var _mf_w = camera_get_view_width(_mf_cam), _mf_h = camera_get_view_height(_mf_cam);
    gpu_set_blendmode(bm_add);
    for (var i = 0; i < array_length(fireflies); i++) {
        var f = fireflies[i];
        if (f.x < _mf_x - 10 || f.x > _mf_x + _mf_w + 10 || f.y < _mf_y - 10 || f.y > _mf_y + _mf_h + 10) continue;
        var _tw = 0.5 + 0.5 * sin(f.ph / 22 + i);
        var _col = (f.c == 1) ? make_color_rgb(200, 150, 255) : make_color_rgb(210, 255, 140);
        draw_set_color(_col);
        draw_set_alpha(0.18 * _tw); draw_circle(f.x, f.y, 6, false);
        draw_set_alpha(0.9 * _tw);  draw_rectangle(floor(f.x), floor(f.y), floor(f.x) + 1, floor(f.y) + 1, false);
    }
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1); draw_set_color(c_white);
    
    exit;
}

// ===== ТАЙНЫЙ ЛЕС / ЛЕС МАГИИ (DRAW END): лёгкий сумрак, свечение, светлячки =====
var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam), _cy = camera_get_view_y(_cam);
var _cw = camera_get_view_width(_cam), _ch = camera_get_view_height(_cam);
// сумрак (лёгкий, холодный — трава остаётся зелёной)
// с b67 большая тропа леса магии (dark) в стиле Рощи — сумрак как в Роще, чуть гуще
if (dark) { draw_set_color(make_color_rgb(20, 24, 40)); draw_set_alpha(0.26); }
else      { draw_set_color(make_color_rgb(20, 24, 40)); draw_set_alpha(0.22); }
draw_rectangle(_cx, _cy, _cx + _cw, _cy + _ch, false);
// виньетка
draw_set_color(make_color_rgb(10, 4, 20));
for (var k = 0; k < 16; k++) {
    var _e = (16 - k) * 6; draw_set_alpha(0.03);
    draw_rectangle(_cx, _cy, _cx + _cw, _cy + _e, false); draw_rectangle(_cx, _cy + _ch - _e, _cx + _cw, _cy + _ch, false);
    draw_rectangle(_cx, _cy, _cx + _e, _cy + _ch, false); draw_rectangle(_cx + _cw - _e, _cy, _cx + _cw, _cy + _ch, false);
}
gpu_set_blendmode(bm_add);
// фиолетовое свечение у земли
for (var i = 0; i < array_length(glows); i++) {
    var g = glows[i];
    if (g.x < _cx - 80 || g.x > _cx + _cw + 80 || g.y < _cy - 80 || g.y > _cy + _ch + 80) continue;
    var _p = 0.75 + 0.25 * sin(current_time / 900 + g.ph);
    draw_set_color(dark ? make_color_rgb(130, 50, 200) : make_color_rgb(120, 50, 170));
    for (var k = 0; k < 3; k++) { draw_set_alpha((dark ? 0.08 : 0.06) * _p); draw_circle(g.x, g.y, g.r * (0.5 + k * 0.35), false); }
}
if (dark) {
    // огоньки на деревьях: жёлто-зелёные плоды, бирюзовые грибы, золотые цветы
    for (var i = 0; i < array_length(tree_glows); i++) {
        var g = tree_glows[i];
        if (g.x < _cx - 40 || g.x > _cx + _cw + 40 || g.y < _cy - 40 || g.y > _cy + _ch + 40) continue;
        var _p = 0.7 + 0.3 * sin(current_time / 700 + g.ph);
        draw_set_color((g.c == 1) ? make_color_rgb(80, 230, 210) : ((g.c == 2) ? make_color_rgb(250, 230, 120) : make_color_rgb(190, 250, 90)));
        draw_set_alpha(0.10 * _p); draw_circle(g.x, g.y, 16, false);
        draw_set_alpha(0.16 * _p); draw_circle(g.x, g.y, 8, false);
    }
    // мягкий свет вокруг Макс — чтобы в темноте её было видно
    if (instance_exists(obj_max)) {
        var _mx = max_fx(), _my = max_fy() - 20;
        draw_set_color(make_color_rgb(255, 220, 170));
        for (var k = 0; k < 3; k++) { draw_set_alpha(0.035); draw_circle(_mx, _my, 40 + k * 22, false); }
    }
}
// светлячки: точка + мягкий ореол, мерцают
for (var i = 0; i < array_length(fireflies); i++) {
    var f = fireflies[i];
    if (f.x < _cx - 10 || f.x > _cx + _cw + 10 || f.y < _cy - 10 || f.y > _cy + _ch + 10) continue;
    var _tw = 0.5 + 0.5 * sin(f.ph / 22 + i);
    var _col = (f.c == 1) ? make_color_rgb(200, 150, 255) : make_color_rgb(210, 255, 140);
    draw_set_color(_col);
    draw_set_alpha(0.18 * _tw); draw_circle(f.x, f.y, 6, false);
    draw_set_alpha(0.9 * _tw);  draw_rectangle(floor(f.x), floor(f.y), floor(f.x) + 1, floor(f.y) + 1, false);
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1); draw_set_color(c_white);
