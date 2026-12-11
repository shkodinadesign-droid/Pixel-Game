// ===== КУЗНЕЦ (DRAW) — в разговоре и за работой жестикулирует (spr_smith_talk) =====
if (near_player && (instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_smith)))
    draw_sprite(spr_smith_talk, (current_time div 300) mod 4, x, y);
else draw_self();
