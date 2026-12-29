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

// Дальний план
if (_kt_min < 1096 && _kt_max > 0) draw_sprite_ext(spr_kt_west, 0, 0, 0, 1, 1, 0, c_white, 1); // K001 Левый зал с акведуком
if (_kt_min < 2224 && _kt_max > 1096) draw_sprite_ext(spr_kt_lake, 0, 1096, 0, 1, 1, 0, c_white, 1); // K002 Озеро под деревом
if (_kt_min < 2592 && _kt_max > 2224) draw_sprite_ext(spr_kt_east, 0, 2224, 0, 1, 1, 0, c_white, 1); // K003 Правая галерея
if (_kt_min < 1944 && _kt_max > 1365) draw_sprite_ext(spr_kt_willow, 0, 1660, 395, 1, 1, 0, c_white, 1); // K004 Древо доброты
if (_kt_min < 864 && _kt_max > 0) draw_sprite_ext(spr_kt_wall_1, 0, 0, 0, 1, 1, 0, c_white, 1); // K005 Боковая кладка · 1
if (_kt_min < 1728 && _kt_max > 864) draw_sprite_ext(spr_kt_wall_2, 0, 864, 0, 1, 1, 0, c_white, 1); // K006 Боковая кладка · 2
if (_kt_min < 2592 && _kt_max > 1728) draw_sprite_ext(spr_kt_wall_3, 0, 1728, 0, 1, 1, 0, c_white, 1); // K007 Боковая кладка · 3

// Свет на воде
gpu_set_blendmode(bm_add);
if (_kt_min < 676 && _kt_max > 50) draw_sprite_ext(spr_kt_reflection_372, 0, 372, 390, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 29))); // K008 Водная дымка и отражения
if (_kt_min < 1026 && _kt_max > 536) draw_sprite_ext(spr_kt_reflection_771, 0, 771, 395, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 30))); // K009 Водная дымка и отражения
if (_kt_min < 2240 && _kt_max > 1167) draw_sprite_ext(spr_kt_reflection_1681, 0, 1681, 389, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 31))); // K010 Водная дымка и отражения
if (_kt_min < 2586 && _kt_max > 2181) draw_sprite_ext(spr_kt_reflection_2397, 0, 2397, 394, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 32))); // K011 Водная дымка и отражения
if (_kt_min < 257 && _kt_max > 154) draw_sprite_ext(spr_kt_falls_205, 0, 205, 393, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 33))); // K012 Брызги водопада
if (_kt_min < 369 && _kt_max > 266) draw_sprite_ext(spr_kt_falls_317, 0, 317, 393, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 34))); // K013 Брызги водопада
if (_kt_min < 489 && _kt_max > 386) draw_sprite_ext(spr_kt_falls_437, 0, 437, 393, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 35))); // K014 Брызги водопада
if (_kt_min < 1232 && _kt_max > 1129) draw_sprite_ext(spr_kt_falls_1180, 0, 1180, 382, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 36))); // K015 Брызги водопада
if (_kt_min < 1300 && _kt_max > 1197) draw_sprite_ext(spr_kt_falls_1248, 0, 1248, 382, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 37))); // K016 Брызги водопада
if (_kt_min < 1374 && _kt_max > 1271) draw_sprite_ext(spr_kt_falls_1322, 0, 1322, 382, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 38))); // K017 Брызги водопада
if (_kt_min < 1998 && _kt_max > 1895) draw_sprite_ext(spr_kt_falls_1946, 0, 1946, 382, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 39))); // K018 Брызги водопада
if (_kt_min < 2076 && _kt_max > 1973) draw_sprite_ext(spr_kt_falls_2024, 0, 2024, 382, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 21))); // K019 Брызги водопада
if (_kt_min < 861 && _kt_max > 186) draw_sprite_ext(spr_kt_stars_1, 0, 186, 381, 1, 1, 0, c_white, 1); // K020 Искры на воде · 1
if (_kt_min < 1902 && _kt_max > 1312) draw_sprite_ext(spr_kt_stars_2, 0, 1312, 390, 1, 1, 0, c_white, 1); // K021 Искры на воде · 2
if (_kt_min < 2360 && _kt_max > 2009) draw_sprite_ext(spr_kt_stars_3, 0, 2009, 381, 1, 1, 0, c_white, 1); // K022 Искры на воде · 3

// Аркады и подвески
gpu_set_blendmode(bm_normal);
if (_kt_min < 136 && _kt_max > -77) draw_sprite_ext(spr_kt_archway, 0, 30, 470, 1, 1, 0, c_white, 1); // K023 Стрельчатая арка
if (_kt_min < 1198 && _kt_max > 960) draw_sprite_ext(spr_kt_archway_02, 0, 1079, 470, 1, 1, 0, c_white, 1); // K024 Стрельчатая арка
if (_kt_min < 2646 && _kt_max > 2433) draw_sprite_ext(spr_kt_archway_03, 0, 2540, 470, 1, 1, 0, c_white, 1); // K025 Стрельчатая арка
if (_kt_min < 505 && _kt_max > 424) draw_sprite_ext(spr_kt_column_464, 0, 464, 470, 1, 1, 0, c_white, 1); // K026 Каменная колонна
if (_kt_min < 494 && _kt_max > 435) draw_sprite_ext(spr_kt_pennant, 0, 464, 297, 1, 1, 0, c_white, 1); // K027 Знамя доброты
if (_kt_min < 995 && _kt_max > 914) draw_sprite_ext(spr_kt_column_954, 0, 954, 470, 1, 1, 0, c_white, 1); // K028 Каменная колонна
if (_kt_min < 984 && _kt_max > 923) draw_sprite_ext(spr_kt_flag, 0, 954, 305, 1, 1, 0, c_white, 1); // K029 Знамя Хранителя
if (_kt_min < 1239 && _kt_max > 1158) draw_sprite_ext(spr_kt_column_1199, 0, 1199, 470, 1, 1, 0, c_white, 1); // K030 Каменная колонна
if (_kt_min < 1228 && _kt_max > 1169) draw_sprite_ext(spr_kt_pennant, 0, 1199, 300, -1, 1, 0, c_white, 1); // K031 Знамя доброты
if (_kt_min < 2142 && _kt_max > 2061) draw_sprite_ext(spr_kt_column_2101, 0, 2101, 470, 1, 1, 0, c_white, 1); // K032 Каменная колонна
if (_kt_min < 2131 && _kt_max > 2072) draw_sprite_ext(spr_kt_pennant, 0, 2101, 271, 1, 1, 0, c_white, 1); // K033 Знамя доброты
if (_kt_min < 2294 && _kt_max > 2213) draw_sprite_ext(spr_kt_column_2254, 0, 2254, 470, 1, 1, 0, c_white, 1); // K034 Каменная колонна
if (_kt_min < 2285 && _kt_max > 2224) draw_sprite_ext(spr_kt_flag, 0, 2254, 307, -1, 1, 0, c_white, 1); // K035 Знамя Хранителя
if (_kt_min < 218 && _kt_max > 29) draw_sprite_ext(spr_kt_chain, 0, 123, 102, 1, 1, 0, c_white, 1); // K036 Звёздная цепь
if (_kt_min < 532 && _kt_max > 349) draw_sprite_ext(spr_kt_chain_02, 0, 441, 102, -1, 1, 0, c_white, 1); // K037 Звёздная цепь
if (_kt_min < 1044 && _kt_max > 817) draw_sprite_ext(spr_kt_chain_03, 0, 930, 123, 1, 1, 0, c_white, 1); // K038 Звёздная цепь
if (_kt_min < 1324 && _kt_max > 1107) draw_sprite_ext(spr_kt_chain_04, 0, 1216, 118, -1, 1, 0, c_white, 1); // K039 Звёздная цепь
if (_kt_min < 2171 && _kt_max > 1982) draw_sprite_ext(spr_kt_chain_05, 0, 2076, 75, 1, 1, 0, c_white, 1); // K040 Звёздная цепь
if (_kt_min < 2399 && _kt_max > 2184) draw_sprite_ext(spr_kt_chain_06, 0, 2292, 79, -1, 1, 0, c_white, 1); // K041 Звёздная цепь
if (_kt_min < 2476 && _kt_max > 2304) draw_sprite_ext(spr_kt_chain_07, 0, 2390, 53, 1, 1, 0, c_white, 1); // K042 Звёздная цепь

