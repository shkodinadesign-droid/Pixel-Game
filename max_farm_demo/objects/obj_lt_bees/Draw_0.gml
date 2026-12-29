// ===== ПЧЁЛЫ (DRAW) — 2 кадра взмаха, кадры смотрят вправо =====
var _f = (current_time div 60) mod 2;
for (var i = 0; i < array_length(bees); i++) {
    var b = bees[i];
    if (b.t < 0) continue;
    draw_sprite_ext(spr_bee, (_f + i) mod 2, round(b.x), round(b.y), b.face, 1, 0, c_white, 1);
}

// ===== b91: три пчелы над ульями пасеки (утверждённый Нижний город) =====
// Дописать один раз в конец Draw_0 объекта obj_lt_bees, сохранив существующих пчёл.
// Используем тики текущей пчелы, чтобы движение следовало игровой паузе.
var _ltq_t = (array_length(bees) > 0) ? bees[0].t : 0;
var _ltq_hives = [[874,543], [822,555], [867,584]];   // b92: ульи выше на 96
for (var _ltq_i = 0; _ltq_i < array_length(_ltq_hives); _ltq_i++) {
    var _ltq_phase = _ltq_t / (32 + 5 * _ltq_i) + _ltq_i * 2;
    var _ltq_x = _ltq_hives[_ltq_i][0] + round(8 * sin(_ltq_phase));
    var _ltq_y = _ltq_hives[_ltq_i][1] + round(4 * sin(2 * _ltq_phase));
    var _ltq_dir = (cos(_ltq_phase) < 0) ? -1 : 1;
    draw_sprite_ext(spr_bee, ((_ltq_t div 4) + _ltq_i) mod 2, _ltq_x, _ltq_y, _ltq_dir, 1, 0, c_white, 1);
}
