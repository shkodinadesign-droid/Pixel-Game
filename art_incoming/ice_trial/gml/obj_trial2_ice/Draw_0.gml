// rm_trial_2_ice • obj_trial2_ice • Draw_0 • полный текст события
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// Дальний план
draw_sprite_ext(spr_it2_lake, 0, 0, 0, 1, 1, 0, c_white, 1); // I001 Подземное озеро
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_it2_falls_115, 0, 115, 405, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 30))); // I002 Брызги водопада
draw_sprite_ext(spr_it2_falls_894, 0, 894, 405, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 31))); // I003 Брызги водопада
draw_sprite_ext(spr_it2_distance, 0, 0, 35, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 32))); // I004 Дальние искры
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_it2_cavern, 0, 0, 0, 1, 1, 0, c_white, 1); // I005 Края пещеры

// Дальние фонари
draw_sprite_ext(spr_it2_wire_55, 0, 55, 0, 1, 1, 0, c_white, 1); // I006 Цепь фонаря
draw_sprite_ext(spr_it2_lamp, 0, 55, 311, 1, 1, 0, c_white, 1); // I007 Подвесной фонарь
draw_sprite_ext(spr_it2_wire_155, 0, 155, 0, 1, 1, 0, c_white, 1); // I008 Цепь фонаря
draw_sprite_ext(spr_it2_lamp_02, 0, 155, 148, 1, 1, 0, c_white, 1); // I009 Подвесной фонарь
draw_sprite_ext(spr_it2_wire_820, 0, 820, 0, 1, 1, 0, c_white, 1); // I010 Цепь фонаря
draw_sprite_ext(spr_it2_lamp_03, 0, 820, 252, 1, 1, 0, c_white, 1); // I011 Подвесной фонарь
draw_sprite_ext(spr_it2_wire_865, 0, 865, 0, 1, 1, 0, c_white, 1); // I012 Цепь фонаря
draw_sprite_ext(spr_it2_lamp_04, 0, 865, 157, 1, 1, 0, c_white, 1); // I013 Подвесной фонарь

// Верхний свод
draw_sprite_ext(spr_it2_vault, 0, 32, -32, 1, 1, 0, c_white, 1); // I014 Каменный свод
draw_sprite_ext(spr_it2_vault_02, 0, 142, -58, -1, 1, 0, c_white, 1); // I015 Каменный свод
draw_sprite_ext(spr_it2_vault_03, 0, 249, -35, 1, 1, 0, c_white, 1); // I016 Каменный свод
draw_sprite_ext(spr_it2_vault_04, 0, 382, -61, -1, 1, 0, c_white, 1); // I017 Каменный свод
draw_sprite_ext(spr_it2_vault_05, 0, 512, -68, 1, 1, 0, c_white, 1); // I018 Каменный свод
draw_sprite_ext(spr_it2_vault_06, 0, 654, -56, 1, 1, 0, c_white, 1); // I019 Каменный свод
draw_sprite_ext(spr_it2_vault_07, 0, 796, -60, -1, 1, 0, c_white, 1); // I020 Каменный свод
draw_sprite_ext(spr_it2_vault_08, 0, 937, -52, 1, 1, 0, c_white, 1); // I021 Каменный свод
draw_sprite_ext(spr_it2_glacier, 0, 115, -37, -1, 1, 0, c_white, 1); // I022 Ледяной навес
draw_sprite_ext(spr_it2_glacier_02, 0, 31, 17, 1, 1, 0, c_white, 1); // I023 Ледяной навес
draw_sprite_ext(spr_it2_glacier_03, 0, 922, -23, -1, 1, 0, c_white, 1); // I024 Ледяной навес
draw_sprite_ext(spr_it2_glacier_04, 0, 800, -17, 1, 1, 0, c_white, 1); // I025 Ледяной навес
draw_sprite_ext(spr_it2_glacier_05, 0, 871, -44, 1, 1, 0, c_white, 1); // I026 Ледяной навес
draw_sprite_ext(spr_it2_bells, 0, 198, -10, 1, 1, 0, c_white, 1); // I027 Ледяные колокольчики
draw_sprite_ext(spr_it2_bells_02, 0, 737, -4, -1, 1, 0, c_white, 1); // I028 Ледяные колокольчики
draw_sprite_ext(spr_it2_vault_09, 0, 0, -6, -1, 1, 0, c_white, 1); // I029 Каменный свод
draw_sprite_ext(spr_it2_vault_10, 0, 991, -13, 1, 1, 0, c_white, 1); // I030 Каменный свод

