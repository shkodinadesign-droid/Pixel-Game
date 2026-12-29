// ===== ГРИБЫ У ДОМА ЕЖОНКА (DRAW): до трёх грибков кучкой =====
var _n = min(global.hhp.stash, 3);
for (var i = 0; i < _n; i++) draw_sprite_ext(spr_forest_mushroom_brown, 0, round(x - 9 + i * 9), round(y - (i mod 2) * 3), 0.6, 0.6, 0, c_white, 1);   // origin — низ по центру
if (near && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint("[E] Забрать грибы (" + string(global.hhp.stash) + ")", x, y - 26, true);