// Подвесные фонари
if (_kt_min < 66 && _kt_max > 61) draw_sprite_ext(spr_kt_wire_63, 0, 63, 110, 1, 1, 0, c_white, 1); // K043 Цепь фонаря
if (_kt_min < 76 && _kt_max > 51) draw_sprite_ext(spr_kt_lamp, 0, 63, 314, 1, 1, 0, c_white, 1); // K044 Подвесной фонарь
if (_kt_min < 288 && _kt_max > 283) draw_sprite_ext(spr_kt_wire_285, 0, 285, 110, 1, 1, 0, c_white, 1); // K045 Цепь фонаря
if (_kt_min < 293 && _kt_max > 277) draw_sprite_ext(spr_kt_lamp_02, 0, 285, 230, 1, 1, 0, c_white, 1); // K046 Подвесной фонарь
if (_kt_min < 529 && _kt_max > 524) draw_sprite_ext(spr_kt_wire_526, 0, 526, 110, 1, 1, 0, c_white, 1); // K047 Цепь фонаря
if (_kt_min < 535 && _kt_max > 517) draw_sprite_ext(spr_kt_lamp_03, 0, 526, 306, 1, 1, 0, c_white, 1); // K048 Подвесной фонарь
if (_kt_min < 880 && _kt_max > 875) draw_sprite_ext(spr_kt_wire_877, 0, 877, 110, 1, 1, 0, c_white, 1); // K049 Цепь фонаря
if (_kt_min < 886 && _kt_max > 869) draw_sprite_ext(spr_kt_lamp_04, 0, 877, 249, 1, 1, 0, c_white, 1); // K050 Подвесной фонарь
if (_kt_min < 1079 && _kt_max > 1074) draw_sprite_ext(spr_kt_wire_1076, 0, 1076, 110, 1, 1, 0, c_white, 1); // K051 Цепь фонаря
if (_kt_min < 1087 && _kt_max > 1066) draw_sprite_ext(spr_kt_lamp_05, 0, 1076, 320, 1, 1, 0, c_white, 1); // K052 Подвесной фонарь
if (_kt_min < 1272 && _kt_max > 1267) draw_sprite_ext(spr_kt_wire_1269, 0, 1269, 110, 1, 1, 0, c_white, 1); // K053 Цепь фонаря
if (_kt_min < 1281 && _kt_max > 1259) draw_sprite_ext(spr_kt_lamp_06, 0, 1269, 296, 1, 1, 0, c_white, 1); // K054 Подвесной фонарь
if (_kt_min < 1324 && _kt_max > 1319) draw_sprite_ext(spr_kt_wire_1321, 0, 1321, 60, 1, 1, 0, c_white, 1); // K055 Цепь фонаря
if (_kt_min < 1330 && _kt_max > 1314) draw_sprite_ext(spr_kt_lamp_07, 0, 1321, 234, 1, 1, 0, c_white, 1); // K056 Подвесной фонарь
if (_kt_min < 1975 && _kt_max > 1970) draw_sprite_ext(spr_kt_wire_1972, 0, 1972, 60, 1, 1, 0, c_white, 1); // K057 Цепь фонаря
if (_kt_min < 1982 && _kt_max > 1963) draw_sprite_ext(spr_kt_lamp_08, 0, 1972, 254, 1, 1, 0, c_white, 1); // K058 Подвесной фонарь
if (_kt_min < 2045 && _kt_max > 2040) draw_sprite_ext(spr_kt_wire_2042, 0, 2042, 60, 1, 1, 0, c_white, 1); // K059 Цепь фонаря
if (_kt_min < 2054 && _kt_max > 2031) draw_sprite_ext(spr_kt_lamp_09, 0, 2042, 322, 1, 1, 0, c_white, 1); // K060 Подвесной фонарь
if (_kt_min < 2214 && _kt_max > 2209) draw_sprite_ext(spr_kt_wire_2211, 0, 2211, 60, 1, 1, 0, c_white, 1); // K061 Цепь фонаря
if (_kt_min < 2219 && _kt_max > 2204) draw_sprite_ext(spr_kt_lamp_10, 0, 2211, 278, 1, 1, 0, c_white, 1); // K062 Подвесной фонарь
if (_kt_min < 2423 && _kt_max > 2418) draw_sprite_ext(spr_kt_wire_2420, 0, 2420, 60, 1, 1, 0, c_white, 1); // K063 Цепь фонаря
if (_kt_min < 2430 && _kt_max > 2411) draw_sprite_ext(spr_kt_lamp_11, 0, 2420, 241, 1, 1, 0, c_white, 1); // K064 Подвесной фонарь

// Свод и берега
if (_kt_min < 1300 && _kt_max > 0) draw_sprite_ext(spr_kt_roof_l, 0, 0, 0, 1, 1, 0, c_white, 1); // K065 Свод коридора
if (_kt_min < 2592 && _kt_max > 1300) draw_sprite_ext(spr_kt_roof_r, 0, 1300, 0, 1, 1, 0, c_white, 1); // K066 Свод зала
if (_kt_min < 1560 && _kt_max > 0) draw_sprite_ext(spr_kt_floor_l, 0, 0, 470, 1, 1, 0, c_white, 1); // K067 Левый берег
if (_kt_min < 2592 && _kt_max > 1760) draw_sprite_ext(spr_kt_floor_r, 0, 1760, 470, 1, 1, 0, c_white, 1); // K068 Правый берег

