// ===== НИЖНИЙ ГОРОД: ВОРОБЬИ, ПЫЛИНКИ, ЛЕТЯЩИЕ ЛИСТЬЯ (DRAW) =====
for (var i = 0; i < array_length(dust); i++) {
    var d = dust[i];
    var _a = min(1, d.t / 60, (d.life - d.t) / 80) * 0.85;                // плавно появляется и исчезает
    draw_set_alpha(_a); draw_set_color(d.c);
    draw_rectangle(round(d.x), round(d.y), round(d.x) + d.s - 1, round(d.y) + d.s - 1, false);
}
draw_set_alpha(1); draw_set_color(c_white);
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
for (var i = 0; i < 2; i++) {
    var b = birds[i];
    if (b.state == "away") continue;
    draw_sprite_ext(spr_sparrow, b.pose, round(b.x), round(b.y), b.face, 1, 0, c_white, 1);   // кадры смотрят вправо
}
