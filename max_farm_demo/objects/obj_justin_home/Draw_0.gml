// ===== ДЖАСТИН ДОМА (DRAW) =====
if (talking) draw_sprite(spr_jh_justin, 0, x, y);
else draw_self();
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) draw_hint("[E] Поговорить", x, y - 58, true);
