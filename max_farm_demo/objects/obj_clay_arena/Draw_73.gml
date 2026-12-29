// obj_clay_arena · Draw End · страж, свет, опасности, подсказки
// Мировые координаты 960 × 1080. Камера, Макс и столкновения остаются в проекте.
var _cg_m = max_side;
var _cg_have = instance_exists(_cg_m);
var _cg_lit = _cg_have && global.has_lantern && !global.lantern_away;
var _cg_lx = 0, _cg_ly = 0;
if (_cg_lit) {
    _cg_lx = round(cave_lantern_x(_cg_m));
    _cg_ly = round(cave_lantern_y(_cg_m));
}
draw_set_color(c_white);
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);

// Глиняный страж
var _sh = max(0, g_shake);
var _cg_gx = gx + random_range(-_sh, _sh);
var _cg_gy = F + random_range(-_sh, _sh);
cave_draw_clay(_cg_gx, _cg_gy - gr, gr, g_ang, g_eye, g_arm, g_arm_up, g_mood); // C196
var _cg_pose = g_eye >= 1 && g_arm >= 0.6 && g_arm_up <= 0.02 && g_mood != "calm" && g_mood != "shy";

// Свет фонарей
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_lamp_light_814, 0, 814, 262, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 1)); // C197 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_596, 0, 596, 214, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 2)); // C198 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_329, 0, 329, 104, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 3)); // C199 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_367, 0, 367, 215, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 4)); // C200 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_114, 0, 114, 389, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 5)); // C201 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_888, 0, 888, 480, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 6)); // C202 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_344, 0, 344, 726, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 0)); // C203 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_250, 0, 250, 797, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 1)); // C204 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_294, 0, 294, 692, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 2)); // C205 Свет фонаря
draw_sprite_ext(spr_cga_lamp_light_676, 0, 676, 709, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 3)); // C206 Свет фонаря

// Свечение и искры
draw_sprite_ext(spr_cga_light_147, 0, 147, 944, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 4)); // C207 Свет · левая жаровня
draw_sprite_ext(spr_cga_light_799, 0, 799, 945, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 5)); // C208 Свет · правая жаровня
draw_sprite_ext(spr_cga_light_880, 0, 880, 996, 1, 1, 0, c_white, 1); // C209 Свет · большой кристалл
draw_sprite_ext(spr_cga_light_721, 0, 721, 1006, 1, 1, 0, c_white, 1); // C210 Свет · голубые грибы
draw_sprite_ext(spr_cga_light_760, 0, 760, 1006, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 1)); // C211 Свет · свечи справа
draw_sprite_ext(spr_cga_light_109, 0, 109, 1001, 1, 1, 0, c_white, 1); // C212 Свет · янтарь
draw_sprite_ext(spr_cga_light_227, 0, 227, 1006, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 3)); // C213 Свет · свечи слева
if (_cg_lit) draw_sprite_ext(spr_cga_light_285, 0, _cg_lx, _cg_ly, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 9)); // C214 Свет · фонарь Макс
draw_sprite_ext(spr_cga_light_86, 0, 86, 518, 1, 1, 0, c_white, 1); // C215 Свет · аметист слева
draw_sprite_ext(spr_cga_light_158, 0, 158, 526, 1, 1, 0, c_white, 1); // C216 Свет · грибы шахты
draw_sprite_ext(spr_cga_light_713, 0, 713, 524, 1, 1, 0, c_white, 1); // C217 Свет · аметист справа
draw_sprite_ext(spr_cga_light_666, 0, 666, 526, 1, 1, 0, c_white, 1); // C218 Свет · грибы у лаза
draw_sprite_ext(spr_cga_light_387, 0, 387, 522, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 2)); // C219 Свет · свечи шахты
draw_sprite_ext(spr_cga_flame_147, 0, 147, 940, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 3)); // C220 Искры над огнём
draw_sprite_ext(spr_cga_flame_800, 0, 800, 940, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 4)); // C221 Искры над огнём
// b102: угольки — поднимаются над жаровнями, покачиваются и гаснут (позиция от flick, без состояния)
gpu_set_blendmode(bm_add);
for (var _fb = 0; _fb < 2; _fb++) {
    var _bx = (_fb == 0) ? 147 : 800;
    for (var _ei = 0; _ei < 9; _ei++) {
        var _u = frac(flick * (0.006 + 0.0015 * (_ei mod 3)) + _ei * 0.131 + _fb * 0.37);
        var _ex = round(_bx + ((_ei * 7) mod 13) - 6 + sin(flick * 0.04 + _ei * 2.1) * 3 * _u);
        var _ey = round(946 - _u * 70);
        draw_set_alpha((1 - _u) * 0.9);
        draw_set_color((_u < 0.4) ? make_color_rgb(255, 214, 110) : make_color_rgb(255, 130, 50));
        draw_point(_ex, _ey);
        if (_u < 0.25) draw_point(_ex, _ey + 1);
    }
}
gpu_set_blendmode(bm_normal); draw_set_alpha(1); draw_set_color(c_white);
if (_cg_pose) draw_sprite_ext(spr_cga_eyes, 0, round(_cg_gx) + 7, round(_cg_gy) - 60, 1, 1, 0, c_white, 1); // C222 Свет в глазах
if (_cg_pose) draw_sprite_ext(spr_cga_chest, 0, round(_cg_gx) + 7, round(_cg_gy) - 35, 1, 1, 0, c_white, 1); // C223 Спираль на груди
draw_sprite_ext(spr_cga_sprites, 0, 103, 220, 1, 1, 0, c_white, 1); // C224 Холодные огоньки

