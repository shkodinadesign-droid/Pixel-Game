// ===== ДИАЛОГ: УТРО ДНЯ 2 (DRAW GUI) =====
// Стандартное окно (dialog_draw_simple), текст правее иконки; иконка рисуется поверх бумаги.

dialog_draw_simple(speaker, [line1, line2, line3], btn_label, -1, 0, 100, line4);   // line4 — янтарная подсказка

// ==============================================
// ИКОНКА: ВОСХОДЯЩЕЕ СОЛНЦЕ (левая часть)
// ==============================================
var _cx = win_x + 52;
var _cy = win_y + win_h / 2;

// Горизонт
draw_set_color(make_color_rgb(180, 130, 80));
draw_rectangle(_cx - 24, _cy + 10, _cx + 24, _cy + 12, false);

// Солнечный диск
draw_set_color(make_color_rgb(255, 195, 50));
draw_ellipse(_cx - 18, _cy - 14, _cx + 18, _cy + 10, false);
draw_set_color(make_color_rgb(255, 220, 100));
draw_ellipse(_cx - 14, _cy - 10, _cx + 14, _cy + 6, false);

// Лучи (только верхняя полусфера)
draw_set_color(make_color_rgb(255, 220, 80));
for (var _r = 0; _r < 7; _r++) {
    var _angle = -150 + _r * 25;
    var _rx1 = _cx + lengthdir_x(22, _angle);
    var _ry1 = _cy - 2 + lengthdir_y(22, _angle);
    var _rx2 = _cx + lengthdir_x(30, _angle);
    var _ry2 = _cy - 2 + lengthdir_y(22, _angle) + (_ry1 - (_cy - 2 + lengthdir_y(30, _angle)));
    draw_line_width(_rx1, _ry1, _cx + lengthdir_x(30, _angle), _cy - 2 + lengthdir_y(30, _angle), 2);
}

draw_set_alpha(1);
draw_set_color(c_white);
