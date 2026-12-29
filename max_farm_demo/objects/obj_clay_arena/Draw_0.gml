// obj_clay_arena · Draw · от фона до ближних камней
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
var _cg_w = 0;
if (instance_exists(slab)) _cg_w = clamp(round(slab.y2 - (OY + 400)), 0, 80);
var _cg_e = instance_exists(exit_block);
var _cg_feet = 0, _cg_x = 0, _cg_stand = false;
if (_cg_have) {
    _cg_x = round(_cg_m.x + SIDE_BW * 0.5);
    _cg_feet = round(_cg_m.y + SIDE_BH);
    _cg_stand = _cg_m.on_ground;
}

// Дальний план
draw_sprite_ext(spr_cga_shaft, 0, 0, 0, 1, 1, 0, c_white, 1); // C001 Аркады шахты
draw_sprite_ext(spr_cga_hall, 0, 0, 540, 1, 1, 0, c_white, 1); // C002 Подземное озеро

// Дальние огни
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_mist, 0, 119, 372, 1, 1, 0, c_white, 1); // C003 Сиреневая дымка
draw_sprite_ext(spr_cga_river, 0, 108, 931, 1, 1, 0, c_white, 1); // C004 Блики на озере
draw_sprite_ext(spr_cga_spray_205, 0, 205, 951, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 0)); // C005 Водяная пыль
draw_sprite_ext(spr_cga_spray_759, 0, 759, 951, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 1)); // C006 Водяная пыль
draw_sprite_ext(spr_cga_spray_594, 0, 594, 951, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 2)); // C007 Водяная пыль
draw_sprite_ext(spr_cga_spray_228, 0, 228, 346, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 3)); // C008 Водяная пыль
draw_sprite_ext(spr_cga_spray_627, 0, 627, 444, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 4)); // C009 Водяная пыль
draw_sprite_ext(spr_cga_spray_736, 0, 736, 244, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 0)); // C010 Водяная пыль
draw_sprite_ext(spr_cga_spray_438, 0, 438, 408, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 1)); // C011 Водяная пыль
draw_sprite_ext(spr_cga_dust, 0, 46, 54, 1, 1, 0, c_white, 1); // C012 Пылинки в глубине

// Архитектура и знамёна
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_cga_column_01, 0, 73, 543, 1, 1, 0, c_white, 1); // C013 Колонна святилища
draw_sprite_ext(spr_cga_column_02, 0, 883, 735, -1, 1, 0, c_white, 1); // C014 Колонна святилища
draw_sprite_ext(spr_cga_flag_01, 0, 77, 202, 1, 1, 0, c_white, 1); // C015 Знамя Хранителя
draw_sprite_ext(spr_cga_flag_02, 0, 884, 284, -1, 1, 0, c_white, 1); // C016 Знамя Хранителя
draw_sprite_ext(spr_cga_column_03, 0, 106, 1020, 1, 1, 0, c_white, 1); // C017 Колонна святилища
draw_sprite_ext(spr_cga_column_04, 0, 873, 1020, -1, 1, 0, c_white, 1); // C018 Колонна святилища
draw_sprite_ext(spr_cga_banner, 0, 105, 706, 1, 1, 0, c_white, 1); // C019 Знамя стража
draw_sprite_ext(spr_cga_banner, 0, 873, 713, -1, 1, 0, c_white, 1); // C020 Знамя стража

