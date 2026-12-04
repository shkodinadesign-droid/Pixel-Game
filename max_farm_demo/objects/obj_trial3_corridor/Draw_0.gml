// ===== ТРЕТЬЕ ИСПЫТАНИЕ — КОРИДОР (DRAW): фон, поверхности, иней у входа, мох =====
cave_draw_backdrop();
side_draw_solids();
// иней у входа: холодная дымка, дальше сходит на нет
gpu_set_blendmode(bm_add);
draw_set_alpha(0.22);
draw_rectangle_colour(0, 0, 760, room_height, make_color_rgb(70, 100, 140), c_black, c_black, make_color_rgb(70, 100, 140), false);
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);
cave_deco_draw();
for (var i = 0; i < array_length(moss); i++) {
    var s = moss[i];
    draw_set_color(s.c); draw_ellipse(s.x - s.w, FLOOR_Y - s.h, s.x + s.w, FLOOR_Y + 2, false);
}
draw_set_color(c_white);
