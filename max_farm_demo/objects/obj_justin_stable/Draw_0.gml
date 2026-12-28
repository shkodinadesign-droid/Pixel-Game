// ===== КОНЮШНЯ (DRAW): здание -> лошади -> кормушки -> ведро и сено (Джастин и Макс — свои объекты, по ногам) =====
draw_sprite(spr_js_stable, 0, x, y);
for (var i = 0; i < 3; i++) {
    if (i == mx_stall && mx_state == "act")
        draw_sprite(mx_kind == "pet" ? horse_pet[i] : horse_treat[i], min(15, floor(mx_t * 8)), HX[i] - 28, y + 44);
    else if (i == petting) draw_sprite(horse_pet[i], min(15, floor(st_t * 8)), HX[i] - 28, y + 44);
    else                   draw_sprite(horse_eat[i], floor(eat_t[i] * 8) mod 16, HX[i] - 28, y + 44);
}
for (var i = 0; i < 3; i++) draw_sprite(spr_js_manger, 0, HX[i] - 29, y + 100);
draw_sprite(spr_js_bucket, 0, x, y + 102);
draw_sprite(spr_js_hay, 0, x + 254, y + 89);
