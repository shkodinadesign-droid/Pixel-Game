// ===== ДЖАСТИН ДОМА (DRAW): стул -> Джастин -> край сиденья -> второй стул -> стол -> книга =====
var _f = floor(current_time / 220) mod sprite_get_number(spr_justin_idle_right);
draw_sprite(spr_cafe_chair_Left, 0, chair_x, chair_y);
draw_sprite_part(spr_justin_idle_right, _f, 0, 0, 32, JS_CUT, js_x, js_y);
draw_sprite_part(spr_cafe_chair_Left, 0, 0, SEAT, sprite_get_width(spr_cafe_chair_Left),
                 sprite_get_height(spr_cafe_chair_Left) - SEAT, chair_x, chair_y + SEAT);
draw_sprite(spr_cafe_chair, 0, chair2_x, chair2_y);
draw_self();

// раскрытая книга: обложка, две страницы, строчки; раз в несколько секунд перелистывает страницу
var _bx = book_x, _by = book_y;
draw_set_color(make_color_rgb(110, 50, 40));  draw_rectangle(_bx - 1, _by - 1, _bx + 22, _by + 11, false);  // обложка
draw_set_color(make_color_rgb(240, 228, 200)); draw_rectangle(_bx, _by, _bx + 10, _by + 10, false);        // левая
draw_rectangle(_bx + 11, _by, _bx + 21, _by + 10, false);                                                  // правая
draw_set_color(make_color_rgb(150, 130, 110));
draw_line(_bx + 10.5, _by, _bx + 10.5, _by + 10);                                                         // корешок
for (var i = 0; i < 4; i++) {                                                                              // строчки
    draw_line(_bx + 2, _by + 2 + i * 2, _bx + 8, _by + 2 + i * 2);
    draw_line(_bx + 13, _by + 2 + i * 2, _bx + 19, _by + 2 + i * 2);
}
var _ph = current_time mod 4000;                                                                           // листает
if (_ph < 400) {
    var _w = round(10 * (1 - 2 * _ph / 400));                                                              // 10 -> -10
    draw_set_color(make_color_rgb(250, 240, 215));
    if (_w >= 0) draw_rectangle(_bx + 11, _by - 1, _bx + 11 + _w, _by + 9, false);
    else         draw_rectangle(_bx + 10 + _w, _by - 1, _bx + 10, _by + 9, false);
}
draw_set_color(c_white);

if (near_player && !global.control_locked) draw_hint("[E] Поговорить", js_x + 16, js_y + 2, true);
