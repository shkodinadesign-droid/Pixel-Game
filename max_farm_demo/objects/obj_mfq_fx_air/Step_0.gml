// ===== ФЕРМА: ПОРЫВЫ ВЕТРА, ЛИСТЬЯ, ПЫЛИНКИ, ИСКОРКИ (STEP), b94 =====
if (variable_global_exists("paused") && global.paused) exit;
t++;
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam), _vy = camera_get_view_y(_cam), _vw = camera_get_view_width(_cam), _vh = camera_get_view_height(_cam);
if (--gust_t <= 0) {
    gust_t = irandom_range(600, 1200); gust_dir = choose(1, -1); gust_boost = 60;
    var _cand = [];
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st == "ground" && L.x > _vx - 40 && L.x < _vx + _vw + 40 && L.y > _vy && L.y < _vy + _vh + 40) array_push(_cand, i);
    }
    var _n = min(array_length(_cand), irandom_range(1, 3));
    for (var k = 0; k < _n; k++) {
        var _j = irandom(array_length(_cand) - 1);
        var L2 = leaves[_cand[_j]]; array_delete(_cand, _j, 1);
        L2.st = "slide"; L2.t = irandom(12); L2.gy = L2.y; L2.off = (k == 0 && irandom(3) == 0);
    }
}
if (gust_boost > 0) gust_boost -= 1;
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    switch (L.st) {
        case "slide":
            L.t += 1; L.x += gust_dir * 0.35;
            if (L.t >= 24) { L.st = "fly"; L.t = 0; L.vx = gust_dir * random_range(1.4, 2.2); L.vy = random_range(-1.5, -1.0); }
            break;
        case "fly":
            L.t += 1; L.x += L.vx; L.y += L.vy;
            L.vy += L.off ? 0.004 : 0.022; L.vx *= 0.998;
            L.f = [0, 1, 2, 1][(L.t div 6) mod 4];
            if (L.off && (L.x < _vx - 40 || L.x > _vx + _vw + 40 || L.y < _vy - 40)) {
                L.st = "ground"; L.f = choose(0, 2); L.off = false; L.vx = 0; L.vy = 0;     // унесло — ложится в другом месте
                var _p = leaf_pts[irandom(array_length(leaf_pts) - 1)];
                L.x = _p[0] + irandom_range(-10, 10); L.y = _p[1] + irandom_range(-6, 6);
            } else if (!L.off && L.vy > 0 && L.y >= L.gy + 4) { L.y = L.gy + 4; L.st = "ground"; L.f = choose(0, 2); }
            break;
    }
}
for (var i = 0; i < array_length(motes); i++) {                  // пылинки медленно плывут, при порыве — быстрее вбок
    var M = motes[i];
    M.u += M.du; M.v += sin(t * 0.01 + M.ph) * 0.002 + gust_dir * (gust_boost / 60) * 0.01;
    if (M.u < 0 || M.u > 1 || abs(M.v) > 1) { M.u = random(1); M.v = random_range(-0.7, 0.7); M.du = random_range(-0.0012, 0.0012); }
}
for (var i = 0; i < array_length(sparks); i++) { sparks[i][2] += 1; if (sparks[i][2] > 40) sparks[i][2] = -irandom_range(180, 420); }