// Подвесы и фонари
draw_sprite_ext(spr_cga_chain_01, 0, 705, 111, 1, 1, 0, c_white, 1); // C021 Подвес со звёздами
draw_sprite_ext(spr_cga_chain_02, 0, 498, 114, -1, 1, 0, c_white, 1); // C022 Подвес со звёздами
draw_sprite_ext(spr_cga_wire_814, 0, 814, 112, 1, 1, 0, c_white, 1); // C023 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_01, 0, 814, 279, 1, 1, 0, c_white, 1); // C024 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_596, 0, 596, 110, 1, 1, 0, c_white, 1); // C025 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_02, 0, 596, 226, 1, 1, 0, c_white, 1); // C026 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_329, 0, 329, 17, 1, 1, 0, c_white, 1); // C027 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_03, 0, 329, 117, 1, 1, 0, c_white, 1); // C028 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_367, 0, 367, 21, 1, 1, 0, c_white, 1); // C029 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_04, 0, 367, 232, 1, 1, 0, c_white, 1); // C030 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_114, 0, 114, 275, 1, 1, 0, c_white, 1); // C031 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_05, 0, 114, 405, 1, 1, 0, c_white, 1); // C032 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_888, 0, 888, 289, 1, 1, 0, c_white, 1); // C033 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_06, 0, 888, 494, 1, 1, 0, c_white, 1); // C034 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_344, 0, 344, 547, 1, 1, 0, c_white, 1); // C035 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_07, 0, 344, 745, 1, 1, 0, c_white, 1); // C036 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_250, 0, 250, 548, 1, 1, 0, c_white, 1); // C037 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_08, 0, 250, 812, 1, 1, 0, c_white, 1); // C038 Подвесной фонарь
draw_sprite_ext(spr_cga_wire_294, 0, 294, 550, 1, 1, 0, c_white, 1); // C039 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_09, 0, 294, 702, 1, 1, 0, c_white, 1); // C040 Подвесной фонарь
draw_sprite_ext(spr_cga_chain_03, 0, 198, 585, -1, 1, 0, c_white, 1); // C041 Подвес со звёздами
draw_sprite_ext(spr_cga_wire_676, 0, 676, 550, 1, 1, 0, c_white, 1); // C042 Цепь фонаря
draw_sprite_ext(spr_cga_lamp_10, 0, 676, 724, 1, 1, 0, c_white, 1); // C043 Подвесной фонарь

// Стены и проходы
draw_sprite_ext(spr_cga_roof, 0, 0, 0, 1, 1, 0, c_white, 1); // C044 Потолок шахты
draw_sprite_ext(spr_cga_divide, 0, 0, 540, 1, 1, 0, c_white, 1); // C045 Перекрытие с лазом справа
draw_sprite_ext(spr_cga_left_hi, 0, 0, 24, 1, 1, 0, c_white, 1); // C046 Шахта · слева
draw_sprite_ext(spr_cga_left_lo, 0, 0, 564, 1, 1, 0, c_white, 1); // C047 Арена · слева
draw_sprite_ext(spr_cga_right_hi, 0, 928, 24, 1, 1, 0, c_white, 1); // C048 Камень над выходом
draw_sprite_ext(spr_cga_right_lo, 0, 928, 108, 1, 1, 0, c_white, 1); // C049 Стена справа
draw_sprite_ext(spr_cga_floor, 0, 0, 1020, 1, 1, 0, c_white, 1); // C050 Пол арены
// За движущимися плитами остаются тёмные проёмы.
draw_set_color(make_color_rgb(14, 10, 16));
draw_rectangle(0, OY + 400, WALL_L - 1, F - 1, false);
draw_rectangle(WALL_R, SUMMIT - 60, 959, SUMMIT - 1, false);
draw_set_color(c_white);
if (_cg_w > 0) draw_sprite_part(spr_cga_slab, 0, 0, 0, 32, _cg_w, 0, OY + 400); // C051 Входная плита
if (_cg_e) draw_sprite_ext(spr_cga_exit, 0, 928, 48, 1, 1, 0, c_white, 1); // C052 Плита выхода

