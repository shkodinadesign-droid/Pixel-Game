// мягкое свечение (лист игрока), пульсирует
var _a = 0.16 + 0.06 * sin(current_time / 600 + x);
gpu_set_blendmode(bm_add); draw_set_alpha(_a);
draw_set_color(make_color_rgb(110, 230, 190));
draw_circle(x, y - sprite_height * 0.55, sprite_width * 0.6, false);
draw_set_alpha(1); gpu_set_blendmode(bm_normal); draw_set_color(c_white);
draw_self();
