// ===== РЮКЗАК И ЕЖОНОК: СЦЕНЫ (DRAW) =====
if (mode == "gift") {                                         // иконка рюкзака поднимается над Макс
    if (!instance_exists(obj_max)) exit;
    var _k = min(1, t / 40), _a = (t > 80) ? max(0, 1 - (t - 80) / 30) : 1;
    draw_sprite_ext(spr_backpack_icon, 0, round(obj_max.x + 16), round(obj_max.y - 6 - _k * 18), 1, 1, 0, c_white, _a);
    exit;
}
if (mode == "release_wait") exit;
if (bag_frame >= 0) draw_sprite(spr_backpack_ground, bag_frame, round(bag_x), round(bag_y));
var _hv = !(mode == "pickup" && bag_frame == 2) && !(mode == "release" && t < 34);   // в рюкзаке — видна только мордочка
if (_hv) {
    draw_set_alpha(0.25); draw_set_color(c_black); draw_ellipse(hx - 8, hy - 3, hx + 8, hy + 1, false); draw_set_alpha(1); draw_set_color(c_white);
    draw_sprite_ext(spr_hedgehog, hframe, round(hx), round(hy - hz), hflip, 1, 0, c_white, 1);
}
if (mvis) {
    if (mflip > 0) draw_sprite_ext(spr_max_crouch, mframe, round(mx), round(my), 1, 1, 0, c_white, 1);
    else           draw_sprite_ext(spr_max_crouch, mframe, round(mx) + 32, round(my), -1, 1, 0, c_white, 1);
}