// Северная стена
draw_sprite_ext(spr_it2_masonry, 0, 209, 0, 1, 1, 0, c_white, 1); // I031 Северная стена
draw_sprite_ext(spr_it2_pillar, 0, 215, 178, 1, 1, 0, c_white, 1); // I032 Колонна со звездой
draw_sprite_ext(spr_it2_pillar_02, 0, 746, 178, -1, 1, 0, c_white, 1); // I033 Колонна со звездой
draw_sprite_ext(spr_it2_pillar_03, 0, 479, 178, 1, 1, 0, c_white, 1); // I034 Колонна со звездой
draw_sprite_ext(spr_it2_moonflag, 0, 262, 155, 1, 1, 0, c_white, 1); // I035 Лунное знамя
draw_sprite_ext(spr_it2_moonflag_02, 0, 699, 153, -1, 1, 0, c_white, 1); // I036 Лунное знамя
draw_sprite_ext(spr_it2_portal, 0, 608, 177, 1, 1, 0, c_white, 1); // I037 Арка двери
draw_sprite_ext(spr_it2_alcove, 0, 608, 166, 1, 1, 0, c_white, 1); // I038 Ниша двери
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_it2_alcove_glow, 0, 608, 121, 1, 1, 0, c_white, 1); // I039 Свет ниши
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_it2_hint_frame, 0, 360, 104, 1, 1, 0, c_white, 1); // I040 Оправа образца
draw_sprite_ext(spr_it2_wire_447, 0, 447, 0, 1, 1, 0, c_white, 1); // I041 Цепь фонаря
draw_sprite_ext(spr_it2_lamp_05, 0, 447, 140, 1, 1, 0, c_white, 1); // I042 Подвесной фонарь
draw_sprite_ext(spr_it2_wire_516, 0, 516, 0, 1, 1, 0, c_white, 1); // I043 Цепь фонаря
draw_sprite_ext(spr_it2_lamp_06, 0, 516, 116, 1, 1, 0, c_white, 1); // I044 Подвесной фонарь

// Иней над дверью
draw_sprite_ext(spr_it2_glacier_06, 0, 277, -34, 1, 1, 0, c_white, 1); // I045 Ледяной навес
draw_sprite_ext(spr_it2_glacier_07, 0, 367, -42, 1, 1, 0, c_white, 1); // I046 Ледяной навес
draw_sprite_ext(spr_it2_glacier_08, 0, 448, -34, 1, 1, 0, c_white, 1); // I047 Ледяной навес
draw_sprite_ext(spr_it2_glacier_09, 0, 495, -38, -1, 1, 0, c_white, 1); // I048 Ледяной навес
draw_sprite_ext(spr_it2_glacier_10, 0, 584, -37, 1, 1, 0, c_white, 1); // I049 Ледяной навес
draw_sprite_ext(spr_it2_glacier_11, 0, 698, -31, -1, 1, 0, c_white, 1); // I050 Ледяной навес
draw_sprite_ext(spr_it2_vault_11, 0, 736, -36, 1, 1, 0, c_white, 1); // I051 Каменный свод
draw_sprite_ext(spr_it2_vault_12, 0, 244, -45, -1, 1, 0, c_white, 1); // I052 Каменный свод
draw_sprite_ext(spr_it2_quartz, 0, 252, 177, 1, 1, 0, c_white, 1); // I053 Голубая друза
draw_sprite_ext(spr_it2_quartz, 0, 709, 176, -1, 1, 0, c_white, 1); // I054 Голубая друза
draw_sprite_ext(spr_it2_quartz_02, 0, 532, 177, 1, 1, 0, c_white, 1); // I055 Голубая друза
draw_sprite_ext(spr_it2_quartz_03, 0, 434, 176, -1, 1, 0, c_white, 1); // I056 Голубая друза