// Виньетка
gpu_set_blendmode_ext(bm_zero, bm_src_colour);
draw_sprite_ext(spr_cga_mask_shaft, 0, 0, 0, 1, 1, 0, c_white, 1); // C225 Маска шахты
draw_sprite_ext(spr_cga_mask_hall, 0, 0, 540, 1, 1, 0, c_white, 1); // C226 Маска арены

// Холод у выхода
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_exit_glow, 0, 937, 77, 1, 1, 0, c_white, (state == "done" ? 1 : 0.97 + 0.03 * cos(flick / 28))); // C227 Свет из ледяного зала
gpu_set_blendmode(bm_normal);
draw_set_color(c_white);
draw_set_alpha(1);

// Свет открывшегося проёма. Переключение по исходному состоянию арены.
if (state == "done") {
    gpu_set_blendmode(bm_add);
    draw_circle_colour(944, SUMMIT - 30, 90, make_color_rgb(70, 80, 110), c_black, false);
    gpu_set_blendmode(bm_normal);
}
draw_set_color(c_white);
draw_set_alpha(1);
// Сохраняем исходную отрисовку всего боя поверх оформления.
for (var i = 0; i < array_length(rocks); i++) {
    var r = rocks[i];
    if (r.st != "fall" && r.st != "crumble") continue;
    var _x1 = r.x - ROCK_W / 2, _a = (r.st == "crumble") ? 1 - r.t / 18 : 1;
    draw_set_alpha(_a);
    draw_sprite_stretched_ext(spr_cave_rock, 0, _x1 - 4, r.y - 4, ROCK_W + 8, ROCK_H + 6, c_white, _a);
    if (r.st == "crumble") { draw_set_color(make_color_rgb(60, 40, 56)); draw_line(_x1 + 10, r.y + 6, _x1 + 26, r.y + ROCK_H); draw_line(_x1 + 36, r.y + 4, _x1 + 30, r.y + ROCK_H); }
    draw_set_alpha(1);
}
if (clay_y < F) {
    draw_set_color(make_color_rgb(132, 88, 62));
    for (var _x = 0; _x < room_width; _x += 8) draw_rectangle(_x, clay_y + sin(_x / 23 + flick / 18) * 2, _x + 7, F, false);
    draw_set_color(make_color_rgb(110, 72, 52));
    for (var k = 0; k < 6; k++) { var _bx = (k * 157 + flick * 0.7) mod room_width; draw_circle(_bx, clay_y + 10 + (k mod 3) * 14, 2 + (flick div 10 + k) mod 2, false); }
}
draw_set_color(c_white);

// предупреждения камней: тень на земле + струйка крошки с потолка
for (var i = 0; i < array_length(rocks); i++) {
    var r = rocks[i];
    if (r.st != "warn" && r.st != "fall") continue;
    var _k = (r.st == "warn") ? r.t / r.warn : 1;
    draw_set_color(c_black); draw_set_alpha(0.25 + 0.4 * _k);
    var _hw = ROCK_W * (0.3 + 0.25 * _k);
    draw_ellipse(r.x - _hw, r.gy - 5, r.x + _hw, r.gy + 3, false);
    if (r.st == "warn") {
        draw_set_color(make_color_rgb(210, 190, 170)); draw_set_alpha(0.8);
        for (var k = 0; k < 8; k++) {
            var _py = ARENA_TOP + ((flick * 5 + k * 47) mod max(1, r.gy - ARENA_TOP - 6));
            draw_point(r.x - 4 + (k mod 3) * 4, _py);
        }
    }
}
draw_set_alpha(1);

// раскрутка шара: дуги движения; оглушён — звёздочки
if (state == "p1") {
    if (sub == "spin") {
        draw_set_color(c_white); draw_set_alpha(0.55);
        for (var k = 0; k < 3; k++) {
            var _a = flick * 18 * -dir + k * 120;
            draw_line(gx + lengthdir_x(gr + 6, _a), F - gr + lengthdir_y(gr + 6, _a), gx + lengthdir_x(gr + 6, _a + 35), F - gr + lengthdir_y(gr + 6, _a + 35));
        }
        draw_set_alpha(1);
    } else if (sub == "stun") {
        draw_set_color(make_color_rgb(255, 230, 120));
        for (var k = 0; k < 3; k++) { var _a = flick * 6 + k * 120; draw_circle(gx + lengthdir_x(16, _a), F - gr * 2 - 8 + lengthdir_y(5, _a), 2, false); }
    }
}
// кромка глины видна всегда
if (clay_y < F) {
    draw_set_color(make_color_rgb(220, 170, 120)); draw_set_alpha(0.6);
    for (var _x = 0; _x < room_width; _x += 8) draw_rectangle(_x, clay_y + sin(_x / 23 + flick / 18) * 2, _x + 7, clay_y + sin(_x / 23 + flick / 18) * 2, false);
    draw_set_alpha(1);
}
// частицы
for (var i = 0; i < array_length(parts); i++) { var p = parts[i]; draw_set_color(p.c); draw_rectangle(p.x, p.y, p.x + 1, p.y + 1, false); }
draw_set_color(c_white);
cave_fx_draw();
gpu_set_blendmode(bm_normal);
draw_set_color(c_white);
draw_set_alpha(1);
