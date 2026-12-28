// ===== КРИВОЙ ФОНАРЬ У ХИЖИНЫ (DRAW): зелёный огонёк =====
draw_self();
var _fl = 0.8 + 0.2 * sin(current_time / 230);
gpu_set_blendmode(bm_add); draw_set_alpha(0.28 * _fl);
draw_circle_color(x + 11, y - 46, 30, make_color_rgb(80, 220, 120), c_black, false);
gpu_set_blendmode(bm_normal); draw_set_alpha(1);
