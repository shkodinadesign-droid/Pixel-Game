// Один экземпляр в (0,0) на Logic. Спрайта нет, Visible включён.
if (room != rm_mystic_forest || instance_number(obj_mfqwood_decor) > 1) {
    instance_destroy();
    exit;
}
persistent = false;
visible = true;
depth = 430;

// Спрайт, X, Y, scaleX, scaleY, depth. Сначала 7 фоновых слоёв, затем 172 позиции.
var _pieces = [
    [spr_mfqwood_floor_west, 0, 0, 1, 1, 465], // floor_west
    [spr_mfqwood_floor_east, 1344, 0, 1, 1, 465], // floor_east
    [spr_mfqwood_shadow_west, 0, 0, 1, 1, 460], // shadow_west
    [spr_mfqwood_shadow_east, 1344, 0, 1, 1, 460], // shadow_east
    [spr_mfqwood_reflection, 1232, 1037, 1, 1, 455], // reflection
    [spr_mfqwood_thicket_west, 0, 0, 1, 1, 450], // thicket_west
    [spr_mfqwood_thicket_east, 1344, 0, 1, 1, 450], // thicket_east
    [spr_mfqwood_moth, 362, 1210, 1, 1, -1210], // M001
    [spr_mfqwood_otter, 1566, 1296, 1, 1, -1296], // M002
    [spr_mfqwood_stump, 2335, 623, 1, 1, -623], // M003
    [spr_mfqwood_moon, 354, 1124, 1, 1, -1124], // M004
    [spr_mfqwood_boat, 1092, 1189, 1, 1, -1189], // M005
    [spr_mfqwood_arch, 1954, 974, 1.26, 1.26, -974], // M006
    [spr_mfqwood_lamp, 101, 422, 1, 1, -422], // M007
    [spr_mfqwood_lamp, 409, 625, -1, 1, -625], // M008
    [spr_mfqwood_lamp, 919, 510, -1, 1, -510], // M009
    [spr_mfqwood_lamp, 622, 885, 1, 1, -885], // M010
    [spr_mfqwood_lamp, 1039, 642, -1, 1, -642], // M011
    [spr_mfqwood_lamp, 99, 1036, 1, 1, -1036], // M012
    [spr_mfqwood_lamp, 628, 1287, -1, 1, -1287], // M013
    [spr_mfqwood_lamp, 1490, 545, 1, 1, -545], // M014
    [spr_mfqwood_lamp, 2136, 1027, -1, 1, -1027], // M015
    [spr_mfqwood_lamp, 2472, 871, 1, 1, -871], // M016
    [spr_mfqwood_willow, 104, 295, 1, 1, -295], // M017
    [spr_mfqwood_willow, 595, 360, 1, 1, -360], // M018
    [spr_mfqwood_willow, 679, 743, 1, 1, -743], // M019
    [spr_mfqwood_willow, 1068, 1044, 1, 1, -1044], // M020
    [spr_mfqwood_willow, 2123, 679, -1, 1, -679], // M021
    [spr_mfqwood_willow, 2364, 1268, 1, 1, -1268], // M022
    [spr_mfqwood_willow, 59, 1376, -1, 1, -1376], // M023
    [spr_mfqwood_crook, 812, 798, 1, 1, -798], // M024
    [spr_mfqwood_crook, 1063, 309, -1, 1, -309], // M025
    [spr_mfqwood_crook, 1331, 128, 1, 1, -128], // M026
    [spr_mfqwood_crook, 1755, 226, -1, 1, -226], // M027
    [spr_mfqwood_crook, 2064, 330, 1, 1, -330], // M028
    [spr_mfqwood_crook, 2562, 387, -1, 1, -387], // M029
    [spr_mfqwood_crook, 2294, 1440, 1, 1, -1440], // M030
    [spr_mfqwood_crook, 796, 1498, -1, 1, -1498], // M031
    [spr_mfqwood_hollow, 348, 145, 1, 1, -145], // M032
    [spr_mfqwood_hollow, 949, 742, 1, 1, -742], // M033
    [spr_mfqwood_hollow, 1518, 853, -1, 1, -853], // M034
    [spr_mfqwood_hollow, 2454, 1116, -1, 1, -1116], // M035
    [spr_mfqwood_hollow, 1779, 1512, 1, 1, -1512], // M036
    [spr_mfqwood_chimes, 455, 318, 1, 1, -318], // M037
    [spr_mfqwood_chimes, 469, 1278, -1, 1, -1278], // M038
    [spr_mfqwood_fall, 414, 810, -1, 1, -810], // M039
    [spr_mfqwood_fall, 805, 658, -1, 1, -658], // M040
    [spr_mfqwood_fall, 1793, 710, -1, 1, -710], // M041
    [spr_mfqwood_fall, 2450, 1362, 1, 1, -1362], // M042
    [spr_mfqwood_fall, 371, 1398, -1, 1, -1398], // M043
    [spr_mfqwood_pillar, 1334, 409, 1, 1, -409], // M044
    [spr_mfqwood_pillar, 1661, 394, -1, 1, -394], // M045
    [spr_mfqwood_pillar, 55, 1242, 1, 1, -1242], // M046
    [spr_mfqwood_pillar, 2130, 1360, -1, 1, -1360], // M047
    [spr_mfqwood_quartz, 1342, 305, 1, 1, -305], // M048
    [spr_mfqwood_quartz, 1601, 290, -1, 1, -290], // M049
    [spr_mfqwood_quartz, 1658, 535, 1, 1, -535], // M050
    [spr_mfqwood_quartz, 1612, 790, -1, 1, -790], // M051
    [spr_mfqwood_quartz, 830, 867, -1, 1, -867], // M052
    [spr_mfqwood_blossom, 420, 400, 1, 1, -400], // M053
    [spr_mfqwood_blossom, 559, 377, 1, 1, -377], // M054
    [spr_mfqwood_blossom, 729, 440, 1, 1, -440], // M055
    [spr_mfqwood_blossom, 870, 444, 1, 1, -444], // M056
    [spr_mfqwood_blossom, 461, 737, 1, 1, -737], // M057
    [spr_mfqwood_blossom, 297, 1139, 1, 1, -1139], // M058
    [spr_mfqwood_blossom, 136, 1286, 1, 1, -1286], // M059
    [spr_mfqwood_blossom, 461, 1146, 1, 1, -1146], // M060
    [spr_mfqwood_blossom, 430, 1341, 1, 1, -1341], // M061
    [spr_mfqwood_blossom, 848, 1080, 1, 1, -1080], // M062
    [spr_mfqwood_blossom, 1208, 890, 1, 1, -890], // M063
    [spr_mfqwood_blossom, 1691, 966, 1, 1, -966], // M064
    [spr_mfqwood_blossom, 2269, 637, 1, 1, -637], // M065
    [spr_mfqwood_blossom, 2394, 640, 1, 1, -640], // M066
    [spr_mfqwood_blossom, 2452, 712, 1, 1, -712], // M067
    [spr_mfqwood_blossom, 2562, 923, 1, 1, -923], // M068
    [spr_mfqwood_blossom, 2472, 1067, 1, 1, -1067], // M069
    [spr_mfqwood_blossom, 2032, 1011, 1, 1, -1011], // M070
    [spr_mfqwood_lily, 981, 1162, 1, 1, -1162], // M071
    [spr_mfqwood_lily, 1147, 1122, 1, 1, -1122], // M072
    [spr_mfqwood_lily, 1036, 1230, -0.66, 0.66, -1230], // M073
    [spr_mfqwood_lily, 1275, 1209, 1, 1, -1209], // M074
    [spr_mfqwood_lily, 1232, 1226, -0.62, 0.62, -1226], // M075
    [spr_mfqwood_lily, 1547, 1037, 1, 1, -1037], // M076
    [spr_mfqwood_lily, 1739, 1145, -0.85, 0.85, -1145], // M077
    [spr_mfqwood_lily, 1477, 1242, -0.72, 0.72, -1242], // M078
    [spr_mfqwood_caps, 285, 288, 1, 1, -288], // M079
    [spr_mfqwood_caps, 683, 315, 1, 1, -315], // M080
    [spr_mfqwood_caps, 988, 407, -1, 1, -407], // M081
    [spr_mfqwood_caps, 892, 761, 1, 1, -761], // M082
    [spr_mfqwood_caps, 304, 682, 1, 1, -682], // M083
    [spr_mfqwood_caps, 428, 1111, 1, 1, -1111], // M084
    [spr_mfqwood_caps, 624, 1198, 1, 1, -1198], // M085
    [spr_mfqwood_caps, 793, 1148, 1, 1, -1148], // M086
    [spr_mfqwood_caps, 947, 892, 1, 1, -892], // M087
    [spr_mfqwood_caps, 1491, 734, 1, 1, -734], // M088
    [spr_mfqwood_caps, 1354, 860, 1, 1, -860], // M089
    [spr_mfqwood_caps, 1697, 928, 1, 1, -928], // M090
    [spr_mfqwood_caps, 2234, 702, 1, 1, -702], // M091
    [spr_mfqwood_caps, 2474, 651, 1, 1, -651], // M092
    [spr_mfqwood_caps, 2263, 1160, 1, 1, -1160], // M093
    [spr_mfqwood_caps, 2092, 1263, 1, 1, -1263], // M094
    [spr_mfqwood_caps, 1104, 1526, 1, 1, -1526], // M095
    [spr_mfqwood_caps, 1410, 1498, 1, 1, -1498], // M096
    [spr_mfqwood_caps, 2147, 476, 1, 1, -476], // M097
    [spr_mfqwood_fern, 170, 181, 1, 1, -181], // M098
    [spr_mfqwood_fern, 441, 299, -1, 1, -299], // M099
    [spr_mfqwood_fern, 627, 435, 1, 1, -435], // M100
    [spr_mfqwood_fern, 737, 321, 1, 1, -321], // M101
    [spr_mfqwood_fern, 908, 320, -1, 1, -320], // M102
    [spr_mfqwood_fern, 837, 173, 1, 1, -173], // M103
    [spr_mfqwood_fern, 1018, 513, 1, 1, -513], // M104
    [spr_mfqwood_fern, 677, 629, 1, 1, -629], // M105
    [spr_mfqwood_fern, 421, 866, 1, 1, -866], // M106
    [spr_mfqwood_fern, 294, 622, 1, 1, -622], // M107
    [spr_mfqwood_fern, 257, 875, 1, 1, -875], // M108
    [spr_mfqwood_fern, 129, 831, 1, 1, -831], // M109
    [spr_mfqwood_fern, 30, 1029, 1, 1, -1029], // M110
    [spr_mfqwood_fern, 128, 1106, -1, 1, -1106], // M111
    [spr_mfqwood_fern, 314, 1321, 1, 1, -1321], // M112
    [spr_mfqwood_fern, 358, 1374, 1, 1, -1374], // M113
    [spr_mfqwood_fern, 808, 1108, 1, 1, -1108], // M114
    [spr_mfqwood_fern, 1004, 1092, 1, 1, -1092], // M115
    [spr_mfqwood_fern, 1031, 997, 1, 1, -997], // M116
    [spr_mfqwood_fern, 1302, 987, 1, 1, -987], // M117
    [spr_mfqwood_fern, 1624, 933, 1, 1, -933], // M118
    [spr_mfqwood_fern, 1760, 1302, 1, 1, -1302], // M119
    [spr_mfqwood_fern, 1771, 863, 1, 1, -863], // M120
    [spr_mfqwood_fern, 1170, 408, 1, 1, -408], // M121
    [spr_mfqwood_fern, 1238, 259, 1, 1, -259], // M122
    [spr_mfqwood_fern, 1423, 324, -1, 1, -324], // M123
    [spr_mfqwood_fern, 1571, 343, 1, 1, -343], // M124
    [spr_mfqwood_fern, 1690, 319, 1, 1, -319], // M125
    [spr_mfqwood_fern, 1681, 525, -1, 1, -525], // M126
    [spr_mfqwood_fern, 1934, 535, 1, 1, -535], // M127
    [spr_mfqwood_fern, 2072, 443, 1, 1, -443], // M128
    [spr_mfqwood_fern, 2524, 569, 1, 1, -569], // M129
    [spr_mfqwood_fern, 2478, 966, 1, 1, -966], // M130
    [spr_mfqwood_fern, 2220, 970, 1, 1, -970], // M131
    [spr_mfqwood_fern, 2084, 919, 1, 1, -919], // M132
    [spr_mfqwood_fern, 2104, 722, 1, 1, -722], // M133
    [spr_mfqwood_fern, 2500, 1154, 1, 1, -1154], // M134
    [spr_mfqwood_fern, 2294, 1227, 1, 1, -1227], // M135
    [spr_mfqwood_fern, 2538, 1310, 1, 1, -1310], // M136
    [spr_mfqwood_fern, 1981, 1387, 1, 1, -1387], // M137
    [spr_mfqwood_fern, 1575, 1510, 1, 1, -1510], // M138
    [spr_mfqwood_fern, 1291, 1470, 1, 1, -1470], // M139
    [spr_mfqwood_fern, 781, 1478, 1, 1, -1478], // M140
    [spr_mf_bare_b, 1794, 433, 1.1, 1.1, -432], // M141
    [spr_mf_bare_b, 852, 729, 1.28, 1.28, -728], // M142
    [spr_mf_bare_b, 2260, 332, 1.1, 1.1, -331], // M143
    [spr_mf_bare_b, 2179, 1340, -1.12, 1.12, -1339], // M144
    [spr_mf_bare_b, 129, 727, -1, 1, -726], // M145
    [spr_mf_bare_b, 1186, 1506, 1, 1, -1505], // M146
    [spr_mf_bare_b, 2598, 1401, -1.2, 1.2, -1400], // M147
    [spr_mf_bare_b, 786, 221, -1, 1, -220], // M148
    [spr_mf_bush, 162, 246, 1, 1, -245], // M149
    [spr_mf_bush, 894, 235, 1, 1, -234], // M150
    [spr_mf_bush, 1802, 345, 1, 1, -344], // M151
    [spr_mf_bush, 2115, 853, 1, 1, -852], // M152
    [spr_mf_bush, 753, 834, 1, 1, -833], // M153
    [spr_mf_bush, 1276, 687, 1, 1, -686], // M154
    [spr_mf_bush, 1705, 808, 1, 1, -807], // M155
    [spr_mf_bush, 2213, 233, 1, 1, -232], // M156
    [spr_mf_bush, 2543, 1185, 1, 1, -1184], // M157
    [spr_mf_bush, 340, 1327, 1, 1, -1326], // M158
    [spr_mf_bush, 1176, 193, 1, 1, -192], // M159
    [spr_mf_bush, 86, 977, 1, 1, -976], // M160
    [spr_mf_bush, 1636, 1512, 1, 1, -1511], // M161
    [spr_mf_bush, 1944, 497, 1, 1, -496], // M162
    [spr_mf_log, 117, 1270, 1, 1, -1269], // M163
    [spr_mf_log, 943, 352, -1, 1, -351], // M164
    [spr_mf_log, 2275, 1288, -1, 1, -1287], // M165
    [spr_mf_berries, 437, 354, 1, 1, -353], // M166
    [spr_mf_berries, 665, 386, 1, 1, -385], // M167
    [spr_mf_berries, 361, 767, 1, 1, -766], // M168
    [spr_mf_berries, 1745, 520, 1, 1, -519], // M169
    [spr_mf_berries, 1570, 864, 1, 1, -863], // M170
    [spr_mf_berries, 2033, 1297, 1, 1, -1296], // M171
    [spr_mf_berries, 2580, 1016, 1, 1, -1015] // M172
];
for (var _i = 0; _i < array_length(_pieces); ++_i) {
    var _p = _pieces[_i];
    var _part = instance_create_depth(_p[1], _p[2], _p[5], obj_mz_deco);
    _part.sprite_index = _p[0];
    _part.image_xscale = _p[3];
    _part.image_yscale = _p[4];
    _part.image_index = 0;
    _part.image_speed = 0;
    _part.persistent = false;
}