// Лёд и отражения
draw_sprite_ext(spr_it2_floor, 0, 224, 176, 1, 1, 0, c_white, 1); // I057 Ледяной пол
draw_sprite_ext(spr_it2_entry, 0, 448, 496, 1, 1, 0, c_white, 1); // I058 Проход в арену
draw_sprite_ext(spr_it2_reflection, 0, 224, 177, 1, 1, 0, c_white, 1); // I059 Отражение стены
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_it2_pool_349_283, 0, 349, 283, 1, 1, 0, c_white, 1); // I060 Свет подо льдом
draw_sprite_ext(spr_it2_pool_624_192, 0, 624, 192, 1, 1, 0, c_white, 1); // I061 Свет подо льдом
draw_sprite_ext(spr_it2_pool_675_313, 0, 675, 313, 1, 1, 0, c_white, 1); // I062 Свет подо льдом
draw_sprite_ext(spr_it2_pool_283_404, 0, 283, 404, 1, 1, 0, c_white, 1); // I063 Свет подо льдом
draw_sprite_ext(spr_it2_pool_484_443, 0, 484, 443, 1, 1, 0, c_white, 1); // I064 Свет подо льдом
draw_sprite_ext(spr_it2_pool_701_411, 0, 701, 411, 1, 1, 0, c_white, 1); // I065 Свет подо льдом
draw_sprite_ext(spr_it2_pool_484_515, 0, 484, 515, 1, 1, 0, c_white, 1); // I066 Свет подо льдом
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_it2_crack_226, 0, 226, 368, 1, 1, 0, c_white, 1); // I067 Трещина
draw_sprite_ext(spr_it2_crack_255, 0, 255, 356, 1, 1, 0, c_white, 1); // I068 Трещина
draw_sprite_ext(spr_it2_crack_735, 0, 735, 249, 1, 1, 0, c_white, 1); // I069 Трещина
draw_sprite_ext(spr_it2_crack_686, 0, 686, 266, 1, 1, 0, c_white, 1); // I070 Трещина
draw_sprite_ext(spr_it2_crack_729, 0, 729, 429, 1, 1, 0, c_white, 1); // I071 Трещина
draw_sprite_ext(spr_it2_crack_684, 0, 684, 402, 1, 1, 0, c_white, 1); // I072 Трещина
draw_sprite_ext(spr_it2_crack_286, 0, 286, 495, 1, 1, 0, c_white, 1); // I073 Трещина
draw_sprite_ext(spr_it2_crack_337, 0, 337, 461, 1, 1, 0, c_white, 1); // I074 Трещина
draw_sprite_ext(spr_it2_crack_523, 0, 523, 176, 1, 1, 0, c_white, 1); // I075 Трещина
draw_sprite_ext(spr_it2_crack_512, 0, 512, 202, 1, 1, 0, c_white, 1); // I076 Трещина
draw_sprite_ext(spr_it2_crack_575, 0, 575, 495, 1, 1, 0, c_white, 1); // I077 Трещина
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_it2_glints, 0, 240, 193, 1, 1, 0, c_white, (0.9 + 0.1 * cos((flick - 12) / 38))); // I078 Риски на льду
draw_sprite_ext(spr_it2_fillet, 0, 233, 186, 1, 1, 0, c_white, 1); // I079 Ледяная кайма
draw_sprite_ext(spr_it2_corner_237_190, 0, 237, 190, 1, 1, 0, c_white, 1); // I080 Угол каймы
draw_sprite_ext(spr_it2_corner_237_482, 0, 237, 482, 1, 1, 0, c_white, 1); // I081 Угол каймы
draw_sprite_ext(spr_it2_corner_722_190, 0, 722, 190, 1, 1, 0, c_white, 1); // I082 Угол каймы
draw_sprite_ext(spr_it2_corner_722_482, 0, 722, 482, 1, 1, 0, c_white, 1); // I083 Угол каймы

// Западный край
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_it2_rail_224, 0, 197, 174, 1, 1, 0, c_white, 1); // I084 Левый борт
draw_sprite_ext(spr_it2_clasp_224_222, 0, 209, 222, 1, 1, 0, c_white, 1); // I085 Застёжка с самоцветом
draw_sprite_ext(spr_it2_clasp_224_360, 0, 209, 360, 1, 1, 0, c_white, 1); // I086 Застёжка с самоцветом
draw_sprite_ext(spr_it2_clasp_224_473, 0, 209, 473, 1, 1, 0, c_white, 1); // I087 Застёжка с самоцветом
draw_sprite_ext(spr_it2_stalag_big, 0, 201, 511, -1, 1, 0, c_white, 1); // I088 Скальные пики
draw_sprite_ext(spr_it2_quartz_04, 0, 194, 308, 1, 1, 0, c_white, 1); // I089 Голубая друза
draw_sprite_ext(spr_it2_jewel, 0, 188, 317, -1, 1, 0, c_white, 1); // I090 Кристаллы
draw_sprite_ext(spr_it2_rock_big, 0, 196, 337, -1, 1, 0, c_white, 1); // I091 Валун
draw_sprite_ext(spr_it2_quartz_05, 0, 202, 316, -1, 1, 0, c_white, 1); // I092 Голубая друза
draw_sprite_ext(spr_it2_glacier_12, 0, 193, 323, -1, 1, 0, c_white, 1); // I093 Ледяной навес

