// ===== ПЧЁЛЫ (DRAW) — 2 кадра взмаха, кадры смотрят вправо =====
var _f = (current_time div 60) mod 2;
for (var i = 0; i < array_length(bees); i++) {
    var b = bees[i];
    if (b.t < 0) continue;
    draw_sprite_ext(spr_bee, (_f + i) mod 2, round(b.x), round(b.y), b.face, 1, 0, c_white, 1);
}
