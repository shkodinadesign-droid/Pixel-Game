// ===== ЦЕНТР ДЕРЕВНИ V2 (CREATE), b89 — эскиз art_incoming/village_v2 =====
// Земля: spr_vc_ground_detail (глубина 635) и запечённое затенение spr_vc_ground_shading (634) — над тайлами, под мостом.
// Новые украшения spr_vc_* (фонари, часы, кафе, скамейки, клумбы, тележка цветочницы, флажки, фонтан...) — obj_mz_deco
// с глубиной по ногам из эскиза; препятствия — obj_wall у основания (в комнате). Фонтан — полупрозрачный, когда Макс за ним.
var _g = instance_create_depth(0, 0, 635, obj_mz_deco); _g.sprite_index = spr_vc_ground_detail;
var _s = instance_create_depth(0, 0, 634, obj_mz_deco); _s.sprite_index = spr_vc_ground_shading;
fountain = noone;
var _d = [
    [spr_vc_lily, 206, 39, -57],
    [spr_vc_reeds, 122, 44, -87],
    [spr_vc_reeds, 230, 148, -191],
    [spr_vc_mail, 437, 191, -246],
    [spr_vc_topiary, 1473, 204, -254],
    [spr_vc_lily, 152, 243, -261],
    [spr_vc_reeds, 111, 250, -293],
    [spr_vc_clock, 1183, 247, -344],
    [spr_vc_topiary, 795, 295, -345],
    [spr_vc_topiary, 1053, 295, -345],
    [spr_vc_flowers, 724, 312, -350],
    [spr_vc_flowers, 1091, 312, -350],
    [spr_vc_lamp, 672, 250, -361],
    [spr_vc_florist, 1220, 284, -374],
    [spr_vc_lamp, 1406, 267, -378],
    [spr_vc_bridge_flags, 92, 322, -380],
    [spr_vc_sign, 535, 332, -388],
    [spr_vc_fountain, 909, 349, -444],
    [spr_vc_spark, 969, 399, -450],
    [spr_vc_spark, 925, 411, -450],
    [spr_vc_spark, 946, 385, -450],
    [spr_vc_spark, 983, 412, -450],
    [spr_vc_bench, 1366, 428, -477],
    [spr_vc_flowers, 810, 454, -492],
    [spr_vc_flowers, 1070, 454, -492],
    [spr_vc_bench, 1173, 443, -492],
    [spr_vc_flowers, 1249, 454, -492],
    [spr_vc_lily, 184, 498, -516],
    [spr_vc_reeds, 231, 524, -567],
    [spr_vc_bench, 655, 565, -614],
    [spr_vc_bench, 770, 565, -614],
    [spr_vc_lily, 154, 604, -622],
    [spr_vc_reeds, 117, 617, -660],
    [spr_vc_cafe, 1079, 583, -686],
    [spr_vc_cafe, 1218, 583, -686],
    [spr_vc_flowers, 602, 649, -687],
    [spr_vc_flowers, 824, 649, -687],
    [spr_vc_lamp, 1343, 579, -690],
    [spr_vc_topiary, 1046, 643, -693],
    [spr_vc_topiary, 1305, 643, -693],
    [spr_vc_reeds, 222, 686, -729]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], _d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][0] == spr_vc_fountain) fountain = _o;
}

// b90: оживление — фонтан, блики на реке, флажки и листья (после украшений: эффекты находят свои спрайты)
instance_create_depth(0, 0, 633, obj_vc_fx_ground);
instance_create_depth(0, 0, 0, obj_vc_fx_fountain);
instance_create_depth(0, 0, -1500, obj_vc_fx_air);
