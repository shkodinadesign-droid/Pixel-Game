// obj_trial3_sword · Обычный Draw. После этого obj_max_side сам рисует Макс и фонарик.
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

// Дальний план
draw_sprite_ext(spr_swc_grotto, 0, 0, 80, 1, 1, 0, c_white, 1); // S001 Подземное озеро, арки и водопады
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_water_178, 0, 178, 386, 1, 1, 0, c_white, 0.91 + 0.09 * sin(flick / 33 + 2)); // S002 Блики водопада
draw_sprite_ext(spr_swc_water_280, 0, 280, 386, 1, 1, 0, c_white, 0.91 + 0.09 * sin(flick / 33 + 3)); // S003 Блики водопада
draw_sprite_ext(spr_swc_water_379, 0, 379, 386, 1, 1, 0, c_white, 0.91 + 0.09 * sin(flick / 33 + 4)); // S004 Блики водопада
draw_sprite_ext(spr_swc_far_glow, 0, 189, 314, 1, 1, 0, c_white, 1); // S005 Огоньки у дальнего моста

// Арки, знамёна и фонари
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_swc_archway, 0, 62, 470, 1, 1, 0, c_white, 1); // S006 Входная арка
draw_sprite_ext(spr_swc_flag_01, 0, 131, 344, 1, 1, 0, c_white, 1); // S007 Знамя Хранителя
draw_sprite_ext(spr_swc_column_01, 0, 667, 470, 1, 1, 0, c_white, 1); // S008 Колонна святилища
draw_sprite_ext(spr_swc_column_02, 0, 918, 470, -1, 1, 0, c_white, 1); // S009 Колонна святилища
draw_sprite_ext(spr_swc_flag_02, 0, 667, 280, 1, 1, 0, c_white, 1); // S010 Знамя Хранителя
draw_sprite_ext(spr_swc_flag_02, 0, 918, 280, -1, 1, 0, c_white, 1); // S011 Знамя Хранителя
draw_sprite_ext(spr_swc_chain_01, 0, 670, 71, 1, 1, 0, c_white, 1); // S012 Подвес со звёздами
draw_sprite_ext(spr_swc_chain_02, 0, 912, 71, -1, 1, 0, c_white, 1); // S013 Подвес со звёздами
draw_sprite_ext(spr_swc_wire_64, 0, 64, 66, 1, 1, 0, c_white, 1); // S014 Цепь фонаря
draw_sprite_ext(spr_swc_lamp_01, 0, 64, 335, 1, 1, 0, c_white, 1); // S015 Подвесной фонарь
draw_sprite_ext(spr_swc_wire_512, 0, 512, 66, 1, 1, 0, c_white, 1); // S016 Цепь фонаря
draw_sprite_ext(spr_swc_lamp_02, 0, 512, 220, 1, 1, 0, c_white, 1); // S017 Подвесной фонарь
draw_sprite_ext(spr_swc_wire_594, 0, 594, 66, 1, 1, 0, c_white, 1); // S018 Цепь фонаря
draw_sprite_ext(spr_swc_lamp_03, 0, 594, 268, 1, 1, 0, c_white, 1); // S019 Подвесной фонарь

// Границы
draw_sprite_ext(spr_swc_ceiling, 0, 0, 0, 1, 1, 0, c_white, 1); // S020 Каменная кладка потолка
draw_sprite_ext(spr_swc_floor, 0, 0, 470, 1, 1, 0, c_white, 1); // S021 Настил и основание
draw_sprite_ext(spr_swc_cave_stal_a_01, 0, 120, 80, 1, 1, 0, c_white, 1); // S022 Длинный сталактит
draw_sprite_ext(spr_swc_cave_root_a_01, 0, 330, 80, 1, 1, 0, c_white, 1); // S023 Корень
draw_sprite_ext(spr_swc_cave_stal_c_01, 0, 560, 80, 1, 1, 0, c_white, 1); // S024 Короткий сталактит
draw_sprite_ext(spr_swc_cave_moss_01, 0, 880, 80, -1, 1, 0, c_white, 1); // S025 Мох

