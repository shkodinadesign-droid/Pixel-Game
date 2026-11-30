/// @func scr_dialog_draw_bg(_x, _y, _w, _h)
/// @desc Окно диалога из spr_dialog_window без растяжения рамки: углы 1:1, края повторяются кусками 1:1,
///       середина — цвет бумаги. Раньше спрайт растягивался целиком, и рамка выходила разной толщины («кривая»).
///       Бирка для имени рисуется так же, фиксированного размера (DIALOG_TAG_*).
#macro DIALOG_BODY_OFF 20       // верх рамки окна ниже верха бирки
#macro DIALOG_TAG_X    26
#macro DIALOG_TAG_W    210
#macro DIALOG_TAG_H    56
#macro DIALOG_PAPER    make_color_rgb(248, 231, 213)

function dialog_tile_h(_sx, _sy, _sw, _sh, _dx, _dy, _dw)
{
    for (var _o = 0; _o < _dw; _o += _sw) draw_sprite_part(spr_dialog_window, 0, _sx, _sy, min(_sw, _dw - _o), _sh, _dx + _o, _dy);
}

function dialog_tile_v(_sx, _sy, _sw, _sh, _dx, _dy, _dh)
{
    for (var _o = 0; _o < _dh; _o += _sh) draw_sprite_part(spr_dialog_window, 0, _sx, _sy, _sw, min(_sh, _dh - _o), _dx, _dy + _o);
}

function scr_dialog_draw_bg(_x, _y, _w, _h)
{
    _x = round(_x); _y = round(_y); _w = round(_w); _h = round(_h);
    var _c  = 20;                               // углы рамки (в спрайте окно: x 0..580, y 33..234)
    var _by = _y + DIALOG_BODY_OFF, _bh = _h - DIALOG_BODY_OFF;
    draw_set_color(DIALOG_PAPER);
    draw_rectangle(_x + _c, _by + _c, _x + _w - _c - 1, _by + _bh - _c - 1, false);
    dialog_tile_h(270, 33,  290, _c, _x + _c, _by,            _w - 2 * _c);   // верх (правее бирки)
    dialog_tile_h(20,  214, 540, _c, _x + _c, _by + _bh - _c, _w - 2 * _c);   // низ
    dialog_tile_v(0,   53,  _c, 161, _x,           _by + _c, _bh - 2 * _c);   // лево
    dialog_tile_v(560, 53,  _c, 161, _x + _w - _c, _by + _c, _bh - 2 * _c);   // право
    draw_sprite_part(spr_dialog_window, 0, 0,   33,  _c, _c, _x,           _by);
    draw_sprite_part(spr_dialog_window, 0, 560, 33,  _c, _c, _x + _w - _c, _by);
    draw_sprite_part(spr_dialog_window, 0, 0,   214, _c, _c, _x,           _by + _bh - _c);
    draw_sprite_part(spr_dialog_window, 0, 560, 214, _c, _c, _x + _w - _c, _by + _bh - _c);

    // бирка (в спрайте x 31..257, y 9..78): углы 14 (низ 18), края кусками, середина — бумага
    var _tx = _x + DIALOG_TAG_X, _tw = DIALOG_TAG_W, _th = DIALOG_TAG_H;
    draw_set_color(DIALOG_PAPER);
    draw_rectangle(_tx + 14, _y + 14, _tx + _tw - 15, _y + _th - 19, false);
    dialog_tile_h(45,  9,  198, 14, _tx + 14, _y,            _tw - 28);
    dialog_tile_h(45,  60, 198, 18, _tx + 14, _y + _th - 18, _tw - 28);
    dialog_tile_v(31,  23, 14, 37,  _tx,            _y + 14, _th - 32);
    dialog_tile_v(243, 23, 14, 37,  _tx + _tw - 14, _y + 14, _th - 32);
    draw_sprite_part(spr_dialog_window, 0, 31,  9,  14, 14, _tx,            _y);
    draw_sprite_part(spr_dialog_window, 0, 243, 9,  14, 14, _tx + _tw - 14, _y);
    draw_sprite_part(spr_dialog_window, 0, 31,  60, 14, 18, _tx,            _y + _th - 18);
    draw_sprite_part(spr_dialog_window, 0, 243, 60, 14, 18, _tx + _tw - 14, _y + _th - 18);
}

/// @func scr_dialog_tag_rect(_win_x, _win_y, _win_w, _win_h)
/// @desc Возвращает [x1, y1, x2, y2] внутренней части бирки с именем

function scr_dialog_tag_rect(_win_x, _win_y, _win_w, _win_h)
{
    var _tx = round(_win_x) + DIALOG_TAG_X, _ty = round(_win_y);
    return [_tx + 11, _ty + 10, _tx + DIALOG_TAG_W - 11, _ty + DIALOG_TAG_H - 16];
}