// Сталактиты и корни
if (_kt_min < 76 && _kt_max > -102) draw_sprite_ext(spr_kt_vault, 0, -13, 86, 1, 1, 0, c_white, 1); // K069 Сталактиты свода
if (_kt_min < 209 && _kt_max > 74) draw_sprite_ext(spr_kt_vault_02, 0, 141, 86, -1, 1, 0, c_white, 1); // K070 Сталактиты свода
if (_kt_min < 364 && _kt_max > 152) draw_sprite_ext(spr_kt_vault_03, 0, 258, 69, 1, 1, 0, c_white, 1); // K071 Сталактиты свода
if (_kt_min < 503 && _kt_max > 381) draw_sprite_ext(spr_kt_vault_04, 0, 442, 88, -1, 1, 0, c_white, 1); // K072 Сталактиты свода
if (_kt_min < 623 && _kt_max > 472) draw_sprite_ext(spr_kt_vault_05, 0, 548, 69, 1, 1, 0, c_white, 1); // K073 Сталактиты свода
if (_kt_min < 762 && _kt_max > 596) draw_sprite_ext(spr_kt_vault_06, 0, 679, 68, -1, 1, 0, c_white, 1); // K074 Сталактиты свода
if (_kt_min < 912 && _kt_max > 734) draw_sprite_ext(spr_kt_vault_07, 0, 823, 67, 1, 1, 0, c_white, 1); // K075 Сталактиты свода
if (_kt_min < 1045 && _kt_max > 910) draw_sprite_ext(spr_kt_vault_08, 0, 977, 89, -1, 1, 0, c_white, 1); // K076 Сталактиты свода
if (_kt_min < 1200 && _kt_max > 988) draw_sprite_ext(spr_kt_vault_09, 0, 1094, 90, 1, 1, 0, c_white, 1); // K077 Сталактиты свода
if (_kt_min < 1339 && _kt_max > 1217) draw_sprite_ext(spr_kt_vault_10, 0, 1278, 72, -1, 1, 0, c_white, 1); // K078 Сталактиты свода
if (_kt_min < 1459 && _kt_max > 1308) draw_sprite_ext(spr_kt_vault_11, 0, 1384, 30, 1, 1, 0, c_white, 1); // K079 Сталактиты свода
if (_kt_min < 1598 && _kt_max > 1432) draw_sprite_ext(spr_kt_vault_12, 0, 1515, 19, -1, 1, 0, c_white, 1); // K080 Сталактиты свода
if (_kt_min < 1985 && _kt_max > 1773) draw_sprite_ext(spr_kt_vault_13, 0, 1879, 38, 1, 1, 0, c_white, 1); // K081 Сталактиты свода
if (_kt_min < 2124 && _kt_max > 2002) draw_sprite_ext(spr_kt_vault_14, 0, 2063, 39, -1, 1, 0, c_white, 1); // K082 Сталактиты свода
if (_kt_min < 2244 && _kt_max > 2093) draw_sprite_ext(spr_kt_vault_15, 0, 2169, 17, 1, 1, 0, c_white, 1); // K083 Сталактиты свода
if (_kt_min < 2383 && _kt_max > 2217) draw_sprite_ext(spr_kt_vault_16, 0, 2300, 14, -1, 1, 0, c_white, 1); // K084 Сталактиты свода
if (_kt_min < 2533 && _kt_max > 2355) draw_sprite_ext(spr_kt_vault_17, 0, 2444, 12, 1, 1, 0, c_white, 1); // K085 Сталактиты свода
if (_kt_min < 2666 && _kt_max > 2531) draw_sprite_ext(spr_kt_vault_18, 0, 2598, 15, -1, 1, 0, c_white, 1); // K086 Сталактиты свода
if (_kt_min < 185 && _kt_max > 136) draw_sprite_ext(spr_kt_moss, 0, 160, 120, 1, 1, 0, c_white, 1); // K087 Свисающий мох
if (_kt_min < 440 && _kt_max > 400) draw_sprite_ext(spr_kt_root_a, 0, 420, 120, 1, 1, 0, c_white, 1); // K088 Свисающие корни
if (_kt_min < 722 && _kt_max > 678) draw_sprite_ext(spr_kt_stal_b, 0, 700, 120, 1, 1, 0, c_white, 1); // K089 Сталактит Б
if (_kt_min < 1004 && _kt_max > 955) draw_sprite_ext(spr_kt_moss, 0, 980, 120, -1, 1, 0, c_white, 1); // K090 Свисающий мох
if (_kt_min < 1258 && _kt_max > 1222) draw_sprite_ext(spr_kt_stal_c, 0, 1240, 120, 1, 1, 0, c_white, 1); // K091 Сталактит В
if (_kt_min < 1684 && _kt_max > 1637) draw_sprite_ext(spr_kt_root_b, 0, 1660, 70, 1, 1, 0, c_white, 1); // K092 Корень над печатью
if (_kt_min < 1985 && _kt_max > 1936) draw_sprite_ext(spr_kt_moss, 0, 1960, 70, 1, 1, 0, c_white, 1); // K093 Свисающий мох
if (_kt_min < 2280 && _kt_max > 2241) draw_sprite_ext(spr_kt_stal_a, 0, 2260, 70, 1, 1, 0, c_white, 1); // K094 Сталактит А
if (_kt_min < 96 && _kt_max > -61) draw_sprite_ext(spr_kt_roots, 0, 18, 75, -1, 1, 0, c_white, 1); // K095 Лианы с бутонами
if (_kt_min < 242 && _kt_max > 156) draw_sprite_ext(spr_kt_bells, 0, 199, 96, 1, 1, 0, c_white, 1); // K096 Гирлянда колокольчиков
if (_kt_min < 430 && _kt_max > 315) draw_sprite_ext(spr_kt_wisteria, 0, 372, 69, 1, 1, 0, c_white, 1); // K097 Цветущая глициния
if (_kt_min < 738 && _kt_max > 621) draw_sprite_ext(spr_kt_roots_02, 0, 679, 76, 1, 1, 0, c_white, 1); // K098 Лианы с бутонами
if (_kt_min < 808 && _kt_max > 743) draw_sprite_ext(spr_kt_bells_02, 0, 776, 88, -1, 1, 0, c_white, 1); // K099 Гирлянда колокольчиков
if (_kt_min < 1066 && _kt_max > 943) draw_sprite_ext(spr_kt_roots_03, 0, 1005, 88, -1, 1, 0, c_white, 1); // K100 Лианы с бутонами
if (_kt_min < 1224 && _kt_max > 1068) draw_sprite_ext(spr_kt_wisteria_02, 0, 1146, 89, 1, 1, 0, c_white, 1); // K101 Цветущая глициния
if (_kt_min < 1348 && _kt_max > 1260) draw_sprite_ext(spr_kt_bells_03, 0, 1304, 57, 1, 1, 0, c_white, 1); // K102 Гирлянда колокольчиков
if (_kt_min < 1455 && _kt_max > 1365) draw_sprite_ext(spr_kt_roots_04, 0, 1410, 45, -1, 1, 0, c_white, 1); // K103 Лианы с бутонами
if (_kt_min < 1589 && _kt_max > 1518) draw_sprite_ext(spr_kt_bells_04, 0, 1553, 20, -1, 1, 0, c_white, 1); // K104 Гирлянда колокольчиков
if (_kt_min < 1701 && _kt_max > 1619) draw_sprite_ext(spr_kt_wisteria_03, 0, 1660, 57, -1, 1, 0, c_white, 1); // K105 Цветущая глициния
if (_kt_min < 1807 && _kt_max > 1740) draw_sprite_ext(spr_kt_bells_05, 0, 1774, 22, 1, 1, 0, c_white, 1); // K106 Гирлянда колокольчиков
if (_kt_min < 1966 && _kt_max > 1852) draw_sprite_ext(spr_kt_wisteria_04, 0, 1909, 26, -1, 1, 0, c_white, 1); // K107 Цветущая глициния
if (_kt_min < 2161 && _kt_max > 2017) draw_sprite_ext(spr_kt_roots_05, 0, 2090, 44, -1, 1, 0, c_white, 1); // K108 Лианы с бутонами
if (_kt_min < 2341 && _kt_max > 2240) draw_sprite_ext(spr_kt_bells_06, 0, 2290, 43, 1, 1, 0, c_white, 1); // K109 Гирлянда колокольчиков
if (_kt_min < 2625 && _kt_max > 2485) draw_sprite_ext(spr_kt_wisteria_05, 0, 2555, 42, -1, 1, 0, c_white, 1); // K110 Цветущая глициния
if (_kt_min < 78 && _kt_max > -88) draw_sprite_ext(spr_kt_vault_19, 0, -5, -41, 1, 1, 0, c_white, 1); // K111 Сталактиты свода
if (_kt_min < 188 && _kt_max > 69) draw_sprite_ext(spr_kt_vault_20, 0, 129, -20, -1, 1, 0, c_white, 1); // K112 Сталактиты свода
if (_kt_min < 286 && _kt_max > 165) draw_sprite_ext(spr_kt_vault_21, 0, 225, -36, 1, 1, 0, c_white, 1); // K113 Сталактиты свода
if (_kt_min < 408 && _kt_max > 239) draw_sprite_ext(spr_kt_vault_22, 0, 323, -36, -1, 1, 0, c_white, 1); // K114 Сталактиты свода
if (_kt_min < 557 && _kt_max > 364) draw_sprite_ext(spr_kt_vault_23, 0, 460, -50, 1, 1, 0, c_white, 1); // K115 Сталактиты свода
if (_kt_min < 685 && _kt_max > 546) draw_sprite_ext(spr_kt_vault_24, 0, 616, -51, -1, 1, 0, c_white, 1); // K116 Сталактиты свода
if (_kt_min < 797 && _kt_max > 660) draw_sprite_ext(spr_kt_vault_25, 0, 728, -17, 1, 1, 0, c_white, 1); // K117 Сталактиты свода
if (_kt_min < 928 && _kt_max > 750) draw_sprite_ext(spr_kt_vault_26, 0, 839, -31, -1, 1, 0, c_white, 1); // K118 Сталактиты свода
if (_kt_min < 1076 && _kt_max > 891) draw_sprite_ext(spr_kt_vault_27, 0, 984, -46, 1, 1, 0, c_white, 1); // K119 Сталактиты свода
if (_kt_min < 1222 && _kt_max > 1046) draw_sprite_ext(spr_kt_vault_28, 0, 1134, -40, -1, 1, 0, c_white, 1); // K120 Сталактиты свода
if (_kt_min < 1360 && _kt_max > 1193) draw_sprite_ext(spr_kt_vault_29, 0, 1277, -32, 1, 1, 0, c_white, 1); // K121 Сталактиты свода
if (_kt_min < 1501 && _kt_max > 1325) draw_sprite_ext(spr_kt_vault_28, 0, 1413, -98, -1, 1, 0, c_white, 1); // K122 Сталактиты свода
if (_kt_min < 1616 && _kt_max > 1497) draw_sprite_ext(spr_kt_vault_20, 0, 1556, -63, 1, 1, 0, c_white, 1); // K123 Сталактиты свода
if (_kt_min < 1731 && _kt_max > 1573) draw_sprite_ext(spr_kt_vault_30, 0, 1652, -88, -1, 1, 0, c_white, 1); // K124 Сталактиты свода
if (_kt_min < 1857 && _kt_max > 1704) draw_sprite_ext(spr_kt_vault_31, 0, 1780, -89, 1, 1, 0, c_white, 1); // K125 Сталактиты свода
if (_kt_min < 2008 && _kt_max > 1801) draw_sprite_ext(spr_kt_vault_32, 0, 1904, -89, -1, 1, 0, c_white, 1); // K126 Сталактиты свода
if (_kt_min < 2161 && _kt_max > 1983) draw_sprite_ext(spr_kt_vault_26, 0, 2072, -80, 1, 1, 0, c_white, 1); // K127 Сталактиты свода
if (_kt_min < 2299 && _kt_max > 2135) draw_sprite_ext(spr_kt_vault_33, 0, 2217, -96, -1, 1, 0, c_white, 1); // K128 Сталактиты свода
if (_kt_min < 2441 && _kt_max > 2259) draw_sprite_ext(spr_kt_vault_34, 0, 2350, -82, 1, 1, 0, c_white, 1); // K129 Сталактиты свода
if (_kt_min < 2571 && _kt_max > 2423) draw_sprite_ext(spr_kt_vault_35, 0, 2497, -87, -1, 1, 0, c_white, 1); // K130 Сталактиты свода
if (_kt_min < 2689 && _kt_max > 2545) draw_sprite_ext(spr_kt_vault_36, 0, 2617, -79, 1, 1, 0, c_white, 1); // K131 Сталактиты свода

