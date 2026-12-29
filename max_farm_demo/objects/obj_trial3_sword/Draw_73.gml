// obj_trial3_sword · Draw End. После Макс рисуем Хранителя и свет. Подсказки идут поверх света.
// X и Y заданы в комнате 960 × 540. Имена соответствуют gamemaker/resources.json.
var _sw_m = max_side;
var _sw_present = instance_exists(_sw_m);
var _sw_lit = _sw_present && global.has_lantern && !global.lantern_away;
var _sw_k = clamp(keeper_alpha, 0, 1);
var _sw_lx = 0, _sw_ly = 0;
if (_sw_lit) {
    _sw_lx = round(cave_lantern_x(_sw_m));
    _sw_ly = round(cave_lantern_y(_sw_m));
}
draw_set_color(c_white);
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);

// Хранитель
cave_draw_keeper(KEEPER_X, FLOOR_Y, keeper_alpha, cave_keeper_idle_frame()); // S102

// Передний план
draw_sprite_ext(spr_swc_fern_05, 0, -3, 549, 1, 1, 0, c_white, 1); // S105 Скалы и папоротник
draw_sprite_ext(spr_swc_fern_06, 0, 107, 557, -1, 1, 0, c_white, 1); // S106 Скалы и папоротник
draw_sprite_ext(spr_swc_fern_07, 0, 208, 568, 1, 1, 0, c_white, 1); // S107 Скалы и папоротник
draw_sprite_ext(spr_swc_fern_08, 0, 885, 570, 1, 1, 0, c_white, 1); // S108 Скалы и папоротник
draw_sprite_ext(spr_swc_fern_09, 0, 976, 560, -1, 1, 0, c_white, 1); // S109 Скалы и папоротник
draw_sprite_ext(spr_swc_jewel_02, 0, 45, 539, 1, 1, 0, c_white, 1); // S110 Аметист
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_front_45, 0, 0, 474, 1, 1, 0, c_white, 1); // S111 Отблеск аметиста
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_swc_jewel_03, 0, 145, 561, -1, 1, 0, c_white, 1); // S112 Аметист
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_front_145, 0, 100, 496, 1, 1, 0, c_white, 1); // S113 Отблеск аметиста
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_swc_jewel_04, 0, 911, 555, 1, 1, 0, c_white, 1); // S114 Аметист
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_front_911, 0, 865, 490, 1, 1, 0, c_white, 1); // S115 Отблеск аметиста
draw_sprite_ext(spr_swc_rim, 0, 38, 469, 1, 1, 0, c_white, 1); // S116 Кромка настила

// Огоньки
draw_sprite_ext(spr_swc_lantern_64, 0, 64, 315, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 2)); // S117 Свет подвесного фонаря
draw_sprite_ext(spr_swc_lantern_512, 0, 512, 205, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 3)); // S118 Свет подвесного фонаря
draw_sprite_ext(spr_swc_lantern_594, 0, 594, 257, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 4)); // S119 Свет подвесного фонаря
draw_sprite_ext(spr_swc_shine_232_388, 0, 232, 388, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 0)); // S120 Сияние · свечи
draw_sprite_ext(spr_swc_shine_254_455, 0, 254, 455, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 1)); // S121 Сияние · свечи
draw_sprite_ext(spr_swc_shine_829_456, 0, 829, 456, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 2)); // S122 Сияние · свечи
draw_sprite_ext(spr_swc_shine_167_452, 0, 167, 452, 1, 1, 0, c_white, 1); // S123 Сияние · грибы
draw_sprite_ext(spr_swc_shine_551_454, 0, 551, 454, 1, 1, 0, c_white, 1); // S124 Сияние · грибы
draw_sprite_ext(spr_swc_shine_730_443, 0, 730, 443, 1, 1, 0, c_white, 1); // S125 Сияние · аметист
draw_sprite_ext(spr_swc_shine_851_458, 0, 851, 458, 1, 1, 0, c_white, 1); // S126 Сияние · самоцвет
if (_sw_k > 0) draw_sprite_ext(spr_swc_shine_638_416, 0, 638, 416, 1, 1, 0, c_white, _sw_k); // S127 Сияние · посох
draw_sprite_ext(spr_swc_shine_110_441, 0, 110, 441, 1, 1, 0, c_white, 1); // S128 Сияние · аметист
draw_sprite_ext(spr_swc_shine_790_445, 0, 790, 445, 1, 1, 0, c_white, 1); // S129 Сияние · постамент
if (!T3.sword_received) draw_sprite_ext(spr_swc_shine_790_389, 0, 790, 389, 1, 1, 0, c_white, 1); // S130 Сияние · меч
if (!T3.sword_received) draw_sprite_ext(spr_swc_shine_790_413, 0, 790, 413, 1, 1, 0, c_white, 1); // S131 Сияние · меч
if (_sw_lit) draw_sprite_ext(spr_swc_shine_388_455, 0, _sw_lx, _sw_ly, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 9)); // S132 Сияние · фонарь Макс
gpu_set_blendmode(bm_normal);
cave_fx_draw(); // S133 и S134 остаются живыми частицами.
gpu_set_blendmode(bm_add);
if (!T3.sword_received) draw_sprite_ext(spr_swc_gold_dust, 0, 790, 409, 1, 1, 0, c_white, 0.94 + 0.06 * cos(flick / 24)); // S135 Золотая россыпь у печати
if (_sw_k > 0) draw_sprite_ext(spr_swc_staff, 0, 638, 415, 1, 1, 0, c_white, _sw_k); // S136 Искра на посохе

// Цвет зала
gpu_set_blendmode_ext(bm_zero, bm_src_colour);
draw_sprite_ext(spr_swc_grade, 0, 0, 0, 1, 1, 0, c_white, 1); // S137 Затемнение по краям
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_lift, 0, 0, 0, 1, 1, 0, c_white, 1); // S138 Холодный оттенок
gpu_set_blendmode(bm_normal);
draw_set_color(c_white);
draw_set_alpha(1);

if (near_altar) draw_hint("[E] Взять меч", ALTAR_X, FLOOR_Y - 120, true);
else if (near_keeper) draw_hint("[E] Хранитель", KEEPER_X, FLOOR_Y - 120, true);
if (float_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, float_t / 30));
    var _y = FLOOR_Y - 120 - (110 - float_t) * 0.25;
    draw_set_color(c_black); text_draw(ALTAR_X + 1, _y + 1, float_txt);
    draw_set_color(make_color_rgb(255, 224, 140)); text_draw(ALTAR_X, _y, float_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
}
