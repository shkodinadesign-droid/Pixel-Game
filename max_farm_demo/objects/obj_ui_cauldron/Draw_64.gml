// ===== КОТЕЛОК СОНИ — КНИГА ЗЕЛИЙ (DRAW GUI) — разметка как у вкладки «Инвентарь» дневника =====
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
var _ink  = make_color_rgb(58, 30, 70);      // тёмно-сливовый текст
var _mid  = make_color_rgb(110, 80, 125);
var _hint = make_color_rgb(150, 125, 165);

draw_set_alpha(0.5); draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_sprite(spr_potion_book_bg, 0, book_x, book_y);

var _cl_x = book_x + ui_close[0], _cl_y = book_y + ui_close[1];
draw_sprite((_mx >= _cl_x && _mx < _cl_x + 30 && _my >= _cl_y && _my < _cl_y + 30) ? spr_ui_close_hover : spr_ui_close_normal, 0, _cl_x, _cl_y);

// табличка
ui_font_fit("Котелок Сони", 200);
draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(_ink);
text_draw(book_x + ui_title[0], book_y + ui_title[1], "Котелок Сони");
draw_set_halign(fa_left); draw_set_valign(fa_top);

// иконка 32x32 1:1 (крупные — уменьшить до 36) по центру квадрата _size
var _icon = function(_spr, _x, _y, _size, _a = 1) {
    if (!sprite_exists(_spr)) return;
    var _m = max(sprite_get_width(_spr), sprite_get_height(_spr)), _sc = (_m <= 40) ? 1 : 36 / _m;
    draw_sprite_ext(_spr, 0, _x + (_size - sprite_get_width(_spr) * _sc) / 2 + sprite_get_xoffset(_spr) * _sc,
                    _y + (_size - sprite_get_height(_spr) * _sc) / 2 + sprite_get_yoffset(_spr) * _sc, _sc, _sc, 0, c_white, _a);
};
var _badge = function(_x, _y, _n) {
    draw_sprite(spr_potion_badge, 0, _x - 12, _y - 12);
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(c_white);
    text_draw(_x - 4, _y - 4, string(_n));
    draw_set_halign(fa_left); draw_set_valign(fa_top);
};

// --- левая страница: инвентарь зелий 5x4 ---
var _gx = book_x + ui_inv[0], _gy = book_y + ui_inv[1], _cs = ui_inv[2], _st = ui_inv[2] + ui_inv[3];
for (var i = 0; i < 20; i++) {
    var _sx = _gx + (i mod 5) * _st, _sy = _gy + (i div 5) * _st;
    if (i >= array_length(items)) { draw_sprite(spr_potion_slot_empty, 0, _sx, _sy); continue; }
    var _hov = (_mx >= _sx && _mx < _sx + _cs && _my >= _sy && _my < _sy + _cs);
    draw_sprite((i == selected_item) ? spr_potion_slot_selected : (_hov ? spr_potion_slot_hover : spr_potion_slot_item), 0, _sx, _sy);
    _icon(potion_icon(items[i].id), _sx, _sy, _cs);
    _badge(_sx + _cs, _sy + _cs, items[i].qty);
}
if (array_length(items) == 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_color(_hint);
    text_draw(book_x + ui_title[0], book_y + 270, "Пусто. Ингредиенты для снадобий\nпродаёт доктор.");
    draw_set_halign(fa_left);
}
if (array_length(recipes) > 1) {
    draw_sprite(spr_ui_arrow_left_normal,  0, book_x + ui_arrows[0], book_y + ui_arrows[2]);
    draw_sprite(spr_ui_arrow_right_normal, 0, book_x + ui_arrows[1], book_y + ui_arrows[2]);
}

// --- правый лист ---
var _sh_x0 = book_x + ui_sheet[0], _sh_y0 = book_y + ui_sheet[1], _sh_x1 = book_x + ui_sheet[2], _sh_y1 = book_y + ui_sheet[3];
var _sh_cx = (_sh_x0 + _sh_x1) / 2;
if (array_length(recipes) == 0) exit;
var _r = recipes[selected_recipe];
var _pv_x = _sh_x0 + 12, _pv_y = _sh_y0 + 30, _ix = _pv_x + 108, _iw = _sh_x1 - 12 - _ix;

