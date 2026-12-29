if (farm && fstate == "gone") exit;                         // в лесу за грибами (b86)
var _xs = 1, _z = 0;
if (farm) {
    _xs = farm_face;
    if (fstate == "pet") _z = abs(sin((70 - pet_t) / 70 * pi * 2)) * 6;
    draw_set_alpha(0.25); draw_set_color(c_black); draw_ellipse(x - 8, y - 3, x + 8, y + 1, false); draw_set_alpha(1); draw_set_color(c_white);
}
draw_sprite_ext(sprite_index, image_index, round(x), round(y - _z), _xs, 1, 0, c_white, image_alpha * fade_in);
if (farm) {
    if (fstate == "pet") hh_draw_heart(x, y - 24 - (70 - pet_t) * 0.25, min(1, pet_t / 20));
    if (carry) draw_sprite_ext(spr_forest_mushroom_brown, 0, round(x), round(y - 20), 0.5, 0.5, 0, c_white, 1);   // origin гриба — низ по центру   // несёт гриб из леса
    if (fstate == "dig" && (t div 6) mod 2) {                 // комочки земли из-под лапок
        draw_set_color(make_color_rgb(92, 66, 46));
        draw_point(round(x - farm_face * 10), round(y - 3 - (t mod 6))); draw_point(round(x - farm_face * 13), round(y - 1 - (t mod 4)));
        draw_set_color(c_white);
    }
    if (fstate == "sleep") {                                  // з-з-з
        var _k = (t mod 120) / 120;
        draw_set_alpha(sin(_k * pi)); draw_set_color(make_color_rgb(230, 230, 255));
        var _zx = round(x + 6 + _k * 6), _zy = round(y - 16 - _k * 10);
        draw_line(_zx, _zy, _zx + 3, _zy); draw_line(_zx + 3, _zy, _zx, _zy + 3); draw_line(_zx, _zy + 3, _zx + 3, _zy + 3);
        draw_set_alpha(1); draw_set_color(c_white);
    }
}
var _hint_ok = near && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice) && !instance_exists(obj_hh_scene);
if (_hint_ok) draw_hint(farm ? "[E] Ежонок" : (forest_voice_on() ? "[E] Поговорить" : "[E] Послушать"), x, y - 20, true);