// Свод и корни
draw_sprite_ext(spr_cga_vault_01, 0, 49, -15, 1, 1, 0, c_white, 1); // C053 Свод с аметистами
draw_sprite_ext(spr_cga_vault_02, 0, 209, -31, -1, 1, 0, c_white, 1); // C054 Свод с аметистами
draw_sprite_ext(spr_cga_vault_03, 0, 350, -17, 1, 1, 0, c_white, 1); // C055 Свод с аметистами
draw_sprite_ext(spr_cga_vault_04, 0, 450, -34, -1, 1, 0, c_white, 1); // C056 Свод с аметистами
draw_sprite_ext(spr_cga_vault_05, 0, 589, -46, 1, 1, 0, c_white, 1); // C057 Свод с аметистами
draw_sprite_ext(spr_cga_vault_06, 0, 725, -29, -1, 1, 0, c_white, 1); // C058 Свод с аметистами
draw_sprite_ext(spr_cga_vault_07, 0, 869, -28, 1, 1, 0, c_white, 1); // C059 Свод с аметистами
draw_sprite_ext(spr_cga_vault_08, 0, 952, -32, 1, 1, 0, c_white, 1); // C060 Свод с аметистами
draw_sprite_ext(spr_cga_vault_09, 0, 41, 546, -1, 1, 0, c_white, 1); // C061 Свод с аметистами
draw_sprite_ext(spr_cga_vault_10, 0, 225, 551, -1, 1, 0, c_white, 1); // C062 Свод с аметистами
draw_sprite_ext(spr_cga_vault_11, 0, 405, 551, 1, 1, 0, c_white, 1); // C063 Свод с аметистами
draw_sprite_ext(spr_cga_vault_12, 0, 565, 553, -1, 1, 0, c_white, 1); // C064 Свод с аметистами
draw_sprite_ext(spr_cga_vault_13, 0, 697, 552, 1, 1, 0, c_white, 1); // C065 Свод с аметистами
draw_sprite_ext(spr_cga_roots_01, 0, 37, 8, -1, 1, 0, c_white, 1); // C066 Корни со светящимися цветами
draw_sprite_ext(spr_cga_bells_01, 0, 243, 9, 1, 1, 0, c_white, 1); // C067 Сталактиты с колокольчиками
draw_sprite_ext(spr_cga_roots_02, 0, 919, -11, 1, 1, 0, c_white, 1); // C068 Корни со светящимися цветами
draw_sprite_ext(spr_cga_roots_03, 0, 53, 548, -1, 1, 0, c_white, 1); // C069 Корни со светящимися цветами
draw_sprite_ext(spr_cga_bells_02, 0, 371, 555, 1, 1, 0, c_white, 1); // C070 Сталактиты с колокольчиками
draw_sprite_ext(spr_cga_roots_04, 0, 704, 546, 1, 1, 0, c_white, 1); // C071 Корни со светящимися цветами
draw_sprite_ext(spr_cga_roots_05, 0, 946, 120, 1, 1, 0, c_white, 1); // C072 Корни со светящимися цветами
draw_sprite_ext(spr_cga_roots_06, 0, 39, 296, -1, 1, 0, c_white, 1); // C073 Корни со светящимися цветами
draw_sprite_ext(spr_cga_cave_stal_b_01, 0, 170, 564, 1, 1, 0, c_white, 1); // C074 Двойной сталактит
draw_sprite_ext(spr_cga_cave_root_a_01, 0, 300, 564, 1, 1, 0, c_white, 1); // C075 Корень
draw_sprite_ext(spr_cga_cave_stal_c_01, 0, 470, 564, 1, 1, 0, c_white, 1); // C076 Короткий сталактит
draw_sprite_ext(spr_cga_moss, 0, 640, 564, 1, 1, 0, c_white, 1); // C077 Мох
draw_sprite_ext(spr_cga_cave_stal_a_01, 0, 150, 24, 1, 1, 0, c_white, 1); // C078 Длинный сталактит
draw_sprite_ext(spr_cga_cave_root_a_02, 0, 520, 24, 1, 1, 0, c_white, 1); // C079 Корень
draw_sprite_ext(spr_cga_cave_mush_b_01, 0, 120, 540, 1, 1, 0, c_white, 1); // C080 Лиловые грибы
draw_sprite_ext(spr_cga_moss, 0, 300, 540, 1, 1, 0, c_white, 1); // C081 Мох
draw_sprite_ext(spr_cga_cave_rock_small_01, 0, 300, 540, -1, 1, 0, c_white, 1); // C082 Камень
draw_sprite_ext(spr_cga_lip, 0, 32, 540, 1, 1, 0, c_white, 1); // C083 Кромка перекрытия

