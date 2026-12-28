// ===== ОКНО ВЫБОРА (DRAW GUI) — плашка как у выбора Тиша =====
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
draw_set_font(fnt_ui);
var _n = array_length(opts), _w = 460;
for (var i = 0; i < _n; i++) _w = max(_w, string_width(opts[i]) + 90);
if (question != "") _w = max(_w, string_width(question) + 48);
var _h = 18 + (speaker != "" ? 28 : 0) + (question != "" ? 30 : 0) + _n * 30 + 30;
var _x1 = round(_gw / 2 - _w / 2), _y1 = round(_gh - _h - 84);
ui_plate(_x1, _y1, _x1 + _w, _y1 + _h);
draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_middle);
var _y = _y1 + 22;
if (speaker != "")  { draw_set_color(UI_PLATE_SOFT); text_draw(_x1 + 20, _y, speaker);  _y += 28; }
if (question != "") { draw_set_color(UI_PLATE_INK);  text_draw(_x1 + 20, _y, question); _y += 30; }
row_y = []; box_x1 = _x1 + 14; box_x2 = _x1 + _w - 14;
for (var i = 0; i < _n; i++) {
    array_push(row_y, _y);
    if (sel == i) {
        draw_set_alpha(0.22); draw_set_color(make_color_rgb(120, 85, 50));
        draw_roundrect_ext(_x1 + 14, _y - 13, _x1 + _w - 14, _y + 13, 8, 8, false); draw_set_alpha(1);
    }
    draw_set_color(UI_PLATE_INK); text_draw(_x1 + 24, _y, ((sel == i) ? "> " : "   ") + opts[i]);
    _y += 30;
}
draw_set_halign(fa_center); draw_set_color(UI_PLATE_SOFT);
text_draw(_gw / 2, _y1 + _h - 15, "Стрелки - выбрать    E - ответить");
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