// Потолочный свет
gpu_set_blendmode(bm_add);
if (_kt_min < 324 && _kt_max > 147) draw_sprite_ext(spr_kt_ray_296, 0, 296, 124, 1, 1, 0, c_white, 1); // K132 Луч из свода
if (_kt_min < 803 && _kt_max > 629) draw_sprite_ext(spr_kt_ray_658, 0, 658, 114, 1, 1, 0, c_white, 1); // K133 Луч из свода
if (_kt_min < 805 && _kt_max > 680) draw_sprite_ext(spr_kt_ray_688, 0, 688, 112, 1, 1, 0, c_white, 1); // K134 Луч из свода
if (_kt_min < 1677 && _kt_max > 1560) draw_sprite_ext(spr_kt_ray_1644, 0, 1644, 52, 1, 1, 0, c_white, 1); // K135 Луч из свода
if (_kt_min < 1753 && _kt_max > 1640) draw_sprite_ext(spr_kt_ray_1673, 0, 1673, 53, 1, 1, 0, c_white, 1); // K136 Луч из свода
if (_kt_min < 1691 && _kt_max > 1660) draw_sprite_ext(spr_kt_ray_1665, 0, 1665, 60, 1, 1, 0, c_white, 1); // K137 Луч из свода
if (_kt_min < 2432 && _kt_max > 2316) draw_sprite_ext(spr_kt_ray_2418, 0, 2418, 70, 1, 1, 0, c_white, 1); // K138 Луч из свода
if (_kt_min < 1709 && _kt_max > 1614) draw_sprite_ext(spr_kt_crack, 0, 1660, 70, 1, 1, 0, c_white, 1); // K139 Свет в трещине свода
if (_kt_min < 870 && _kt_max > 8) draw_sprite_ext(spr_kt_dust_1, 0, 8, 147, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 28))); // K140 Магическая пыль · 1
if (_kt_min < 1736 && _kt_max > 879) draw_sprite_ext(spr_kt_dust_2, 0, 879, 107, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 29))); // K141 Магическая пыль · 2
if (_kt_min < 2583 && _kt_max > 1736) draw_sprite_ext(spr_kt_dust_3, 0, 1736, 106, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 30))); // K142 Магическая пыль · 3

// Печать доброты
if (_kt_min < 1796 && _kt_max > 1525) draw_sprite_ext(spr_kt_halo, 0, 1660, 216, 1, 1, 0, c_white, 1); // K143 Ореол печати
gpu_set_blendmode(bm_normal);
if (_kt_min < 1738 && _kt_max > 1583) draw_sprite_ext(spr_kt_disc, 0, 1660, 216, 1, 1, 0, c_white, 1); // K144 Основа печати
gpu_set_blendmode(bm_add);
if (_kt_min < 1763 && _kt_max > 1558) draw_sprite_ext(spr_kt_seal, 0, 1660, 216, 1, 1, 0, c_white, 1); // K145 Руническое кольцо
if (_kt_min < 1722 && _kt_max > 1599) draw_sprite_ext(spr_kt_blush, 0, 1660, 216, 1, 1, 0, c_white, 1); // K146 Зарево сердца
gpu_set_blendmode(bm_normal);
if (_kt_min < 1699 && _kt_max > 1622) draw_sprite_ext(spr_kt_heart, 0, 1660, 244, 1, 1, 0, c_white, 1); // K147 Крылатое сердце
gpu_set_blendmode(bm_add);
if (_kt_min < 1690 && _kt_max > 1631) draw_sprite_ext(spr_kt_facet, 0, 1660, 216, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 36))); // K148 Блик на сердце

// Мотыльки
gpu_set_blendmode(bm_normal);
if (_kt_min < 199 && _kt_max > 181) draw_sprite_ext(spr_kt_moth, 0, 190, 330, 1, 1, 0, c_white, 1); // K149 Золотой мотылёк
gpu_set_blendmode(bm_add);
if (_kt_min < 226 && _kt_max > 155) draw_sprite_ext(spr_kt_moth_fire_190, 0, 190, 325, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 38))); // K150 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 648 && _kt_max > 572) draw_sprite_ext(spr_kt_moths, 0, 610, 267, 1, 1, 0, c_white, 1); // K151 Три золотых мотылька
gpu_set_blendmode(bm_add);
if (_kt_min < 720 && _kt_max > 501) draw_sprite_ext(spr_kt_moth_fire_610, 0, 610, 242, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 21))); // K152 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 756 && _kt_max > 738) draw_sprite_ext(spr_kt_moth, 0, 747, 321, -1, 1, 0, c_white, 1); // K153 Золотой мотылёк
gpu_set_blendmode(bm_add);
if (_kt_min < 783 && _kt_max > 712) draw_sprite_ext(spr_kt_moth_fire_747, 0, 747, 316, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 23))); // K154 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 1237 && _kt_max > 1223) draw_sprite_ext(spr_kt_moth_02, 0, 1230, 364, 1, 1, 0, c_white, 1); // K155 Золотой мотылёк
gpu_set_blendmode(bm_add);
if (_kt_min < 1262 && _kt_max > 1199) draw_sprite_ext(spr_kt_moth_fire_1230, 0, 1230, 360, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 25))); // K156 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 1481 && _kt_max > 1464) draw_sprite_ext(spr_kt_moth_03, 0, 1473, 286, -1, 1, 0, c_white, 1); // K157 Золотой мотылёк
gpu_set_blendmode(bm_add);
if (_kt_min < 1509 && _kt_max > 1438) draw_sprite_ext(spr_kt_moth_fire_1473, 0, 1473, 281, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 27))); // K158 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 1840 && _kt_max > 1794) draw_sprite_ext(spr_kt_moths_02, 0, 1816, 270, 1, 1, 0, c_white, 1); // K159 Три золотых мотылька
gpu_set_blendmode(bm_add);
if (_kt_min < 1889 && _kt_max > 1744) draw_sprite_ext(spr_kt_moth_fire_1816, 0, 1816, 255, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 29))); // K160 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 2017 && _kt_max > 2002) draw_sprite_ext(spr_kt_moth_04, 0, 2010, 369, -1, 1, 0, c_white, 1); // K161 Золотой мотылёк
gpu_set_blendmode(bm_add);
if (_kt_min < 2042 && _kt_max > 1979) draw_sprite_ext(spr_kt_moth_fire_2010, 0, 2010, 365, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 31))); // K162 Отсвет мотыльков
gpu_set_blendmode(bm_normal);
if (_kt_min < 2427 && _kt_max > 2369) draw_sprite_ext(spr_kt_moths_03, 0, 2399, 337, -1, 1, 0, c_white, 1); // K163 Три золотых мотылька
gpu_set_blendmode(bm_add);
if (_kt_min < 2487 && _kt_max > 2312) draw_sprite_ext(spr_kt_moth_fire_2399, 0, 2399, 318, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 33))); // K164 Отсвет мотыльков
if (_kt_min < 184 && _kt_max > 59) draw_sprite_ext(spr_kt_track_1, 0, 59, 294, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 34))); // K165 Золотая пыльца
if (_kt_min < 612 && _kt_max > 496) draw_sprite_ext(spr_kt_track_2, 0, 496, 224, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 35))); // K166 Золотая пыльца
if (_kt_min < 745 && _kt_max > 623) draw_sprite_ext(spr_kt_track_3, 0, 623, 247, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 36))); // K167 Золотая пыльца
if (_kt_min < 735 && _kt_max > 615) draw_sprite_ext(spr_kt_track_4, 0, 615, 292, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 37))); // K168 Золотая пыльца
if (_kt_min < 1477 && _kt_max > 1441) draw_sprite_ext(spr_kt_track_5, 0, 1441, 281, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 38))); // K169 Золотая пыльца
if (_kt_min < 1824 && _kt_max > 1757) draw_sprite_ext(spr_kt_track_6, 0, 1757, 245, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 39))); // K170 Золотая пыльца
if (_kt_min < 2502 && _kt_max > 2394) draw_sprite_ext(spr_kt_track_7, 0, 2394, 317, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 21))); // K171 Золотая пыльца

