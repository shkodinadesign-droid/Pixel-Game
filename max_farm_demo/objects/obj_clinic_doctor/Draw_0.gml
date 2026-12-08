// ===== ДОКТОР (DRAW) — как у родителя, но без смены глубины: стоит за стойкой =====
if (shop_state != 0) draw_sprite(npc_spr_talk, [0, 1, 2, 3][(current_time div 900) mod 4], x, y);
else                 draw_sprite(npc_spr_idle, ((current_time div 150) mod 30 == 0) ? 1 : 0, x, y);
