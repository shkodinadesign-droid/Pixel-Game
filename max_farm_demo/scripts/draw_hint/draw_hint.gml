/// @func draw_hint(_text, _x, _y, _triangle)
/// @desc Рисует подсказку в рамочке над точкой (_x,_y)

function draw_hint(_text, _x, _y, _triangle)
{
    var text = argument0;
    var cx   = argument1;
    var topY = argument2;
    var tri  = argument3;

    // размеры текста
    draw_set_font(fnt_ui); // твой шрифт с кириллицей!
    var tw = string_width(text);
    var th = string_height(text);

    // плашка: бумага в деревянной рамке (ui_plate), хвостик — к точке
    var padx = 10, pady = 6;
    var gap = 12;
    var bx1 = cx - tw * 0.5 - padx;
    var by1 = topY - th - gap - pady;
    var bx2 = cx + tw * 0.5 + padx;
    var by2 = topY - gap + pady;
    if (tri) {
        draw_set_color(make_color_rgb(60, 38, 20));
        draw_triangle(cx - 7, by2 - 2, cx + 7, by2 - 2, cx, by2 + 8, false);
    }
    ui_plate(bx1, by1, bx2, by2);
    if (tri) {
        draw_set_color(DIALOG_PAPER);
        draw_triangle(cx - 4, by2 - 5, cx + 4, by2 - 5, cx, by2 + 3, false);
    }
    draw_set_alpha(1);

    // текст
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(UI_PLATE_INK);
    text_draw((bx1+bx2)*0.5, (by1+by2)*0.5, text);
}