// Каменные уступы
gpu_set_blendmode(bm_normal);
if (_kt_min < 1434 && _kt_max > 1387) draw_sprite_ext(spr_kt_brace, 0, 1410, 437, 1, 1, 0, c_white, 1); // K172 Кронштейн уступа
if (_kt_min < 1440 && _kt_max > 1380) draw_sprite_ext(spr_kt_ledge_0, 0, 1380, 422, 1, 1, 0, c_white, 1); // K173 Уступ 1
if (_kt_min < 1494 && _kt_max > 1447) draw_sprite_ext(spr_kt_brace, 0, 1470, 391, 1, 1, 0, c_white, 1); // K174 Кронштейн уступа
if (_kt_min < 1500 && _kt_max > 1440) draw_sprite_ext(spr_kt_ledge_1, 0, 1440, 376, 1, 1, 0, c_white, 1); // K175 Уступ 2
if (_kt_min < 1565 && _kt_max > 1499) draw_sprite_ext(spr_kt_brace_02, 0, 1532, 343, 1, 1, 0, c_white, 1); // K176 Кронштейн уступа
if (_kt_min < 1698 && _kt_max > 1632) draw_sprite_ext(spr_kt_brace_02, 0, 1665, 343, 1, 1, 0, c_white, 1); // K177 Кронштейн уступа
if (_kt_min < 1831 && _kt_max > 1765) draw_sprite_ext(spr_kt_brace_02, 0, 1798, 343, 1, 1, 0, c_white, 1); // K178 Кронштейн уступа
if (_kt_min < 1830 && _kt_max > 1500) draw_sprite_ext(spr_kt_ledge_2, 0, 1500, 330, 1, 1, 0, c_white, 1); // K179 Уступ 3
if (_kt_min < 1884 && _kt_max > 1837) draw_sprite_ext(spr_kt_brace, 0, 1860, 415, 1, 1, 0, c_white, 1); // K180 Кронштейн уступа
if (_kt_min < 1890 && _kt_max > 1830) draw_sprite_ext(spr_kt_ledge_3, 0, 1830, 400, 1, 1, 0, c_white, 1); // K181 Уступ 4
if (_kt_min < 1659 && _kt_max > 1539) draw_sprite_ext(spr_kt_charm_0, 0, 1539, 346, 1, 1, 0, c_white, 1); // K182 Золотая подвеска
if (_kt_min < 1792 && _kt_max > 1672) draw_sprite_ext(spr_kt_charm_1, 0, 1672, 346, 1, 1, 0, c_white, 1); // K183 Золотая подвеска
if (_kt_min < 1574 && _kt_max > 1522) draw_sprite_ext(spr_kt_bells_07, 0, 1548, 349, 1, 1, 0, c_white, 1); // K184 Гирлянда колокольчиков
if (_kt_min < 1809 && _kt_max > 1757) draw_sprite_ext(spr_kt_bells_07, 0, 1783, 349, -1, 1, 0, c_white, 1); // K185 Гирлянда колокольчиков