// Свод
draw_sprite_ext(spr_swc_vault_01, 0, 48, 49, 1, 1, 0, c_white, 1); // S026 Свод с аметистами
draw_sprite_ext(spr_swc_vault_02, 0, 212, 45, -1, 1, 0, c_white, 1); // S027 Свод с аметистами
draw_sprite_ext(spr_swc_vault_03, 0, 379, 38, 1, 1, 0, c_white, 1); // S028 Свод с аметистами
draw_sprite_ext(spr_swc_vault_04, 0, 504, 38, 1, 1, 0, c_white, 1); // S029 Свод с аметистами
draw_sprite_ext(spr_swc_vault_05, 0, 641, 53, -1, 1, 0, c_white, 1); // S030 Свод с аметистами
draw_sprite_ext(spr_swc_vault_06, 0, 837, 45, -1, 1, 0, c_white, 1); // S031 Свод с аметистами
draw_sprite_ext(spr_swc_vault_07, 0, 965, 48, 1, 1, 0, c_white, 1); // S032 Свод с аметистами
draw_sprite_ext(spr_swc_roots_01, 0, 39, 53, -1, 1, 0, c_white, 1); // S033 Корни со светящимися цветами
draw_sprite_ext(spr_swc_bells_01, 0, 314, 56, -1, 1, 0, c_white, 1); // S034 Сталактиты с колокольчиками
draw_sprite_ext(spr_swc_bells_02, 0, 462, 53, 1, 1, 0, c_white, 1); // S035 Сталактиты с колокольчиками
draw_sprite_ext(spr_swc_roots_02, 0, 643, 56, 1, 1, 0, c_white, 1); // S036 Корни со светящимися цветами
draw_sprite_ext(spr_swc_roots_03, 0, 946, 49, -1, 1, 0, c_white, 1); // S037 Корни со светящимися цветами
draw_sprite_ext(spr_swc_vault_08, 0, 0, -59, 1, 1, 0, c_white, 1); // S038 Свод с аметистами
draw_sprite_ext(spr_swc_vault_09, 0, 197, -51, -1, 1, 0, c_white, 1); // S039 Свод с аметистами
draw_sprite_ext(spr_swc_vault_10, 0, 333, -69, 1, 1, 0, c_white, 1); // S040 Свод с аметистами
draw_sprite_ext(spr_swc_vault_11, 0, 505, -55, -1, 1, 0, c_white, 1); // S041 Свод с аметистами
draw_sprite_ext(spr_swc_vault_12, 0, 681, -65, 1, 1, 0, c_white, 1); // S042 Свод с аметистами
draw_sprite_ext(spr_swc_vault_13, 0, 824, -78, -1, 1, 0, c_white, 1); // S043 Свод с аметистами
draw_sprite_ext(spr_swc_vault_14, 0, 955, -59, 1, 1, 0, c_white, 1); // S044 Свод с аметистами

// Свет в гроте
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_crack, 0, 752, 79, 1, 1, 0, c_white, 1); // S045 Трещина в своде
draw_sprite_ext(spr_swc_ceiling_fx, 0, 0, 0, 1, 1, 0, c_white, 1); // S046 Блики в камнях и корнях
draw_sprite_ext(spr_swc_shaft, 0, 755, 80, 1, 1, 0, c_white, 1); // S047 Лунный луч
draw_sprite_ext(spr_swc_spill, 0, 227, 79, 1, 1, 0, c_white, 1); // S048 Отражённый свет над озером
draw_sprite_ext(spr_swc_source, 0, 754, 93, 1, 1, 0, c_white, 1); // S049 Свет из трещины
if (!T3.sword_received) draw_sprite_ext(spr_swc_relic, 0, 790, 394, 1, 1, 0, c_white, 1); // S050 Ореол меча
draw_sprite_ext(spr_swc_exit, 0, 950, 422, 1, 1, 0, c_white, 1); // S051 Свет правого выхода
draw_sprite_ext(spr_swc_stardust, 0, 719, 103, 1, 1, 0, c_white, 0.91 + 0.09 * sin(flick / 33 + 3)); // S052 Пыльца в луче
draw_sprite_ext(spr_swc_air, 0, 294, 146, 1, 1, 0, c_white, 1); // S053 Пылинки у выхода и над озером

