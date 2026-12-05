// ===== НИЖНИЙ ГОРОД: ВОРОБЬИ, ПЫЛИНКИ, ЛИСТЬЯ (STEP) =====
if (variable_global_exists("paused") && global.paused) exit;          // пауза — всё замирает
var _m = max_feet();
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam), _vy = camera_get_view_y(_cam), _vw = camera_get_view_width(_cam), _vh = camera_get_view_height(_cam);

// ---------- воробьи ----------
for (var i = 0; i < 2; i++) {
    var b = birds[i];
    var _near = point_distance(_m[0], _m[1], b.x, b.y + 40) < 64;              // ~2 тайла (ноги Макс у доски)
    switch (b.state) {
        case "sit":
            b.pose_t = max(0, b.pose_t - 1);
            if (b.pose_t == 0) b.pose = 0;
            if (_near) {                                                       // отталкивается и улетает вверх по диагонали
                b.state = "flee"; slot_busy[b.slot] = false;
                b.vx = (b.x >= _m[0]) ? 2.0 : -2.0; b.face = sign(b.vx); b.vy = -1.6; b.t = 0;
                break;
            }
            if (--b.act_t <= 0) {
                b.act_t = irandom_range(150, 330);                             // 2.5-5.5 с покоя
                var _r = irandom(9);
                var _o = 1 - b.slot;
                if (_r < 4)      { b.pose = 1; b.pose_t = irandom_range(50, 110); }                    // поворот головы (кадр смотрит назад)
                else if (_r < 6) { b.pose = 2; b.pose_t = irandom_range(70, 120); }                     // чистит перья
                else if (_r < 8 && !slot_busy[_o]) {                                                    // прыжок на соседнюю точку
                    slot_busy[b.slot] = false; slot_busy[_o] = true;
                    b.state = "hop"; b.t = 0; b.sx = b.x; b.sy = b.y; b.tx = slots[_o][0]; b.ty = slots[_o][1];
                    b.slot = _o; b.face = sign(b.tx - b.sx);
                }
            }
            if (b.guest && --b.stay_t <= 0 && b.state == "sit") {             // гость улетает сам, спокойно
                b.state = "flee"; slot_busy[b.slot] = false; b.vx = 1.4 * b.face; b.vy = -1.2; b.t = 0;
            }
            break;
        case "hop":
            b.t += 1; var _k = b.t / 14;
            b.x = lerp(b.sx, b.tx, _k); b.y = lerp(b.sy, b.ty, _k) - sin(_k * pi) * 5;
            b.pose = 3;
            if (b.t >= 14) { b.x = b.tx; b.y = b.ty; b.state = "sit"; b.pose = 0; }
            break;
        case "flee":
            b.t += 1; b.x += b.vx; b.y += b.vy;
            b.pose = 3 + ((b.t div 4) mod 2);
            if (b.t > 160) { b.state = "away"; b.away_t = b.guest ? irandom_range(1800, 3600) : irandom_range(360, 720); }
            break;
        case "away":
            var _far = point_distance(_m[0], _m[1], slots[0][0], slots[0][1] + 40) > 128;
            if (_far) b.away_t -= 1;
            var _free = !slot_busy[b.slot] ? b.slot : (!slot_busy[1 - b.slot] ? 1 - b.slot : -1);
            if (b.away_t <= 0 && _far && _free >= 0) {
                b.slot = _free;
                slot_busy[b.slot] = true;
                b.state = "arrive"; b.t = 0;
                b.face = choose(1, -1);
                b.tx = slots[b.slot][0]; b.ty = slots[b.slot][1];
                b.sx = b.tx - b.face * 260; b.sy = b.ty - 200;
                b.stay_t = irandom_range(1200, 2400);                          // гость посидит 20-40 с
            }
            break;
        case "arrive":                                                         // подлетает, складывает крылья, садится
            b.t += 1; var _a = min(1, b.t / 110); var _e = 1 - (1 - _a) * (1 - _a);
            b.x = lerp(b.sx, b.tx, _e); b.y = lerp(b.sy, b.ty, _e);
            b.pose = (b.t > 100) ? 4 : 3 + ((b.t div 4) mod 2);
            if (_near && b.t < 100) { b.state = "flee"; slot_busy[b.slot] = false; b.vx = -b.face * 2; b.vy = -1.6; b.t = 0; }
            else if (b.t >= 112) { b.state = "sit"; b.pose = 0; b.act_t = irandom_range(120, 300); }
            break;
    }
}

