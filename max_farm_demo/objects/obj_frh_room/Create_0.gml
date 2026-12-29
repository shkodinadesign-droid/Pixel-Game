// ===== ДОМ ЛЕСНИКА — КОМНАТА (CREATE), рисунок автора (b73) =====
// b78: мебель x0.75 (рамка и комната прежние); фон собран из floor_walls + props, коллизии по уменьшенным основаниям.
// Фон spr_frh_room (room/interior.png) в (192,62), глубина 250 — над слоем Background (400). Вещи на полу —
// ещё раз obj_mz_deco с глубиной по низу; огонь, пар и лисёнок — анимации 4 кадра/с. Свет — Draw End, последним.
depth = 250;
t = 0;
var _d = [
    [spr_fr_stove, 284, 188, 188, 0],
    [spr_fr_fire, 284, 172, 188, 1],
    [spr_fr_steam, 310, 122, 188, 1],
    [spr_fr_logs, 353, 206, 206, 0],
    [spr_fr_fox_sleep, 403, 209, 209, 1],
    [spr_fr_bed, 678, 270, 270, 0],
    [spr_fr_drawers, 600, 203, 203, 0],
    [spr_fr_lamp, 594, 170, 203, 0],
    [spr_fr_boots, 561, 428, 428, 0],
    [spr_fr_pack, 589, 426, 426, 0],
    [spr_fr_fern, 237, 302, 302, 0],
    [spr_fr_desk, 343, 331, 331, 0],
    [spr_fr_map, 342, 301, 331, 0],
    [spr_fr_lamp, 314, 295, 331, 0],
    [spr_fr_mug, 371, 294, 331, 0],
    [spr_fr_stool, 359, 366, 366, 0],
    [spr_fr_harvest, 283, 354, 354, 0],
    [spr_fr_rod, 249, 421, 421, 0],
    [spr_fr_logs, 297, 423, 423, 0],
    [spr_fr_drawers, 680, 409, 409, 0],
    [spr_fr_harvest, 670, 378, 409, 0],
    [spr_fr_lamp, 695, 376, 409, 0],
    [spr_fr_fern, 623, 408, 408, 0]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}
