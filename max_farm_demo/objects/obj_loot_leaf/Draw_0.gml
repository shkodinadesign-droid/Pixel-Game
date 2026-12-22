// лист чуть покачивается и поблёскивает, чтобы его было видно в тёмном лесу
draw_set_alpha(0.25); draw_set_color(c_black); draw_ellipse(x - 5, y - 2, x + 5, y + 1, false); draw_set_alpha(1);
draw_sprite_ext(sprite_index, 0, x, y - abs(sin(t / 14)) * 2, 1, 1, 0, c_white, 1);
if ((t div 40) mod 3 == 0) { draw_set_alpha(0.6); draw_set_color(make_color_rgb(200, 255, 220)); draw_circle(x + 2, y - 6, 1, false); draw_set_alpha(1); }
draw_set_color(c_white);
