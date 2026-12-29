// ===== МАГАЗИН МАЙЛИ (CREATE), b84: макет art_incoming/miley, помещение 704x576 по центру по X (128,0) =====
// Фон spr_ml_room, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель магазина — прежние объекты
// (стойка, стеллажи, холодильник, ящики, окна), глубина по основанию; чашка и звонок на стойке — перед Майли.
// Вещи на полу — obj_mz_deco; свет ламп, пар над чашкой, блик холодильника, пылинки у окон, звонок — spr_ml_*_fx.
// Экземпляр — последним в порядке создания.
depth = 150;
with (obj_window) depth = -bbox_bottom;
var _f = ["obj_shelfr", "obj_storesh1", "obj_storesh2", "obj_frozen", "obj_fruitbox1", "obj_fruitbox2"];
for (var k = 0; k < array_length(_f); k++) with (asset_get_index(_f[k])) depth = -bbox_bottom;
var _d = [
    [spr_secret_door, 385, 101, 165, 0],
    [spr_ml_awning, 149, 129, 252, 0],
    [spr_ml_awning, 262, 129, 252, 0],
    [spr_ml_awning, 577, 129, 252, 0],
    [spr_ml_awning, 690, 129, 252, 0],
    [spr_iv_bell, 418, 215, 282, 0],
    [spr_ml_cup, 477, 213, 282, 0],
    [spr_ml_tomatoes, 299, 389, 434, 0],
    [spr_ml_baskets, 337, 487, 529, 0],
    [spr_iv_bench, 655, 382, 428, 0],
    [spr_ml_seeds, 670, 358, 428, 0],
    [spr_ml_apple, 610, 380, 433, 0],
    [spr_ml_pear, 768, 381, 433, 0],
    [spr_ml_flowers, 576, 490, 528, 0],
    [spr_ml_flowers, 242, 468, 506, 0],
    [spr_iv_bench, 669, 494, 540, 0],
    [spr_ml_grinder, 680, 485, 540, 0],
    [spr_ml_beans, 708, 486, 540, 0],
    [spr_ml_flour, 769, 500, 538, 0],
    [spr_ml_lamplight_fx, 325, 18, 600, 1],
    [spr_ml_lamplight_fx, 548, 18, 600, 1],
    [spr_ml_steam_fx, 476, 195, 283, 1],
    [spr_ml_glass_fx, 165, 477, 536, 1],
    [spr_ml_dust_fx, 265, 85, 600, 1],
    [spr_ml_dust_fx, 622, 85, 600, 1],
    [spr_ml_bell_fx, 418, 210, 283, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }
}
