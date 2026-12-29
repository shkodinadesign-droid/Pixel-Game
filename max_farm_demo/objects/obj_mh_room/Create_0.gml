// ===== ДОМ МАКС И БАБУШКИ СОНИ — КОМНАТА (CREATE), b81: макет art_incoming/max_home =====
// Фон spr_mh_room в (240,0) 480x540 — по центру экрана, глубина 150 — над старым слоем Tiles_1 (200), под мебелью. Мебель с логикой
// (кровать, шкаф с книгами Сони, гардероб, стол, стулья, диван, сундук...) — прежние объекты комнаты.
// Новые вещи на полу — obj_mz_deco с глубиной по низу; огонь в печи и пар над чайником — 6 кадров/с.
// Вечером — тёплый свет ламп и печки (spr_mh_lights) поверх обычного затемнения obj_day_controller, без второго затемнения.
depth = 150; t = 0;
var _d = [
    [spr_mh_sink, 346, 95, 166, 0],
    [spr_mh_stove, 451, 77, 171, 0],
    [spr_mh_kettle, 502, 88, 172, 0],
    [spr_mh_ivy, 641, 109, 225, 0],
    [spr_mh_desk, 258, 339, 380, 0],
    [spr_mh_lamp, 259, 327, 381, 0],
    [spr_mh_recipes, 279, 338, 381, 0],
    [spr_mh_photo, 302, 331, 381, 0],
    [spr_house_stool, 291, 411, 411, 0],
    [spr_mh_pie, 618, 382, 420, 0],
    [spr_mh_basket, 518, 358, 390, 0],
    [spr_house_stool, 685, 366, 366, 0],
    [spr_fr_lamp, 682, 335, 367, 0],
    [spr_mh_fruit, 564, 465, 490, 0],
    [spr_mh_boots, 364, 480, 495, 0],
    [spr_barn_cabinet, 297, 491, 491, 0],
    [spr_mh_fire, 475, 132, 172, 1],
    [spr_mh_steam, 505, 60, 174, 1]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}
