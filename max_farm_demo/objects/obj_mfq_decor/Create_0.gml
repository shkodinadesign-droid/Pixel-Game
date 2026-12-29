// rm_farm • один obj_mfq_decor на farm_decor, без родителя и спрайта.
// Назначить Draw_0 из пакета. Позиции заданы для штатных origin.
if (room != rm_farm) { instance_destroy(); exit; }
if (instance_number(obj_mfq_decor) > 1) { instance_destroy(); exit; }
persistent = false;
visible = true;
depth = 1350; // Только тень Макс. Над землёй и грядками, под колодцем.

// Спрайт, X, Y, масштаб по X, глубина.
var _pieces = [
    [spr_mfq_ground_detail, 0, 0, 1, 2090], // FG0
    [spr_mfq_ground_shading, 0, 0, 1, 2080], // FG1
    [spr_nature_grass_03, 288, 41, 1, -41], // F001
    [spr_village3_fence_long, 570, 45, 1, -45], // F002
    [spr_village3_fence_long, 678, 45, 1, -45], // F003
    [spr_village3_fence_long, 786, 45, 1, -45], // F004
    [spr_village3_fence_short, 856, 45, 1, -45], // F005
    [spr_village3_fence_short, 888, 45, 1, -45], // F006
    [spr_village3_fence_long, 39, 48, 1, -48], // F007
    [spr_village3_fence_long, 147, 48, 1, -48], // F008
    [spr_village3_fence_long, 255, 48, 1, -48], // F009
    [spr_village3_fence_short, 325, 48, 1, -48], // F010
    [spr_village3_fence_long, 1121, 49, 1, -49], // F011
    [spr_village3_fence_long, 1229, 49, 1, -49], // F012
    [spr_nature_grass_03, 222, 54, 1, -54], // F013
    [spr_nature_grass_01, 84, 58, 1, -58], // F014
    [spr_nature_grass_03, 528, 61, 1, -61], // F015
    [spr_mfq_sunflowers, 752, 25, 1, -79], // F016
    [spr_nature_flowers_white, 1167, 79, 1, -79], // F017
    [spr_mfq_hen, 581, 88, 1, -114], // F018
    [spr_nature_grass_02, 349, 123, 1, -123], // F019
    [spr_mfq_chicks, 556, 114, 1, -127], // F020
    [spr_nature_grass_02, 1227, 128, 1, -128], // F021
    [spr_ltq_roses, 832, 95, 1, -130], // F022
    [spr_mfq_coop, 638, 21, 1, -138], // F023
    [spr_barn_hay_roll, 237, 146, 1, -145], // F024
    [spr_mfq_hen, 653, 123, -1, -149], // F025
    [spr_barn_hay_bale, 270, 175, 1, -174], // F026
    [spr_mfq_sunflowers, 4, 126, 1, -180], // F027
    [spr_barn_wagon_wheel, 274, 189, 1, -188], // F028
    [spr_mfq_lantern, 356, 113, -1, -192], // F029
    [spr_mfq_sunflowers, 1159, 141, 1, -195], // F030
    [spr_mfq_bread_stand, 813, 143, 1, -205], // F031
    [spr_mfq_tea_table, 714, 144, 1, -212], // F032
    [spr_ltq_lavender, 366, 215, 1, -253], // F033
    [spr_ltq_roses, 314, 233, 1, -268], // F034
    [spr_barn_milk_can, 27, 271, 1, -270], // F035
    [spr_ltq_poppies, 1231, 239, 1, -277], // F036
    [spr_mfq_sunflowers, 76, 336, 1, -390], // F037
    [spr_mfq_scarecrow, 276, 324, 1, -391], // F038
    [spr_nature_grass_01, 589, 399, 1, -399], // F039
    [spr_village3_fence_long, 546, 408, 1, -408], // F040
    [spr_village3_fence_long, 654, 408, 1, -408], // F041
    [spr_village3_fence_long, 762, 408, 1, -408], // F042
    [spr_village3_fence_short, 832, 408, 1, -408], // F043
    [spr_village3_fence_short, 864, 408, 1, -408], // F044
    [spr_village3_fence_long, 1016, 408, 1, -408], // F045
    [spr_village3_fence_long, 1124, 408, 1, -408], // F046
    [spr_village3_fence_short, 1194, 408, 1, -408], // F047
    [spr_mfq_sunflowers, 669, 358, 1, -412], // F048
    [spr_mfq_sunflowers, 1162, 358, 1, -412], // F049
    [spr_mfq_orchard_sign, 818, 365, 1, -414], // F050
    [spr_mfq_lantern, 489, 348, 1, -427], // F051
    [spr_mfq_grape_arch, 877, 327, 1, -431], // F052
    [spr_nature_grass_02, 43, 481, 1, -481], // F053
    [spr_nature_grass_02, 1153, 492, 1, -492], // F054
    [spr_nature_flowers_white, 543, 500, 1, -500], // F055
    [spr_nature_grass_01, 710, 527, 1, -527], // F056
    [spr_nature_flowers_orange, 1068, 542, 1, -542], // F057
    [spr_nature_grass_03, 618, 542, 1, -542], // F058
    [spr_nature_flowers_orange, 801, 554, 1, -554], // F059
    [spr_nature_flowers_orange, 54, 570, 1, -570], // F060
    [spr_nature_grass_01, 1200, 589, 1, -589], // F061
    [spr_nature_grass_02, 812, 622, 1, -622], // F062
    [spr_mfq_watering_can, 377, 612, 1, -638], // F063
    [spr_nature_grass_01, 59, 638, 1, -638], // F064
    [spr_barn_tool_rack, 147, 592, 1, -639], // F065
    [spr_barn_potting_shelf, 541, 649, 1, -648], // F066
    [spr_ltq_lavender, 591, 618, 1, -656], // F067
    [spr_nature_flowers_orange, 821, 664, 1, -664], // F068
    [spr_mfq_lantern, 1183, 586, -1, -665], // F069
    [spr_nature_flowers_orange, 973, 667, 1, -667], // F070
    [spr_mfq_barrow, 309, 628, -1, -675], // F071
    [spr_nature_grass_02, 197, 680, 1, -680], // F072
    [spr_nature_flowers_orange, 574, 683, 1, -683], // F073
    [spr_nature_grass_02, 964, 683, 1, -683], // F074
    [spr_nature_grass_03, 554, 686, 1, -686], // F075
    [spr_village3_fence_long, 919, 708, 1, -689], // F076
    [spr_village3_fence_long, 1027, 708, 1, -689], // F077
    [spr_village3_fence_short, 1097, 708, 1, -689], // F078
    [spr_village3_fence_short, 1129, 708, 1, -689], // F079
    [spr_village3_fence_short, 1161, 708, 1, -689], // F080
    [spr_nature_flowers_orange, 378, 692, 1, -692], // F081
    [spr_village3_fence_long, 599, 694, 1, -694], // F082
    [spr_village3_fence_long, 707, 694, 1, -694], // F083
    [spr_village3_fence_short, 777, 694, 1, -694], // F084
    [spr_village3_fence_short, 809, 694, 1, -694], // F085
    [spr_nature_flowers_orange, 724, 698, 1, -698], // F086
    [spr_nature_flowers_white, 104, 700, 1, -700] // F087
];
for (var _i = 0; _i < array_length(_pieces); _i++) {
    var _row = _pieces[_i];
    var _part = instance_create_depth(_row[1], _row[2], _row[4], obj_mz_deco);
    _part.sprite_index = _row[0];
    _part.image_xscale = _row[3];
    _part.image_yscale = 1;
    _part.image_index = 0;
    _part.image_speed = 0;
}

