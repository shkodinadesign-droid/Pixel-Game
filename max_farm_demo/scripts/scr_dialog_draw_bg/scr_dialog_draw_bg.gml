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
    text_draw(_r[0] + 8, (_r[1] + _r[3]) / 2, _name);
}

/// @func scr_dialog_portrait_pixel(_sprite)
/// @desc Большие портреты 200x200 -> портреты для диалогов spr_*_face (в целом масштабе, без «кривых» пикселей).
///       spr_max_face — гладкий 112x112, 5 кадров от GPT: 0 спокойно, 1 говорит, 2 думает, 3 удивлена, 4 подмигивает.

function scr_dialog_portrait_pixel(_sprite)
{
    switch (_sprite) {
        case spr_max_portrait:            return spr_max_face;
        case spr_grandma_maggie_portrait: return spr_maggie_face;
        case spr_justin_portrait:         return spr_justin_face;
        case spr_toby_portrait_anim:      return spr_toby_face;      // гладкий 112, вместо пиксельного 56
        case spr_keeper_portrait:         return spr_keeper_face;
        case spr_clay_guardian_portrait:  return spr_clay_guardian_face;
        case spr_doctor_portrait_anim:    return spr_doctor_face;    // гладкий 112: 0 спокоен, 1 рад, 2 задумался, 3 удивлён, 4 подмигивает
        case spr_inventor_portrait_anim:  return spr_inventor_face;
        case spr_bamban_portrait_anim:    return spr_bamban_face;    // Мадам Бамбан: 0/1 говорит, 2 моргает, 3 губы, 4 в сторону (b88)  // гладкий 112: 0 слушает, 1 смеётся, 2 думает, 3 удивлён, 4 подмигивает
        case spr_bear_portrait:           return spr_bear_face;      // медвежонок: 0-4 как у доктора, 5 — с баночкой мёда
        case spr_tish:                    return spr_tish_face;
        case spr_puf_portrait:            return spr_puf_face;       // лес магии (12-17): совёнок Пуф
        case spr_mau_portrait:            return spr_mau_face;       // кот Мау, лавка приправ
        case spr_shish_portrait:          return spr_shish_face;     // Шиш, зелёный росток (12-21)
        case spr_gilbert_portrait:        return spr_gilbert_face;   // росток-задира Гилберт       // утконос Тиш: 0 дружелюбный, 1 хитрый, 2 испуган
    }
    return _sprite;
}

/// @func scr_dialog_draw_portrait(_win_x, _win_y, _win_w, _win_h, _btn_y1, _sprite, _size, _frame)
/// @desc Рисует деревянную плашку с портретом справа (над кнопкой). Портрет — в ЦЕЛОМ масштабе (56 px -> x1 или x2),
///       плашка подгоняется под него (не больше _size). Возвращает макс. ширину текста слева от портрета.

function scr_dialog_draw_portrait(_win_x, _win_y, _win_w, _win_h, _btn_y1, _sprite, _size, _frame = 0)
{
    _sprite = scr_dialog_portrait_pixel(_sprite);
    var _sw = max(sprite_get_width(_sprite), sprite_get_height(_sprite));   // b98: вытянутые картинки — по большей стороне
    var _sc = max(1, floor((_size - 16) / _sw));
    if (_sw > _size - 16) _sc = (_size - 16) / _sw;           // запасной вариант для крупных картинок
    var _pad = 8;
    if (_sc == 1 && _sw * 2 <= _size) { _sc = 2; _pad = 0; }  // пиксельный 64 px (новая Макс) — x2, плашка та же 128
    var _box = round(_sw * _sc) + _pad * 2;

    var _px2  = round(_win_x + _win_w) - 30;
    var _px1  = _px2 - _box;
    var _ptop = round(_win_y) + DIALOG_BODY_OFF + 18;
    var _py1  = round(_ptop + max(0, (_btn_y1 - 6 - _ptop - _box) / 2));
    var _py2  = _py1 + _box;

    draw_set_color(make_color_rgb(60, 38, 20));
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 10, 10, false);
    draw_set_color(make_color_rgb(120, 85, 50));
    draw_roundrect_ext(_px1, _py1, _px2, _py2, 10, 10, true);

    var _cx0 = round((_sw - sprite_get_width(_sprite)) * _sc / 2), _cy0 = round((_sw - sprite_get_height(_sprite)) * _sc / 2);   // по центру плашки
    draw_sprite_ext(_sprite, _frame, _px1 + _pad + _cx0 + sprite_get_xoffset(_sprite) * _sc, _py1 + _pad + _cy0 + sprite_get_yoffset(_sprite) * _sc,
                    _sc, _sc, 0, c_white, 1);   // _frame — кадр анимированного портрета

    return _px1 - scr_dialog_text_x(_win_x, _win_w) - 16;
}

