// ===== ВРАГ (DRAW) — спрайт, если уже нарисован, иначе временная фигурка =====
if (spr_walk != -1) draw_sprite_ext(spr_walk, (tt div 8) mod sprite_get_number(spr_walk), x, y, face, 1, 0, c_white, 1);
else enemy_draw_placeholder(enemy_id, x, y, 1, tt, face);
