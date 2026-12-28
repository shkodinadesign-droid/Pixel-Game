// ===== ЛЕСНИК (DRAW) =====
if (talking) draw_sprite(spr_forester_talk, gesture, x, y);
else draw_self();
if (near_player && global.forester_talk_done && !global.control_locked && !instance_exists(obj_ui_dialog_seq))
    draw_hint("[E] Поговорить", x, y - 60, true);