// Луч, водопады и самоцветы
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_moon, 0, 553, 22, 1, 1, 0, c_white, 1); // C084 Лунный свет в шахте
draw_sprite_ext(spr_cga_reflex, 0, 680, 131, 1, 1, 0, c_white, 1); // C085 Свет за мостом
draw_sprite_ext(spr_cga_breach, 0, 555, 42, 1, 1, 0, c_white, 1); // C086 Ореол трещины
draw_sprite_ext(spr_cga_dust_moon, 0, 153, 48, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 2)); // C087 Пыльца в луче
draw_sprite_ext(spr_cga_falls_229, 0, 225, 224, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 3)); // C088 Струя водопада
draw_sprite_ext(spr_cga_falls_434, 0, 430, 355, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 4)); // C089 Струя водопада
draw_sprite_ext(spr_cga_falls_735, 0, 731, 179, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 0)); // C090 Струя водопада
draw_sprite_ext(spr_cga_falls_622, 0, 618, 401, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 1)); // C091 Струя водопада
draw_sprite_ext(spr_cga_falls_205, 0, 201, 881, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 2)); // C092 Струя водопада
draw_sprite_ext(spr_cga_falls_760, 0, 756, 802, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 3)); // C093 Струя водопада
draw_sprite_ext(spr_cga_ripple_205, 0, 205, 951, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 4)); // C094 Брызги у воды
draw_sprite_ext(spr_cga_ripple_591, 0, 591, 953, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 0)); // C095 Брызги у воды
draw_sprite_ext(spr_cga_ripple_756, 0, 756, 951, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 1)); // C096 Брызги у воды
draw_sprite_ext(spr_cga_ripple_326, 0, 326, 953, 1, 1, 0, c_white, 0.92 + 0.08 * cos(flick / 35 + 2)); // C097 Брызги у воды
draw_sprite_ext(spr_cga_farfires, 0, 92, 131, 1, 1, 0, c_white, 1); // C098 Далёкие огни
draw_sprite_ext(spr_cga_roots_glow, 0, 0, 27, 1, 1, 0, c_white, 1); // C099 Свет в корнях
draw_sprite_ext(spr_cga_guard_amber, 0, round(gx) - 6, F - 70, 1, 1, 0, c_white, clamp(g_eye, 0, 1)); // C100 Свет за стражем
if (_cg_lit) draw_sprite_ext(spr_cga_max_amber, 0, _cg_lx + 9 * _cg_m.facing, _cg_ly - 13, 1, 1, 0, c_white, 1); // C101 Свет за Макс
draw_sprite_ext(spr_cga_shards, 0, 422, 853, 1, 1, 0, c_white, 1); // C102 Золотая пыль над ареной

// Печать стража
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_cga_seal_shadow, 0, 480, 763, 1, 1, 0, c_white, 1); // C103 Тень печати
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_seal_halo, 0, 480, 763, 1, 1, 0, c_white, 1); // C104 Янтарный ореол
draw_sprite_ext(spr_cga_seal_runes, 0, 480, 763, 1, 1, 0, c_white, 0.95 + 0.05 * cos(flick / 27)); // C105 Кольцо рун
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_cga_seal, 0, 480, 824, 1, 1, 0, c_white, 1); // C106 Глиняная печать
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_seal_glow, 0, 480, 763, 1, 1, 0, c_white, 0.95 + 0.05 * cos(flick / 27)); // C107 Сияние спирали
draw_sprite_ext(spr_cga_seal_stars, 0, 480, 763, 1, 1, 0, c_white, 0.95 + 0.05 * cos(flick / 27)); // C108 Искры вокруг печати
draw_sprite_ext(spr_cga_seal_trail, 0, 452, 840, 1, 1, 0, c_white, 0.95 + 0.05 * cos(flick / 27)); // C109 След золотых искр

