// ===== ДЕРЕВНЯ: БЛИКИ НА РЕКЕ (STEP) =====
for (var i = array_length(glints) - 1; i >= 0; i--) {
    var g = glints[i]; g.t += 1; g.y += g.vy;
    if (g.t >= g.life) array_delete(glints, i, 1);
}
if (array_length(glints) < 48 && irandom(2) == 0) {
    var _near = irandom(2) > 0;                                  // 2/3 — у моста
    var _gy = _near ? random_range(300, 540) : random_range(0, 736);
    array_push(glints, { x: random_range(RIVER_X0, RIVER_X1), y: _gy, vy: random_range(0.12, 0.3), t: 0,
                         life: irandom_range(80, 170), w: choose(3, 4, 4, 5, 6, 7), c: choose(c_white, make_color_rgb(190, 235, 255)) });
}
