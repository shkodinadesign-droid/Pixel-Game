// ===== КОНЮШНЯ (STEP) =====
var _busy_max = (mx_state == "walk" || mx_state == "act");
var _pause = (global.control_locked && !_busy_max) || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice);
// лошади жуют всегда, кроме тех, с кем сейчас Джастин или Макс (их фаза ждёт)
if (!_pause) for (var i = 0; i < 3; i++) if (i != petting && !(i == mx_stall && mx_state == "act")) eat_t[i] += DT;
if (mx_cool > 0) mx_cool--;

// ---------- Макс ----------
near_stall = -1;
if (mx_state == "" && instance_exists(obj_max) && obj_max.visible && !global.control_locked
&&  !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice)) {
    var _fx = max_fx(), _fy = max_fy(), _bd = 999;
    if (_fy >= y + 118 && _fy <= y + 190)
        for (var i = 0; i < 3; i++) { var _d = abs(_fx - (HX[i] - 28)); if (_d < 40 && _d < _bd) { _bd = _d; near_stall = i; } }
    if (near_stall >= 0 && !justin_at(near_stall) && mx_cool <= 0 && keyboard_check_pressed(ord("E"))) {
        mx_stall = near_stall; mx_state = "menu";
        var _na = inventory_get_amount(ITEM_APPLE), _nc = inventory_get_amount(ITEM_CARROT);
        mz_choice(HORSE_NAME[mx_stall], "",
            ["Погладить", _na > 0 ? "Дать яблоко (" + string(_na) + ")" : "Дать яблоко (нет)",
                          _nc > 0 ? "Дать морковь (" + string(_nc) + ")" : "Дать морковь (нет)", "Отойти"],
            ["mh_pet", "mh_apple", "mh_carrot", "mh_leave"]);
    }
}
if (mx_state == "menu" && !instance_exists(obj_ui_choice)) { mx_state = ""; mx_stall = -1; }   // закрыли меню без выбора
if (mx_state == "walk") {                    // подход: сначала вбок по дорожке, потом к кормушке
    var _sp = 1.6;
    if (abs(mx_tx - mx_x) > 0.01) { var _d = clamp(mx_tx - mx_x, -_sp, _sp); mx_x += _d; mx_face = (_d > 0) ? "right" : "left"; }
    else if (abs(mx_ty - mx_y) > 0.01) { var _d = clamp(mx_ty - mx_y, -_sp, _sp); mx_y += _d; mx_face = (_d > 0) ? "down" : "up"; }
    else { mx_x = mx_tx; mx_y = mx_ty; mx_face = "right"; mx_state = "act"; mx_t = 0; mx_paid = false; }
    obj_max.x = mx_x; obj_max.y = mx_y;      // камера идёт за ней
} else if (mx_state == "act") {
    mx_t += DT;
    var _f = min(15, floor(mx_t * 8));
    if (_f >= 8 && !mx_paid && mx_kind != "pet") {           // лошадь забирает угощение — списать ровно один плод
        mx_paid = true;
        if (!inventory_remove(mx_kind == "apple" ? ITEM_APPLE : ITEM_CARROT, 1)) { max_release(); }
    }
    if (mx_state == "act" && mx_t >= 2) max_release();
}

// ---------- Джастин ----------
here = yard_ok();
if (!here) { petting = -1; exit; }
if (_pause) exit;

var _a = ROUTE[rk];
switch (state) {
case "stand":
    jx = HX[_a] - 26; jy = y + 126; jdir = 1; jframe = 0;
    st_t += DT;
    if (st_t >= STAND_T && _a != mx_stall) { state = "pet"; st_t = 0; petting = _a; }
    break;
case "pet":
    jx = HX[_a] - 26; jy = y + 126; jdir = 1;
    st_t += DT;
    jframe = min(15, floor(st_t * 8));
    if (st_t >= PET_T) { petting = -1; state = "walk"; st_t = 0; jframe = 0; }
    break;
case "walk":
    var _b = ROUTE[(rk + 1) mod array_length(ROUTE)];
    if (st_t == 0 && (_b == mx_stall)) { jframe = 0; jdir = 1; break; }   // стойло у Макс — ждёт на месте
    var _ax = HX[_a] - 26, _bx = HX[_b] - 26;
    jdir = sign(_bx - _ax);
    var _nt = min(1, (st_t + DT) / WALK_T);
    var _nx = lerp(_ax, _bx, _nt), _ny = y + 126 + 24 * sin(pi * _nt);
    // Макс на пути — ждёт, без толчков и телепортации
    if (instance_exists(obj_max) && point_distance(_nx, _ny, max_fx(), max_fy()) < 22) { jframe = 0; break; }
    st_t += DT;
    jx = _nx; jy = _ny;
    jframe = floor(st_t * 8) mod 8;
    if (_nt >= 1) { rk = (rk + 1) mod array_length(ROUTE); state = "pet"; st_t = 0; petting = ROUTE[rk]; jframe = 0; }
    break;
}
