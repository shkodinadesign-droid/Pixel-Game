// ===== ГИЛБЕРТ (DRAW GUI) — «получен рубинчик» =====
if (note_t <= 0) exit;
draw_set_alpha(min(1, note_t / 30));
draw_sprite(spr_ruby_icon, 0, 480 - 150, 50);
draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_left); draw_set_valign(fa_middle);
draw_set_color(c_black); draw_text(480 - 110 + 1, 67, "Рубинчик! Пригодится для крафта.");
draw_set_color(make_color_rgb(255, 150, 160)); draw_text(480 - 110, 66, "Рубинчик! Пригодится для крафта.");
draw_set_alpha(1); draw_set_valign(fa_top); draw_set_color(c_white);