if (brew_anim > 0 || brew_done) {
    // котелок кипит / готово
    var _lit = brew_done || ((current_time div 200) mod 2 == 0);
    var _bob = brew_done ? 0 : round(sin(current_time / 120) * 2);
    var _cs2 = 0.75, _cw = sprite_get_width(spr_cauldron_big) * _cs2;
    var _cy = _sh_y0 + 40;
    draw_sprite_ext(_lit ? spr_cauldron_big_lit : spr_cauldron_big, 0, _sh_cx - _cw / 2, _cy + _bob, _cs2, _cs2, 0, c_white, 1);
    for (var i = 0; i < array_length(bubbles); i++) {
        var _b = bubbles[i];
        draw_set_alpha(min(1, _b.life / 20)); draw_set_color(make_color_rgb(225, 160, 235));
        draw_circle(_b.x, _b.y + _bob, _b.r, true);
    }
    draw_set_alpha(1);
    draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_color(_ink);
    if (brew_done) {
        var _iy = _sh_y0 + 16 - abs(sin(current_time / 200)) * 4;
        draw_sprite_ext(_r.icon, 0, _sh_cx - 32, _iy, 2, 2, 0, c_white, 1);
        text_draw(_sh_cx, _sh_y1 - 34, "Готово! +1 " + _r.name);
    } else {
        text_draw(_sh_cx, _sh_y1 - 34, "Варится" + string_copy("...", 1, 1 + (current_time div 300) mod 3));
    }
    draw_set_halign(fa_left);
} else if (selected_item >= 0) {
    // выбранный предмет — как в дневнике
    var _it = items[selected_item], _info = storage_get_item_info(_it.id);
    draw_sprite(spr_potion_preview, 0, _pv_x, _pv_y);
    var _bspr = potion_icon(_it.id);
    if (sprite_exists(_bspr)) {
        var _bsc = max(1, floor(72 / max(sprite_get_width(_bspr), sprite_get_height(_bspr))));
        draw_sprite_ext(_bspr, 0, _pv_x + (96 - sprite_get_width(_bspr) * _bsc) / 2, _pv_y + (96 - sprite_get_height(_bspr) * _bsc) / 2, _bsc, _bsc, 0, c_white, 1);
    }
    draw_set_font(fnt_dialog_ru_bold); draw_set_color(_ink);
    text_draw_ext(_ix, _pv_y, is_struct(_info) ? _info.name : _it.id, -1, _iw);
    draw_set_font(fnt_ui); draw_set_color(_ink);
    text_draw_ext(_ix, _pv_y + 26, _it.desc, 16, _iw);
} else {
    // рецепт
    draw_sprite(spr_potion_preview, 0, _pv_x, _pv_y);
    draw_sprite_ext(_r.icon, 0, _pv_x + 16, _pv_y + 16, 2, 2, 0, c_white, 1);
    draw_set_font(fnt_dialog_ru_bold); draw_set_color(_ink);
    text_draw_ext(_ix, _pv_y, _r.name, -1, _iw);
    draw_set_font(fnt_ui);
    text_draw_ext(_ix, _pv_y + 26, "Рецепт доктора.\n" + _r.desc, 16, _iw);
}

// --- под листом: ингредиенты рецепта и кнопка ---
var _ok = potion_can_brew(_r), _busy = (brew_anim > 0 || brew_done);
for (var k = 0; k < array_length(_r.needs); k++) {
    var _id = _r.needs[k][0], _have = inventory_get_amount(_id), _enough = _have >= _r.needs[k][1];
    var _x = ing_x + k * ing_step;
    draw_sprite(_enough ? spr_potion_slot_item : spr_potion_slot_empty, 0, _x, ing_y);
    _icon(potion_icon(_id), _x, ing_y, 48, _enough ? 1 : 0.45);
    if (!_enough) {                                            // не хватает — красный крестик в углу
        draw_set_color(make_color_rgb(190, 60, 70));
        draw_line_width(_x + 36, ing_y + 4, _x + 44, ing_y + 12, 2);
        draw_line_width(_x + 44, ing_y + 4, _x + 36, ing_y + 12, 2);
    }
}
var _bh = (_mx >= btn_x && _mx < btn_x + btn_w && _my >= btn_y && _my < btn_y + btn_h);
draw_sprite_ext((_ok && !_busy) ? spr_potion_btn : spr_potion_btn_off, 0, btn_x, btn_y, 1, 1, 0, c_white, (_ok && !_busy && _bh) ? 0.85 : 1);
draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_middle);
draw_set_color((_ok && !_busy) ? _ink : _hint);
text_draw(btn_x + btn_w / 2, btn_y + btn_h / 2, "Варить");
draw_set_valign(fa_top);
draw_set_color(_ok ? _mid : make_color_rgb(170, 70, 90));
text_draw((book_x + ui_low[0] + book_x + ui_low[2]) / 2, ing_y + 58,
          _busy ? "" : (_ok ? "Всё есть - можно варить." : "Не хватает - загляни к доктору."));

draw_set_font(-1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white); draw_set_alpha(1);
