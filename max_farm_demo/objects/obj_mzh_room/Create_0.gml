// ===== ХИЖИНА МАЗАГОРА — КОМНАТА (CREATE) =====
// Фон spr_mzh_room — рисунок автора room/interior.png (мебель и тени уже на нём) в (192,62), глубина 250 —
// над слоем Background (400). Мебель на полу ещё раз — отдельными obj_mz_deco с глубиной по низу (Макс
// заходит за стол и шкаф). Свет spr_mz_lights (8 кадров, 5 кадров/с) — Draw End, поверх комнаты.
depth = 250;
t = 0;
var _d = [
    [spr_mz_bookshelf, 260, 187, 187],
    [spr_mz_bookshelf, 700, 187, 187],
    [spr_mz_books_tall, 272, 208, 208],
    [spr_mz_books, 318, 210, 210],
    [spr_mz_rack, 665, 242, 242],
    [spr_mz_cabinet, 257, 395, 395],
    [spr_mz_books, 246, 340, 395],
    [spr_mz_flasks, 276, 343, 395],
    [spr_mz_desk, 314, 289, 289],
    [spr_mz_book, 327, 251, 289],
    [spr_mz_books_tall, 284, 250, 289],
    [spr_mz_stool, 312, 320, 320],
    [spr_mz_books, 360, 303, 303],
    [spr_mz_desk, 650, 317, 317],
    [spr_mz_mortar, 627, 274, 317],
    [spr_mz_flasks, 670, 276, 317],
    [spr_mz_books_tall, 594, 327, 327],
    [spr_mz_books, 623, 335, 335],
    [spr_mz_broom, 707, 405, 405],
    [spr_mz_cat, 339, 404, 404]
];
for (var i = 0; i < array_length(_d); i++) {
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
}
