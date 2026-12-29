// ===== ПРИЁМНАЯ ДОКТОРА ЛЕОНА (CREATE), b87: макет art_incoming/clinic, помещение 704x576 по центру по X (128,0) =====
// Фон spr_cl_room, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель — прежние obj_clinic_*, глубина
// по основанию; книга на стойке — перед доктором. Новые вещи на полу — obj_mz_deco; свет ламп, лучи из окон, часы,
// пузырьки кулера, звонок — spr_leon_*_fx. Анализатор трав — obj_leon_analyzer. Экземпляр — последним в порядке создания.
depth = 150;
var _f = ["obj_clinic_bench", "obj_clinic_cabinet_a", "obj_clinic_cabinet_b", "obj_clinic_chair", "obj_clinic_clock", "obj_clinic_counter", "obj_clinic_door", "obj_clinic_door_glass", "obj_clinic_plant_ficus", "obj_clinic_plant_palm", "obj_clinic_plant_pot", "obj_clinic_poster_heart", "obj_clinic_poster_leaf", "obj_clinic_poster_wash", "obj_clinic_table"];
for (var k = 0; k < array_length(_f); k++) with (asset_get_index(_f[k])) depth = -bbox_bottom;
var _d = [
    [spr_leon_drawers, 171, 272, 338, 0],
    [spr_leon_mortar, 259, 263, 340, 0],
    [spr_leon_water, 558, 316, 396, 0],
    [spr_leon_screen, 155, 383, 478, 0],
    [spr_leon_couch, 176, 475, 533, 0],
    [spr_leon_cart, 303, 451, 508, 0],
    [spr_leon_book, 507, 219, 284, 0],
    [spr_leon_lamplight_fx, 219, 12, 600, 1],
    [spr_leon_lamplight_fx, 553, 12, 600, 1],
    [spr_leon_cooler_fx, 564, 327, 399, 1],
    [spr_leon_sun_fx, 162, 66, 200, 1],
    [spr_leon_sun_fx, 494, 66, 200, 1],
    [spr_leon_clock_tick_fx, 621, 57, 200, 1],
    [spr_leon_bell_fx, 415, 217, 285, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }
}
