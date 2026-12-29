// rm_trial_2_ice • obj_trial2_ice • Draw End • полный текст события
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// Цвет льда уже в PNG. Прежний затемняющий проход заменён отдельными источниками.

// Свечение самоцветов
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_it2_gem_360_44, 0, 360, 44, 1, 1, 0, c_white, 1); // I179 Блик самоцвета
draw_sprite_ext(spr_it2_gem_607_45, 0, 607, 45, 1, 1, 0, c_white, 1); // I180 Блик самоцвета
draw_sprite_ext(spr_it2_gem_210_221, 0, 210, 221, 1, 1, 0, c_white, 1); // I181 Блик самоцвета
draw_sprite_ext(spr_it2_gem_210_359, 0, 210, 359, 1, 1, 0, c_white, 1); // I182 Блик самоцвета
draw_sprite_ext(spr_it2_gem_750_221, 0, 750, 221, 1, 1, 0, c_white, 1); // I183 Блик самоцвета
draw_sprite_ext(spr_it2_gem_750_359, 0, 750, 359, 1, 1, 0, c_white, 1); // I184 Блик самоцвета
draw_sprite_ext(spr_it2_gem_434_501, 0, 434, 501, 1, 1, 0, c_white, 1); // I185 Блик самоцвета
draw_sprite_ext(spr_it2_gem_526_501, 0, 526, 501, 1, 1, 0, c_white, 1); // I186 Блик самоцвета
draw_sprite_ext(spr_it2_gem_360_165, 0, 360, 165, 1, 1, 0, c_white, 1); // I187 Блик самоцвета

// Свет фонарей и свечей
draw_sprite_ext(spr_it2_lamp_light_55, 0, 55, 291, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 13))); // I188 Огонёк фонаря
draw_sprite_ext(spr_it2_lamp_light_155, 0, 155, 134, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 7))); // I189 Огонёк фонаря
draw_sprite_ext(spr_it2_lamp_light_820, 0, 820, 234, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 8))); // I190 Огонёк фонаря
draw_sprite_ext(spr_it2_lamp_light_865, 0, 865, 145, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 9))); // I191 Огонёк фонаря
draw_sprite_ext(spr_it2_lamp_light_447, 0, 447, 126, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 10))); // I192 Огонёк фонаря
draw_sprite_ext(spr_it2_lamp_light_516, 0, 516, 103, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 11))); // I193 Огонёк фонаря
draw_sprite_ext(spr_it2_candle_180, 0, 180, 506, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 12))); // I194 Пламя и искры
draw_sprite_ext(spr_it2_candle_800, 0, 800, 514, 1, 1, 0, c_white, (0.96 + 0.04 * cos((flick - 12) / 13))); // I195 Пламя и искры

// Свет льда и полумесяцев
draw_sprite_ext(spr_it2_light_194, 0, 194, 297, 1, 1, 0, c_white, 1); // I196 Холодное сияние
draw_sprite_ext(spr_it2_light_767, 0, 767, 297, 1, 1, 0, c_white, 1); // I197 Холодное сияние
draw_sprite_ext(spr_it2_light_708, 0, 708, 158, 1, 1, 0, c_white, 1); // I198 Холодное сияние
draw_sprite_ext(spr_it2_light_251, 0, 251, 155, 1, 1, 0, c_white, 1); // I199 Холодное сияние
draw_sprite_ext(spr_it2_light_417, 0, 417, 121, 1, 1, 0, c_white, 1); // I200 Холодное сияние
draw_sprite_ext(spr_it2_light_285, 0, 285, 66, 1, 1, 0, c_white, 1); // I201 Холодное сияние
draw_sprite_ext(spr_it2_light_122, 0, 122, 484, 1, 1, 0, c_white, 1); // I202 Холодное сияние
draw_sprite_ext(spr_it2_light_42, 0, 42, 484, 1, 1, 0, c_white, 1); // I203 Холодное сияние
draw_sprite_ext(spr_it2_light_847, 0, 847, 492, 1, 1, 0, c_white, 1); // I204 Холодное сияние
draw_sprite_ext(spr_it2_light_927, 0, 927, 490, 1, 1, 0, c_white, 1); // I205 Холодное сияние
draw_sprite_ext(spr_it2_light_701, 0, 701, 235, 1, 1, 0, c_white, 1); // I206 Холодное сияние
draw_sprite_ext(spr_it2_light_242, 0, 242, 464, 1, 1, 0, c_white, 1); // I207 Холодное сияние
draw_sprite_ext(spr_it2_light_479, 0, 479, 80, 1, 1, 0, c_white, 1); // I208 Холодное сияние
draw_sprite_ext(spr_it2_light_659, 0, 659, 133, 1, 1, 0, c_white, 1); // I209 Холодное сияние
draw_sprite_ext(spr_it2_moon_light_436, 0, 436, 460, 1, 1, 0, c_white, 1); // I210 Свет полумесяца
draw_sprite_ext(spr_it2_moon_light_524, 0, 524, 460, 1, 1, 0, c_white, 1); // I211 Свет полумесяца

