// ===== ВХОД В ПЕЩЕРУ (DRAW): рисунок GPT spr_cave_entrance (скала с мхом, кристаллы, знак-спираль) =====
// x,y — середина прохода у земли = середина низа спрайта. Гладкий рисунок — со сглаживанием.
var _f = gpu_get_texfilter(); gpu_set_texfilter(true);
draw_sprite(spr_cave_entrance, 0, round(x), round(y) + 8);
// фиолетовое дыхание из глубины
gpu_set_blendmode(bm_add);
draw_set_color(make_color_rgb(70, 30, 110)); draw_set_alpha(0.18 + 0.12 * sin(current_time / 600));
draw_ellipse(x - 26, y - 46, x + 26, y - 4, false);
gpu_set_blendmode(bm_normal);
draw_set_alpha(1); draw_set_color(c_white);
gpu_set_texfilter(_f);
