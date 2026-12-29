// Только оформление rm_trial3_tish. Координаты мира в натуральном масштабе.
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
var _kt_cam = view_camera[0];
var _kt_min = (_kt_cam >= 0) ? floor(camera_get_view_x(_kt_cam)) - 1 : 0;
var _kt_max = (_kt_cam >= 0) ? _kt_min + ceil(camera_get_view_width(_kt_cam)) + 2 : room_width;
var _m = max_side;
var _rn = trial3_rescue_n();
var _kt_hang = T3.theft_done && T3.tish_outcome == "pending" && scene != "pull";
var _kt_lit = false, _kt_x = 0, _kt_y = 0, _kt_dir = 0;
if (lamp_mode == "max" && instance_exists(_m) && global.has_lantern && !global.lantern_away) {
    _kt_lit = true;
    _kt_x = round(cave_lantern_x(_m));
    _kt_y = round(cave_lantern_y(_m));
    _kt_dir = _m.facing;
} else if (lamp_mode == "tish") {
    _kt_lit = true;
    _kt_x = round(tish_x + tish_face * 7);
    _kt_y = round(tish_fy - 12);
} else if (lamp_mode == "fly" || lamp_mode == "ground") {
    _kt_lit = true;
    _kt_x = round(lamp_x);
    _kt_y = round(lamp_y - 6);
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// Свет у верёвки
gpu_set_blendmode(bm_add);
if (_kt_lit) draw_sprite_ext(spr_kt_lantern, 0, _kt_x, _kt_y, 1, 1, 0, c_white, (0.97 + 0.03 * cos(flick / 9))); // K325 Свет фонарика
if (_rn == 0) draw_sprite_ext(spr_kt_coil_light, 0, 1480, 453, 1, 1, 0, c_white, 1); // K326 Отсвет на верёвке
gpu_set_blendmode(bm_normal);
if (_kt_min < 1587 && _kt_max > 1554) draw_sprite_ext(spr_kt_root, 0, 1560, 478, 1, 1, 0, c_white, 1); // K327 Корень над обрывом
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// K328. Только один Тиш. После загрузки первый кадр уже соответствует результату.
if (!(T3.theft_done && T3.tish_outcome == "left")) {
    if (_kt_hang) {
        var _kt_fr = (tish_frame == 5 || tish_frame == 6) ? tish_frame : 5 + ((tish_anim div 24) mod 2);
        tish_draw(HANG_X + sin(tish_anim / 40) * 1.5, HANG_Y, _kt_fr, -1);
    } else {
        var _kt_idle = (T3.tish_outcome == "rescued" && scene != "pull");
        tish_draw(tish_x, tish_fy, _kt_idle ? 7 : tish_frame, _kt_idle ? -1 : tish_face);
    }
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// Тиш у обрыва
if (_kt_hang) draw_sprite_ext(spr_kt_grip, 0, 1581, 497, 1, 1, 0, c_white, 1); // K329 Ветка у лапки
gpu_set_blendmode(bm_add);
if (_kt_hang) draw_sprite_ext(spr_kt_paw, 0, 1583, 496, 1, 1, 0, c_white, 1); // K330 Блик у лапки
if (_kt_min < 1625 && _kt_max > 1534) draw_sprite_ext(spr_kt_rim, 0, 1594, 493, 1, 1, 0, c_white, 1); // K331 Звёзды у края
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// фонарь не у Макс — в лапах у Тиша, в полёте, на полу
if (lamp_mode == "tish") trial3_lantern_draw(tish_x + tish_face * 7, tish_fy - 6, flick);
else if (lamp_mode == "fly" || lamp_mode == "ground") trial3_lantern_draw(lamp_x, lamp_y, flick);
// верёвка у Макс (взята, ещё не закреплена) — моток на плече
if (instance_exists(_m) && (T3.rescue_step == "rope_taken" || T3.rescue_step == "box_placed")) {
    draw_set_color(make_color_rgb(196, 168, 110));
    draw_ellipse(_m.x + SIDE_BW * 0.5 - _m.facing * 4 - 5, _m.y + 12, _m.x + SIDE_BW * 0.5 - _m.facing * 4 + 5, _m.y + 22, true);
    draw_set_color(c_white);
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// Огни фонарей
gpu_set_blendmode(bm_add);
if (_kt_min < 167 && _kt_max > 0) draw_sprite_ext(spr_kt_lamp_light_63, 0, 63, 293, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K332 Тёплый огонь
if (_kt_min < 352 && _kt_max > 219) draw_sprite_ext(spr_kt_lamp_light_285, 0, 285, 216, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K333 Тёплый огонь
if (_kt_min < 604 && _kt_max > 449) draw_sprite_ext(spr_kt_lamp_light_526, 0, 526, 290, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K334 Тёплый огонь
if (_kt_min < 947 && _kt_max > 808) draw_sprite_ext(spr_kt_lamp_light_877, 0, 877, 235, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K335 Тёплый огонь
if (_kt_min < 1165 && _kt_max > 988) draw_sprite_ext(spr_kt_lamp_light_1076, 0, 1076, 302, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K336 Тёплый огонь
if (_kt_min < 1361 && _kt_max > 1178) draw_sprite_ext(spr_kt_lamp_light_1269, 0, 1269, 277, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K337 Тёплый огонь
if (_kt_min < 1387 && _kt_max > 1256) draw_sprite_ext(spr_kt_lamp_light_1321, 0, 1321, 220, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K338 Тёплый огонь
if (_kt_min < 2054 && _kt_max > 1891) draw_sprite_ext(spr_kt_lamp_light_1972, 0, 1972, 237, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K339 Тёплый огонь
if (_kt_min < 2139 && _kt_max > 1946) draw_sprite_ext(spr_kt_lamp_light_2042, 0, 2042, 302, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K340 Тёплый огонь
if (_kt_min < 2276 && _kt_max > 2147) draw_sprite_ext(spr_kt_lamp_light_2211, 0, 2211, 265, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K341 Тёплый огонь
if (_kt_min < 2500 && _kt_max > 2341) draw_sprite_ext(spr_kt_lamp_light_2420, 0, 2420, 225, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K342 Тёплый огонь
if (_kt_min < 807 && _kt_max > 80) draw_sprite_ext(spr_kt_canopy_1, 0, 80, 115, 1, 1, 0, c_white, 1); // K343 Сияние свода · 1
if (_kt_min < 1808 && _kt_max > 973) draw_sprite_ext(spr_kt_canopy_2, 0, 973, 65, 1, 1, 0, c_white, 1); // K344 Сияние свода · 2
if (_kt_min < 2587 && _kt_max > 1808) draw_sprite_ext(spr_kt_canopy_3, 0, 1808, 65, 1, 1, 0, c_white, 1); // K345 Сияние свода · 3
if (_kt_min < 1880 && _kt_max > 1358) draw_sprite_ext(spr_kt_bloom, 0, 1358, 79, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 25))); // K346 Искры в кроне
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// Дополнительный эффект. Отключение не влияет на выбор, награды и длительность диалога.
var _kt_pulse = true;
if (_kt_pulse && scene == "rescued_talk" && T3.tish_outcome == "rescued") {
    if (!variable_instance_exists(id, "kt_bloom_start")) kt_bloom_start = flick;
    var _kt_t = clamp((flick - kt_bloom_start) / 100, 0, 1);
    var _kt_k = sin(_kt_t * pi);
    if (_kt_k > 0.001) {
        gpu_set_blendmode(bm_add);
        draw_sprite_ext(spr_kt_seal, 0, 1660, 216, 1, 1, 0, make_color_rgb(255,211,126), _kt_k * 0.62);
        draw_sprite_ext(spr_kt_bloom, 0, 1358, 79, 1, 1, 0, c_white, _kt_k);
        draw_sprite_ext(spr_kt_heart, 0, 1660, 244, 1, 1, 0, make_color_rgb(255,209,92), _kt_k * 0.62);
        gpu_set_blendmode(bm_normal);
        for (var _kf = 0; _kf < 3; _kf++) {
            var _kx1 = lerp(1450 + _kf * 170, 1435 + _kf * 43, _kt_t) + sin(_kt_t * 8 + _kf) * 18;
            var _ky1 = lerp(255 + _kf * 12, 411, _kt_t) - sin(_kt_t * pi) * 45;
            draw_sprite_ext(spr_kt_moth, 0, round(_kx1), round(_ky1), _kf == 0 ? 1 : -1, 1, 0, c_white, _kt_k);
        }
    }
}
// Тонировка в мировых координатах. Виньетка не накрывает подсказки и GUI.
gpu_set_blendmode(bm_normal);
draw_sprite(spr_kt_shade_0, 0, 0, 0);
draw_sprite(spr_kt_shade_1, 0, 864, 0);
draw_sprite(spr_kt_shade_2, 0, 1728, 0);
gpu_set_blendmode(bm_add);
draw_set_color(make_color_rgb(1,1,5));
draw_rectangle(0, 0, room_width, room_height, false);
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
cave_fx_draw();
if (hint_txt != "" && is_undefined(choice) && !global.control_locked) draw_hint(hint_txt, hint_x, FLOOR_Y - 52, true);
if (float_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, float_t / 30));
    var _fy = FLOOR_Y - 60 - (80 - float_t) * 0.3;
    draw_set_color(c_black); text_draw(ROPE_X + 1, _fy + 1, float_txt);
    draw_set_color(make_color_rgb(250, 238, 210)); text_draw(ROPE_X, _fy, float_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
}

gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
