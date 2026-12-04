// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ЗАЛ ХРАНИТЕЛЯ (DRAW): фон, алтарь, меч =====
cave_draw_backdrop();
side_draw_solids();
cave_deco_draw();
// каменный алтарь
draw_set_color(make_color_rgb(84, 76, 98)); draw_rectangle(ALTAR_X - 26, FLOOR_Y - 34, ALTAR_X + 26, FLOOR_Y, false);
draw_set_color(make_color_rgb(110, 100, 126)); draw_rectangle(ALTAR_X - 30, FLOOR_Y - 40, ALTAR_X + 30, FLOOR_Y - 34, false);
draw_set_color(make_color_rgb(60, 54, 72)); draw_rectangle(ALTAR_X - 26, FLOOR_Y - 4, ALTAR_X + 26, FLOOR_Y, false);
// Меч героя в камне (временный рисунок): клинок, гарда со знаком-спиралью, рукоять
if (!T3.sword_received) {
    var _x = ALTAR_X, _y = FLOOR_Y - 40;
    draw_set_color(make_color_rgb(150, 156, 176)); draw_rectangle(_x - 2, _y - 46, _x + 2, _y, false);
    draw_set_color(make_color_rgb(226, 232, 244)); draw_rectangle(_x - 1, _y - 46, _x - 1, _y - 2, false);
    draw_set_color(make_color_rgb(196, 150, 60)); draw_rectangle(_x - 10, _y - 50, _x + 10, _y - 46, false);
    draw_set_color(make_color_rgb(120, 80, 160)); draw_circle(_x, _y - 48, 3, false);
    draw_set_color(make_color_rgb(96, 64, 40)); draw_rectangle(_x - 2, _y - 62, _x + 2, _y - 50, false);
    draw_set_color(make_color_rgb(196, 150, 60)); draw_rectangle(_x - 3, _y - 65, _x + 3, _y - 62, false);
}
draw_set_color(c_white);
