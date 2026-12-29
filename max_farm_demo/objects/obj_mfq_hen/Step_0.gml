// ===== ФЕРМА: КУРИЦА / ЦЫПЛЁНОК (STEP), b94 =====
// Двор: X 536..624 (слева от курятника) и полоса перед курятником Y 144..152 до плитки чайного стола.
if (variable_global_exists("paused") && global.paused) exit;
visible = (!instance_exists(obj_day_controller) || (obj_day_controller.hour >= 6 && obj_day_controller.hour < 20));                 // ночью куры в курятнике
t++; bob = 0;
if (kind == 0) {
    switch (st) {
        case "idle":
            dip = 0;
            if (--st_t <= 0) {
                if (irandom(2) == 0) { st = "peck"; st_t = irandom_range(60, 140); }
                else {
                    st = "walk"; tx = 580; ty = 124;
                    repeat (20) {
                        var _x = irandom_range(536, 700), _y = irandom_range(106, 152);
                        if (_x <= 624 || _y >= 144) { tx = _x; ty = _y; break; }
                    }
                }
            }
            break;
        case "peck":
            dip = ((st_t div 9) mod 3 == 0) ? 1 : 0;
            if (--st_t <= 0) { dip = 0; st = "idle"; st_t = irandom_range(40, 160); }
            break;
        case "walk":
            var _d = point_distance(x, y, tx, ty);
            if (_d < 0.5) { st = "idle"; st_t = irandom_range(30, 120); }
            else {
                var _sx = tx, _sy = ty;                                // в полосу перед курятником — сначала вниз
                if (y < 144 && tx > 618) { _sx = min(x, 618); _sy = 146; }
                if (x > 618 && y < 144) { _sx = x; _sy = 146; }
                var _ds = max(0.01, point_distance(x, y, _sx, _sy));
                x += (_sx - x) / _ds * 0.32; y += (_sy - y) / _ds * 0.32;
                if (abs(_sx - x) > 0.5) face = sign(_sx - x);
                bob = ((t div 8) mod 2 == 0) ? -1 : 0;
            }
            break;
    }
} else if (instance_exists(leader)) {
    var _gx = leader.x - leader.face * (14 + part * 8), _gy = leader.y + 2 + part * 4;
    var _d = point_distance(x, y, _gx, _gy);
    if (_d > 3) {
        var _sp = min(0.6, _d * 0.04 + 0.2);
        x += (_gx - x) / _d * _sp; y += (_gy - y) / _d * _sp;
        if (abs(_gx - x) > 0.5) face = sign(_gx - x);
        bob = ((t div 5) mod 2 == 0) ? -1 : 0; dip = 0;
    } else {
        face = (leader.x >= x) ? 1 : -1;
        dip = (((t + part * 37) div 11) mod 7 == 0) ? 1 : 0;              // клюёт рядом с наседкой
    }
}
depth = -round(y);
