// ===== ТАЙНАЯ КОМНАТА СОНИ (CREATE), b82: макет art_incoming/sonya, комната по центру (+176) =====
// Фон spr_sny_room в (176,0) 608x540, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель с логикой
// (тетрадь на столе, котёл, растения, книжный шкаф, кресло...) — прежние объекты. Вещи на полу — obj_mz_deco
// с глубиной по низу; огонь, пузырьки, пар, свечи, искорки и пылинки — анимации из макета.
depth = 150;
var _d = [
    [spr_sny_desk, 212, 342, 388, 0],
    [spr_sny_globe, 212, 313, 389, 0],
    [spr_sny_herbarium, 242, 339, 389, 0],
    [spr_sny_ink, 271, 332, 389, 0],
    [spr_mz_books, 226, 407, 411, 0],
    [spr_sny_cushion, 247, 384, 410, 0],
    [spr_sny_hearth, 675, 266, 340, 0],
    [spr_sny_tea, 631, 362, 411, 0],
    [spr_sny_blanket, 724, 428, 466, 0],
    [spr_sny_bells, 360, 403, 451, 0],
    [spr_sny_dome, 575, 458, 492, 0],
    [spr_sny_fire, 675, 287, 341, 1],
    [spr_sny_candle_glow, 276, 20, 200, 1],
    [spr_sny_candle_glow, 620, 20, 200, 1],
    [spr_sny_candle_glow, 315, 151, 233, 1],
    [spr_sny_potion, 622, 144, 237, 1],
    [spr_sny_glint, 571, 456, 600, 1],
    [spr_sny_glint, 365, 402, 600, 1],
    [spr_sny_glint, 457, 77, 600, 1],
    [spr_sny_tea_steam, 647, 354, 412, 1],
    [spr_sny_dust, 413, 147, 600, 1],
    [spr_sny_dust, 284, 226, 600, 1],
    [spr_sny_dust, 588, 272, 600, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }
}