// В утверждённой версии геометрия проходов прежняя.
// Для теста коллизий переключить на true. Обе опоры F052 оставляют центр свободным.
var _use_walls = false;
if (_use_walls) {
    var _bases = [
        [516, 38, 108, 6], // F002
        [624, 38, 108, 6], // F003
        [732, 38, 108, 6], // F004
        [840, 38, 32, 6], // F005
        [872, 38, 32, 6], // F006
        [0, 41, 93, 6], // F007
        [93, 41, 108, 6], // F008
        [201, 41, 108, 6], // F009
        [309, 41, 32, 6], // F010
        [1067, 42, 108, 6], // F011
        [1175, 42, 105, 6], // F012
        [644, 114, 78, 17], // F023
        [248, 166, 45, 7], // F026
        [335, 184, 13, 7], // F029
        [817, 196, 55, 8], // F031
        [720, 199, 82, 10], // F032
        [492, 401, 108, 6], // F040
        [600, 401, 108, 6], // F041
        [708, 401, 108, 6], // F042
        [816, 401, 32, 6], // F043
        [848, 401, 32, 6], // F044
        [962, 401, 108, 6], // F045
        [1070, 401, 108, 6], // F046
        [1178, 401, 32, 6], // F047
        [822, 407, 12, 6], // F050
        [498, 419, 13, 7], // F051
        [883, 423, 17, 7], // F052
        [956, 423, 17, 7], // F052
        [511, 639, 60, 8], // F066
        [1162, 657, 13, 7], // F069
        [257, 665, 40, 8], // F071
        [865, 701, 108, 6], // F076
        [973, 701, 108, 6], // F077
        [1081, 701, 32, 6], // F078
        [1113, 701, 32, 6], // F079
        [1145, 701, 32, 6], // F080
        [545, 687, 108, 6], // F082
        [653, 687, 108, 6], // F083
        [761, 687, 32, 6], // F084
        [793, 687, 32, 6] // F085
    ];
    for (var _j = 0; _j < array_length(_bases); _j++) {
        var _b = _bases[_j];
        var _part_wall = instance_create_depth(_b[0], _b[1], 0, obj_wall);
        _part_wall.image_xscale = _b[2] / sprite_get_width(spr_wall);
        _part_wall.image_yscale = _b[3] / sprite_get_height(spr_wall);
    }
}

// b94: оживление — листья на земле, затем ветер, курицы, качание, блики и столбы света
instance_create_depth(0, 0, 1360, obj_mfq_fx_ground);
instance_create_depth(0, 0, -1500, obj_mfq_fx_air);
