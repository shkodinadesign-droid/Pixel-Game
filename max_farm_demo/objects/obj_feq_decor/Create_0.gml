// Добавить один раз на Logic в (0, 0). Маски и родителя нет.
if (room != rm_forest_entrance || instance_number(obj_feq_decor) > 1) {
    instance_destroy();
    exit;
}
persistent = false;
visible = true;
depth = 370; // На этой глубине рисуются только условные тени.

// Спрайт, X, Y, image_xscale, depth. Origin в левом верхнем углу.
var _pieces = [
    [spr_feq_meadow, 0, 0, 1, 390], // spr_feq_meadow
    [spr_feq_shadow, 0, 0, 1, 380], // spr_feq_shadow
    [spr_feq_rocks, 950, 41, 1, -42], // E001
    [spr_feq_daisy, 1016, 67, 1, -90], // E002
    [spr_feq_fern, 794, 61, 1, -93], // E003
    [spr_feq_log, 450, 60, -1, -94], // E004
    [spr_feq_owl, 713, 50, 1, -109], // E005
    [spr_feq_daisy, 794, 90, 1, -113], // E006
    [spr_feq_log, 878, 79, 1, -126], // E007
    [spr_feq_rocks, 1590, 94, 1, -126], // E008
    [spr_feq_bell, 1316, 106, 1, -137], // E009
    [spr_feq_wall, 977, 95, 1, -143], // E010
    [spr_feq_fern, 143, 122, -1, -154], // E011
    [spr_feq_violet, 1334, 118, 1, -164], // E012
    [spr_feq_ruin, 1444, 176, 1, -191], // E013
    [spr_feq_daisy, 451, 192, 1, -215], // E014
    [spr_feq_fern, 1037, 187, 1, -219], // E015
    [spr_feq_rune, 1597, 201, 1, -240], // E016
    [spr_feq_rocks, 394, 210, 1, -242], // E017
    [spr_feq_rocks, 720, 218, 1, -250], // E018
    [spr_feq_lamp, 810, 276, -1, -274], // E019
    [spr_feq_bell, 1580, 245, 1, -276], // E020
    [spr_feq_daisy, 1642, 256, 1, -279], // E021
    [spr_feq_wall, 1375, 262, 1, -285], // E022
    [spr_feq_violet, 1376, 250, 1, -285], // E023
    [spr_feq_bell, 1337, 268, 1, -285], // E024
    [spr_feq_fern, 476, 263, 1, -295], // E025
    [spr_feq_rocks, 1123, 270, 1, -302], // E026
    [spr_feq_daisy, 296, 282, 1, -305], // E027
    [spr_feq_fern, 1157, 287, 1, -319], // E028
    [spr_feq_bell, 1404, 294, 1, -325], // E029
    [spr_feq_fern, 1357, 297, 1, -329], // E030
    [spr_feq_violet, 469, 285, 1, -331], // E031
    [spr_feq_violet, 374, 292, 1, -338], // E032
    [spr_feq_daisy, 1117, 317, 1, -340], // E033
    [spr_feq_violet, 32, 298, 1, -344], // E034
    [spr_feq_fern, 1114, 313, 1, -345], // E035
    [spr_feq_daisy, 488, 327, 1, -350], // E036
    [spr_feq_bell, 1173, 322, 1, -353], // E037
    [spr_feq_violet, 1011, 312, 1, -358], // E038
    [spr_feq_fern, 721, 330, -1, -362], // E039
    [spr_feq_bell, 1454, 336, 1, -367], // E040
    [spr_feq_violet, 128, 329, 1, -375], // E041
    [spr_feq_spring, 491, 258, 1, -377], // E042
    [spr_feq_daisy, 661, 356, 1, -379], // E043
    [spr_feq_basket, 554, 349, -1, -385], // E044
    [spr_feq_violet, 770, 343, 1, -389], // E045
    [spr_feq_daisy, 125, 376, 1, -399], // E046
    [spr_feq_fern, 795, 375, -1, -407], // E047
    [spr_feq_fern, 676, 375, 1, -407], // E048
    [spr_feq_fern, 1517, 379, 1, -411], // E049
    [spr_feq_fern, 71, 385, 1, -417], // E050
    [spr_feq_violet, 462, 374, 1, -420], // E051
    [spr_feq_bench, 569, 384, 1, -424], // E052
    [spr_feq_bell, 1497, 403, 1, -434], // E053
    [spr_feq_daisy, 399, 412, 1, -435], // E054
    [spr_feq_fern, 197, 406, 1, -438], // E055
    [spr_feq_lamp, 1030, 374, 1, -451], // E056
    [spr_feq_bell, 1483, 425, 1, -456], // E057
    [spr_feq_wall, 345, 412, 1, -460], // E058
    [spr_feq_wall, 646, 417, 1, -465], // E059
    [spr_feq_fern, 942, 457, 1, -475], // E060
    [spr_feq_rocks, 1512, 443, 1, -475], // E061
    [spr_feq_daisy, 722, 455, 1, -478], // E062
    [spr_feq_fern, 701, 453, 1, -485], // E063
    [spr_feq_daisy, 1060, 474, 1, -497], // E064
    [spr_feq_bell, 1513, 507, 1, -538], // E065
    [spr_feq_rune, 1539, 487, 1, -554], // E066
    [spr_feq_daisy, 1414, 533, 1, -556], // E067
    [spr_feq_fern, 1422, 532, 1, -564], // E068
    [spr_feq_fern, 320, 551, 1, -575], // E069
    [spr_feq_fern, 232, 553, 1, -585], // E070
    [spr_feq_rocks, 122, 579, 1, -611], // E071
    [spr_feq_fern, 1428, 580, 1, -612], // E072
    [spr_feq_daisy, 366, 599, 1, -622], // E073
    [spr_feq_rocks, 1692, 603, 1, -635], // E074
    [spr_feq_fern, 85, 667, 1, -671], // E075
    [spr_feq_violet, 343, 627, -1, -673], // E076
    [spr_feq_log, 218, 643, 1, -690], // E077
    [spr_feq_log, 1603, 650, -1, -697], // E078
    [spr_feq_fern, 1578, 672, 1, -701], // E079
    [spr_feq_daisy, 1503, 685, 1, -708], // E080
    [spr_feq_rocks, 1101, 692, 1, -724], // E081
    [spr_feq_fern, 920, 697, 1, -729], // E082
    [spr_feq_owl, 334, 674, 1, -733], // E083
    [spr_feq_daisy, 158, 725, 1, -735], // E084
    [spr_feq_daisy, 1428, 752, 1, -753], // E085
    [spr_feq_daisy, 812, 740, 1, -763], // E086
    [spr_feq_lamp, 11, 695, 1, -767], // E087
    [spr_feq_violet, 332, 728, 1, -767], // E088
    [spr_feq_fern, 385, 748, -1, -767], // E089
    [spr_feq_rocks, 360, 756, -1, -767], // E090
    [spr_feq_lamp, 937, 693, -1, -770], // E091
    [spr_feq_daisy, 376, 756, 1, -779], // E092
    [spr_feq_violet, 985, 768, 1, -814], // E093
    [spr_feq_fern, 1703, 800, 1, -832], // E094
    [spr_feq_fern, 1050, 806, 1, -838], // E095
    [spr_feq_violet, 643, 797, 1, -843], // E096
    [spr_feq_rocks, 550, 815, 1, -847], // E097
    [spr_feq_fern, 553, 844, 1, -876], // E098
    [spr_feq_log, 687, 844, 1, -891], // E099
    [spr_feq_daisy, 746, 872, 1, -895], // E100
    [spr_feq_violet, 1193, 858, 1, -904], // E101
    [spr_feq_bell, 1657, 873, 1, -904], // E102
    [spr_feq_fern, 803, 873, 1, -905], // E103
    [spr_feq_arch, 1208, 785, 1, -908], // E104
    [spr_feq_daisy, 1411, 889, 1, -912], // E105
    [spr_feq_daisy, 959, 891, 1, -914], // E106
    [spr_feq_bell, 1593, 885, 1, -916], // E107
    [spr_feq_daisy, 1230, 897, 1, -920], // E108
    [spr_feq_fern, 1380, 888, 1, -920], // E109
    [spr_feq_rocks, 890, 889, 1, -921], // E110
    [spr_feq_lamp, 455, 845, -1, -922], // E111
    [spr_feq_log, 282, 908, 1, -955], // E112
    [spr_feq_lamp, 189, 880, -1, -957], // E113
    [spr_feq_fern, 1126, 935, 1, -967], // E114
    [spr_feq_wall, 1478, 921, -1, -969], // E115
    [spr_feq_violet, 171, 925, 1, -971], // E116
    [spr_feq_daisy, 157, 950, 1, -973], // E117
    [spr_feq_fern, 523, 941, 1, -973], // E118
    [spr_feq_violet, 1592, 927, 1, -973], // E119
    [spr_feq_daisy, 1544, 951, 1, -974], // E120
    [spr_feq_rest, 563, 881, 1, -981], // E121
    [spr_feq_daisy, 683, 960, 1, -983], // E122
    [spr_feq_basket, 564, 954, 1, -990], // E123
    [spr_feq_violet, 690, 961, 1, -994], // E124
    [spr_feq_rocks, 1557, 964, 1, -996], // E125
    [spr_feq_violet, 285, 952, 1, -998], // E126
    [spr_feq_fern, 36, 969, 1, -1001], // E127
    [spr_feq_wall, 1074, 954, 1, -1002], // E128
    [spr_feq_violet, 1038, 957, 1, -1003], // E129
    [spr_feq_daisy, 529, 983, 1, -1006], // E130
    [spr_feq_violet, 1163, 981, 1, -1027], // E131
    [spr_feq_fern, 803, 996, -1, -1028], // E132
    [spr_feq_rocks, 791, 1010, 1, -1042], // E133
    [spr_feq_rocks, 590, 1014, 1, -1046], // E134
    [spr_feq_rocks, 34, 1024, 1, -1056], // E135
    [spr_feq_daisy, 49, 1036, -1, -1059], // E136
    [spr_feq_fern, 479, 1054, 1, -1086], // E137
    [spr_feq_sky, 0, 0, 1, -1500], // spr_feq_sky
    [spr_feq_sun, 0, 0, 1, -1501], // spr_feq_sun
    [spr_feq_mist, 0, 0, 1, -1502], // spr_feq_mist
    [spr_feq_glow_lamp, 30, 703, 1, -1503], // L001
    [spr_feq_glow_lamp, 110, 888, 1, -1504], // L002
    [spr_feq_glow_lamp, 376, 853, 1, -1505], // L003
    [spr_feq_glow_lamp, 1049, 382, 1, -1506], // L004
    [spr_feq_glow_bell, 1399, 286, 1, -1507], // L005
    [spr_feq_glow_rune, 1587, 191, 1, -1508], // L006
    [spr_feq_glow_bell, 1575, 237, 1, -1509], // L007
    [spr_feq_glow_bell, 1449, 328, 1, -1510], // L008
    [spr_feq_glow_bell, 1311, 98, 1, -1511], // L009
    [spr_feq_glow_bell, 1168, 314, 1, -1512], // L010
    [spr_feq_glow_bell, 1492, 395, 1, -1513], // L011
    [spr_feq_glow_bell, 1478, 417, 1, -1514], // L012
    [spr_feq_glow_rune, 1529, 477, 1, -1515], // L013
    [spr_feq_glow_bell, 1508, 499, 1, -1516], // L014
    [spr_feq_glow_arch, 1218, 804, 1, -1517], // L015
    [spr_feq_glow_arch, 1352, 804, 1, -1518], // L016
    [spr_feq_glow_bell, 1652, 865, 1, -1519], // L017
    [spr_feq_glow_lamp, 858, 701, 1, -1520], // L018
    [spr_feq_glow_lamp, 731, 284, 1, -1521], // L019
    [spr_feq_glow_bell, 1588, 877, 1, -1522], // L020
    [spr_feq_glow_bell, 1332, 260, 1, -1523], // L021
    [spr_feq_spark_gold, 529, 308, 1, -1524], // L022
    [spr_feq_spark_gold, 611, 338, 1, -1525], // L023
    [spr_feq_spark_gold, 633, 307, 1, -1526], // L024
    [spr_feq_spark_gold, 714, 289, 1, -1527], // L025
    [spr_feq_spark_gold, 910, 749, 1, -1528], // L026
    [spr_feq_spark_gold, 953, 773, 1, -1529], // L027
    [spr_feq_spark_gold, 1284, 816, 1, -1530], // L028
    [spr_feq_spark_gold, 1331, 848, 1, -1531], // L029
    [spr_feq_spark_mint, 1429, 328, 1, -1532], // L030
    [spr_feq_spark_mint, 1506, 241, 1, -1533], // L031
    [spr_feq_spark_mint_big, 1580, 200, 1, -1534], // L032
    [spr_feq_spark_mint_big, 1600, 348, 1, -1535], // L033
    [spr_feq_spark_mint, 1488, 389, 1, -1536], // L034
    [spr_feq_spark_mint, 1383, 304, 1, -1537], // L035
    [spr_feq_spark_mint, 1569, 468, 1, -1538], // L036
    [spr_feq_spark_gold_big, 999, 468, 1, -1539], // L037
    [spr_feq_spark_gold, 1366, 202, 1, -1540], // L038
    [spr_feq_spark_gold, 1174, 341, 1, -1541], // L039
    [spr_feq_spark_gold, 1241, 199, 1, -1542], // L040
    [spr_feq_spark_gold, 817, 415, 1, -1543], // L041
    [spr_feq_spark_gold, 356, 377, 1, -1544], // L042
    [spr_feq_spark_gold, 444, 236, 1, -1545], // L043
    [spr_feq_spark_mint, 1562, 970, 1, -1546], // L044
    [spr_feq_spark_gold, 358, 770, 1, -1547], // L045
    [spr_feq_spark_gold, 610, 832, 1, -1548] // L046
];
for (var _i = 0; _i < array_length(_pieces); ++_i) {
    var _r = _pieces[_i];
    var _part = instance_create_depth(_r[1], _r[2], _r[4], obj_mz_deco);
    _part.sprite_index = _r[0];
    _part.image_xscale = _r[3];
    _part.image_yscale = 1;
    _part.image_index = 0;
    _part.image_speed = 0;
    _part.persistent = false;
}

