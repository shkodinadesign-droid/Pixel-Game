// ===== АТЕЛЬЕ «С ИГОЛОЧКИ» МАДАМ БАМБАН (CREATE), b88 — по образу магазина Майли, помещение по центру (128,0) =====
// Фон spr_bb_room (каркас магазина Майли в тонах ателье, лампы, часы, окна, вывеска с ножницами), глубина 150.
// Мебель и манекены — obj_mz_deco с глубиной по низу; чашка и звонок на стойке — перед Бамбан.
depth = 150;
var _d = [
    [spr_house_wardrobe, 179, 249, 249],
    [spr_house_wardrobe, 239, 249, 249],
    [spr_shelfr, 410, 140, 280],
    [spr_iv_bell, 418, 215, 282],
    [spr_ml_cup, 477, 213, 282],
    [spr_bb_cloak_forest, 606, 200, 250],
    [spr_bb_dress_sky, 668, 200, 250],
    [spr_bb_dress_meadow, 730, 200, 250],
    [spr_bb_dress_plum, 168, 320, 370],
    [spr_bb_dress_sky, 228, 320, 370],
    [spr_jh_sewing, 304, 371, 371],
    [spr_leon_screen, 668, 316, 411],
    [spr_ws_armchair, 738, 446, 496],
    [spr_secret_round_table, 705, 497, 497],
    [spr_house_flower_pot, 173, 552, 552],
    [spr_clinic_plant_pot, 334, 478, 552],
    [spr_house_chest, 198, 497, 497]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
}
