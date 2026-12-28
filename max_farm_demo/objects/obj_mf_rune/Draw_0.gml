// ===== КАМЕНЬ СО ЗНАКОМ (DRAW) =====
draw_self();
if (near_player && global.grove_rune_seen && !global.control_locked && !instance_exists(obj_ui_dialog_seq))
    draw_hint("[E] Осмотреть", x, y - sprite_height - 4, true);
