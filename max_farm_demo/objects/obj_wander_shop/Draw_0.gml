// ===== БРОДЯЧАЯ ЛАВКА (DRAW) — спрайт лавки или временная лавка на ножках с котом =====
if (spr_shop != -1) { draw_sprite(spr_shop, (current_time div 200) mod sprite_get_number(spr_shop), x, y); exit; }
var _o = make_color_rgb(40, 24, 30), _st = (current_time div 300) mod 2;
draw_set_alpha(0.25); draw_set_color(c_black); draw_ellipse(x - 24, y - 4, x + 24, y + 3, false); draw_set_alpha(1);
draw_set_color(_o); draw_rectangle(x - 16, y - 12, x - 12, y, false); draw_rectangle(x + 12, y - 12 - _st, x + 16, y, false);   // ножки
draw_set_color(_o); draw_rectangle(x - 24, y - 46, x + 24, y - 10, false);
draw_set_color(make_color_rgb(130, 80, 50)); draw_rectangle(x - 23, y - 45, x + 23, y - 11, false);
draw_set_color(make_color_rgb(240, 214, 170)); draw_rectangle(x - 18, y - 40, x + 18, y - 22, false);       // окошко
draw_set_color(make_color_rgb(230, 150, 60)); draw_circle(x, y - 28, 7, false);                            // кот
draw_triangle(x - 7, y - 32, x - 3, y - 39, x - 1, y - 32, false); draw_triangle(x + 7, y - 32, x + 3, y - 39, x + 1, y - 32, false);
draw_set_color(_o); draw_rectangle(x - 3, y - 29, x - 2, y - 28, false); draw_rectangle(x + 2, y - 29, x + 3, y - 28, false);
draw_set_color(_o); draw_triangle(x - 30, y - 44, x + 30, y - 44, x, y - 62, false);                       // крыша
draw_set_color(make_color_rgb(90, 50, 110)); draw_triangle(x - 27, y - 45, x + 27, y - 45, x, y - 60, false);
draw_set_color(make_color_rgb(255, 220, 120)); draw_rectangle(x - 12, y - 20, x - 9, y - 17, false); draw_rectangle(x + 8, y - 20, x + 11, y - 17, false);   // баночки
draw_set_color(c_white);
