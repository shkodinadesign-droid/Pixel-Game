// ===== МАСТЕРСКАЯ ИЗОБРЕТАТЕЛЯ (CREATE), b85: макет art_incoming/workshop, помещение 704x576 по центру по X (128,0) =====
// Фон spr_ws_room, глубина 150. Мебель и наборы на витрине — obj_mz_deco с глубиной по низу (у готовых спрайтов
// нижнего города origin — у основания). Изобретатель за столом — анимация сборки spr_ws_assembly_fx (8 кадров/с,
// 4 с по кругу); его логика — obj_lt_inventor (в мастерской он сам не рисуется). Лампы, вентилятор, пузырьки в баке,
// разряд катушки, блики на чемоданах, капли поливалки, утёнок на колёсиках — тоже анимации из макета.
depth = 150;
var _d = [
    [spr_lt_iron_shelf, 187, 210, 211, 0],
    [spr_lt_workbench, 269, 222, 223, 0],
    [spr_lt_wire_reel, 335, 232, 233, 0],
    [spr_ws_parts, 633, 155, 230, 0],
    [spr_ws_orrery, 660, 108, 231, 0],
    [spr_ws_books, 725, 126, 237, 0],
    [spr_ws_plant, 372, 181, 220, 0],
    [spr_ws_tank, 162, 281, 371, 0],
    [spr_lt_pulley_crate, 287, 361, 362, 0],
    [spr_ws_coil, 331, 291, 373, 0],
    [spr_iv_bench, 625, 352, 397, 0],
    [spr_kit_green_case, 638, 318, 398, 0],
    [spr_iv_bench, 679, 468, 513, 0],
    [spr_kit_pen_case, 695, 441, 514, 0],
    [spr_kit_roll, 605, 475, 497, 0],
    [spr_lt_signal_meter, 778, 372, 373, 0],
    [spr_sprinkler, 587, 394, 395, 0],
    [spr_ws_armchair, 179, 462, 512, 0],
    [spr_ws_plant, 252, 486, 525, 0],
    [spr_ws_assembly_fx, 416, 192, 288, 1],
    [spr_ws_fan_fx, 560, 171, 225, 1],
    [spr_ws_lamp_glow_fx, 328, 25, 600, 1],
    [spr_ws_lamp_glow_fx, 553, 25, 600, 1],
    [spr_ws_lamp_glow_fx, 405, 176, 600, 1],
    [spr_ws_bubble_fx, 188, 310, 372, 1],
    [spr_ws_arc_fx, 342, 290, 374, 1],
    [spr_ws_shine_fx, 660, 340, 368, 1],
    [spr_ws_shine_fx, 721, 462, 484, 1],
    [spr_ws_sprinkler_fx, 563, 359, 396, 1],
    [spr_ws_duck_roll_fx, 276, 435, 467, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = (_d[i][0] == spr_ws_assembly_fx) ? 0 : irandom(sprite_get_number(_d[i][0]) - 1); }
}