/// @func scr_dialog_body_top(_win_x, _win_y, _win_w, _win_h)
/// @desc Возвращает Y-координату начала основного текста (под биркой)

function scr_dialog_body_top(_win_x, _win_y, _win_w, _win_h)
{
    return round(_win_y) + DIALOG_TAG_H + 8;
}

/// @func scr_dialog_text_x(_win_x, _win_w)
/// @desc X начала основного текста — с отступом от рамки, чтобы буквы не налезали на неё

function scr_dialog_text_x(_win_x, _win_w)
{
    return round(_win_x) + 32;
}

/// @func scr_dialog_draw_speaker(_win_x, _win_y, _win_w, _win_h, _name)
/// @desc Рисует имя говорящего жирным чёрным по центру ячейки-бирки

function scr_dialog_draw_speaker(_win_x, _win_y, _win_w, _win_h, _name)
{
    var _r = scr_dialog_tag_rect(_win_x, _win_y, _win_w, _win_h);
    draw_set_font(fnt_dialog_ru_bold);
    draw_set_color(c_black);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_text(_r[0] + 8, (_r[1] + _r[3]) / 2, _name);
}

/// @func scr_dialog_portrait_pixel(_sprite)
/// @desc Гладкие портреты 200x200 -> пиксельные 56x56 (spr_*_face), как у Джо: в целом масштабе, без «кривых» пикселей.

function scr_dialog_portrait_pixel(_sprite)
{
    switch (_sprite) {
        case spr_max_portrait:            return spr_max_face;
        case spr_grandma_maggie_portrait: return spr_maggie_face;
        case spr_justin_portrait:         return spr_justin_face;
        case spr_keeper_portrait:         return spr_keeper_face;
        case spr_clay_guardian_portrait:  return spr_clay_guardian_face;
    }
    return _sprite;
}

/// @func scr_dialog_draw_portrait(_win_x, _win_y, _win_w, _win_h, _btn_y1, _sprite, _size, _frame)
/// @desc Рисует деревянную плашку с портретом справа (над кнопкой). Портрет — в ЦЕЛОМ масштабе (56 px -> x1 или x2),
///       плашка подгоняется под него (не больше _size). Возвращает макс. ширину текста слева от портрета.

function scr_dialog_draw_portrait(_win_x, _win_y, _win_w, _win_h, _btn_y1, _sprite, _size, _frame = 0)
{
    _sprite = scr_dialog_portrait_pixel(_sprite);
    var _sw = sprite_get_width(_sprite);
    var _sc = max(1, floor((_size - 16) / _sw));
    if (_sw > _size - 16) _sc = (_size - 16) / _sw;           // запасной вариант для крупных картинок
    var _box = round(_sw * _sc) + 16;

    var _px2  = round(_win_x + _win_w) - 30;
    var _px1  = _px2 - _box;
    var _ptop = round(_win_y) + DIALOG_BODY_OFF + 18;
    var _py1  = round(_ptop + max(0, (_btn_y1 - 6 - _ptop - _box) / 2));
    var _py2  = _py1 + _box;

    draw_set_color(make_color_rgb(60, 38, 20));
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 10, 10, false);
    draw_set_color(make_color_rgb(120, 85, 50));
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 10, 10, true);

    draw_sprite_ext(_sprite, _frame, _px1 + 8 + sprite_get_xoffset(_sprite) * _sc, _py1 + 8 + sprite_get_yoffset(_sprite) * _sc,
                    _sc, _sc, 0, c_white, 1);   // _frame — кадр анимированного портрета

    return _px1 - scr_dialog_text_x(_win_x, _win_w) - 16;
}

/// @func scr_dialog_draw_button(_x1, _y1, _x2, _y2, _label, _hover)
/// @desc Рисует зелёную кнопку со скруглёнными углами (радиус 16)

function scr_dialog_draw_button(_x1, _y1, _x2, _y2, _label, _hover)
{
    draw_set_color(_hover ? make_color_rgb(110, 195, 100) : make_color_rgb(80, 165, 70));
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 16, 16, false);
    draw_set_color(make_color_rgb(45, 105, 40));
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 16, 16, true);

    draw_set_font(fnt_ui);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text((_x1 + _x2) / 2, (_y1 + _y2) / 2, _label);
}


/// @func ui_font_fit(_text, _max_w)
/// @desc Ставит самый крупный шрифт, в котором _text помещается в _max_w (жирный 16 -> Calibri 14 -> fnt_ui 12),
/// без масштабирования — масштабированный шрифт рисуется кривыми буквами. Возвращает выбранный шрифт.
function ui_font_fit(_text, _max_w) {
    var _fonts = [fnt_dialog_ru_bold, fnt_dialog, fnt_ui];
    for (var i = 0; i < array_length(_fonts); i++) {
        draw_set_font(_fonts[i]);
        if (string_width(_text) <= _max_w) return _fonts[i];
    }
    return fnt_ui;
}
