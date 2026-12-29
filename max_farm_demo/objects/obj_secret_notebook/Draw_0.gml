// ===== СТОЛ С ЗЕЛЁНОЙ ТЕТРАДЬЮ (DRAW) =====
draw_self();
// зелёная тетрадь на столешнице (b82, макет art_incoming/sonya); после прочтения остаётся на столе
draw_sprite(spr_sny_notebook, 0, x - 9, y - 36);
// мягкое свечение, пока тетрадь не прочитана (6 кадров/с)
if (!global.secret_room_opened) draw_sprite(spr_sny_unread, (current_time div 167) mod sprite_get_number(spr_sny_unread), x - 28, y - 55);
if (near_player && !global.control_locked) draw_hint("[E] Зелёная тетрадь", x, y - 40, true);
