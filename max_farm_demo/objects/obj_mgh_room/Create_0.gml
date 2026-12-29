// ===== ДОМ МЭГГИ — КОМНАТА (CREATE), b79: по образу дома лесника =====
// Фон spr_mgh_room в (192,62), глубина 250 — над слоем Background (400): стены и пол с рамкой, мебель Мэгги,
// плита с чайником. Вещи на полу ещё раз — obj_mz_deco с глубиной по низу; пар над чайником — анимация 4 кадра/с.
depth = 250;
var _d = [
    [spr_oven, 232, 159, 227, 0],
    [spr_cooking_table, 296, 160, 227, 0],
    [spr_house_chest, 614, 227, 227, 0],
    [spr_house_wardrobe, 691, 227, 227, 0],
    [spr_coffee_table, 284, 324, 365, 0],
    [spr_house_stool, 273, 373, 373, 0],
    [spr_house_stool, 363, 373, 373, 0],
    [spr_comode, 720, 320, 320, 0],
    [spr_house_sofa, 654, 396, 396, 0],
    [spr_flowerpot, 222, 392, 441, 0],
    [spr_house_flower_pot, 719, 440, 440, 0],
    [spr_jh_steam, 262, 169, 228, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}