// Печать
gpu_set_blendmode(bm_normal);
if (!T3.sword_received) draw_sprite_ext(spr_swc_seal_cores, 0, 790, 331, 1, 1, 0, c_white, 1); // S054 Гнёзда трёх звёзд
gpu_set_blendmode(bm_add);
if (!T3.sword_received) draw_sprite_ext(spr_swc_seal, 0, 790, 331, 1, 1, 0, c_white, 0.94 + 0.06 * cos(flick / 24)); // S055 Печать трёх испытаний

// Задний декор
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_swc_cave_stalag_big_01, 0, 143, 470, 1, 1, 0, c_white, 1); // S056 Большие сталагмиты
draw_sprite_ext(spr_swc_fern_01, 0, 52, 470, 1, 1, 0, c_white, 1); // S057 Скалы и папоротник
draw_sprite_ext(spr_swc_cave_rock_big_01, 0, 213, 470, -1, 1, 0, c_white, 1); // S058 Крупный валун
draw_sprite_ext(spr_swc_fern_02, 0, 275, 470, -1, 1, 0, c_white, 1); // S059 Скалы и папоротник
draw_sprite_ext(spr_swc_cave_rock_small_01, 0, 351, 470, 1, 1, 0, c_white, 1); // S060 Камень
draw_sprite_ext(spr_swc_cave_rock_small_02, 0, 574, 470, -1, 1, 0, c_white, 1); // S061 Камень
draw_sprite_ext(spr_swc_fern_03, 0, 597, 470, 1, 1, 0, c_white, 1); // S062 Скалы и папоротник
draw_sprite_ext(spr_swc_cave_rock_big_02, 0, 703, 470, 1, 1, 0, c_white, 1); // S063 Крупный валун
draw_sprite_ext(spr_swc_cave_stalag_small_01, 0, 862, 470, 1, 1, 0, c_white, 1); // S064 Малые сталагмиты
draw_sprite_ext(spr_swc_fern_04, 0, 948, 470, -1, 1, 0, c_white, 1); // S065 Скалы и папоротник

