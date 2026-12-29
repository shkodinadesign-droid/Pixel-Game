// ===== МАКС У ЛОШАДИ (DRAW) — состояние у obj_justin_stable =====
var o = owner;
if (!instance_exists(o)) exit;
if (o.mx_state == "walk") {
    var _s = spr_max_walk_right;
    switch (o.mx_face) { case "left": _s = spr_max_walk_left; break; case "up": _s = spr_max_walk_up; break; case "down": _s = spr_max_walk_down; break; }
    depth = -(o.mx_y + 48) - 1;
    draw_sprite(_s, (current_time div 125) mod sprite_get_number(_s), round(o.mx_x), round(o.mx_y));
} else if (o.mx_state == "act") {
    var _f = min(15, floor(o.mx_t * 8));
    var _s = (o.mx_kind == "apple") ? spr_mxs_apple : ((o.mx_kind == "carrot") ? spr_mxs_carrot : spr_mxs_pet);
    depth = -(o.mx_y + 48) - 1;
    draw_sprite(_s, _f, round(o.mx_x) + 16, round(o.mx_y) + 48);                     // ноги (16,48)
    draw_sprite(spr_mxs_friendship, _f, o.HX[o.mx_stall] - 2, o.y + o.S(44) + 1);     // сердечко над лошадью (размер прежний)
} else if (o.near_stall >= 0) {
    depth = o.depth - 2;
    var _hx = o.HX[o.near_stall] - 16, _hy = o.y + o.S(40);
    if (o.justin_at(o.near_stall)) draw_hint("Тут Джастин", _hx, _hy, true);
    else draw_hint("[E] " + o.HORSE_NAME[o.near_stall], _hx, _hy, true);
}
