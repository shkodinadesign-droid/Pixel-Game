// ===== КОНЮШНЯ (DRAW): здание -> лошади -> кормушки -> ведро и сено, всё x SC (b89); Джастин и Макс — свои объекты =====
draw_sprite_ext(spr_js_stable, 0, x, y, SC, SC, 0, c_white, 1);
for (var i = 0; i < 3; i++) {
    var _spr = horse_eat[i], _f = floor(eat_t[i] * 8) mod 16;
    if (i == mx_stall && mx_state == "act") { _spr = (mx_kind == "pet") ? horse_pet[i] : horse_treat[i]; _f = min(15, floor(mx_t * 8)); }
    else if (i == petting) { _spr = horse_pet[i]; _f = min(15, floor(st_t * 8)); }
    draw_sprite_ext(_spr, _f, HORSE_X[i], y + S(44), SC, SC, 0, c_white, 1);
}
for (var i = 0; i < 3; i++) draw_sprite_ext(spr_js_manger, 0, x + S(U[i] - 29), y + S(100), SC, SC, 0, c_white, 1);
draw_sprite_ext(spr_js_bucket, 0, x, y + S(102), SC, SC, 0, c_white, 1);
draw_sprite_ext(spr_js_hay, 0, x + S(254), y + S(89), SC, SC, 0, c_white, 1);
