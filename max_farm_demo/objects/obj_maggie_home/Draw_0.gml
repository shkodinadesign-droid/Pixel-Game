// ===== МЭГГИ ДОМА (DRAW), b79: у плиты спиной к нам — помешивает (покачивается на 1 px); говорит или Макс рядом — лицом =====
var _turn = talking || (near_player && !global.control_locked) || instance_exists(obj_ui_dialog_seq);
draw_set_alpha(0.35); draw_set_color(c_black); draw_ellipse(x + 5, y + 52, x + 27, y + 58, false); draw_set_alpha(1);
if (_turn) draw_sprite(spr_maggie_idle_down, 0, x, y);
else draw_sprite(spr_maggie_idle_up, 0, x + ((current_time div 260) mod 2), y);
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) draw_hint("[E] Поговорить", x + 16, y - 4, true);
