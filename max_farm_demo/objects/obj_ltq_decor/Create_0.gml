// obj_ltq_decor • Create. Один экземпляр в rm_lower_town.
// Слои и декор по модели obj_vc_decor. Для старых ресурсов используются штатные origin.
var _pieces = [
    [spr_ltq_ground_detail, 0, 0, 1, 390], // ground0
    [spr_ltq_ground_shading, 0, 0, 1, 380], // ground1
    [spr_village3_fence_long, 389, 85, 1, -85], // LQ001
    [spr_nature_flowers_white, 1098, 96, 1, -96], // LQ002
    [spr_nature_rocks_grass, 715, 105, 1, -105], // LQ003
    [spr_nature_flowers_white, 749, 106, 1, -106], // LQ004
    [spr_nature_lupine, 388, 114, 1, -114], // LQ005
    [spr_nature_flowers_orange, 1025, 120, 1, -120], // LQ006
    [spr_nature_lupine, 88, 124, 1, -124], // LQ007
    [spr_village3_fence_long, 790, 126, 1, -126], // LQ008
    [spr_village3_fence_long, 901, 126, 1, -126], // LQ009
    [spr_village3_fence_long, 1011, 126, 1, -126], // LQ010
    [spr_village3_fence_long, 1121, 126, 1, -126], // LQ011
    [spr_village3_fence_long, 130, 135, 1, -135], // LQ012
    [spr_nature_flowers_orange, 723, 147, 1, -147], // LQ013
    [spr_village3_fence_long, 438, 165, 1, -165], // LQ014
    [spr_nature_lupine, 808, 168, 1, -168], // LQ015
    [spr_nature_flowers_orange, 517, 174, 1, -174], // LQ016
    [spr_nature_flowers_orange, 404, 188, 1, -188], // LQ017
    [spr_nature_flowers_orange, 1170, 201, 1, -201], // LQ018
    [spr_village_crates, 477, 229, 1, -229], // LQ019
    [spr_lt_drying_rack, 102, 233, 1, -233], // LQ020
    [spr_nature_rocks_grass, 501, 245, 1, -245], // LQ021
    [spr_vc_lamp, 499, 160, 1, -271], // LQ022
    [spr_vc_lamp, 681, 160, 1, -271], // LQ023
    [spr_village_barrel, 103, 273, 1, -273], // LQ024
    [spr_nature_flowers_white, 467, 279, 1, -279], // LQ025
    [spr_nature_flowers_orange, 147, 295, 1, -295], // LQ026
    [spr_vc_flowers, 466, 277, 1, -315], // LQ027
    [spr_vc_flowers, 686, 277, 1, -315], // LQ028
    [spr_nature_bush_flowers, 99, 341, 1, -341], // LQ029
    [spr_ltq_poppies, 838, 312, 1, -350], // LQ030
    [spr_ltq_poppies, 1022, 312, 1, -350], // LQ031
    [spr_ltq_poppies, 1141, 320, 1, -358], // LQ032
    [spr_nature_flowers_orange, 134, 380, 1, -380], // LQ033
    [spr_ltq_flags, 533, 189, 1, -380], // LQ034
    [spr_ltq_lavender, 744, 343, 1, -381], // LQ035
    [spr_ltq_lavender, 819, 343, 1, -381], // LQ036
    [spr_nature_lupine, 1240, 381, 1, -381], // LQ037
    [spr_lt_signal_meter, 473, 405, 1, -405], // LQ038
    [spr_nature_flowers_orange, 1255, 418, 1, -418], // LQ039
    [spr_ltq_vane, 84, 330, 1, -420], // LQ040
    [spr_lt_workbench, 404, 423, 1, -423], // LQ041
    [spr_nature_flowers_white, 25, 424, 1, -424], // LQ042
    [spr_village3_pot, 304, 451, 1, -451], // LQ043
    [spr_ltq_arrow, 502, 399, 1, -458], // LQ044
    [spr_lt_bench_white_small, 1203, 458, 1, -458], // LQ045
    [spr_ltq_poppies, 1230, 427, 1, -465], // LQ046
    [spr_ltq_poppies, 1009, 430, 1, -468], // LQ047
    [spr_ltq_arch, 1062, 365, 1, -471], // LQ048
    [spr_nature_lupine, 909, 473, 1, -473], // LQ049
    [spr_village_planter_square, 59, 492, 1, -492], // LQ050
    [spr_village3_planter_long, 150, 493, 1, -493], // LQ051
    [spr_village3_planter_long, 341, 494, 1, -494], // LQ052
    [spr_village3_planter_long, 436, 494, 1, -494], // LQ053
    [spr_nature_flowers_white, 1173, 514, 1, -514], // LQ054
    [spr_nature_flowers_orange, 846, 522, 1, -522], // LQ055
    [spr_ltq_lavender, 1014, 491, 1, -529], // LQ056
    [spr_ltq_lavender, 1129, 491, 1, -529], // LQ057
    [spr_nature_flowers_white, 777, 544, 1, -544], // LQ058
    [spr_nature_lupine, 876, 676, 1, -676], // LQ059 (b92: из-под улья)
    [spr_nature_flowers_white, 1143, 577, 1, -577], // LQ060
    [spr_nature_flowers_white, 184, 583, 1, -583], // LQ061
    [spr_nature_lupine, 1240, 584, 1, -584], // LQ062
    [spr_nature_lupine, 478, 612, 1, -612], // LQ064
    [spr_nature_flowers_white, 418, 618, 1, -618], // LQ065
    [spr_nature_rocks_grass, 71, 652, 1, -652], // LQ066
    [spr_nature_lupine, 457, 656, 1, -656], // LQ067
    [spr_ltq_hive, 865, 529, 1, -577], // LQ068 (b92: выше на 96)
    [spr_ltq_hive, 811, 540, 1, -588], // LQ069 (b92: выше на 96)
    [spr_nature_flowers_orange, 520, 690, 1, -690], // LQ070
    [spr_nature_lupine, 31, 705, 1, -705], // LQ071
    [spr_village3_fence_long, 102, 722, 1, -722], // LQ072
    [spr_ltq_honey, 985, 586, 1, -631], // LQ073 (b92: выше на 96)
    [spr_ltq_lavender, 835, 593, 1, -631], // LQ074 (b92: выше на 96)
    [spr_ltq_lavender, 752, 593, 1, -631], // LQ075 (b92: выше на 96)
    [spr_village_crates, 76, 731, 1, -731], // LQ076
    [spr_nature_lupine, 390, 736, 1, -736], // LQ077
    [spr_vc_lamp, 485, 633, 1, -744], // LQ078
    [spr_vc_lamp, 695, 633, 1, -744], // LQ079
    [spr_village3_fence_short, 67, 776, 1, -776], // LQ080
    [spr_ltq_barrel, 155, 777, 1, -807], // LQ081
    [spr_nature_flowers_white, 33, 811, 1, -811], // LQ082
    [spr_ltq_roses, 1057, 778, 1, -813], // LQ083
    [spr_ltq_roses, 1246, 778, -1, -813], // LQ084
    [spr_ltq_armor, 373, 750, 1, -815], // LQ085
    [spr_ltq_coal, 450, 754, 1, -815], // LQ086
    [spr_ltq_tailor, 982, 763, 1, -833], // LQ087
    [spr_village_lamp, 80, 835, 1, -835], // LQ088
    [spr_village_planter_square, 962, 846, 1, -846], // LQ089
    [spr_nature_flowers_white, 140, 850, 1, -850], // LQ090
    [spr_nature_flowers_orange, 92, 857, 1, -857], // LQ091
    [spr_vc_flowers, 973, 837, 1, -875], // LQ092
    [spr_village3_planter_lupine, 745, 876, 1, -876], // LQ093
    [spr_vc_bench, 781, 828, 1, -877], // LQ094
    [spr_vc_bench, 1102, 829, 1, -878], // LQ095
    [spr_ltq_roses, 1061, 845, 1, -880], // LQ096
    [spr_ltq_roses, 1207, 847, -1, -882], // LQ097
    [spr_village3_planter_lupine, 488, 891, 1, -891], // LQ098
    [spr_village3_fence_long, 79, 895, 1, -895], // LQ099
    [spr_village3_fence_long, 189, 895, 1, -895], // LQ100
    [spr_village3_planter_long, 395, 897, 1, -897], // LQ101
    [spr_village3_planter_long, 291, 900, 1, -900], // LQ102
    [spr_village_lamp, 522, 901, 1, -901], // LQ103
    [spr_village3_planter_lupine, 160, 907, 1, -907], // LQ104
    [spr_nature_flowers_orange, 171, 908, 1, -908], // LQ105
    [spr_village_lamp, 336, 912, 1, -912], // LQ106
    [spr_nature_lupine, 106, 947, 1, -947], // LQ107
    [spr_nature_rocks_grass, 197, 947, 1, -947], // LQ108
    [spr_nature_flowers_white, 734, 948, 1, -948], // LQ109
    [spr_vc_lamp, 1198, 842, 1, -953], // LQ110
    [spr_nature_flowers_white, 1086, 953, 1, -953], // LQ111
    [spr_nature_lupine, 855, 958, 1, -958], // LQ112
    [spr_nature_flowers_orange, 387, 976, 1, -976], // LQ113
    [spr_nature_flowers_white, 1214, 982, 1, -982], // LQ114
    [spr_nature_lupine, 1067, 988, 1, -988], // LQ115
    [spr_nature_flowers_white, 440, 989, 1, -989], // LQ116
    [spr_nature_flowers_white, 100, 989, 1, -989], // LQ117
    [spr_nature_flowers_orange, 793, 991, 1, -991] // LQ118
];
for (var _i = 0; _i < array_length(_pieces); _i++) {
    var _row = _pieces[_i];
    var _part = instance_create_depth(_row[1], _row[2], _row[4], obj_mz_deco);
    _part.sprite_index = _row[0];
    _part.image_xscale = _row[3];
    _part.image_index = 0;
    _part.image_speed = 0;
}

