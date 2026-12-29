// ===== ВТОРОЕ ИСПЫТАНИЕ (DRAW END): свет поверх всего, затем подсветка клеток и искры — их видно всегда =====
light_surf = cave_light_begin(light_surf, make_color_rgb(170, 172, 200));    // светло, чтобы читался рисунок
if (instance_exists(obj_max)) {
    var _p = instance_find(obj_max, 0);
    var _lx = (_p.bbox_left + _p.bbox_right) * 0.5, _ly = _p.bbox_bottom - 20;
    cave_light_circle(_lx, _ly, 170 + sin(flick / 9) * 3, make_color_rgb(70, 52, 26));   // тёплый фонарь
}
cave_light_circle(BX + 64, BY + 64, 120, make_color_rgb(30, 40, 60));       // поле чуть светится
cave_light_circle(HX + 56, HY + 56, 90, make_color_rgb(30, 36, 56));
if (T2.door_open) cave_light_circle(DOOR_X, DOOR_Y - 50, 60, make_color_rgb(40, 46, 70));
cave_light_end(light_surf);

// решение: линии рисунка вспыхивают
if (solve_t >= 0 && solve_t < 999) {
    var _a = (solve_t < 30) ? solve_t / 30 : max(0, 1 - (solve_t - 30) / 50);
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_trial2_pattern_master, 0, CX, CY, 1, 1, 0, make_color_rgb(120, 170, 255), _a);
    draw_sprite_ext(spr_trial2_pattern_master, 0, HX + 8, HY + 8, 1, 1, 0, make_color_rgb(120, 170, 255), _a * 0.7);
    gpu_set_blendmode(bm_normal);
}

// плиты на своём месте — мягкое голубое свечение (видно, что узор собирается)
if (!T2.solved) {
    var _g = TRIAL2_GOAL;
    gpu_set_blendmode(bm_add);
    for (var i = 0; i < 9; i++) {
        if (T2.board[i] == 0 || T2.board[i] != _g[i]) continue;
        if (!is_undefined(anim) && anim.id == T2.board[i]) continue;          // ещё едет
        draw_sprite_ext(spr_trial2_ice_tiles, T2.board[i] - 1, cell_x(i), cell_y(i), 1, 1, 0, make_color_rgb(70, 110, 170), 0.35 + 0.1 * sin(flick / 20 + i));
    }
    gpu_set_blendmode(bm_normal);
}
// подсказка [H]: нужная плита мигает
if (mode == "puzzle" && hint_t > 0 && hint_cell >= 0 && is_undefined(anim) && ((hint_t div 10) mod 2 == 0)) {
    draw_set_alpha(0.45); draw_set_color(make_color_rgb(255, 240, 170));
    draw_rectangle(cell_x(hint_cell) + 1, cell_y(hint_cell) + 1, cell_x(hint_cell) + 30, cell_y(hint_cell) + 30, false);
    draw_set_alpha(1);
}
// режим головоломки: допустимые клетки (рядом с пустотой) и курсор
if (mode == "puzzle") {
    var _e = board_index_of(0);
    var _sh = (bad_t > 0) ? ((bad_t mod 4 < 2) ? -1 : 1) : 0;
    for (var i = 0; i < 9; i++) if (i != _e && adjacent(i, _e)) {
        draw_set_alpha(0.35 + 0.15 * sin(flick / 10)); draw_set_color(make_color_rgb(160, 220, 255));
        draw_rectangle(cell_x(i) + 2, cell_y(i) + 2, cell_x(i) + 29, cell_y(i) + 29, true);
    }
    draw_set_alpha(1);
    var _ok = (cur != _e && adjacent(cur, _e));
    draw_set_color(_ok ? make_color_rgb(255, 236, 140) : ((bad_t > 0) ? make_color_rgb(230, 110, 100) : make_color_rgb(240, 240, 250)));
    var _x1 = cell_x(cur) + _sh, _y1 = cell_y(cur);
    draw_rectangle(_x1, _y1, _x1 + 31, _y1 + 31, true);
    draw_rectangle(_x1 - 1, _y1 - 1, _x1 + 32, _y1 + 32, true);
    if (bad_t > 0) { draw_set_color(make_color_rgb(230, 110, 100)); draw_rectangle(BX + _sh, BY, BX + 127 + _sh, BY + 127, true); }
}
// «+ ключ»
if (float_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, float_t / 30));
    var _y = cell_y(4) - 6 - (100 - float_t) * 0.25;
    draw_set_color(make_color_rgb(20, 24, 40)); text_draw(cell_x(4) + 17, _y + 1, float_txt);
    draw_set_color(make_color_rgb(236, 240, 252)); text_draw(cell_x(4) + 16, _y, float_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top);
}
// искры и снежинки
for (var i = 0; i < array_length(parts); i++) { var p = parts[i]; draw_set_color(p.c); draw_rectangle(p.x, p.y, p.x + 1, p.y + 1, false); }
draw_set_color(c_white);
