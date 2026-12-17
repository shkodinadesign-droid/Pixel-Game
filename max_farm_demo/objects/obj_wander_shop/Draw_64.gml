// ===== БРОДЯЧАЯ ЛАВКА (DRAW GUI) — до знакомства родитель подсказку не рисует: рисуем свою =====
if (shop_state == 0 && !variable_global_get(first_visit_key) && !global.control_locked && instance_exists(obj_max)
&&  point_distance(x, y, obj_max.x, obj_max.y) < talk_radius) {
    var _cam = view_camera[0];
    var _sx = (x - camera_get_view_x(_cam)) * (display_get_gui_width()  / camera_get_view_width(_cam));
    var _sy = (y - camera_get_view_y(_cam)) * (display_get_gui_height() / camera_get_view_height(_cam));
    var _pw = 130, _ph = 28, _px = _sx - _pw / 2, _py = _sy - 120;
    ui_plate(_px, _py, _px + _pw, _py + _ph);
    draw_set_alpha(1); draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(UI_PLATE_INK);
    text_draw(_px + _pw / 2, _py + _ph / 2, "[E]  Говорить");
    draw_set_halign(fa_left); draw_set_valign(fa_top);
    exit;
}
event_inherited();