// Черновые коллизии. Проверь на живом персонаже. Если уже поставил маски в редакторе, отключи этот блок.
var _use_walls = true;
if (_use_walls) {
    var _bases = [
        [334, 79, 110, 6], // LQ001
        [735, 120, 110, 6], // LQ008
        [846, 120, 110, 6], // LQ009
        [956, 120, 110, 6], // LQ010
        [1066, 120, 110, 6], // LQ011
        [75, 129, 110, 6], // LQ012
        [383, 159, 110, 6], // LQ014
        [461, 220, 33, 9], // LQ019
        [62, 228, 80, 5], // LQ020
        [526, 264, 13, 7], // LQ022
        [708, 264, 13, 7], // LQ023
        [92, 266, 23, 7], // LQ024
        [471, 307, 62, 8], // LQ027
        [691, 307, 62, 8], // LQ028
        [86, 335, 27, 6], // LQ029
        [843, 344, 34, 6], // LQ030
        [1027, 344, 34, 6], // LQ031
        [1146, 352, 34, 6], // LQ032
        [750, 375, 58, 6], // LQ035
        [825, 375, 58, 6], // LQ036
        [459, 398, 27, 7], // LQ038
        [99, 413, 27, 7], // LQ040
        [372, 414, 64, 9], // LQ041
        [295, 446, 18, 5], // LQ043
        [522, 452, 10, 6], // LQ044
        [1180, 451, 46, 7], // LQ045
        [1235, 459, 34, 6], // LQ046
        [1014, 462, 34, 6], // LQ047
        [1071, 462, 21, 9], // LQ048
        [1138, 462, 20, 9], // LQ048
        [48, 485, 23, 7], // LQ050
        [119, 488, 62, 5], // LQ051
        [310, 489, 62, 5], // LQ052
        [405, 489, 62, 5], // LQ053
        [1020, 523, 58, 6], // LQ056
        [1135, 523, 58, 6], // LQ057
        [872, 568, 34, 9], // LQ068 (b92)
        [818, 579, 34, 9], // LQ069 (b92)
        [47, 716, 110, 6], // LQ072
        [990, 623, 43, 8], // LQ073 (b92)
        [841, 625, 58, 6], // LQ074 (b92)
        [758, 625, 58, 6], // LQ075 (b92)
        [60, 722, 33, 9], // LQ076
        [512, 737, 13, 7], // LQ078
        [722, 737, 13, 7], // LQ079
        [51, 770, 31, 6], // LQ080
        [160, 797, 26, 10], // LQ081
        [1063, 807, 26, 6], // LQ083
        [1213, 807, 26, 6], // LQ084
        [378, 804, 58, 11], // LQ085
        [462, 805, 54, 10], // LQ086
        [986, 826, 12, 7], // LQ087
        [75, 829, 10, 6], // LQ088
        [951, 839, 23, 7], // LQ089
        [978, 867, 62, 8], // LQ092
        [732, 870, 25, 6], // LQ093
        [788, 867, 57, 10], // LQ094
        [1109, 868, 57, 10], // LQ095
        [1067, 874, 26, 6], // LQ096
        [1174, 876, 26, 6], // LQ097
        [475, 885, 25, 6], // LQ098
        [24, 889, 110, 6], // LQ099
        [134, 889, 110, 6], // LQ100
        [364, 892, 62, 5], // LQ101
        [260, 895, 62, 5], // LQ102
        [517, 895, 10, 6], // LQ103
        [147, 901, 25, 6], // LQ104
        [331, 906, 10, 6], // LQ106
        [1225, 946, 13, 7] // LQ110
    ];
    for (var _j = 0; _j < array_length(_bases); _j++) {
        var _b = _bases[_j];
        var _wall = instance_create_depth(_b[0], _b[1], 0, obj_wall);
        _wall.image_xscale = _b[2] / sprite_get_width(spr_wall);
        _wall.image_yscale = _b[3] / sprite_get_height(spr_wall);
    }
}