// ---------- порыв ветра ----------
if (--gust_t <= 0) {
    gust_t = irandom_range(720, 1500);
    gust_dir = choose(1, -1);
    gust_boost = 60;
    var _cand = [];
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st == "ground" && L.x > _vx - 40 && L.x < _vx + _vw + 40 && L.y > _vy && L.y < _vy + _vh + 40) array_push(_cand, i);
    }
    var _n = min(array_length(_cand), irandom_range(1, 3));
    for (var k = 0; k < _n; k++) {
        var _j = irandom(array_length(_cand) - 1);
        var L2 = leaves[_cand[_j]]; array_delete(_cand, _j, 1);
        L2.st = "slide"; L2.t = irandom(12); L2.gy = L2.y;
        L2.off = (k == 0 && irandom(3) == 0);                                  // иногда лист уносит за край экрана
    }
}
if (gust_boost > 0) gust_boost -= 1;
// ---------- листья ----------
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    switch (L.st) {
        case "slide":                                                          // чуть сдвигается по земле
            L.t += 1; L.x += gust_dir * 0.35;
            if (L.t >= 24) { L.st = "fly"; L.t = 0; L.vx = gust_dir * random_range(1.4, 2.2); L.vy = random_range(-1.5, -1.0); }
            break;
        case "fly":                                                            // поднимается, переворачивается, пологая дуга
            L.t += 1; L.x += L.vx; L.y += L.vy;
            L.vy += L.off ? 0.004 : 0.022; L.vx *= 0.998;
            L.f = [0, 1, 2, 1][(L.t div 6) mod 4];
            if (L.off && (L.x < _vx - 40 || L.x > _vx + _vw + 40 || L.y < _vy - 40)) {
                // унесло — новый лист тихо ложится у обочины в другом месте (число листьев не меняется)
                L.st = "ground"; L.f = choose(0, 2); L.off = false; L.vx = 0; L.vy = 0;
                L.x = choose(548, 700) + irandom_range(-6, 6); L.y = irandom_range(120, 980);
            } else if (!L.off && L.vy > 0 && L.y >= L.gy + 4) {
                L.y = L.gy + 4; L.st = "ground"; L.f = choose(0, 2);
            }
            break;
    }
}
// ---------- пылинки ----------
var _vis = 0;
for (var i = array_length(dust) - 1; i >= 0; i--) {
    var d = dust[i];
    d.t += 1;
    d.x += d.vx + (gust_boost > 0 ? gust_dir * 0.7 * (gust_boost / 60) : 0);
    d.y = d.y0 + sin((d.t + d.ph) / 40) * 2.5;
    if (d.t >= d.life) array_delete(dust, i, 1);
    else if (d.x > _vx && d.x < _vx + _vw && d.y > _vy && d.y < _vy + _vh) _vis += 1;
}
if (_vis < dust_target && irandom(40) == 0) {
    var _zone = irandom(4);
    var _dx, _dy;
    if (_zone == 0) { _dx = random_range(900, 1010); _dy = random_range(330, 380); }             // у крыльца лечебницы
    else            { _dx = random_range(570, 680);  _dy = random_range(_vy + 20, _vy + _vh - 20); }   // над мощёной дорогой
    if (_dx > _vx && _dx < _vx + _vw && _dy > _vy && _dy < _vy + _vh)
        array_push(dust, { x: _dx, y0: _dy, y: _dy, vx: choose(1, -1) * random_range(0.05, 0.15), t: 0,
                           life: irandom_range(300, 540), ph: irandom(200), s: choose(1, 1, 2),
                           c: choose(make_color_rgb(240, 222, 184), make_color_rgb(232, 210, 165)) });
    if (irandom(5) == 0) dust_target = irandom_range(3, 6);
}
