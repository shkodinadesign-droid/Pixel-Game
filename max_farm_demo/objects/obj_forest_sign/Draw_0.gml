// ===== ДЕРЕВНЯ: УКАЗАТЕЛЬ "ЛЕСНАЯ ТРОПА" (DRAW) =====
if (room == rm_forest_entrance && x == 192 && y == 864) {   // b95: в Предлесье — 1x, маска прежняя (0.59)
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, image_angle, image_blend, image_alpha);
} else {
    draw_self();
}
draw_set_font(fnt_ui);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(60, 32, 18));
text_draw(x + 60, y + 15, "Лесная тропа");
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
