// ===== ДИАЛОГ: КОФЕ ГОТОВ (DRAW GUI) =====
// Стандартное окно (dialog_draw_simple), текст правее иконки; иконка рисуется поверх бумаги.

cup_anim++;
dialog_draw_simple(speaker, [line1, line2], btn_label, -1, 0, 100);

// ==============================================
// КРУЖКА С КОФЕ (левая часть диалога)
// ==============================================
var _cx = win_x + 52;
var _cy = win_y + win_h / 2 + 4;

// Пар над кружкой
var _t = cup_anim * 0.06;
for (var _si = 0; _si < 3; _si++) {
    var _sx    = _cx - 10 + _si * 10;
    var _alpha = 0.25 + sin(_t + _si * 1.8) * 0.15;
    draw_set_alpha(max(0, _alpha));
    draw_set_color(make_color_rgb(200, 200, 215));
    for (var _sh = 0; _sh < 4; _sh++) {
        var _sway = sin(_t * 1.4 + _si + _sh * 0.8) * 2.5;
        draw_circle(_sx + _sway, _cy - 22 - _sh * 6, 2, false);
    }
}
draw_set_alpha(1);

// Блюдце
draw_set_color(make_color_rgb(220, 200, 165));
draw_ellipse(_cx - 24, _cy + 16, _cx + 24, _cy + 22, false);
draw_set_color(make_color_rgb(160, 130, 85));
draw_ellipse(_cx - 24, _cy + 16, _cx + 24, _cy + 22, true);

// Тело кружки
draw_set_color(make_color_rgb(240, 228, 208));
draw_roundrect_ext(_cx - 18, _cy - 16, _cx + 18, _cy + 16, 4, 4, false);
draw_set_color(make_color_rgb(170, 135, 85));
draw_roundrect_ext(_cx - 18, _cy - 16, _cx + 18, _cy + 16, 4, 4, true);

// Ручка
draw_set_color(make_color_rgb(200, 165, 105));
draw_ellipse(_cx + 14, _cy - 8, _cx + 28, _cy + 8, true);
draw_set_color(make_color_rgb(240, 228, 208));
draw_ellipse(_cx + 16, _cy - 5, _cx + 25, _cy + 5, true);

// Кофе внутри (тёмная полоска сверху)
draw_set_color(make_color_rgb(90, 52, 18));
draw_rectangle(_cx - 16, _cy - 13, _cx + 16, _cy - 7, false);
draw_set_color(make_color_rgb(60, 35, 10));
draw_ellipse(_cx - 16, _cy - 15, _cx + 16, _cy - 9, false);

draw_set_alpha(1);
draw_set_color(c_white);