// Декор на земле
if (_kt_min < 113 && _kt_max > 52) draw_sprite_ext(spr_kt_stalag_big, 0, 82, 470, 1, 1, 0, c_white, 1); // K186 Скальные пики
if (_kt_min < 93 && _kt_max > -20) draw_sprite_ext(spr_kt_fern, 0, 36, 470, 1, 1, 0, c_white, 1); // K187 Морской папоротник
if (_kt_min < 133 && _kt_max > 84) draw_sprite_ext(spr_kt_jewel, 0, 108, 470, -1, 1, 0, c_white, 1); // K188 Кристаллы аметиста
if (_kt_min < 178 && _kt_max > 145) draw_sprite_ext(spr_kt_rock_small, 0, 161, 470, 1, 1, 0, c_white, 1); // K189 Камни
if (_kt_min < 152 && _kt_max > 126) draw_sprite_ext(spr_kt_shroom, 0, 139, 470, -1, 1, 0, c_white, 1); // K190 Синие грибы
if (_kt_min < 201 && _kt_max > 180) draw_sprite_ext(spr_kt_candles, 0, 190, 470, 1, 1, 0, c_white, 1); // K191 Группа свечей
if (_kt_min < 287 && _kt_max > 264) draw_sprite_ext(spr_kt_rock_small_02, 0, 275, 470, 1, 1, 0, c_white, 1); // K192 Камни
if (_kt_min < 452 && _kt_max > 377) draw_sprite_ext(spr_kt_fern_02, 0, 415, 470, -1, 1, 0, c_white, 1); // K193 Морской папоротник
if (_kt_min < 487 && _kt_max > 421) draw_sprite_ext(spr_kt_lilies, 0, 454, 470, 1, 1, 0, c_white, 1); // K194 Пещерные лилии
if (_kt_min < 514 && _kt_max > 495) draw_sprite_ext(spr_kt_rock_small_03, 0, 504, 470, 1, 1, 0, c_white, 1); // K195 Камни
if (_kt_min < 549 && _kt_max > 519) draw_sprite_ext(spr_kt_candles_02, 0, 534, 470, 1, 1, 0, c_white, 1); // K196 Группа свечей
if (_kt_min < 658 && _kt_max > 590) draw_sprite_ext(spr_kt_rosepillar, 0, 624, 470, 1, 1, 0, c_white, 1); // K197 Колонна с цветами
if (_kt_min < 715 && _kt_max > 654) draw_sprite_ext(spr_kt_fern_03, 0, 685, 470, -1, 1, 0, c_white, 1); // K198 Морской папоротник
if (_kt_min < 674 && _kt_max > 650) draw_sprite_ext(spr_kt_jewel_02, 0, 662, 470, 1, 1, 0, c_white, 1); // K199 Кристаллы аметиста
if (_kt_min < 629 && _kt_max > 608) draw_sprite_ext(spr_kt_candles, 0, 618, 387, 1, 1, 0, c_white, 1); // K200 Группа свечей
if (_kt_min < 803 && _kt_max > 759) draw_sprite_ext(spr_kt_rock_big, 0, 781, 470, 1, 1, 0, c_white, 1); // K201 Валун
if (_kt_min < 787 && _kt_max > 738) draw_sprite_ext(spr_kt_lilies_02, 0, 763, 470, -1, 1, 0, c_white, 1); // K202 Пещерные лилии
if (_kt_min < 871 && _kt_max > 841) draw_sprite_ext(spr_kt_shroom_02, 0, 855, 470, 1, 1, 0, c_white, 1); // K203 Синие грибы
if (_kt_min < 990 && _kt_max > 889) draw_sprite_ext(spr_kt_fern_04, 0, 939, 470, 1, 1, 0, c_white, 1); // K204 Морской папоротник
if (_kt_min < 985 && _kt_max > 962) draw_sprite_ext(spr_cave_deco_crystal_small, 0, 973, 470, 1, 1, 0, c_white, 1); // K205 Малый кристалл
if (_kt_min < 1034 && _kt_max > 1001) draw_sprite_ext(spr_kt_rock_small_04, 0, 1017, 470, 1, 1, 0, c_white, 1); // K206 Камни
if (_kt_min < 1199 && _kt_max > 1129) draw_sprite_ext(spr_kt_stalag_big_02, 0, 1164, 470, 1, 1, 0, c_white, 1); // K207 Скальные пики
if (_kt_min < 1193 && _kt_max > 1086) draw_sprite_ext(spr_kt_fern_05, 0, 1140, 470, -1, 1, 0, c_white, 1); // K208 Морской папоротник
if (_kt_min < 1233 && _kt_max > 1157) draw_sprite_ext(spr_kt_lilies_03, 0, 1195, 470, 1, 1, 0, c_white, 1); // K209 Пещерные лилии
if (_kt_min < 1246 && _kt_max > 1222) draw_sprite_ext(spr_kt_jewel_02, 0, 1234, 470, 1, 1, 0, c_white, 1); // K210 Кристаллы аметиста
if (_kt_min < 1267 && _kt_max > 1241) draw_sprite_ext(spr_kt_rock_small_05, 0, 1254, 470, 1, 1, 0, c_white, 1); // K211 Камни
if (_kt_min < 1294 && _kt_max > 1262) draw_sprite_ext(spr_kt_shroom_03, 0, 1277, 470, 1, 1, 0, c_white, 1); // K212 Синие грибы
if (_kt_min < 1320 && _kt_max > 1300) draw_sprite_ext(spr_kt_candles_03, 0, 1310, 470, 1, 1, 0, c_white, 1); // K213 Группа свечей
if (_kt_min < 1816 && _kt_max > 1793) draw_sprite_ext(spr_kt_rock_small_06, 0, 1805, 470, -1, 1, 0, c_white, 1); // K214 Камни
if (_kt_min < 1830 && _kt_max > 1810) draw_sprite_ext(spr_kt_candles_03, 0, 1820, 470, 1, 1, 0, c_white, 1); // K215 Группа свечей
if (_kt_min < 1952 && _kt_max > 1903) draw_sprite_ext(spr_kt_stalag_small, 0, 1927, 470, -1, 1, 0, c_white, 1); // K216 Сталагмиты
if (_kt_min < 1979 && _kt_max > 1915) draw_sprite_ext(spr_kt_lilies_04, 0, 1947, 470, -1, 1, 0, c_white, 1); // K217 Пещерные лилии
if (_kt_min < 1921 && _kt_max > 1892) draw_sprite_ext(spr_kt_jewel_03, 0, 1907, 470, -1, 1, 0, c_white, 1); // K218 Кристаллы аметиста
if (_kt_min < 2003 && _kt_max > 1977) draw_sprite_ext(spr_kt_shroom, 0, 1990, 470, 1, 1, 0, c_white, 1); // K219 Синие грибы
if (_kt_min < 2168 && _kt_max > 2050) draw_sprite_ext(spr_kt_fern_06, 0, 2109, 470, -1, 1, 0, c_white, 1); // K220 Морской папоротник
if (_kt_min < 2061 && _kt_max > 2032) draw_sprite_ext(spr_kt_rock_small_07, 0, 2046, 470, 1, 1, 0, c_white, 1); // K221 Камни
if (_kt_min < 2171 && _kt_max > 2141) draw_sprite_ext(spr_kt_candles_02, 0, 2156, 470, 1, 1, 0, c_white, 1); // K222 Группа свечей
if (_kt_min < 2293 && _kt_max > 2220) draw_sprite_ext(spr_kt_rosepillar_02, 0, 2257, 470, -1, 1, 0, c_white, 1); // K223 Колонна с цветами
if (_kt_min < 2278 && _kt_max > 2253) draw_sprite_ext(spr_kt_candles_04, 0, 2265, 381, 1, 1, 0, c_white, 1); // K224 Группа свечей
if (_kt_min < 2229 && _kt_max > 2189) draw_sprite_ext(spr_kt_rock_big_02, 0, 2209, 470, 1, 1, 0, c_white, 1); // K225 Валун
if (_kt_min < 2244 && _kt_max > 2206) draw_sprite_ext(spr_kt_jewel_04, 0, 2225, 470, 1, 1, 0, c_white, 1); // K226 Кристаллы аметиста
if (_kt_min < 2317 && _kt_max > 2273) draw_sprite_ext(spr_kt_lilies_05, 0, 2295, 470, 1, 1, 0, c_white, 1); // K227 Пещерные лилии
if (_kt_min < 2471 && _kt_max > 2383) draw_sprite_ext(spr_kt_fern_07, 0, 2426, 470, 1, 1, 0, c_white, 1); // K228 Морской папоротник
if (_kt_min < 2407 && _kt_max > 2377) draw_sprite_ext(spr_kt_shroom_04, 0, 2392, 470, 1, 1, 0, c_white, 1); // K229 Синие грибы
if (_kt_min < 2477 && _kt_max > 2440) draw_sprite_ext(spr_kt_jewel_05, 0, 2459, 470, -1, 1, 0, c_white, 1); // K230 Кристаллы аметиста
if (_kt_min < 2496 && _kt_max > 2477) draw_sprite_ext(spr_kt_candles_05, 0, 2486, 470, 1, 1, 0, c_white, 1); // K231 Группа свечей
if (_kt_min < 2616 && _kt_max > 2563) draw_sprite_ext(spr_kt_lilies_06, 0, 2590, 470, -1, 1, 0, c_white, 1); // K232 Пещерные лилии

// Опорные предметы игры
if (_kt_min < 316 && _kt_max > 285) draw_sprite_ext(spr_cave_deco_mush_a, 0, 300, 470, 1, 1, 0, c_white, 1); // K233 Розовый гриб
if (_kt_min < 837 && _kt_max > 803) draw_sprite_ext(spr_cave_deco_flower, 0, 820, 470, 1, 1, 0, c_white, 1); // K234 Золотой цветок
if (_kt_min < 1114 && _kt_max > 1086) draw_sprite_ext(spr_cave_deco_mush_c, 0, 1100, 470, 1, 1, 0, c_white, 1); // K235 Грибы у арки
if (_kt_min < 1381 && _kt_max > 1320) draw_sprite_ext(spr_cave_deco_pillar, 0, 1350, 470, 1, 1, 0, c_white, 1); // K236 Столб для верёвки
if (_kt_min < 2098 && _kt_max > 2062) draw_sprite_ext(spr_cave_deco_crystal_mid, 0, 2080, 470, 1, 1, 0, c_white, 1); // K237 Сиреневая друза
if (_kt_min < 2353 && _kt_max > 2327) draw_sprite_ext(spr_cave_deco_shell, 0, 2340, 470, 1, 1, 0, c_white, 1); // K238 Раковина
if (_kt_min < 2611 && _kt_max > 2470) draw_sprite_ext(spr_kt_arch, 0, 2540, 470, 1, 1, 0, c_white, 1); // K239 Проход к Хранителю
if (_kt_min < 1381 && _kt_max > 1320) draw_sprite_ext(spr_kt_bands, 0, 1350, 470, 1, 1, 0, c_white, 1); // K240 Обручи опорного столба