/// @func scr_dialog_draw_button(_x1, _y1, _x2, _y2, _label, _hover)
/// @desc Рисует зелёную кнопку со скруглёнными углами (радиус 16)

function scr_dialog_draw_button(_x1, _y1, _x2, _y2, _label, _hover)
{
    draw_set_color(_hover ? make_color_rgb(110, 195, 100) : make_color_rgb(80, 165, 70));
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 12, 12, false);
    draw_set_color(make_color_rgb(45, 105, 40));
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 12, 12, true);

    draw_set_font(dialog_btn_font());   // крупнее и жирнее, ширину считает dialog_btn_w
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    text_draw(round((_x1 + _x2) / 2), round((_y1 + _y2) / 2), _label);
}


/// @func ui_font_fit(_text, _max_w)
/// @desc Ставит самый крупный шрифт, в котором _text помещается в _max_w (жирный 16 -> Calibri 14 -> fnt_ui 12),
/// без масштабирования — масштабированный шрифт рисуется кривыми буквами. Возвращает выбранный шрифт.
function ui_font_fit(_text, _max_w) {
    var _fonts = [fnt_dialog_ru_bold, fnt_dialog, fnt_ui];
    // b98: в жирном шрифте нет «ё» и «×», в fnt_dialog нет «ё» — такие строки пишем шрифтом, где знаки есть
    var _yo = string_pos("ё", _text) > 0 || string_pos("Ё", _text) > 0, _mul = string_pos("×", _text) > 0;
    for (var i = 0; i < array_length(_fonts); i++) {
        if ((_fonts[i] == fnt_dialog_ru_bold && (_yo || _mul)) || (_fonts[i] == fnt_dialog && _yo)) continue;
        draw_set_font(_fonts[i]);
        if (string_width(_text) <= _max_w) return _fonts[i];
    }
    return fnt_ui;
}


// ======================================================================
// СТАНДАРТНОЕ ОКНО ДИАЛОГА (2026-12-02)
// Все окна одной ширины и одной высоты (имя + 4 строки + кнопка). Текст переносится по словам
// и считается заранее: если всё-таки не влезает, окно растёт вниз, а не текст вылезает за рамку.
// Кнопка шире, с полями вокруг надписи и нормальным отступом от рамки.
// ======================================================================
#macro DIALOG_W         700    // ширина окна
#macro DIALOG_H         252    // стандартная высота окна (портрет 128 с полями)
#macro DIALOG_Y         20     // окно сверху экрана
#macro DIALOG_LINE_H    24     // строка текста
#macro DIALOG_BTN_H     34     // высота кнопки
#macro DIALOG_BTN_MIN_W 124    // кнопка не уже этого
#macro DIALOG_BTN_PADX  24     // поля слева/справа от надписи на кнопке
#macro DIALOG_BTN_R     32     // кнопка от правого края окна
#macro DIALOG_BTN_B     28     // кнопка от нижнего края окна
#macro DIALOG_TEXT_GAP  10     // зазор между текстом и кнопкой
#macro DIALOG_PORTRAIT  128    // плашка портрета: гладкий 112 px — 1:1, пиксельный 56 px — ×2