// Объект, исходные X и Y, кадр тени, левый верхний угол тени.
// Ссылки уточняются в Draw, когда комната полностью создана.
feq_contacts = [
    [obj_forest_strawberry, 736, 160, 0, 717, 153], // inst_FOREST_PLANT_01
    [obj_forest_strawberry, 352, 192, 1, 333, 185], // inst_FOREST_PLANT_02
    [obj_forest_mushroom_brown, 320, 224, 2, 301, 217], // inst_FOREST_PLANT_05
    [obj_forest_berry_bush, 384, 224, 3, 365, 217], // inst_434D16A7
    [obj_forest_strawberry, 288, 256, 4, 269, 249], // inst_FOREST_PLANT_04
    [obj_forest_mushroom_white, 224, 256, 5, 204, 249], // inst_27F75E8F
    [obj_forest_strawberry, 352, 288, 6, 333, 281], // inst_FOREST_PLANT_00
    [obj_forest_mushroom_brown, 416, 288, 7, 397, 281], // inst_2FFE8573
    [obj_forest_mushroom_white, 160, 320, 8, 140, 313], // inst_2F136B31
    [obj_forest_frog, 1572, 300, 9, 1568, 324], // inst_62F6B3D6
    [obj_forest_strawberry, 96, 384, 10, 77, 377], // inst_FOREST_PLANT_03
    [obj_forest_chanterelle, 288, 384, 11, 268, 377], // inst_74752203
    [obj_forest_mushroom_white, 448, 416, 12, 428, 409], // inst_FOREST_PLANT_06
    [obj_forest_hedgehog, 736, 512, 13, 716, 505], // inst_3E6DCBAE
    [obj_forest_hedgehog, 304, 612, 14, 284, 605], // inst_FOREST_HEDGEHOG
    [obj_forest_mushroom_white, 1568, 800, 15, 1548, 793], // inst_64E89B01
    [obj_forest_chanterelle, 1600, 832, 16, 1580, 825], // inst_23ED51DF
    [obj_forest_mushroom_brown, 1536, 864, 17, 1517, 857], // inst_7E2A3417
    [obj_forest_moss, 651, 872.5, 18, 632, 866], // inst_FOREST_PLANT_08
    [obj_forest_chanterelle, 1499, 954, 19, 1479, 947], // inst_FOREST_PLANT_12
    [obj_forest_moss, 315, 981, 20, 296, 974], // inst_FOREST_PLANT_16
    [obj_forest_berry_bush, 474, 1050, 21, 455, 1043], // inst_FOREST_PLANT_15
    [obj_forest_moss, 420, 1052, 22, 401, 1045] // inst_FOREST_PLANT_17
];