// Камни и растения
draw_sprite_ext(spr_swc_cave_pillar_01, 0, 240, 470, 1, 1, 0, c_white, 1); // S066 Разбитая колонна
draw_sprite_ext(spr_swc_cave_rune_01, 0, 860, 470, 1, 1, 0, c_white, 1); // S067 Рунный камень
draw_sprite_ext(spr_swc_cave_crystal_big_01, 0, 730, 470, 1, 1, 0, c_white, 1); // S068 Крупный кристалл
draw_sprite_ext(spr_swc_cave_crystal_small_01, 0, 852, 470, 1, 1, 0, c_white, 1); // S069 Малый кристалл
draw_sprite_ext(spr_swc_cave_mush_b_01, 0, 420, 470, 1, 1, 0, c_white, 1); // S070 Грибы справа от Макс
draw_sprite_ext(spr_swc_jewel_01, 0, 109, 470, -1, 1, 0, c_white, 1); // S071 Аметист
draw_sprite_ext(spr_swc_cave_crystal_small_02, 0, 78, 470, 1, 1, 0, c_white, 1); // S072 Малый кристалл
draw_sprite_ext(spr_swc_shroom_01, 0, 166, 470, -1, 1, 0, c_white, 1); // S073 Голубые грибы
draw_sprite_ext(spr_swc_cave_mush_c_01, 0, 315, 470, 1, 1, 0, c_white, 1); // S074 Малые грибы
draw_sprite_ext(spr_swc_shroom_02, 0, 555, 470, 1, 1, 0, c_white, 1); // S075 Голубые грибы
draw_sprite_ext(spr_swc_candles_01, 0, 233, 406, 1, 1, 0, c_white, 1); // S076 Свечи
draw_sprite_ext(spr_swc_candles_02, 0, 259, 470, 1, 1, 0, c_white, 1); // S077 Свечи
draw_sprite_ext(spr_swc_candles_03, 0, 828, 470, 1, 1, 0, c_white, 1); // S078 Свечи
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_pool_730, 0, 730, 468, 1, 1, 0, c_white, 1); // S079 Отсвет на земле
if (!T3.sword_received) draw_sprite_ext(spr_swc_pool_790, 0, 790, 468, 1, 1, 0, c_white, 1); // S080 Отсвет на земле
draw_sprite_ext(spr_swc_pool_850, 0, 850, 468, 1, 1, 0, c_white, 1); // S081 Отсвет на земле
draw_sprite_ext(spr_swc_pool_926, 0, 926, 468, 1, 1, 0, c_white, 1); // S082 Отсвет на земле
if (_sw_k > 0) draw_sprite_ext(spr_swc_pool_654, 0, 654, 468, 1, 1, 0, c_white, _sw_k); // S083 Отсвет на земле
if (_sw_lit) draw_sprite_ext(spr_swc_pool_391, 0, _sw_lx + 3 * _sw_m.facing, FLOOR_Y - 2, 1, 1, 0, c_white, 1); // S084 Отсвет на земле
draw_sprite_ext(spr_swc_pool_239, 0, 239, 468, 1, 1, 0, c_white, 1); // S085 Отсвет на земле
draw_sprite_ext(spr_swc_pool_165, 0, 165, 468, 1, 1, 0, c_white, 1); // S086 Отсвет на земле
draw_sprite_ext(spr_swc_pool_114, 0, 114, 468, 1, 1, 0, c_white, 1); // S087 Отсвет на земле
draw_sprite_ext(spr_swc_pool_552, 0, 552, 468, 1, 1, 0, c_white, 1); // S088 Отсвет на земле
gpu_set_blendmode(bm_normal);
if (_sw_present) draw_sprite_ext(spr_swc_shadow_max, 0, round(_sw_m.x + SIDE_BW * 0.5), FLOOR_Y - 1, 1, 1, 0, c_white, 1); // S089 Контактная тень Макс
if (_sw_k > 0) draw_sprite_ext(spr_swc_shadow_keeper, 0, 653, 469, 1, 1, 0, c_white, _sw_k); // S090 Контактная тень Хранителя
draw_sprite_ext(spr_swc_shadow_792, 0, 792, 469, 1, 1, 0, c_white, 1); // S091 Контактная тень
draw_sprite_ext(spr_swc_shadow_105, 0, 105, 469, 1, 1, 0, c_white, 1); // S092 Контактная тень
draw_sprite_ext(spr_swc_shadow_239, 0, 239, 469, 1, 1, 0, c_white, 1); // S093 Контактная тень
draw_sprite_ext(spr_swc_shadow_425, 0, 425, 469, 1, 1, 0, c_white, 1); // S094 Контактная тень
draw_sprite_ext(spr_swc_shadow_730, 0, 730, 469, 1, 1, 0, c_white, 1); // S095 Контактная тень
draw_sprite_ext(spr_swc_shadow_860, 0, 860, 469, 1, 1, 0, c_white, 1); // S096 Контактная тень

// Свет у пола
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_swc_lake_stars, 0, 124, 305, 1, 1, 0, c_white, 0.91 + 0.09 * sin(flick / 33 + 6)); // S097 Искры на воде
if (_sw_lit) draw_sprite_ext(spr_swc_max_warm, 0, _sw_lx, _sw_ly, 1, 1, 0, c_white, 1); // S098 Тёплый свет за Макс
if (_sw_k > 0) draw_sprite_ext(spr_swc_keeper_aura, 0, 653, 439, 1, 1, 0, c_white, _sw_k); // S099 Свет Хранителя

// Алтарь
gpu_set_blendmode(bm_normal);
if (!T3.sword_received) draw_sprite_ext(spr_swc_sword, 0, ALTAR_X, FLOOR_Y - 34, 1, 1, 0, c_white, 1); // S100 Меч героя
draw_sprite_ext(spr_swc_plinth, 0, ALTAR_X, FLOOR_Y, 1, 1, 0, c_white, 1); // S101 Постамент со спиралью
gpu_set_blendmode(bm_normal);
draw_set_color(c_white);
draw_set_alpha(1);
