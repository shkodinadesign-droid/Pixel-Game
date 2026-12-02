// ===== ДИАЛОГ: ЗАДАНИЕ ПОСАДКИ (DRAW GUI) =====
// Стандартное окно (dialog_draw_simple), текст правее иконки; иконка рисуется поверх бумаги.

dialog_draw_simple(speaker, [line1, line2, line3], btn_label, -1, 0, 100);

// ==============================================
// ИКОНКА РОСТКА (левая часть диалога)
// ==============================================
var _cx = win_x + 52;
var _cy = win_y + win_h / 2 + 4;

// Земля
draw_set_color(make_color_rgb(120, 75, 35));
draw_ellipse(_cx - 18, _cy + 10, _cx + 18, _cy + 20, false);
draw_set_color(make_color_rgb(80, 45, 15));
draw_ellipse(_cx - 18, _cy + 10, _cx + 18, _cy + 20, true);

// Стебель
draw_set_color(make_color_rgb(80, 160, 60));
draw_rectangle(_cx - 2, _cy - 12, _cx + 2, _cy + 12, false);

// Лист влево
draw_set_color(make_color_rgb(90, 175, 65));
draw_ellipse(_cx - 14, _cy - 8, _cx, _cy + 2, false);

// Лист вправо
draw_ellipse(_cx, _cy - 18, _cx + 14, _cy - 6, false);

draw_set_alpha(1);
draw_set_color(c_white);