/// @func dialog_wrap(_s, _w)
/// @desc Перенос строки по словам под ширину _w (текущим шрифтом). "\n" — принудительный перенос.
function dialog_wrap(_s, _w)
{
    var _out = [];
    var _paras = string_split(_s, "\n");
    for (var p = 0; p < array_length(_paras); p++) {
        var _words = string_split(_paras[p], " ");
        var _cur = "";
        for (var i = 0; i < array_length(_words); i++) {
            var _try = (i == 0) ? _words[i] : _cur + " " + _words[i];
            if (i > 0 && _cur != "" && string_width(_try) > _w) {
                array_push(_out, _cur);
                _cur = _words[i];
            } else {
                _cur = _try;
            }
        }
        array_push(_out, _cur);
    }
    return _out;
}

/// @func dialog_rows(_lines, _w)
/// @desc Все непустые реплики -> строки экрана с переносами (шрифт fnt_ui)
function dialog_rows(_lines, _w)
{
    draw_set_font(fnt_ui);
    var _rows = [];
    for (var i = 0; i < array_length(_lines); i++) {
        var _l = _lines[i];
        if (!is_string(_l) || _l == "") continue;
        var _w2 = dialog_wrap(_l, _w);
        for (var j = 0; j < array_length(_w2); j++) array_push(_rows, _w2[j]);
    }
    return _rows;
}

/// @func dialog_draw_rows(_x, _y, _rows, _col)
/// @desc Рисует готовые строки, возвращает Y под последней
function dialog_draw_rows(_x, _y, _rows, _col = c_black)
{
    draw_set_font(fnt_ui);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(_col);
    for (var i = 0; i < array_length(_rows); i++) {
        text_draw(_x, _y, _rows[i]);
        _y += DIALOG_LINE_H;
    }
    return _y;
}

/// @func dialog_btn_font()
function dialog_btn_font() { return fnt_dialog_ru_bold; }

/// @func dialog_btn_w(_label)
function dialog_btn_w(_label)
{
    draw_set_font(dialog_btn_font());
    return max(DIALOG_BTN_MIN_W, string_width(_label) + DIALOG_BTN_PADX * 2);
}

/// @func dialog_text_w(_has_portrait, _text_off)
/// @desc Ширина текста в стандартном окне: от _text_off до портрета (или до правой рамки)
function dialog_text_w(_has_portrait, _text_off = 32)
{
    return _has_portrait ? DIALOG_W - _text_off - 30 - DIALOG_PORTRAIT - 16
                         : DIALOG_W - _text_off - 32;
}

/// @func dialog_std_layout(_rows_n, _label, _y)
/// @desc Ставит в вызывающем объекте win_x/win_y/win_w/win_h и btn_w/btn_h/btn_x1/btn_y1/btn_x2/btn_y2.
///       _rows_n — сколько строк текста (после переносов). Окно стандартной высоты, растёт только если не влезает.
function dialog_std_layout(_rows_n, _label, _y = DIALOG_Y)
{
    win_w = DIALOG_W;
    win_h = max(DIALOG_H, (DIALOG_TAG_H + 8) + _rows_n * DIALOG_LINE_H + DIALOG_TEXT_GAP + DIALOG_BTN_H + DIALOG_BTN_B);
    win_x = round((display_get_gui_width() - win_w) / 2);
    win_y = _y;
    btn_w  = dialog_btn_w(_label);
    btn_h  = DIALOG_BTN_H;
    btn_x2 = win_x + win_w - DIALOG_BTN_R;
    btn_x1 = btn_x2 - btn_w;
    btn_y2 = win_y + win_h - DIALOG_BTN_B;
    btn_y1 = btn_y2 - btn_h;
}