// Ледяная пыль
draw_sprite_ext(spr_it2_dust_194, 0, 194, 280, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 36))); // I212 Ледяная пыль
draw_sprite_ext(spr_it2_dust_766, 0, 766, 283, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 37))); // I213 Ледяная пыль
draw_sprite_ext(spr_it2_dust_111, 0, 111, 465, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 38))); // I214 Ледяная пыль
draw_sprite_ext(spr_it2_dust_837, 0, 837, 469, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 39))); // I215 Ледяная пыль
draw_sprite_ext(spr_it2_dust_717, 0, 717, 211, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 40))); // I216 Ледяная пыль
draw_sprite_ext(spr_it2_dust_240, 0, 240, 480, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 41))); // I217 Ледяная пыль
draw_sprite_ext(spr_it2_dust_714, 0, 714, 479, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 42))); // I218 Ледяная пыль
draw_sprite_ext(spr_it2_dust_163, 0, 163, 502, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 43))); // I219 Ледяная пыль
draw_sprite_ext(spr_it2_dust_216, 0, 216, 113, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 44))); // I220 Ледяная пыль
draw_sprite_ext(spr_it2_dust_430, 0, 430, 161, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 28))); // I221 Ледяная пыль
draw_sprite_ext(spr_it2_dust_524, 0, 524, 166, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 29))); // I222 Ледяная пыль
draw_sprite_ext(spr_it2_dust_114, 0, 114, 404, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 30))); // I223 Ледяная пыль
draw_sprite_ext(spr_it2_dust_894, 0, 894, 404, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 31))); // I224 Ледяная пыль
draw_sprite_ext(spr_it2_dust_95, 0, 95, 444, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 32))); // I225 Ледяная пыль
draw_sprite_ext(spr_it2_dust_850, 0, 850, 416, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 33))); // I226 Ледяная пыль
draw_sprite_ext(spr_it2_dust_888, 0, 888, 388, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 34))); // I227 Ледяная пыль
draw_sprite_ext(spr_it2_dust_44, 0, 44, 504, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 35))); // I228 Ледяная пыль

// Ореолы и лучи
draw_sprite_ext(spr_it2_portal_halo, 0, 608, 75, 1, 1, 0, c_white, 1); // I230 Ореол арки
draw_sprite_ext(spr_it2_hint_halo, 0, 364, 79, 1, 1, 0, c_white, 1); // I231 Ореол образца
draw_sprite_ext(spr_it2_ray_414, 0, 414, 0, 1, 1, 0, c_white, 1); // I232 Луч из свода
draw_sprite_ext(spr_it2_ray_424, 0, 424, 1, 1, 1, 0, c_white, 1); // I233 Луч из свода
draw_sprite_ext(spr_it2_ray_436, 0, 436, 0, 1, 1, 0, c_white, 1); // I234 Луч из свода
draw_sprite_ext(spr_it2_ray_400, 0, 400, 0, 1, 1, 0, c_white, 1); // I235 Луч из свода
draw_sprite_ext(spr_it2_ray_691, 0, 691, 0, 1, 1, 0, c_white, 1); // I236 Луч из свода
draw_sprite_ext(spr_it2_ray_703, 0, 703, 0, 1, 1, 0, c_white, 1); // I237 Луч из свода
draw_sprite_ext(spr_it2_ray_685, 0, 685, 0, 1, 1, 0, c_white, 1); // I238 Луч из свода
draw_sprite_ext(spr_it2_ray_542, 0, 542, 0, 1, 1, 0, c_white, 1); // I239 Луч из свода
draw_sprite_ext(spr_it2_ray_189, 0, 189, 0, 1, 1, 0, c_white, 1); // I240 Луч из свода
draw_sprite_ext(spr_it2_ray_853, 0, 853, 0, 1, 1, 0, c_white, 1); // I241 Луч из свода

// Искры над залом
draw_sprite_ext(spr_it2_seal_motes, 0, 360, 296, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 32))); // I242 Искры рун
draw_sprite_ext(spr_it2_mist, 0, 487, 222, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 33))); // I243 Серебристый след
draw_sprite_ext(spr_it2_stars, 0, 78, 30, 1, 1, 0, c_white, 1); // I244 Грани звёзд
draw_sprite_ext(spr_it2_floor_dust, 0, 223, 178, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 35))); // I245 Снежная пыль