// X, Y, полуоси, цвет, сила с коррекцией для движка, профиль, привязка.
// Привязка 0 фиксирована, 1 следует за Макс, 2 за лягушонком с печеньем.
mfq_lights = [
    [349, 109, 17, 17, make_color_rgb(255, 154, 38), 0.41, spr_mfqwood_halo, 0], // L001
    [349, 134, 45, 45, make_color_rgb(68, 230, 233), 0.2, spr_mfqwood_halo, 0], // L002
    [1488, 142, 75, 75, make_color_rgb(255, 158, 70), 0.36, spr_mfqwood_halo, 0], // L003
    [1488, 215, 141, 104, make_color_rgb(149, 73, 234), 0.64, spr_mfqwood_halo, 0], // L004
    [1437, 215, 32, 32, make_color_rgb(208, 121, 243), 0.55, spr_mfqwood_halo, 0], // L005
    [1466, 215, 32, 32, make_color_rgb(208, 121, 243), 0.55, spr_mfqwood_halo, 0], // L006
    [1491, 215, 32, 32, make_color_rgb(208, 121, 243), 0.55, spr_mfqwood_halo, 0], // L007
    [1537, 215, 32, 32, make_color_rgb(208, 121, 243), 0.55, spr_mfqwood_halo, 0], // L008
    [371, 232, 52, 52, make_color_rgb(186, 73, 253), 0.31, spr_mfqwood_halo, 0], // L009
    [1645, 229, 48, 48, make_color_rgb(36, 233, 244), 0.42, spr_mfqwood_halo, 0], // L010
    [286, 275, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L011
    [286, 266, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L012
    [1601, 273, 71, 59, make_color_rgb(86, 243, 243), 0.27, spr_mfqwood_halo, 0], // L013
    [1601, 264, 25, 25, make_color_rgb(86, 243, 243), 0.37, spr_mfqwood_halo, 0], // L014
    [1342, 288, 71, 59, make_color_rgb(86, 243, 243), 0.27, spr_mfqwood_halo, 0], // L015
    [1342, 279, 25, 25, make_color_rgb(86, 243, 243), 0.37, spr_mfqwood_halo, 0], // L016
    [684, 302, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L017
    [684, 293, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L018
    [466, 284, 36, 36, make_color_rgb(255, 156, 33), 0.38, spr_mfqwood_halo, 0], // L019
    [277, 320, 48, 48, make_color_rgb(36, 233, 244), 0.42, spr_mfqwood_halo, 0], // L020
    [1661, 319, 86, 86, make_color_rgb(171, 74, 248), 0.37, spr_mfqwood_halo, 0], // L021
    [1661, 319, 29, 29, make_color_rgb(205, 114, 252), 0.57, spr_mfqwood_halo, 0], // L022
    [988, 394, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L023
    [988, 385, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L024
    [1335, 334, 86, 86, make_color_rgb(171, 74, 248), 0.37, spr_mfqwood_halo, 0], // L025
    [1335, 334, 29, 29, make_color_rgb(205, 114, 252), 0.57, spr_mfqwood_halo, 0], // L026
    [757, 374, 91, 91, make_color_rgb(255, 133, 51), 0.48, spr_mfqwood_halo, 0], // L027
    [757, 374, 38, 38, make_color_rgb(255, 144, 51), 0.69, spr_mfqwood_halo, 0], // L028
    [849, 374, 91, 91, make_color_rgb(255, 133, 51), 0.48, spr_mfqwood_halo, 0], // L029
    [849, 374, 38, 38, make_color_rgb(255, 144, 51), 0.69, spr_mfqwood_halo, 0], // L030
    [814, 416, 153, 66, make_color_rgb(255, 132, 51), 0.23, spr_mfqwood_halo, 0], // L031
    [115, 414, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L032
    [115, 384, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L033
    [115, 384, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L034
    [115, 384, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L035
    [2148, 463, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L036
    [2148, 454, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L037
    [56, 471, 76, 76, make_color_rgb(255, 205, 129), 0.0558, spr_mfqwood_halo, 1], // L038
    [971, 481, 42, 42, make_color_rgb(255, 171, 51), 0.32, spr_mfqwood_halo, 0], // L039
    [905, 502, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L040
    [905, 472, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L041
    [905, 472, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L042
    [905, 472, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L043
    [1592, 512, 42, 42, make_color_rgb(255, 171, 51), 0.32, spr_mfqwood_halo, 0], // L044
    [1658, 518, 71, 59, make_color_rgb(86, 243, 243), 0.27, spr_mfqwood_halo, 0], // L045
    [1658, 509, 25, 25, make_color_rgb(86, 243, 243), 0.37, spr_mfqwood_halo, 0], // L046
    [1504, 537, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L047
    [1504, 507, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L048
    [1504, 507, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L049
    [1504, 507, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L050
    [2335, 564, 120, 120, make_color_rgb(246, 120, 51), 0.25, spr_mfqwood_halo, 0], // L051
    [2333, 560, 38, 38, make_color_rgb(255, 166, 35), 0.63, spr_mfqwood_halo, 0], // L052
    [2335, 619, 97, 38, make_color_rgb(49, 210, 171), 0.32, spr_mfqwood_halo, 0], // L053
    [2281, 599, 31, 31, make_color_rgb(88, 236, 238), 0.48, spr_mfqwood_halo, 0], // L054
    [2381, 599, 31, 31, make_color_rgb(88, 236, 238), 0.48, spr_mfqwood_halo, 0], // L055
    [395, 617, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L056
    [395, 587, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L057
    [395, 587, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L058
    [395, 587, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L059
    [1025, 634, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L060
    [1025, 604, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L061
    [1025, 604, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L062
    [1025, 604, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L063
    [2475, 638, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L064
    [2475, 629, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L065
    [2526, 647, 48, 48, make_color_rgb(36, 233, 244), 0.42, spr_mfqwood_halo, 0], // L066
    [305, 669, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L067
    [305, 660, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L068
    [2235, 689, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L069
    [2235, 680, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L070
    [1492, 721, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L071
    [1492, 712, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L072
    [950, 706, 17, 17, make_color_rgb(255, 154, 38), 0.41, spr_mfqwood_halo, 0], // L073
    [950, 731, 45, 45, make_color_rgb(68, 230, 233), 0.2, spr_mfqwood_halo, 0], // L074
    [893, 748, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L075
    [893, 739, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L076
    [1442, 747, 48, 48, make_color_rgb(36, 233, 244), 0.42, spr_mfqwood_halo, 0], // L077
    [1612, 773, 71, 59, make_color_rgb(86, 243, 243), 0.27, spr_mfqwood_halo, 0], // L078
    [1612, 764, 25, 25, make_color_rgb(86, 243, 243), 0.37, spr_mfqwood_halo, 0], // L079
    [2232, 781, 122, 122, make_color_rgb(27, 229, 171), 0.29, spr_mfqwood_halo, 0], // L080
    [2232, 777, 50, 50, make_color_rgb(93, 255, 215), 0.34, spr_mfqwood_halo, 0], // L081
    [2286, 819, 44, 44, make_color_rgb(230, 251, 134), 0.1624, spr_mfqwood_halo, 2], // L082
    [333, 828, 52, 52, make_color_rgb(186, 73, 253), 0.31, spr_mfqwood_halo, 0], // L083
    [1518, 817, 17, 17, make_color_rgb(255, 154, 38), 0.41, spr_mfqwood_halo, 0], // L084
    [1518, 842, 45, 45, make_color_rgb(68, 230, 233), 0.2, spr_mfqwood_halo, 0], // L085
    [1355, 847, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L086
    [1355, 838, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L087
    [830, 850, 71, 59, make_color_rgb(86, 243, 243), 0.27, spr_mfqwood_halo, 0], // L088
    [830, 841, 25, 25, make_color_rgb(86, 243, 243), 0.37, spr_mfqwood_halo, 0], // L089
    [2486, 863, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L090
    [2486, 833, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L091
    [2486, 833, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L092
    [2486, 833, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L093
    [636, 877, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L094
    [636, 847, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L095
    [636, 847, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L096
    [636, 847, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L097
    [948, 879, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L098
    [948, 870, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L099
    [1698, 915, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L100
    [1698, 906, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L101
    [2422, 946, 52, 52, make_color_rgb(186, 73, 253), 0.31, spr_mfqwood_halo, 0], // L102
    [1954, 823, 82, 82, make_color_rgb(255, 186, 103), 0.29, spr_mfqwood_halo, 0], // L103
    [1954, 823, 22, 22, make_color_rgb(255, 171, 48), 0.67, spr_mfqwood_halo, 0], // L104
    [2122, 1019, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L105
    [2122, 989, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L106
    [2122, 989, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L107
    [2122, 989, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L108
    [113, 1028, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L109
    [113, 998, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L110
    [113, 998, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L111
    [113, 998, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L112
    [1547, 1024, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L113
    [429, 1098, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L114
    [429, 1089, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L115
    [2454, 1080, 17, 17, make_color_rgb(255, 154, 38), 0.41, spr_mfqwood_halo, 0], // L116
    [2454, 1105, 45, 45, make_color_rgb(68, 230, 233), 0.2, spr_mfqwood_halo, 0], // L117
    [1147, 1109, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L118
    [354, 1069, 125, 125, make_color_rgb(255, 176, 53), 0.2784, spr_mfqwood_halo, 0], // L119
    [354, 1069, 54, 54, make_color_rgb(255, 175, 44), 0.4526, spr_mfqwood_halo, 0], // L120
    [354, 1070, 22, 22, make_color_rgb(251, 226, 145), 0.3834, spr_mfqwood_halo, 0], // L121
    [1740, 1134, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L122
    [794, 1135, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L123
    [794, 1126, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L124
    [2264, 1147, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L125
    [2264, 1138, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L126
    [981, 1149, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L127
    [1461, 1160, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L128
    [1122, 1129, 72, 72, make_color_rgb(247, 152, 47), 0.48, spr_mfqwood_halo, 0], // L129
    [1122, 1129, 23, 23, make_color_rgb(255, 148, 20), 0.79, spr_mfqwood_halo, 0], // L130
    [625, 1185, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L131
    [625, 1176, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L132
    [107, 1184, 48, 48, make_color_rgb(36, 233, 244), 0.42, spr_mfqwood_halo, 0], // L133
    [1275, 1196, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L134
    [363, 1189, 90, 90, make_color_rgb(255, 129, 58), 0.08, spr_mfqwood_halo, 0], // L135
    [374, 1197, 32, 32, make_color_rgb(255, 152, 44), 0.2948, spr_mfqwood_halo, 0], // L136
    [1232, 1218, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L137
    [1036, 1221, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L138
    [56, 1167, 86, 86, make_color_rgb(171, 74, 248), 0.37, spr_mfqwood_halo, 0], // L139
    [56, 1167, 29, 29, make_color_rgb(205, 114, 252), 0.57, spr_mfqwood_halo, 0], // L140
    [1478, 1233, 29, 22, make_color_rgb(220, 117, 201), 0.22, spr_mfqwood_halo, 0], // L141
    [2403, 1231, 52, 52, make_color_rgb(186, 73, 253), 0.31, spr_mfqwood_halo, 0], // L142
    [2093, 1250, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L143
    [2093, 1241, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L144
    [458, 1244, 36, 36, make_color_rgb(255, 156, 33), 0.38, spr_mfqwood_halo, 0], // L145
    [614, 1279, 103, 66, make_color_rgb(255, 138, 40), 0.35, spr_mfqwood_halo_soft, 0], // L146
    [614, 1249, 62, 62, make_color_rgb(255, 125, 33), 0.58, spr_mfqwood_halo, 0], // L147
    [614, 1249, 23, 23, make_color_rgb(255, 172, 41), 0.59, spr_mfqwood_halo, 0], // L148
    [614, 1249, 10, 10, make_color_rgb(255, 218, 118), 0.57, spr_mfqwood_halo, 0], // L149
    [1566, 1269, 85, 85, make_color_rgb(57, 187, 191), 0.1276, spr_mfqwood_halo, 0], // L150
    [1566, 1277, 18, 18, make_color_rgb(255, 205, 88), 0.22, spr_mfqwood_halo, 0], // L151
    [2486, 1283, 48, 48, make_color_rgb(36, 233, 244), 0.42, spr_mfqwood_halo, 0], // L152
    [2130, 1285, 86, 86, make_color_rgb(171, 74, 248), 0.37, spr_mfqwood_halo, 0], // L153
    [2130, 1285, 29, 29, make_color_rgb(205, 114, 252), 0.57, spr_mfqwood_halo, 0], // L154
    [182, 1386, 52, 52, make_color_rgb(186, 73, 253), 0.31, spr_mfqwood_halo, 0], // L155
    [1898, 1416, 52, 52, make_color_rgb(186, 73, 253), 0.31, spr_mfqwood_halo, 0], // L156
    [1411, 1485, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L157
    [1411, 1476, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L158
    [1780, 1476, 17, 17, make_color_rgb(255, 154, 38), 0.41, spr_mfqwood_halo, 0], // L159
    [1780, 1501, 45, 45, make_color_rgb(68, 230, 233), 0.2, spr_mfqwood_halo, 0], // L160
    [1105, 1513, 59, 49, make_color_rgb(54, 226, 243), 0.27, spr_mfqwood_halo, 0], // L161
    [1105, 1504, 25, 25, make_color_rgb(54, 226, 243), 0.37, spr_mfqwood_halo, 0], // L162
    [1368, 1132, 62, 62, make_color_rgb(84, 230, 221), 0.17, spr_mfqwood_halo, 0], // L163
    [1367, 1132, 22, 22, make_color_rgb(255, 174, 61), 0.26, spr_mfqwood_halo, 0], // L164
    [1485, 269, 134, 67, make_color_rgb(154, 78, 255), 0.25, spr_mfqwood_halo, 0], // L165
    [1854, 940, 98, 98, make_color_rgb(62, 70, 143), 0.22, spr_mfqwood_halo, 0], // L166
    [232, 385, 106, 106, make_color_rgb(99, 75, 163), 0.29, spr_mfqwood_halo, 0], // L167
    [365, 1191, 184, 138, make_color_rgb(248, 157, 88), 0.1026, spr_mfqwood_halo, 0], // L168
    [1570, 1276, 142, 71, make_color_rgb(73, 220, 202), 0.1672, spr_mfqwood_halo, 0], // L169
    [2475, 1376, 207, 207, make_color_rgb(116, 54, 236), 0.18, spr_mfqwood_halo, 0], // L170
    [1780, 318, 195, 156, make_color_rgb(142, 78, 239), 0.25, spr_mfqwood_halo, 0], // L171
    [272, 852, 137, 96, make_color_rgb(152, 65, 192), 0.19, spr_mfqwood_halo, 0], // L172
    [1368, 1109, 220, 161, make_color_rgb(19, 121, 192), 0.14, spr_mfqwood_halo, 0] // L173
];