// Восточный край
draw_sprite_ext(spr_it2_rail_735, 0, 736, 174, 1, 1, 0, c_white, 1); // I094 Правый борт
draw_sprite_ext(spr_it2_clasp_735_222, 0, 750, 222, 1, 1, 0, c_white, 1); // I095 Застёжка с самоцветом
draw_sprite_ext(spr_it2_clasp_735_360, 0, 750, 360, 1, 1, 0, c_white, 1); // I096 Застёжка с самоцветом
draw_sprite_ext(spr_it2_clasp_735_473, 0, 750, 473, 1, 1, 0, c_white, 1); // I097 Застёжка с самоцветом
draw_sprite_ext(spr_it2_stalag_big_02, 0, 758, 511, 1, 1, 0, c_white, 1); // I098 Скальные пики
draw_sprite_ext(spr_it2_quartz_04, 0, 765, 308, -1, 1, 0, c_white, 1); // I099 Голубая друза
draw_sprite_ext(spr_it2_jewel, 0, 771, 317, 1, 1, 0, c_white, 1); // I100 Кристаллы
draw_sprite_ext(spr_it2_rock_big, 0, 763, 337, 1, 1, 0, c_white, 1); // I101 Валун
draw_sprite_ext(spr_it2_quartz_05, 0, 757, 316, 1, 1, 0, c_white, 1); // I102 Голубая друза
draw_sprite_ext(spr_it2_glacier_12, 0, 766, 323, 1, 1, 0, c_white, 1); // I103 Ледяной навес

// Вход из арены
draw_sprite_ext(spr_it2_lip_196, 0, 196, 496, 1, 1, 0, c_white, 1); // I104 Левая кромка
draw_sprite_ext(spr_it2_lip_512, 0, 512, 496, 1, 1, 0, c_white, 1); // I105 Правая кромка
draw_sprite_ext(spr_it2_stand_434, 0, 434, 501, 1, 1, 0, c_white, 1); // I106 Опора полумесяца
draw_sprite_ext(spr_it2_moon, 0, 434, 495, 1, 1, 0, c_white, 1); // I107 Месяц со звездой
draw_sprite_ext(spr_it2_stand_526, 0, 526, 501, 1, 1, 0, c_white, 1); // I108 Опора полумесяца
draw_sprite_ext(spr_it2_moon, 0, 526, 495, -1, 1, 0, c_white, 1); // I109 Месяц со звездой
draw_sprite_ext(spr_it2_glacier_13, 0, 270, 505, 1, 1, 0, c_white, 1); // I110 Ледяной навес
draw_sprite_ext(spr_it2_glacier_14, 0, 351, 506, -1, 1, 0, c_white, 1); // I111 Ледяной навес
draw_sprite_ext(spr_it2_glacier_15, 0, 607, 508, -1, 1, 0, c_white, 1); // I112 Ледяной навес
draw_sprite_ext(spr_it2_glacier_16, 0, 704, 505, 1, 1, 0, c_white, 1); // I113 Ледяной навес
draw_sprite_ext(spr_it2_chain, 0, 379, 502, 1, 1, 0, c_white, 1); // I114 Цепь со звёздами
draw_sprite_ext(spr_it2_chain, 0, 581, 502, 1, 1, 0, c_white, 1); // I115 Цепь со звёздами

