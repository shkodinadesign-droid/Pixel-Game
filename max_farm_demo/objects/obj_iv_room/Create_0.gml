// ===== МЯСНАЯ ЛАВКА ИВАНА (CREATE), b83: макет art_incoming/ivan, помещение 704x512 по центру (128,14) =====
// Фон spr_iv_room, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель лавки — прежние obj_butcher_*,
// глубина по основанию (Макс заходит за верх); касса и звонок на прилавке — перед Иваном. Вещи на полу — obj_mz_deco;
// мясо и молочка за стеклом, звонок, пылинки у окна, свет ламп — анимации из макета (spr_iv_*_fx). Экземпляр — последним в порядке создания.
depth = 150;
with (obj_window) depth = -bbox_bottom;
var _f = ["obj_butcher_banner", "obj_butcher_cheese_table", "obj_butcher_counter", "obj_butcher_cream_barrel", "obj_butcher_dairy_case",
          "obj_butcher_egg_crate", "obj_butcher_meat_case", "obj_butcher_meat_rack", "obj_butcher_milk_can", "obj_butcher_shelf_garlic",
          "obj_butcher_shelf_herbs", "obj_butcher_shelf_lavender", "obj_butcher_shelf_pepper", "obj_butcher_spice_cabinet"];
for (var k = 0; k < array_length(_f); k++) with (asset_get_index(_f[k])) depth = -bbox_bottom;
var _d = [
    [spr_iv_salami, 318, 376, 431, 0],
    [spr_iv_plant, 756, 185, 223, 0],
    [spr_iv_bell, 421, 231, 290, 0],
    [spr_iv_cash, 505, 214, 290, 0],
    [spr_iv_flowers, 164, 258, 301, 0],
    [spr_iv_bench, 170, 375, 420, 0],
    [spr_iv_scale, 181, 359, 421, 0],
    [spr_iv_parcel, 220, 377, 421, 0],
    [spr_iv_carrots, 246, 401, 450, 0],
    [spr_iv_plant, 180, 451, 489, 0],
    [spr_iv_flowers, 580, 450, 493, 0],
    [spr_iv_lamplight_fx, 200, 32, 614, 1],
    [spr_iv_lamplight_fx, 669, 32, 614, 1],
    [spr_iv_meat_fx, 241, 204, 293, 1],
    [spr_iv_milk_fx, 597, 204, 293, 1],
    [spr_iv_bell_fx, 421, 225, 291, 1],
    [spr_iv_dust_fx, 740, 230, 614, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }
}