// Уступы и опоры
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_cga_ledge_m1, 0, 400, 900, 1, 1, 0, c_white, 1); // C110 Уступ M1
draw_sprite_ext(spr_cga_ledge_m2, 0, 560, 828, 1, 1, 0, c_white, 1); // C111 Уступ M2
draw_sprite_ext(spr_cga_brace_small, 0, 745, 771, 1, 1, 0, c_white, 1); // C112 Опора с самоцветом
draw_sprite_ext(spr_cga_ledge_m3, 0, 700, 756, 1, 1, 0, c_white, 1); // C113 Уступ M3
draw_sprite_ext(spr_cga_ledge_m4, 0, 820, 684, 1, 1, 0, c_white, 1); // C114 Уступ M4
draw_sprite_ext(spr_cga_brace_small, 0, 800, 627, 1, 1, 0, c_white, 1); // C115 Опора с самоцветом
draw_sprite_ext(spr_cga_ledge_s1, 0, 760, 612, 1, 1, 0, c_white, 1); // C116 Уступ S1
draw_sprite_ext(spr_cga_brace_small, 0, 620, 483, 1, 1, 0, c_white, 1); // C117 Опора с самоцветом
draw_sprite_ext(spr_cga_ledge_u1, 0, 560, 468, 1, 1, 0, c_white, 1); // C118 Уступ U1
draw_sprite_ext(spr_cga_ledge_u2, 0, 400, 396, 1, 1, 0, c_white, 1); // C119 Уступ U2
draw_sprite_ext(spr_cga_brace_small, 0, 290, 339, 1, 1, 0, c_white, 1); // C120 Опора с самоцветом
draw_sprite_ext(spr_cga_ledge_u3, 0, 240, 324, 1, 1, 0, c_white, 1); // C121 Уступ U3
draw_sprite_ext(spr_cga_ledge_u4, 0, 80, 252, 1, 1, 0, c_white, 1); // C122 Уступ U4
draw_sprite_ext(spr_cga_brace_small, 0, 290, 195, 1, 1, 0, c_white, 1); // C123 Опора с самоцветом
draw_sprite_ext(spr_cga_ledge_u5, 0, 240, 180, 1, 1, 0, c_white, 1); // C124 Уступ U5
draw_sprite_ext(spr_cga_brace_large, 0, 462, 121, 1, 1, 0, c_white, 1); // C125 Опора с самоцветом
draw_sprite_ext(spr_cga_brace_large, 0, 704, 121, 1, 1, 0, c_white, 1); // C126 Опора с самоцветом
draw_sprite_ext(spr_cga_brace_large, 0, 884, 121, 1, 1, 0, c_white, 1); // C127 Опора с самоцветом
draw_sprite_ext(spr_cga_ledge_summit, 0, 400, 108, 1, 1, 0, c_white, 1); // C128 Уступ SUMMIT

// Медальоны и ворота
if (_cg_w > 0) draw_sprite_part(spr_cga_west_trim, 0, 0, 0, 32, _cg_w, 0, OY + 400); // C129 Оковка входа
if (_cg_w == 80) draw_sprite_ext(spr_cga_spiral, 0, 16, 991, 1, 1, 0, c_white, 1); // C130 Медальон со спиралью
gpu_set_blendmode(bm_add);
if (_cg_w == 80) draw_sprite_ext(spr_cga_amber_lock, 0, 16, 980, 1, 1, 0, c_white, 1); // C131 Свет медальона
gpu_set_blendmode(bm_normal);
if (_cg_e) draw_sprite_ext(spr_cga_east_trim, 0, 928, 48, 1, 1, 0, c_white, 1); // C132 Оковка выхода
if (_cg_e) draw_sprite_ext(spr_cga_spiral, 0, 944, 89, 1, 1, 0, c_white, 1); // C133 Медальон со спиралью
gpu_set_blendmode(bm_add);
if (_cg_e) draw_sprite_ext(spr_cga_frost_lock, 0, 944, 78, 1, 1, 0, c_white, 1); // C134 Свет медальона

