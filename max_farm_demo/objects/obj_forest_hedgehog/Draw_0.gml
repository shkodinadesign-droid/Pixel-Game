// ===== ЁЖИК (DRAW) =====
draw_self();
if (near_talk && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint(forest_voice_on() ? "[E] Поговорить" : "[E] Послушать", x, y - 20, true);
