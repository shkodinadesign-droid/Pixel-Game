// ===== ВТОРОЕ ИСПЫТАНИЕ (DRAW GUI): подсказки клавиш, сброс, плашка победы =====
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_middle);
if (mode == "puzzle" && !instance_exists(obj_ui_dialog_seq)) {
    var _t = confirm_reset ? "Сбросить узор к началу?   E - да    Esc - нет"
                           : "Стрелки - выбрать плиту    E - сдвинуть    R - сброс    Esc - выйти";
    var _w = string_width(_t) + 40;
    draw_set_alpha(0.75); draw_set_color(c_black);
    draw_roundrect_ext(_gw / 2 - _w / 2, _gh - 52, _gw / 2 + _w / 2, _gh - 18, 10, 10, false);
    draw_set_alpha(1); draw_set_color(confirm_reset ? make_color_rgb(255, 224, 140) : make_color_rgb(236, 240, 252));
    text_draw(_gw / 2, _gh - 35, _t);
} else if (mode == "walk" && !global.control_locked && instance_exists(obj_max) && !T2.solved) {
    var _f = max_feet();
    if (_f[0] > BX && _f[0] < BX + 128 && _f[1] >= BY + 120 && _f[1] < BY + 160) {
        draw_set_alpha(0.75); draw_set_color(c_black);
        draw_roundrect_ext(_gw / 2 - 120, _gh - 52, _gw / 2 + 120, _gh - 18, 10, 10, false);
        draw_set_alpha(1); draw_set_color(make_color_rgb(236, 240, 252));
        text_draw(_gw / 2, _gh - 35, "[E] Двигать ледяные плиты");
    }
}
if (banner_t > 0) {
    var _a = min(1, banner_t / 30, (240 - banner_t) / 20);
    draw_set_alpha(_a * 0.8); draw_set_color(c_black);
    draw_roundrect_ext(_gw / 2 - 200, 300, _gw / 2 + 200, 378, 12, 12, false);
    draw_set_alpha(_a); draw_set_color(make_color_rgb(255, 224, 140));
    draw_set_font(fnt_dialog_ru_bold);
    text_draw(_gw / 2, 328, "Второе испытание пройдено");
    draw_set_font(fnt_ui); draw_set_color(make_color_rgb(250, 238, 210));
    text_draw(_gw / 2, 356, "Испытания хранителя: 2 из 3");
    draw_set_alpha(1);
}
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
