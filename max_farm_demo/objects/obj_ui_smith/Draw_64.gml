// ===== КУЗНЕЦ — ОКНО УСЛУГИ (DRAW GUI) =====
var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
var _ink = UI_PLATE_INK;
draw_set_alpha(0.5); draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
ui_plate(px, py, px + pw, py + ph);
draw_set_alpha(1);

var _a = sword_stats(0), _b = sword_stats(1);
draw_set_halign(fa_center); draw_set_valign(fa_top); draw_set_color(_ink);
draw_set_font(fnt_dialog_ru_bold);
text_draw(px + pw / 2, py + 16, "Первое улучшение Меча героя");

// меч: в работе — подпрыгивает, летят искры
var _sx = px + 70, _sy = py + 110;
var _bob = (work_t > 0) ? -abs(sin(work_t / 4)) * 6 : 0;
draw_sprite_ext(spr_item_hero_sword, 0, _sx - 30, _sy - 30 + _bob, 2, 2, 0, c_white, 1);
if (work_t > 0) {
    draw_set_color(make_color_rgb(255, 200, 80));
    for (var k = 0; k < 8; k++) {
        var _ph = ((WORK_LEN - work_t) * 3 + k * 23) mod 40;
        var _ang = 40 + k * 14;
        draw_set_alpha(1 - _ph / 40);
        draw_rectangle(_sx + lengthdir_x(_ph, _ang), _sy - 10 + lengthdir_y(_ph, _ang), _sx + lengthdir_x(_ph, _ang) + 1, _sy - 10 + lengthdir_y(_ph, _ang) + 1, false);
    }
    draw_set_alpha(1);
}

draw_set_font(fnt_ui); draw_set_halign(fa_left); draw_set_color(_ink);
var _tx = px + 140, _ty = py + 56;
text_draw(_tx, _ty,      "Урон: " + string(_a.damage) + "  ->  " + string(_b.damage));
text_draw(_tx, _ty + 22, "Замах: " + _a.swing + "  ->  " + _b.swing);
text_draw(_tx, _ty + 44, "Рукоять подогнана под руку,");
text_draw(_tx, _ty + 62, "кромка поправлена, баланс проверен.");
var _ok = global.coins >= SWORD_UPGRADE_PRICE;
draw_set_color(_ok ? make_color_rgb(140, 100, 20) : make_color_rgb(180, 60, 60));
text_draw(_tx, _ty + 92, "Стоимость: " + string(SWORD_UPGRADE_PRICE) + " монет   (у тебя " + string(global.coins) + ")");

if (work_t > 0) {
    draw_set_halign(fa_center); draw_set_color(_ink);
    text_draw(px + pw / 2, by + 4, "Давай сюда. Сейчас подготовим...");
} else {
    var _btn = function(_x, _y, _label, _on, _mx, _my, _w, _h) {
        var _hv = _mx >= _x && _mx < _x + _w && _my >= _y && _my < _y + _h;
        draw_sprite_ext(_on ? spr_ui_recipe_category_active : spr_ui_recipe_category_inactive, 0, _x, _y, 1, 1, 0, c_white, (_on && _hv) ? 0.85 : 1);
        draw_set_halign(fa_center); draw_set_valign(fa_middle);
        draw_set_color(_on ? make_color_rgb(60, 35, 10) : make_color_rgb(150, 120, 90));
        text_draw(_x + _w / 2, _y + _h / 2, _label);
        draw_set_valign(fa_top);
    };
    _btn(b1x, by, "Улучшить", true, mx, my, bw, bh);
    _btn(b2x, by, "Позже", true, mx, my, bw, bh);
}
draw_set_font(-1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white); draw_set_alpha(1);