// Передний план
draw_sprite_ext(spr_it2_stalag_big_03, 0, 167, 506, -1, 1, 0, c_white, 1); // I116 Скальные пики
draw_sprite_ext(spr_it2_rock_big_02, 0, 103, 509, 1, 1, 0, c_white, 1); // I117 Валун
draw_sprite_ext(spr_it2_stalag_big_04, 0, 60, 512, 1, 1, 0, c_white, 1); // I118 Скальные пики
draw_sprite_ext(spr_it2_stalag_small, 0, 86, 522, 1, 1, 0, c_white, 1); // I119 Сталагмиты
draw_sprite_ext(spr_it2_rock_big_03, 0, 181, 521, 1, 1, 0, c_white, 1); // I120 Валун
draw_sprite_ext(spr_it2_quartz_06, 0, 121, 516, 1, 1, 0, c_white, 1); // I121 Голубая друза
draw_sprite_ext(spr_it2_jewel_02, 0, 70, 514, 1, 1, 0, c_white, 1); // I122 Кристаллы
draw_sprite_ext(spr_it2_candles, 0, 180, 517, 1, 1, 0, c_white, 1); // I123 Свечи
draw_sprite_ext(spr_it2_fern, 0, 16, 525, -1, 1, 0, c_white, 1); // I124 Папоротник
draw_sprite_ext(spr_it2_rock_small, 0, 75, 533, 1, 1, 0, c_white, 1); // I125 Малый камень
draw_sprite_ext(spr_it2_crystal_mid, 0, 40, 509, 1, 1, 0, c_white, 1); // I126 Лиловая друза
draw_sprite_ext(spr_it2_shroom, 0, 104, 535, 1, 1, 0, c_white, 1); // I127 Светящиеся грибы
draw_sprite_ext(spr_it2_fern_02, 0, 155, 539, 1, 1, 0, c_white, 1); // I128 Папоротник
draw_sprite_ext(spr_it2_rock_big_04, 0, 778, 537, -1, 1, 0, c_white, 1); // I129 Валун
draw_sprite_ext(spr_it2_stalag_big_05, 0, 796, 512, 1, 1, 0, c_white, 1); // I130 Скальные пики
draw_sprite_ext(spr_it2_stalag_small_02, 0, 863, 516, -1, 1, 0, c_white, 1); // I131 Сталагмиты
draw_sprite_ext(spr_it2_rock_big_05, 0, 905, 522, -1, 1, 0, c_white, 1); // I132 Валун
draw_sprite_ext(spr_it2_stalag_big_06, 0, 931, 517, 1, 1, 0, c_white, 1); // I133 Скальные пики
draw_sprite_ext(spr_it2_quartz_07, 0, 852, 534, -1, 1, 0, c_white, 1); // I134 Голубая друза
draw_sprite_ext(spr_it2_quartz_08, 0, 769, 527, 1, 1, 0, c_white, 1); // I135 Голубая друза
draw_sprite_ext(spr_it2_candles_02, 0, 800, 525, -1, 1, 0, c_white, 1); // I136 Свечи
draw_sprite_ext(spr_it2_jewel_03, 0, 938, 525, -1, 1, 0, c_white, 1); // I137 Кристаллы
draw_sprite_ext(spr_it2_fern_03, 0, 905, 540, 1, 1, 0, c_white, 1); // I138 Папоротник
draw_sprite_ext(spr_it2_rock_small_02, 0, 813, 546, -1, 1, 0, c_white, 1); // I139 Малый камень
draw_sprite_ext(spr_it2_shroom_02, 0, 794, 547, -1, 1, 0, c_white, 1); // I140 Светящиеся грибы
draw_sprite_ext(spr_it2_stalag_big_07, 0, 195, 563, -1, 1, 0, c_white, 1); // I141 Скальные пики
draw_sprite_ext(spr_it2_rock_big_06, 0, 40, 567, 1, 1, 0, c_white, 1); // I142 Валун
draw_sprite_ext(spr_it2_rock_big_07, 0, 147, 578, 1, 1, 0, c_white, 1); // I143 Валун
draw_sprite_ext(spr_it2_rock_big_08, 0, 971, 553, 1, 1, 0, c_white, 1); // I144 Валун
draw_sprite_ext(spr_it2_stalag_big_08, 0, 964, 499, -1, 1, 0, c_white, 1); // I145 Скальные пики
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// I146–I157. Один проход существующего массива.
for (var i = 0; i < array_length(decor); i++) { var d = decor[i]; draw_sprite(d[0], 0, d[1], d[2]); }

