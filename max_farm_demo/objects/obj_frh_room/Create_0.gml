// ===== ДОМ ЛЕСНИКА — КОМНАТА (CREATE), рисунок автора (b73) =====
// Фон spr_frh_room (room/interior.png) в (192,62), глубина 250 — над слоем Background (400). Вещи на полу —
// ещё раз obj_mz_deco с глубиной по низу; огонь, пар и лисёнок — анимации 4 кадра/с. Свет — Draw End, последним.
depth = 250;
t = 0;
var _d = [
    [spr_fr_stove, 284, 217, 217, 0],
    [spr_fr_fire, 284, 196, 217, 1],
    [spr_fr_steam, 319, 129, 218, 1],
    [spr_fr_logs, 353, 217, 217, 0],
    [spr_fr_fox_sleep, 403, 218, 218, 1],
    [spr_fr_bed, 678, 300, 300, 0],
    [spr_fr_drawers, 600, 215, 215, 0],
    [spr_fr_lamp, 592, 171, 215, 0],
    [spr_fr_boots, 561, 428, 428, 0],
    [spr_fr_pack, 589, 426, 426, 0],
    [spr_fr_fern, 243, 302, 302, 0],
    [spr_fr_desk, 343, 331, 331, 0],
    [spr_fr_map, 341, 291, 331, 0],
    [spr_fr_lamp, 304, 283, 331, 0],
    [spr_fr_mug, 380, 281, 331, 0],
    [spr_fr_stool, 359, 366, 366, 0],
    [spr_fr_harvest, 283, 354, 354, 0],
    [spr_fr_rod, 249, 421, 421, 0],
    [spr_fr_logs, 297, 423, 423, 0],
    [spr_fr_drawers, 680, 409, 409, 0],
    [spr_fr_harvest, 667, 367, 409, 0],
    [spr_fr_lamp, 700, 365, 409, 0],
    [spr_fr_fern, 623, 408, 408, 0]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}
