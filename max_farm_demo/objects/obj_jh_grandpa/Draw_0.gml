// ===== ДЕДУШКА (DRAW) =====
if (state == "sit") {
    draw_sprite(spr_gpa_reading, image_index, x, y);
} else {
    var _moving = (state == "walk" && !talking && !(near_player && instance_exists(obj_max)));
    var _s;
    switch (face) {
        case "up":    _s = _moving ? spr_gpa_walk_up    : spr_gpa_up;    break;
        case "left":  _s = _moving ? spr_gpa_walk_left  : spr_gpa_left;  break;
        case "right": _s = _moving ? spr_gpa_walk_right : spr_gpa_right; break;
        default:      _s = _moving ? spr_gpa_walk_down  : spr_gpa_down;
    }
    draw_sprite(_s, _moving ? floor(current_time / 200) mod 4 : 0, round(x), round(y));
}
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq))
    draw_hint("[E] Поговорить", x, y - (state == "sit" ? 82 : 60), true);