/// @func dialog_draw_simple(_speaker, _lines, _label, _portrait, _pframe, _text_off, _hint, _y)
/// @desc Стандартное окно целиком: рамка, имя, портрет справа (если есть), текст с переносами, кнопка.
///       Ставит win_* и btn_* вызывающего объекта — Step берёт оттуда координаты кнопки.
///       _text_off — отступ текста слева (100, если слева нарисована иконка). _hint — янтарная подсказка "> ..." в конце.
function dialog_draw_simple(_speaker, _lines, _label, _portrait = -1, _pframe = 0, _text_off = 32, _hint = "", _y = DIALOG_Y)
{
    // Портрет по имени, если окно его не задало: Макс, Мэгги, Джастин и Тоби — во всех своих репликах
    if (_portrait == -1) {
        if (string_pos("Макс", _speaker) == 1)              _portrait = spr_max_portrait;
        else if (string_pos("Мэгги", _speaker) > 0)         _portrait = spr_grandma_maggie_portrait;
        else if (string_pos("Джастин", _speaker) == 1)      _portrait = spr_justin_portrait;
        else if (string_pos("Тоби", _speaker) == 1)         _portrait = spr_toby_portrait_anim;
    }
    var _has_p = (_portrait != -1);
    var _tw    = dialog_text_w(_has_p, _text_off);

    // Анимация портрета (Макс, Мэгги и другие spr_*_face с кадрами): на новой реплике персонаж «говорит»
    // (кадры 0 <-> 1) примерно столько, сколько читается текст (45 мс на букву, от 1 до 4 с), потом спокойно смотрит.
    var _all = "";
    for (var _i = 0; _i < array_length(_lines); _i++) if (is_string(_lines[_i])) _all += _lines[_i];
    var _key = _speaker + "|" + _all;
    if (!variable_instance_exists(id, "dlg_talk_key") || dlg_talk_key != _key) {
        dlg_talk_key = _key; dlg_talk_t0 = current_time;
        dlg_talk_ms  = clamp(string_length(_all) * 45, 1000, 4000);
        dlg_tick_n = 0; dlg_emo_done = false;   // b109: звуки речи заново
    }
    // Макс: выражение по смыслу реплики (0 спокойно, 1 радость, 2 задумалась, 3 удивлена, 4 подмигивает) и поза
    // в мире под эту реплику (obj_max: spr_max_gesture, когда она смотрит на игрока)
    var _expr = -1;
    if (_portrait == spr_max_portrait) {
        _expr = max_expression(_all);
        global.max_talk_t = current_time;
        global.max_talk_gesture = [0, 2, 0, 3, 1][_expr];       // спокойно / руки в стороны / спокойно / чёлка / показывает
    }
    // b109: чувство Макс — один раз в начале реплики; «тик» дерева на каждую вторую букву, пока персонаж говорит
    if (!dlg_emo_done) {
        dlg_emo_done = true;
        if (_portrait == spr_max_portrait) { var _emo = max_emo_sound(_all); if (_emo != -1) audio_play_sound(_emo, 8, false, 0.8); }
    }
    var _ticks = min(floor((current_time - dlg_talk_t0) / 90), floor(string_length(_all) / 2));
    if (dlg_tick_n < _ticks && current_time - dlg_talk_t0 < dlg_talk_ms) {
        dlg_tick_n = _ticks;
        talk_tick(snd_talk_wood, ["normal", "happy", "normal", "surprised", "happy"][max(0, _expr)], talk_voice(_speaker));
    }
    if (_has_p && _pframe == 0) {
        var _face = scr_dialog_portrait_pixel(_portrait);
        if (_expr > 0) _pframe = _expr;
        else if (_face != _portrait && sprite_get_number(_face) >= 2 && current_time - dlg_talk_t0 < dlg_talk_ms)
            _pframe = ((current_time - dlg_talk_t0) div 170) mod 2;
    }
    var _rows  = dialog_rows(_lines, _tw);
    var _hrows = (_hint != "") ? dialog_rows(["> " + _hint], _tw) : [];
    dialog_std_layout(array_length(_rows) + array_length(_hrows), _label, _y);

    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1);
    scr_dialog_draw_bg(win_x, win_y, win_w, win_h);
    scr_dialog_draw_speaker(win_x, win_y, win_w, win_h, _speaker);
    if (_has_p) scr_dialog_draw_portrait(win_x, win_y, win_w, win_h, btn_y1, _portrait, DIALOG_PORTRAIT, _pframe);

    var _ty = dialog_draw_rows(win_x + _text_off, scr_dialog_body_top(win_x, win_y, win_w, win_h), _rows, c_black);
    if (_hint != "") dialog_draw_rows(win_x + _text_off, _ty, _hrows, make_color_rgb(150, 105, 10));

    var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
    scr_dialog_draw_button(btn_x1, btn_y1, btn_x2, btn_y2, _label,
                           _mx >= btn_x1 && _mx <= btn_x2 && _my >= btn_y1 && _my <= btn_y2);

    draw_set_font(-1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    draw_set_alpha(1);
}

