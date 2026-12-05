// ===== ПЧЁЛЫ (STEP) =====
if (variable_global_exists("paused") && global.paused) exit;
for (var i = 0; i < array_length(bees); i++) {
    var b = bees[i];
    b.t += 1;
    if (b.t < 0) continue;                                         // ещё не вылетела (разный старт)
    var _px = b.x;
    switch (b.kind) {
        case "sign":                                               // кружит у вывески
            var _a = b.t / 34 + b.ph;
            b.x = sign_x + cos(_a) * 11 + sin(b.t / 9) * 1.5;
            b.y = sign_y + sin(_a) * 7 + cos(b.t / 7) * 1.5;
            break;
        case "flower":                                             // баночки -> цветок (зависает) -> баночки
            var _tx = (b.st == 1) ? flower_x : jars_x, _ty = (b.st == 1) ? flower_y : jars_y;
            if (b.st == 0 || b.st == 2) {                          // зависает у баночек / над цветком
                b.x = _tx + sin(b.t / 6) * 1.5; b.y = _ty + cos(b.t / 5) * 1.5;
                if (--b.st_t <= 0) { b.st = (b.st == 0) ? 1 : 3; }
            } else {                                               // летит (1 — к цветку, 3 — обратно к баночкам)
                var _d = point_distance(b.x, b.y, _tx, _ty);
                if (_d < 1.5) { b.st = (b.st == 1) ? 2 : 0; b.st_t = (b.st == 2) ? irandom_range(70, 120) : irandom_range(90, 200); }
                else { var _dir = point_direction(b.x, b.y, _tx, _ty); b.x += lengthdir_x(min(0.7, _d), _dir); b.y += lengthdir_y(min(0.7, _d), _dir) + sin(b.t / 4) * 0.3; }
            }
            break;
        case "loop":                                               // петляет слева у лавки восьмёркой
            var _c = b.t / 50 + b.ph;
            b.x = flower_x - 16 + sin(_c) * 12; b.y = jars_y + 6 + sin(_c * 2) * 6;
            break;
    }
    if (b.x != _px) b.face = (b.x > _px) ? 1 : -1;
}
