// ===== ДОМ ДЖАСТИНА — КОМНАТА (CREATE), рисунок автора (b74) =====
// Фон spr_jhh_room (room/interior.png) в (192,62), глубина 250 — над слоем Background (400). Вещи на полу —
// ещё раз obj_mz_deco с глубиной по низу; огонь и пар — анимации 4 кадра/с. Свет — Draw End, последним.
depth = 250;
t = 0;
var _d = [
    [spr_jh_bed_justin, 259, 281, 281, 0],
    [spr_jh_bed_grandpa, 399, 281, 281, 0],
    [spr_jh_chest, 329, 220, 220, 0],
    [spr_jh_lamp, 342, 181, 220, 0],
    [spr_jh_stove, 593, 216, 216, 0],
    [spr_jh_fire, 593, 197, 216, 1],
    [spr_jh_steam, 582, 124, 217, 1],
    [spr_jh_cupboard, 694, 217, 217, 0],
    [spr_jh_logs, 521, 220, 220, 0],
    [spr_jh_table, 656, 335, 335, 0],
    [spr_jh_bread, 656, 287, 335, 0],
    [spr_jh_mug, 620, 281, 335, 0],
    [spr_jh_mug, 692, 281, 335, 0],
    [spr_jh_stool, 619, 369, 369, 0],
    [spr_jh_stool, 694, 369, 369, 0],
    [spr_jh_rocker, 268, 401, 401, 0],
    [spr_jh_drawers, 336, 390, 390, 0],
    [spr_jh_book, 337, 352, 390, 0],
    [spr_jh_sewing, 310, 423, 423, 0],
    [spr_jh_slippers, 267, 423, 423, 0],
    [spr_jh_bench, 670, 431, 431, 0],
    [spr_jh_brush, 702, 408, 431, 0],
    [spr_jh_boots, 609, 441, 441, 0]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}
// дедушка Джастина в кресле-качалке (76,339 интерьера), b75
instance_create_depth(268, 401, -401, obj_jh_grandpa);
