// ===== СУНДУК С СОКРОВИЩЕМ (DRAW): гладкий рисунок — со сглаживанием =====
var _f = gpu_get_texfilter(); gpu_set_texfilter(!mf);   // пиксельный сундук Рощи — без сглаживания
draw_sprite(sprite_index, image_index, round(x), round(y));
gpu_set_texfilter(_f);
// подсказка [E] рядом с закрытым сундуком
if (!opened && open_t < 0 && instance_exists(obj_max) && !global.control_locked) {
    var _p = instance_find(obj_max, 0);
    if (point_distance(x, y, (_p.bbox_left + _p.bbox_right) * 0.5, _p.bbox_bottom) < 48)
        draw_hint("[E] Открыть сундук", x, bbox_top - 6, true);
}
// «+10 монет» всплывает над сундуком
if (coin_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, coin_t / 30));
    var _y = y - sprite_get_height(sprite_index) - (90 - coin_t) * 0.3;
    draw_set_color(make_color_rgb(60, 34, 10)); text_draw(x + 1, _y + 1, coin_txt);
    draw_set_color(make_color_rgb(255, 214, 90)); text_draw(x, _y, coin_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
}