// Камни, растения и жаровни
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_cga_cave_stalag_big_01, 0, 42, 540, 1, 1, 0, c_white, 1); // C135 Большие сталагмиты
draw_sprite_ext(spr_cga_fern_01, 0, 62, 540, 1, 1, 0, c_white, 1); // C136 Скалы и папоротник
draw_sprite_ext(spr_cga_jewel_01, 0, 85, 540, -1, 1, 0, c_white, 1); // C137 Аметист
draw_sprite_ext(spr_cga_cave_rock_small_02, 0, 143, 540, 1, 1, 0, c_white, 1); // C138 Камень
draw_sprite_ext(spr_cga_shroom_01, 0, 159, 540, 1, 1, 0, c_white, 1); // C139 Голубые грибы
draw_sprite_ext(spr_cga_cave_stalag_small_01, 0, 336, 540, 1, 1, 0, c_white, 1); // C140 Малые сталагмиты
draw_sprite_ext(spr_cga_fern_02, 0, 347, 540, -1, 1, 0, c_white, 1); // C141 Скалы и папоротник
draw_sprite_ext(spr_cga_cave_rock_small_03, 0, 369, 540, 1, 1, 0, c_white, 1); // C142 Камень
draw_sprite_ext(spr_cga_candles_01, 0, 386, 540, 1, 1, 0, c_white, 1); // C143 Свечи
draw_sprite_ext(spr_cga_fern_03, 0, 689, 540, 1, 1, 0, c_white, 1); // C144 Скалы и папоротник
draw_sprite_ext(spr_cga_jewel_02, 0, 713, 540, -1, 1, 0, c_white, 1); // C145 Аметист
draw_sprite_ext(spr_cga_shroom_02, 0, 665, 540, -1, 1, 0, c_white, 1); // C146 Голубые грибы
draw_sprite_ext(spr_cga_cave_rock_big_01, 0, 76, 1020, 1, 1, 0, c_white, 1); // C147 Крупный валун
draw_sprite_ext(spr_cga_cave_stalag_big_02, 0, 133, 1020, 1, 1, 0, c_white, 1); // C148 Большие сталагмиты
draw_sprite_ext(spr_cga_fern_04, 0, 109, 1020, 1, 1, 0, c_white, 1); // C149 Скалы и папоротник
draw_sprite_ext(spr_cga_fern_05, 0, 186, 1020, -1, 1, 0, c_white, 1); // C150 Скалы и папоротник
draw_sprite_ext(spr_cga_cave_rock_small_04, 0, 219, 1020, 1, 1, 0, c_white, 1); // C151 Камень
draw_sprite_ext(spr_cga_cave_rock_small_05, 0, 328, 1020, 1, 1, 0, c_white, 1); // C152 Камень
draw_sprite_ext(spr_cga_cave_stalag_big_03, 0, 895, 1020, 1, 1, 0, c_white, 1); // C153 Большие сталагмиты
draw_sprite_ext(spr_cga_fern_06, 0, 881, 1020, -1, 1, 0, c_white, 1); // C154 Скалы и папоротник
draw_sprite_ext(spr_cga_cave_rock_big_02, 0, 792, 1020, -1, 1, 0, c_white, 1); // C155 Крупный валун
draw_sprite_ext(spr_cga_fern_07, 0, 758, 1020, 1, 1, 0, c_white, 1); // C156 Скалы и папоротник
draw_sprite_ext(spr_cga_cave_rock_small_06, 0, 690, 1020, 1, 1, 0, c_white, 1); // C157 Камень
draw_sprite_ext(spr_cga_fern_08, 0, 645, 1020, -1, 1, 0, c_white, 1); // C158 Скалы и папоротник
draw_sprite_ext(spr_cga_fire_anim, (flick div 6) mod 8, 147, 1020, 1, 1, 0, c_white, 1); // C159 Жаровня со спиралью (b102: живой огонь)
draw_sprite_ext(spr_cga_fire_anim, ((flick div 6) + 3) mod 8, 800, 1020, -1, 1, 0, c_white, 1); // C160 Жаровня со спиралью (b102)
draw_sprite_ext(spr_cga_amber_01, 0, 111, 1020, -1, 1, 0, c_white, 1); // C161 Янтарная друза
draw_sprite_ext(spr_cga_pots_01, 0, 193, 1020, 1, 1, 0, c_white, 1); // C162 Сосуды с ростком
draw_sprite_ext(spr_cga_candles_02, 0, 226, 1020, 1, 1, 0, c_white, 1); // C163 Свечи
draw_sprite_ext(spr_cga_shroom_03, 0, 718, 1020, -1, 1, 0, c_white, 1); // C164 Голубые грибы
draw_sprite_ext(spr_cga_candles_03, 0, 759, 1020, 1, 1, 0, c_white, 1); // C165 Свечи
draw_sprite_ext(spr_cga_jewel_03, 0, 849, 1020, 1, 1, 0, c_white, 1); // C166 Аметист
draw_sprite_ext(spr_cga_cave_mush_c_01, 0, 670, 1020, 1, 1, 0, c_white, 1); // C167 Малые грибы
draw_sprite_ext(spr_cga_cave_mush_b_02, 0, 70, 1020, 1, 1, 0, c_white, 1); // C168 Лиловые грибы
draw_sprite_ext(spr_cga_cave_skull_01, 0, 250, 1020, 1, 1, 0, c_white, 1); // C169 Череп
draw_sprite_ext(spr_cga_cave_crystal_big_01, 0, 880, 1020, 1, 1, 0, c_white, 1); // C170 Крупный кристалл
draw_sprite_ext(spr_cga_cave_mush_c_02, 0, 820, 1020, 1, 1, 0, c_white, 1); // C171 Малые грибы