// Оставить false для утверждённой планировки. Для отдельного теста оснований
// сначала сверить origin spr_wall (0, 0) и все переходы в проекте.
var _use_walls = false;
if (_use_walls) {
    var _bases = [
        [368, 94, 73, 9], // E004
        [726, 99, 34, 8], // E005
        [887, 113, 73, 9], // E007
        [984, 131, 76, 9], // E010
        [1466, 256, 110, 10], // E013
        [1612, 253, 35, 12], // E016
        [784, 344, 17, 7], // E019
        [1382, 298, 76, 9], // E022
        [504, 325, 182, 30], // E042
        [531, 306, 128, 18], // E042
        [524, 355, 142, 11], // E042
        [578, 415, 67, 7], // E052
        [1039, 442, 17, 7], // E056
        [352, 448, 76, 9], // E058
        [653, 453, 76, 9], // E059
        [1554, 539, 35, 12], // E066
        [227, 677, 73, 9], // E077
        [1521, 684, 73, 9], // E078
        [347, 723, 34, 8], // E083
        [20, 763, 17, 7], // E087
        [911, 761, 17, 7], // E091
        [696, 878, 73, 9], // E099
        [1220, 897, 27, 9], // E104
        [1379, 897, 26, 9], // E104
        [429, 913, 17, 7], // E111
        [291, 942, 73, 9], // E112
        [163, 948, 17, 7], // E113
        [1394, 957, 76, 9], // E115
        [573, 967, 122, 9], // E121
        [1081, 990, 76, 9] // E128
    ];
    for (var _j = 0; _j < array_length(_bases); ++_j) {
        var _b = _bases[_j];
        var _wall = instance_create_depth(_b[0], _b[1], 0, obj_wall);
        _wall.image_xscale = _b[2] / sprite_get_width(spr_wall);
        _wall.image_yscale = _b[3] / sprite_get_height(spr_wall);
    }
}

// b96: совы на пнях — живые (улетают, когда Макс рядом; на выходе прилетают поговорить)
with (obj_mz_deco) if (sprite_index == spr_feq_owl) { instance_create_depth(x, y, depth, obj_feq_owl); instance_destroy(); }

// b97: таинственные ямки — спуск в маленькую пещеру (rm_forest_pit)
with (instance_create_depth(1540, 740, 365, obj_feq_pit)) pit_id = "A";
with (instance_create_depth(1330, 470, 365, obj_feq_pit)) pit_id = "B";