/// @func dialog_btn_hit()
/// @desc Мышь над кнопкой стандартного окна (btn_x1..btn_y2 вызывающего объекта, ставит dialog_std_layout)
function dialog_btn_hit()
{
    if (!variable_instance_exists(id, "btn_x1")) return false;
    var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
    return (_mx >= btn_x1 && _mx <= btn_x2 && _my >= btn_y1 && _my <= btn_y2);
}

// ======================================================================
// ПЛАШКА ПОДСКАЗКИ (2026-12-04): вместо полупрозрачного чёрного прямоугольника с белым текстом —
// бумага в деревянной рамке, как бирка с именем в окне диалога. Текст на ней — UI_PLATE_INK.
// ======================================================================
#macro UI_PLATE_INK  make_color_rgb(60, 38, 20)
#macro UI_PLATE_SOFT make_color_rgb(130, 100, 70)    // второстепенный текст / недоступно

/// @func ui_plate(_x1, _y1, _x2, _y2, _a)
function ui_plate(_x1, _y1, _x2, _y2, _a = 1)
{
    _x1 = round(_x1); _y1 = round(_y1); _x2 = round(_x2); _y2 = round(_y2);
    var _r = min(10, (_y2 - _y1) div 2);
    draw_set_alpha(_a * 0.35); draw_set_color(c_black);                         // мягкая тень
    draw_roundrect_ext(_x1 + 2, _y1 + 3, _x2 + 2, _y2 + 3, _r, _r, false);
    draw_set_alpha(_a);
    draw_set_color(make_color_rgb(60, 38, 20));  draw_roundrect_ext(_x1, _y1, _x2, _y2, _r, _r, false);
    draw_set_color(make_color_rgb(120, 85, 50)); draw_roundrect_ext(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, max(2, _r - 2), max(2, _r - 2), false);
    draw_set_color(DIALOG_PAPER);                draw_roundrect_ext(_x1 + 4, _y1 + 4, _x2 - 4, _y2 - 4, max(2, _r - 4), max(2, _r - 4), false);
    draw_set_color(UI_PLATE_INK);
}


/// @func max_expression(_text)
/// @desc Выражение Макс по реплике: 3 удивление (?!, «Ой», «Ого», «Подожди»), 2 задумчивость («Хм», «Кажется»,
///       «Интересно», «Может», вопрос с многоточием), 4 подмигивание («=)», «;)»), 1 радость («!», «Ура», «Спасибо»), иначе 0.
function max_expression(_t) {
    var _l = string_lower(_t);
    if (string_pos("?!", _t) > 0 || string_pos("!?", _t) > 0 || string_pos("ой", _l) == 1 || string_pos("ого", _l) == 1
    ||  string_pos("подожди", _l) > 0 || string_pos("ничего себе", _l) > 0) return 3;
    if (string_pos("хм", _l) == 1 || string_pos("кажется", _l) > 0 || string_pos("интересно", _l) > 0 || string_pos("может", _l) == 1
    || (string_pos("...", _t) > 0 && string_pos("?", _t) > 0)) return 2;
    if (string_pos("=)", _t) > 0 || string_pos(";)", _t) > 0) return 4;
    if (string_pos("!", _t) > 0 || string_pos("ура", _l) == 1 || string_pos("спасибо", _l) > 0) return 1;
    return 0;
}

/// @func max_joy()
/// @desc Макс радуется: кулачки -> прыжок с поднятыми руками (~1.2 с, obj_max)
function max_joy() {
    if (instance_exists(obj_max)) with (obj_max) joy_t = JOY_LEN;
}
