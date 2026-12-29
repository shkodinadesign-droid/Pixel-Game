// End Step. Арка и западная коряга уступают обзор, пока актёр под ветвями.
if (room != rm_magic_path) exit;
for (var _i = 0; _i < array_length(mpb_fade); ++_i) {
    var _z = mpb_fade[_i];
    var _deco = _z[0];
    if (!instance_exists(_deco)) continue;
    var _near = false;
    with (obj_max) {
        if (visible && point_in_rectangle(max_fx(), max_fy(), _z[1], _z[2], _z[3], _z[4])) _near = true;
    }
    with (obj_puf) {
        if (visible && point_in_rectangle(x, y, _z[1], _z[2], _z[3], _z[4])) _near = true;
    }
    with (obj_enemy) {
        if (visible && (emerged || emerge_t > 0) &&
            point_in_rectangle(x, y, _z[1], _z[2], _z[3], _z[4])) _near = true;
    }
    with (obj_gilbert) {
        if (visible && state != "burst" && puf_done() &&
            point_in_rectangle(x, y - jz, _z[1], _z[2], _z[3], _z[4])) _near = true;
    }
    _deco.image_alpha = _near ? _z[5] : 1;
}
