/// DRAW GUI: видео + надпись + кнопки + fade (b105)

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_clear_alpha(c_black, 1);

// --- Кадр 16:9 вписывается по центру (поля — чёрные) ---
var _sc = min(gw / 1280, gh / 720);
var _vw = 1280 * _sc, _vh = 720 * _sc;
var _vx = (gw - _vw) * 0.5, _vy = (gh - _vh) * 0.5;

var _drawn = false;
var _v = video_draw();
if (_v[0] == 0 && surface_exists(_v[1])) {
    draw_surface_stretched(_v[1], _vx, _vy, _vw, _vh);
    _drawn = true;
}
if (!_drawn) draw_sprite_ext(spr_title_video_0, 0, _vx, _vy, _sc, _sc, 0, c_white, 1);   // пока видео готовится

// --- Надпись MAX FARM: холст 1920x1080 -> кадр ---
var _k = _vw / 1920;
var _la = clamp((t - 30) / 40, 0, 1);   // проявляется после затемнения
draw_sprite_ext(spr_title_logo, 0, _vx + logo_x * _k, _vy + logo_y * _k, _k, _k, 0, c_white, _la);

// --- Кнопки под надписью ---
var _bw = 0;
for (var i = 0; i < array_length(buttons); i++) _bw = max(_bw, dialog_btn_w(buttons[i]));
_bw += 40;
var _bh = DIALOG_BTN_H + 8;
var _cx = _vx + (logo_x + sprite_get_width(spr_title_logo) * 0.5) * _k;
var _by = _vy + (logo_y + sprite_get_height(spr_title_logo)) * _k + 24 * _k + 12;
btn_rects = [];
for (var i = 0; i < array_length(buttons); i++) {
    var _x1 = round(_cx - _bw * 0.5), _y1 = round(_by + i * (_bh + 14));
    var _r = [_x1, _y1, _x1 + _bw, _y1 + _bh];
    array_push(btn_rects, _r);
    if (state != TitleState.FadeIn || fade_alpha < 0.6) {
        draw_set_alpha(0.35);
        draw_set_color(c_black);
        draw_roundrect_ext(_r[0] + 3, _r[1] + 4, _r[2] + 3, _r[3] + 4, 12, 12, false);   // тень
        draw_set_alpha(1);
        scr_dialog_draw_button(_r[0], _r[1], _r[2], _r[3], buttons[i], i == sel);
        if (i == sel) {   // рамка выбранной кнопки
            draw_set_color(make_color_rgb(255, 236, 160));
            draw_roundrect_ext(_r[0] - 3, _r[1] - 3, _r[2] + 3, _r[3] + 3, 14, 14, true);
            draw_roundrect_ext(_r[0] - 2, _r[1] - 2, _r[2] + 2, _r[3] + 2, 13, 13, true);
        }
    }
}

// --- Fade слой ---
if (fade_alpha > 0) {
    draw_set_alpha(fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);
}
draw_set_alpha(1);
draw_set_color(c_white);