// Виньетка
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_it2_vignette, 0, 0, 0, 1, 1, 0, c_white, 1); // I246 Виньетка
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// Освещение прохода только после открытия. Смена кадра и логика двери остаются у контроллера.
if (T2.door_open) {
    gpu_set_blendmode(bm_add);
    draw_circle_colour(DOOR_X, DOOR_Y - 50, 60, make_color_rgb(28, 37, 60), c_black, false);
    gpu_set_blendmode(bm_normal);
}
draw_set_color(c_white);
draw_set_alpha(1);
// Исходная обратная связь поверх света. I177–I178 зависят от позиции плит.
// решение: линии рисунка вспыхивают
if (solve_t >= 0 && solve_t < 999) {
    var _a = (solve_t < 30) ? solve_t / 30 : max(0, 1 - (solve_t - 30) / 50);
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_trial2_pattern_master, 0, CX, CY, 1, 1, 0, make_color_rgb(120, 170, 255), _a);
    draw_sprite_ext(spr_trial2_pattern_master, 0, HX + 8, HY + 8, 1, 1, 0, make_color_rgb(120, 170, 255), _a * 0.7);
    gpu_set_blendmode(bm_normal);
}

// плиты на своём месте — мягкое голубое свечение (видно, что узор собирается)
if (!T2.solved) {
    var _g = TRIAL2_GOAL;
    gpu_set_blendmode(bm_add);
    for (var i = 0; i < 9; i++) {
        if (T2.board[i] == 0 || T2.board[i] != _g[i]) continue;
        if (!is_undefined(anim) && anim.id == T2.board[i]) continue;          // ещё едет
        draw_sprite_ext(spr_trial2_ice_tiles, T2.board[i] - 1, cell_x(i), cell_y(i), 1, 1, 0, make_color_rgb(70, 110, 170), 0.35 + 0.1 * sin(flick / 20 + i));
    }
    gpu_set_blendmode(bm_normal);
}
// подсказка [H]: нужная плита мигает
if (mode == "puzzle" && hint_t > 0 && hint_cell >= 0 && is_undefined(anim) && ((hint_t div 10) mod 2 == 0)) {
    draw_set_alpha(0.45); draw_set_color(make_color_rgb(255, 240, 170));
    draw_rectangle(cell_x(hint_cell) + 1, cell_y(hint_cell) + 1, cell_x(hint_cell) + 30, cell_y(hint_cell) + 30, false);
    draw_set_alpha(1);
}
// режим головоломки: допустимые клетки (рядом с пустотой) и курсор
if (mode == "puzzle") {
    var _e = board_index_of(0);
    var _sh = (bad_t > 0) ? ((bad_t mod 4 < 2) ? -1 : 1) : 0;
    for (var i = 0; i < 9; i++) if (i != _e && adjacent(i, _e)) {
        draw_set_alpha(0.35 + 0.15 * sin(flick / 10)); draw_set_color(make_color_rgb(160, 220, 255));
        draw_rectangle(cell_x(i) + 2, cell_y(i) + 2, cell_x(i) + 29, cell_y(i) + 29, true);
    }
    draw_set_alpha(1);
    var _ok = (cur != _e && adjacent(cur, _e));
    draw_set_color(_ok ? make_color_rgb(255, 236, 140) : ((bad_t > 0) ? make_color_rgb(230, 110, 100) : make_color_rgb(240, 240, 250)));
    var _x1 = cell_x(cur) + _sh, _y1 = cell_y(cur);
    draw_rectangle(_x1, _y1, _x1 + 31, _y1 + 31, true);
    draw_rectangle(_x1 - 1, _y1 - 1, _x1 + 32, _y1 + 32, true);
    if (bad_t > 0) { draw_set_color(make_color_rgb(230, 110, 100)); draw_rectangle(BX + _sh, BY, BX + 127 + _sh, BY + 127, true); }
}
// «+ ключ»
if (float_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, float_t / 30));
    var _y = cell_y(4) - 6 - (100 - float_t) * 0.25;
    draw_set_color(make_color_rgb(20, 24, 40)); text_draw(cell_x(4) + 17, _y + 1, float_txt);
    draw_set_color(make_color_rgb(236, 240, 252)); text_draw(cell_x(4) + 16, _y, float_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top);
}
// искры и снежинки
for (var i = 0; i < array_length(parts); i++) { var p = parts[i]; draw_set_color(p.c); draw_rectangle(p.x, p.y, p.x + 1, p.y + 1, false); }
draw_set_color(c_white);
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
