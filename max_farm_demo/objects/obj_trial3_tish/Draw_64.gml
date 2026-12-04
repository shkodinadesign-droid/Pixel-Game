// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ПЛОЩАДКА С НАСТИЛОМ (DRAW GUI): сердечки, окно выбора =====
hearts_draw();
if (is_undefined(choice)) exit;
// выбор: два варианта одного цвета — без «правильного» ответа, без таймера
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
var _opts = ["Держись. Я попробую тебя вытащить.", "Я ухожу. Ты меня обманул."];
draw_set_font(fnt_ui);
var _w = 460, _h = 150, _x1 = _gw / 2 - _w / 2, _y1 = _gh - _h - 30;
ui_plate(_x1, _y1, _x1 + _w, _y1 + _h);
draw_set_alpha(1);
draw_set_halign(fa_left); draw_set_valign(fa_middle);
draw_set_color(UI_PLATE_SOFT);
text_draw(_x1 + 20, _y1 + 20, "Макс:");
for (var i = 0; i < 2; i++) {
    var _oy = _y1 + 52 + i * 30;
    if (choice.sel == i) {
        draw_set_alpha(0.22); draw_set_color(make_color_rgb(120, 85, 50));
        draw_roundrect_ext(_x1 + 14, _oy - 13, _x1 + _w - 14, _oy + 13, 8, 8, false);
        draw_set_alpha(1);
    }
    draw_set_color(UI_PLATE_INK);
    text_draw(_x1 + 24, _oy, ((choice.sel == i) ? "> " : "   ") + _opts[i]);
}
draw_set_halign(fa_center); draw_set_color(UI_PLATE_SOFT);
text_draw(_gw / 2, _y1 + _h - 16, "Стрелки - выбрать    E - ответить    Esc - подумать ещё");
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