// Магический круг
draw_sprite_ext(spr_it2_rune_shadow, 0, 360, 296, 1, 1, 0, c_white, 1); // I158 Тень рун
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_it2_rune_ring, 0, 360, 296, 1, 1, 0, c_white, (0.97 + 0.03 * cos((flick - 12) / 32))); // I159 Печать пятнашек
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// I160, I161. Маска ног остаётся у живого obj_max. Отражаем только его текущий кадр.
var _it_m = instance_find(obj_max, 0);
if (instance_exists(_it_m)) {
    var _it_cx = floor((_it_m.bbox_left + _it_m.bbox_right) / 2 + 0.5);
    var _it_cy = round(_it_m.bbox_bottom);
    var _it_sp = _it_m.sprite_index;
    var _it_flip = variable_instance_exists(_it_m, "max_flip") && _it_m.max_flip < 0;
    var _it_sx = _it_flip ? -1 : 1;
    if (_it_sp >= 0 && sprite_get_width(_it_sp) == 32 && sprite_get_height(_it_sp) == 48) {
        // Ровно 42 строки. В проходе подрезаем отображение по границе льда.
        for (var _it_i = 0; _it_i < 42; _it_i++) {
            var _it_y = _it_cy + 3 + _it_i;
            if (_it_y >= room_height) break;
            if (_it_y < FLOOR_Y1) continue;
            var _it_x = round(_it_m.x) + round(sin(_it_i * 1.67) * 0.94);
            var _it_l = max(_it_x, _it_y >= FLOOR_Y2 ? ENT_X1 : FLOOR_X1);
            var _it_r = min(_it_x + 32, _it_y >= FLOOR_Y2 ? ENT_X2 : FLOOR_X2);
            if (_it_l >= _it_r) continue;
            var _it_src = _it_flip ? _it_x + 32 - _it_r : _it_l - _it_x;
            draw_sprite_part_ext(_it_sp, floor(_it_m.image_index), _it_src, 47 - _it_i, _it_r - _it_l, 1,
                _it_flip ? _it_r : _it_l, _it_y, _it_sx, 1, c_white, 0.33 * (1 - _it_i / 42) * _it_m.image_alpha);
        }
    }
    draw_sprite(spr_it2_shadow, 0, _it_cx, _it_cy); // I161
}
// табличка-образец: тот же мастер-рисунок, в центре — знак ключа
draw_sprite(spr_it2_hint, 0, HX, HY);
draw_sprite(spr_it2_hint_key, 0, HX + 56, HY + 56);

// серебряная дверь: 0 закрыта, 1 приоткрыта, 2 открыта
var _df = T2.door_open ? ((door_t < 13) ? 1 : 2) : 0;            // ~220 мс приоткрыта
var _it_doors = [spr_it2_door_0, spr_it2_door_1, spr_it2_door_2];
draw_sprite(_it_doors[_df], 0, DOOR_X, DOOR_Y); // I164

// поле: основание -> ключ -> ледяная корка -> плиты
draw_sprite(spr_it2_board, 0, BX, BY);
var _kx = cell_x(4), _ky = cell_y(4);
if (!T2.key_collected) {
    draw_sprite(spr_trial2_silver_key, 0, _kx + 16, _ky + 16 + round(sin(flick / 30)));
    if ((flick div 8) mod 12 == 0) { draw_set_color(c_white); draw_point(_kx + 12, _ky + 12); draw_point(_kx + 13, _ky + 11); }   // блеск
}
// корка полупрозрачная (0.68) — ключ слегка виден подо льдом; раскол ~180 мс на кадр, один раз
if (!T2.solved) draw_sprite_ext(spr_trial2_key_ice, 0, _kx, _ky, 1, 1, 0, c_white, 0.68);
else if (solve_t < 999) {
    var _fr = (solve_t < 30) ? 0 : ((solve_t < 41) ? 1 : ((solve_t < 52) ? 2 : 3));
    if (_fr < 3) draw_sprite_ext(spr_trial2_key_ice, _fr, _kx, _ky, 1, 1, 0, c_white, 0.68);
}
// I168…I175. Индексы в массиве от 0 до 7, значения на поле от 1 до 8.
var _it_tiles = [spr_it2_tile_1, spr_it2_tile_2, spr_it2_tile_3, spr_it2_tile_4,
                 spr_it2_tile_5, spr_it2_tile_6, spr_it2_tile_7, spr_it2_tile_8];
for (var i = 0; i < 9; i++) {
    var _id = T2.board[i];
    if (_id == 0) continue;
    var _px = cell_x(i), _py = cell_y(i);
    if (!is_undefined(anim) && anim.id == _id) {
        var _k = anim.t / ANIM_LEN; _k = 1 - (1 - _k) * (1 - _k);           // мягкая остановка
        _px = round(lerp(cell_x(anim.from), cell_x(anim.to), _k));
        _py = round(lerp(cell_y(anim.from), cell_y(anim.to), _k));
    }
    draw_sprite(_it_tiles[_id - 1], 0, _px, _py);               // готовая плита: кадр = фрагмент - 1
}
draw_set_color(c_white);
// I229. За героиней, чтобы силуэт оставался чётким. В предпросмотре это имитирует I247.
if (instance_exists(_it_m)) {
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_it2_warmth, 0, _it_cx, _it_cy - 6, 1, 1, 0, c_white, 0.97 + 0.03 * cos((flick - 12) / 9));
    gpu_set_blendmode(bm_normal);
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