// Появляются только после приземления глыб третьей фазы.
with (obj_side_solid) {
    if (kind == "rock") {
        draw_sprite_stretched(spr_cave_rock, 0, x1 - 4, y1 - 4, x2 - x1 + 8, y2 - y1 + 6);
        draw_set_color(make_color_rgb(200, 186, 210));
        draw_set_alpha(0.45);
        draw_rectangle(x1 + 1, y1, x2 - 2, y1, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}

gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_cga_pool_721, 0, 721, 1018, 1, 1, 0, c_white, 1); // C172 Отсвет у пола
draw_sprite_ext(spr_cga_pool_812, 0, 812, 1018, 1, 1, 0, c_white, 1); // C173 Отсвет у пола
draw_sprite_ext(spr_cga_pool_872, 0, 872, 1018, 1, 1, 0, c_white, 1); // C174 Отсвет у пола
draw_sprite_ext(spr_cga_pool_475, 0, round(gx) - 5, F - 2, 1, 1, 0, c_white, clamp(g_arm, 0, 1)); // C175 Отсвет у пола
if (_cg_lit && _cg_stand) draw_sprite_ext(spr_cga_pool_291, 0, _cg_x, _cg_feet - 2, 1, 1, 0, c_white, 1); // C176 Отсвет у пола
draw_sprite_ext(spr_cga_pool_185, 0, 185, 1018, 1, 1, 0, c_white, 1); // C177 Отсвет у пола
draw_sprite_ext(spr_cga_pool_139, 0, 139, 1018, 1, 1, 0, c_white, 1); // C178 Отсвет у пола
gpu_set_blendmode(bm_normal);
if (_cg_stand) draw_sprite_ext(spr_cga_shadow_max, 0, _cg_x, _cg_feet - 1, 1, 1, 0, c_white, 1); // C179 Контактная тень Макс
draw_sprite_ext(spr_cga_shadow_guardian, 0, round(gx), F - 1, clamp(gr / 44, 0.6, 1), 1, 0, c_white, 1); // C180 Контактная тень стража
draw_sprite_ext(spr_cga_shadow_110, 0, 110, 1019, 1, 1, 0, c_white, 1); // C181 Контактная тень
draw_sprite_ext(spr_cga_shadow_799, 0, 799, 1019, 1, 1, 0, c_white, 1); // C182 Контактная тень
draw_sprite_ext(spr_cga_shadow_194, 0, 194, 1019, 1, 1, 0, c_white, 1); // C183 Контактная тень
draw_sprite_ext(spr_cga_shadow_881, 0, 881, 1019, 1, 1, 0, c_white, 1); // C184 Контактная тень
draw_sprite_ext(spr_cga_shadow_249, 0, 249, 1019, 1, 1, 0, c_white, 1); // C185 Контактная тень

// Ближний план
draw_sprite_ext(spr_cga_fern_09, 0, 14, 1113, -1, 1, 0, c_white, 1); // C186 Скалы и папоротник
draw_sprite_ext(spr_cga_cave_stalag_big_04, 0, 83, 1110, 1, 1, 0, c_white, 1); // C187 Большие сталагмиты
draw_sprite_ext(spr_cga_fern_10, 0, 121, 1103, 1, 1, 0, c_white, 1); // C188 Скалы и папоротник
draw_sprite_ext(spr_cga_fern_11, 0, 919, 1112, 1, 1, 0, c_white, 1); // C189 Скалы и папоротник
draw_sprite_ext(spr_cga_fern_12, 0, 853, 1101, -1, 1, 0, c_white, 1); // C190 Скалы и папоротник
draw_sprite_ext(spr_cga_cave_stalag_big_05, 0, 960, 1100, 1, 1, 0, c_white, 1); // C191 Большие сталагмиты
draw_sprite_ext(spr_cga_jewel_04, 0, 900, 1087, 1, 1, 0, c_white, 1); // C192 Аметист
draw_sprite_ext(spr_cga_shroom_04, 0, 56, 1072, 1, 1, 0, c_white, 1); // C193 Голубые грибы
gpu_set_blendmode(bm_normal);
draw_set_color(c_white);
draw_set_alpha(1);
