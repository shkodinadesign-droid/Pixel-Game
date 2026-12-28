// ===== ДЕДУШКА (STEP) =====
talking = instance_exists(obj_ui_dialog_seq);
var _sit = (state == "sit");
with (obj_mz_deco) if (sprite_index == spr_jh_rocker || sprite_index == spr_jh_book) visible = !_sit;

near_player = false;
if (instance_exists(obj_max)) {
    var _fx = max_fx(), _fy = max_fy();
    near_player = point_distance(x, y - (_sit ? 10 : 0), _fx, _fy) < (_sit ? 64 : 48);
    if (talking && !_sit) {                  // смотрит на Макс, пока говорят
        var _dx = _fx - x, _dy = _fy - y;
        face = (abs(_dx) > abs(_dy)) ? (_dx > 0 ? "right" : "left") : (_dy > 0 ? "down" : "up");
    }
}
if (talking) exit;

if (near_player && !global.control_locked && keyboard_check_pressed(ord("E"))) {
    dialog_seq_start(grandpa_pages(talk_n), "");
    talk_n++;
    exit;
}

switch (state) {
case "sit":
    if (--timer <= 0) { state = "walk"; x = path[0][0]; y = path[0][1]; wp = 1; wdir = 1; face = "down"; }
    break;
case "warm":
    face = "up";
    if (--timer <= 0) { state = "walk"; wdir = -1; wp = array_length(path) - 2; }
    break;
case "walk":
    if (near_player && instance_exists(obj_max)) break;      // пропускает Макс
    var _tx = path[wp][0], _ty = path[wp][1];
    var _d = point_distance(x, y, _tx, _ty);
    if (_d <= spd) {
        x = _tx; y = _ty;
        wp += wdir;
        if (wdir > 0 && wp >= array_length(path)) { state = "warm"; timer = irandom_range(300, 480); }
        if (wdir < 0 && wp < 0) { state = "sit"; x = seat_x; y = seat_y; timer = irandom_range(1800, 3000); }
    } else {
        x += (_tx - x) / _d * spd; y += (_ty - y) / _d * spd;
        face = (abs(_tx - x) > abs(_ty - y)) ? (_tx > x ? "right" : "left") : (_ty > y ? "down" : "up");
    }
    break;
}
depth = -y;