// Ореолы у пола
gpu_set_blendmode(bm_add);
if (_kt_min < 197 && _kt_max > 76) draw_sprite_ext(spr_kt_light_136, 0, 136, 459, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K241 Свет у пола
if (_kt_min < 176 && _kt_max > 45) draw_sprite_ext(spr_kt_light_110, 0, 110, 442, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K242 Свет у пола
if (_kt_min < 241 && _kt_max > 140) draw_sprite_ext(spr_kt_light_190, 0, 190, 456, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K243 Свет у пола
if (_kt_min < 352 && _kt_max > 255) draw_sprite_ext(spr_kt_light_303, 0, 303, 459, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K244 Свет у пола
if (_kt_min < 507 && _kt_max > 396) draw_sprite_ext(spr_kt_light_451, 0, 451, 450, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K245 Свет у пола
if (_kt_min < 597 && _kt_max > 468) draw_sprite_ext(spr_kt_light_532, 0, 532, 450, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K246 Свет у пола
if (_kt_min < 680 && _kt_max > 559) draw_sprite_ext(spr_kt_light_619, 0, 619, 374, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K247 Свет у пола
if (_kt_min < 721 && _kt_max > 604) draw_sprite_ext(spr_kt_light_662, 0, 662, 458, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K248 Свет у пола
if (_kt_min < 905 && _kt_max > 796) draw_sprite_ext(spr_kt_light_850, 0, 850, 455, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K249 Свет у пола
if (_kt_min < 1144 && _kt_max > 1055) draw_sprite_ext(spr_kt_light_1099, 0, 1099, 459, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K250 Свет у пола
if (_kt_min < 1265 && _kt_max > 1132) draw_sprite_ext(spr_kt_light_1198, 0, 1198, 445, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K251 Свет у пола
if (_kt_min < 1282 && _kt_max > 1187) draw_sprite_ext(spr_kt_light_1234, 0, 1234, 453, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K252 Свет у пола
if (_kt_min < 1326 && _kt_max > 1225) draw_sprite_ext(spr_kt_light_1275, 0, 1275, 455, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K253 Свет у пола
if (_kt_min < 1362 && _kt_max > 1259) draw_sprite_ext(spr_kt_light_1310, 0, 1310, 456, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K254 Свет у пола
if (_kt_min < 1872 && _kt_max > 1765) draw_sprite_ext(spr_kt_light_1818, 0, 1818, 456, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K255 Свет у пола
if (_kt_min < 1960 && _kt_max > 1857) draw_sprite_ext(spr_kt_light_1908, 0, 1908, 454, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K256 Свет у пола
if (_kt_min < 2009 && _kt_max > 1884) draw_sprite_ext(spr_kt_light_1946, 0, 1946, 450, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K257 Свет у пола
if (_kt_min < 2039 && _kt_max > 1942) draw_sprite_ext(spr_kt_light_1990, 0, 1990, 455, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K258 Свет у пола
if (_kt_min < 2148 && _kt_max > 2013) draw_sprite_ext(spr_kt_light_2080, 0, 2080, 454, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K259 Свет у пола
if (_kt_min < 2221 && _kt_max > 2092) draw_sprite_ext(spr_kt_light_2156, 0, 2156, 449, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K260 Свет у пола
if (_kt_min < 2325 && _kt_max > 2210) draw_sprite_ext(spr_kt_light_2267, 0, 2267, 367, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 9))); // K261 Свет у пола
if (_kt_min < 2283 && _kt_max > 2166) draw_sprite_ext(spr_kt_light_2224, 0, 2224, 452, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 10))); // K262 Свет у пола
if (_kt_min < 2437 && _kt_max > 2350) draw_sprite_ext(spr_kt_light_2393, 0, 2393, 456, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 11))); // K263 Свет у пола
if (_kt_min < 2513 && _kt_max > 2406) draw_sprite_ext(spr_kt_light_2459, 0, 2459, 455, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 12))); // K264 Свет у пола
if (_kt_min < 2532 && _kt_max > 2441) draw_sprite_ext(spr_kt_light_2486, 0, 2486, 456, 1, 1, 0, c_white, (0.96 + 0.04 * cos(flick / 8))); // K265 Свет у пола

// Выход к Хранителю
gpu_set_blendmode(bm_normal);
if (_kt_min < 2570 && _kt_max > 2511) draw_sprite_ext(spr_kt_threshold, 0, 2540, 439, 1, 1, 0, c_white, 1); // K266 Синяя глубина прохода
gpu_set_blendmode(bm_add);
if (_kt_min < 2592 && _kt_max > 2446) draw_sprite_ext(spr_kt_portal, 0, 2540, 439, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 22))); // K267 Просвет в арке
gpu_set_blendmode(bm_normal);
if (_kt_min < 1108 && _kt_max > 1051) draw_sprite_ext(spr_kt_pennant_02, 0, 1079, 423, 1, 1, 0, c_white, 1); // K268 Знамя доброты

// Передний план
if (_kt_min < 854 && _kt_max > 1) draw_sprite_ext(spr_kt_chips_1, 0, 1, 477, 1, 1, 0, c_white, 1); // K269 Вкрапления в камне · 1
if (_kt_min < 1538 && _kt_max > 871) draw_sprite_ext(spr_kt_chips_2, 0, 871, 477, 1, 1, 0, c_white, 1); // K270 Вкрапления в камне · 2
if (_kt_min < 2591 && _kt_max > 1775) draw_sprite_ext(spr_kt_chips_3, 0, 1775, 477, 1, 1, 0, c_white, 1); // K271 Вкрапления в камне · 3
if (_kt_min < 72 && _kt_max > -76) draw_sprite_ext(spr_kt_fern_08, 0, -3, 549, 1, 1, 0, c_white, 1); // K272 Морской папоротник
if (_kt_min < 157 && _kt_max > 56) draw_sprite_ext(spr_kt_fern_09, 0, 107, 557, -1, 1, 0, c_white, 1); // K273 Морской папоротник
if (_kt_min < 252 && _kt_max > 166) draw_sprite_ext(spr_kt_fern_10, 0, 208, 568, 1, 1, 0, c_white, 1); // K274 Морской папоротник
if (_kt_min < 537 && _kt_max > 426) draw_sprite_ext(spr_kt_fern_11, 0, 481, 562, 1, 1, 0, c_white, 1); // K275 Морской папоротник
if (_kt_min < 614 && _kt_max > 494) draw_sprite_ext(spr_kt_fern_12, 0, 554, 559, -1, 1, 0, c_white, 1); // K276 Морской папоротник
if (_kt_min < 772 && _kt_max > 700) draw_sprite_ext(spr_kt_fern_13, 0, 736, 554, -1, 1, 0, c_white, 1); // K277 Морской папоротник
if (_kt_min < 938 && _kt_max > 837) draw_sprite_ext(spr_kt_fern_14, 0, 887, 567, 1, 1, 0, c_white, 1); // K278 Морской папоротник
if (_kt_min < 1118 && _kt_max > 1001) draw_sprite_ext(spr_kt_fern_15, 0, 1060, 571, -1, 1, 0, c_white, 1); // K279 Морской папоротник
if (_kt_min < 1203 && _kt_max > 1079) draw_sprite_ext(spr_kt_fern_16, 0, 1141, 550, -1, 1, 0, c_white, 1); // K280 Морской папоротник
if (_kt_min < 1303 && _kt_max > 1215) draw_sprite_ext(spr_kt_fern_17, 0, 1258, 567, 1, 1, 0, c_white, 1); // K281 Морской папоротник
if (_kt_min < 1421 && _kt_max > 1365) draw_sprite_ext(spr_kt_fern_18, 0, 1393, 555, -1, 1, 0, c_white, 1); // K282 Морской папоротник
if (_kt_min < 1874 && _kt_max > 1778) draw_sprite_ext(spr_kt_fern_19, 0, 1826, 567, -1, 1, 0, c_white, 1); // K283 Морской папоротник
if (_kt_min < 2045 && _kt_max > 1934) draw_sprite_ext(spr_kt_fern_20, 0, 1990, 561, -1, 1, 0, c_white, 1); // K284 Морской папоротник
if (_kt_min < 2149 && _kt_max > 2016) draw_sprite_ext(spr_kt_fern_21, 0, 2082, 548, 1, 1, 0, c_white, 1); // K285 Морской папоротник
if (_kt_min < 2284 && _kt_max > 2225) draw_sprite_ext(spr_kt_fern_22, 0, 2254, 542, 1, 1, 0, c_white, 1); // K286 Морской папоротник
if (_kt_min < 2515 && _kt_max > 2412) draw_sprite_ext(spr_kt_fern_23, 0, 2463, 559, 1, 1, 0, c_white, 1); // K287 Морской папоротник
if (_kt_min < 2642 && _kt_max > 2501) draw_sprite_ext(spr_kt_fern_24, 0, 2572, 552, -1, 1, 0, c_white, 1); // K288 Морской папоротник
if (_kt_min < 62 && _kt_max > 28) draw_sprite_ext(spr_kt_jewel_06, 0, 45, 539, 1, 1, 0, c_white, 1); // K289 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 92 && _kt_max > 0) draw_sprite_ext(spr_kt_edge_45, 0, 45, 520, 1, 1, 0, c_white, 1); // K290 Отражение самоцвета
gpu_set_blendmode(bm_normal);
if (_kt_min < 523 && _kt_max > 493) draw_sprite_ext(spr_kt_jewel_07, 0, 508, 543, -1, 1, 0, c_white, 1); // K291 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 555 && _kt_max > 462) draw_sprite_ext(spr_kt_edge_508, 0, 508, 524, 1, 1, 0, c_white, 1); // K292 Отражение самоцвета
gpu_set_blendmode(bm_normal);
if (_kt_min < 932 && _kt_max > 890) draw_sprite_ext(spr_kt_jewel_08, 0, 911, 555, 1, 1, 0, c_white, 1); // K293 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 958 && _kt_max > 865) draw_sprite_ext(spr_kt_edge_911, 0, 911, 536, 1, 1, 0, c_white, 1); // K294 Отражение самоцвета
gpu_set_blendmode(bm_normal);
if (_kt_min < 1203 && _kt_max > 1162) draw_sprite_ext(spr_kt_jewel_09, 0, 1182, 544, -1, 1, 0, c_white, 1); // K295 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 1229 && _kt_max > 1136) draw_sprite_ext(spr_kt_edge_1182, 0, 1182, 525, 1, 1, 0, c_white, 1); // K296 Отражение самоцвета
gpu_set_blendmode(bm_normal);
if (_kt_min < 1911 && _kt_max > 1878) draw_sprite_ext(spr_kt_jewel_10, 0, 1894, 546, -1, 1, 0, c_white, 1); // K297 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 1941 && _kt_max > 1848) draw_sprite_ext(spr_kt_edge_1894, 0, 1894, 527, 1, 1, 0, c_white, 1); // K298 Отражение самоцвета
gpu_set_blendmode(bm_normal);
if (_kt_min < 2081 && _kt_max > 2034) draw_sprite_ext(spr_kt_jewel_11, 0, 2058, 550, 1, 1, 0, c_white, 1); // K299 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 2105 && _kt_max > 2012) draw_sprite_ext(spr_kt_edge_2058, 0, 2058, 531, 1, 1, 0, c_white, 1); // K300 Отражение самоцвета
gpu_set_blendmode(bm_normal);
if (_kt_min < 2552 && _kt_max > 2512) draw_sprite_ext(spr_kt_jewel_12, 0, 2532, 548, 1, 1, 0, c_white, 1); // K301 Кристаллы аметиста
gpu_set_blendmode(bm_add);
if (_kt_min < 2579 && _kt_max > 2486) draw_sprite_ext(spr_kt_edge_2532, 0, 2532, 529, 1, 1, 0, c_white, 1); // K302 Отражение самоцвета

// Расщелина
gpu_set_blendmode(bm_normal);
if (_kt_min < 1760 && _kt_max > 1560) draw_sprite_ext(spr_kt_chasm, 0, 1560, 470, 1, 1, 0, c_white, 1); // K303 Глубина провала
if (_kt_min < 1776 && _kt_max > 1751) draw_sprite_ext(spr_kt_bank_r, 0, 1759, 470, 1, 1, 0, c_white, 1); // K304 Правый край
if (crack == 2) draw_sprite_ext(spr_kt_break_r, 0, 1759, 470, 1, 1, 0, c_white, 1); // K305 Обломки справа
if (_kt_min < 1569 && _kt_max > 1544) draw_sprite_ext(spr_kt_bank_l, 0, 1560, 470, 1, 1, 0, c_white, 1); // K306 Левый край
if (crack == 2) draw_sprite_ext(spr_kt_break_l, 0, 1560, 470, 1, 1, 0, c_white, 1); // K307 Обломки слева
if (crack == 2) draw_sprite_ext(spr_kt_frayed, 0, 1752, 469, 1, 1, 0, c_white, 1); // K308 Свисающий конец
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
// Девять досок. Сценарий и коллизии существуют независимо от картинок.
var _kt_board = [spr_kt_board_0, spr_kt_board_1, spr_kt_board_2];
if (crack < 2) {
    for (var _ki = 0; _ki < 9; _ki++) {
        var _kx = CH_X1 - 8 + _ki * 24;
        var _ks = (crack == 1) ? round(sin((_kx - CH_X1) / (CH_X2 - CH_X1) * pi) * 5) : 0;
        draw_sprite(_kt_board[_ki mod 3], 0, _kx, FLOOR_Y - 6 + _ks);
    }
}
// Исходные семь обломков вращаются вокруг центра, координаты задаёт Step.
for (var _kj = 0; _kj < array_length(planks); _kj++) {
    var _kp = planks[_kj];
    var _ka = _kp.a;
    var _kx0 = _kp.x - lengthdir_x(11, _ka) - lengthdir_x(4, _ka - 90);
    var _ky0 = _kp.y - lengthdir_y(11, _ka) - lengthdir_y(4, _ka - 90);
    draw_sprite_ext(_kt_board[_kj mod 3], 0, _kx0, _ky0, 1, 1, _ka, c_white, 1);
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// Расщелина
gpu_set_blendmode(bm_add);
if (_kt_min < 1767 && _kt_max > 1539) draw_sprite_ext(spr_kt_abyss_glow, 0, 1660, 512, 1, 1, 0, c_white, 1); // K309 Отсвет снизу
if (_kt_min < 1736 && _kt_max > 1607) draw_sprite_ext(spr_kt_abyss_motes, 0, 1660, 480, 1, 1, 0, c_white, (0.92 + 0.08 * cos(flick / 27))); // K310 Искры над расщелиной

// Свет у обрыва
if (_kt_lit) draw_sprite_ext(spr_kt_aid_1454_453, 0, _kt_x + _kt_dir * 6, _kt_y - 2, 1, 1, 0, c_white, 1); // K311 Мягкий свет
if (_kt_lit) draw_sprite_ext(spr_kt_aid_1454_456, 0, _kt_x + _kt_dir * 6, _kt_y + 1, 1, 1, 0, c_white, 1); // K312 Мягкий свет
if (_kt_min < 1382 && _kt_max > 1323) draw_sprite_ext(spr_kt_aid_1352_432, 0, 1352, 432, 1, 1, 0, c_white, 1); // K313 Мягкий свет
if (_kt_hang) draw_sprite_ext(spr_kt_aid_1593_496, 0, 1593, 496, 1, 1, 0, c_white, 1); // K314 Мягкий свет
if (_kt_hang) draw_sprite_ext(spr_kt_aid_1590_491, 0, 1590, 491, 1, 1, 0, c_white, 1); // K315 Мягкий свет
if (_kt_lit && _kt_y >= FLOOR_Y - 80) draw_sprite_ext(spr_kt_pool, 0, _kt_x + _kt_dir * 3, FLOOR_Y - 1, 1, 1, 0, c_white, clamp((_kt_y - FLOOR_Y + 80) / 65, 0, 1)); // K316 Свет на земле
gpu_set_blendmode(bm_normal);
if (instance_exists(_m) && abs(_m.y + SIDE_BH - FLOOR_Y) <= 1) draw_sprite_ext(spr_kt_shadow_1454, 0, round(_m.x + SIDE_BW * 0.5), FLOOR_Y - 1, 1, 1, 0, c_white, 1); // K317 Тень у пола
draw_sprite_ext(spr_kt_shadow_1420, 0, round(box_x), 469, 1, 1, 0, c_white, 1); // K318 Тень у пола
if (_rn == 0) draw_sprite_ext(spr_kt_shadow_1480, 0, 1480, 469, 1, 1, 0, c_white, 1); // K319 Тень у пола
if (_kt_min < 1378 && _kt_max > 1317) draw_sprite_ext(spr_kt_shadow_1347, 0, 1347, 469, 1, 1, 0, c_white, 1); // K320 Тень у пола

// Предметы спасения
if (_rn == 0) draw_sprite_ext(spr_kt_rope, 0, 1480, 470, 1, 1, 0, c_white, 1); // K321 Моток у обрыва
draw_sprite_ext(spr_village_crate, 0, round(box_x), 470, 1, 1, 0, c_white, 1); // K322 Тяжёлый ящик
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
if (_rn >= 3 || rope_drop > 0) {
    var _rope = make_color_rgb(196, 168, 110);
    var _px = PILLAR_X, _py = FLOOR_Y - 44;                  // петля на столбе
    var _bx = box_x + 10, _by = FLOOR_Y - 26;                // через край ящика
    draw_set_color(_rope);
    draw_line_width(_px, _py, _bx, _by, 2);
    draw_ellipse(_px - 5, _py - 3, _px + 5, _py + 3, true);
    var _ex = CH_X1 + 6, _ey = _by + 4;
    draw_line_width(_bx, _by, _ex, _ey, 2);
    var _end_y;                                              // конец опускается к Тишу (или к поднятому Тишу)
    if (T3.tish_outcome != "pending" && scene != "pull") _end_y = FLOOR_Y + 30;
    else _end_y = lerp(_ey, (scene == "pull") ? tish_fy - 26 : HANG_Y - 26, rope_drop);
    var _endx = (scene == "pull" || T3.tish_outcome == "pending") ? lerp(_ex, tish_x, rope_drop) : _ex + 10;
    draw_line_width(_ex, _ey, _endx, _end_y, 2);
}
draw_set_color(c_white);

gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);
