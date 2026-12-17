// ===== ЛАВКА МАУ (DRAW) — кот в прилавке: сидит; Макс рядом — машет; витрина открыта — показывает баночку;
// только что купили — радуется (happy_t, Step) =====
var _f = 0;
if (happy_t > 0) _f = 3;
else if (shop_state != 0) _f = 2;
else if (instance_exists(obj_max) && point_distance(x, y, obj_max.x, obj_max.y) < 110) _f = ((current_time div 400) mod 3 == 0) ? 0 : 1;
draw_set_alpha(0.25); draw_set_color(c_black); draw_ellipse(x - 46, y - 5, x + 46, y + 4, false); draw_set_alpha(1);
draw_sprite(spr_mau_stall, _f, x, y);
draw_set_color(c_white);
