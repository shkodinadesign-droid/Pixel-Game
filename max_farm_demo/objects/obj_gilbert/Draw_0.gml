// ===== ГИЛБЕРТ (DRAW) =====
if (state == "burst") {
    for (var i = 0; i < array_length(sprouts); i++) {          // росточки: стебелёк и два листика
        var _s = sprouts[i], _sx = _s.x, _sy = _s.y - _s.z, _a = min(1, _s.life / 40);
        draw_set_alpha(_a);
        draw_set_color(make_color_rgb(40, 90, 50)); draw_rectangle(_sx, _sy - 4, _sx, _sy, false);
        draw_set_color(_s.k == 0 ? make_color_rgb(120, 200, 90) : (_s.k == 1 ? make_color_rgb(90, 170, 80) : make_color_rgb(170, 230, 110)));
        draw_rectangle(_sx - 2, _sy - 5, _sx - 1, _sy - 4, false); draw_rectangle(_sx + 1, _sy - 6, _sx + 2, _sy - 5, false);
    }
    draw_set_alpha(1);
    if (ruby_t < 9999) {
        draw_set_alpha(0.3); draw_set_color(c_black); draw_ellipse(ruby_x - 5, ruby_y - 2, ruby_x + 5, ruby_y + 1, false); draw_set_alpha(1);
        draw_sprite_ext(spr_ruby_icon, 0, ruby_x - 8, ruby_y - 14 - ruby_z, 0.5, 0.5, 0, c_white, 1);
    }
    draw_set_color(c_white);
    exit;
}
var _spr = asset_get_index("spr_gilbert_" + dir);
var _img = (moving || state == "jump") ? (tt div 6) mod 4 : 0;
var _sx = (state == "wind") ? irandom_range(-1, 1) : 0;
var _ys = (state == "wind") ? 0.85 : 1;                        // приседает
draw_set_alpha(0.3); draw_set_color(c_black); draw_ellipse(x - 10 + jz / 6, y - 3, x + 10 - jz / 6, y + 2, false); draw_set_alpha(1);
draw_sprite_ext(_spr, _img, x + _sx, y - jz, 1, _ys, 0, (flash_t > 0 && flash_t mod 4 < 2) ? c_red : c_white, 1);
if (state == "rest") {                                         // кружится голова
    for (var k = 0; k < 3; k++) { var _a = tt * 6 + k * 120; draw_set_color(make_color_rgb(255, 230, 120)); draw_circle(x + lengthdir_x(8, _a), y - 42 + lengthdir_y(3, _a), 1.5, false); }
}
if (pop_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    var _px = (pop_txt == "!") ? x : obj_max.x, _py = ((pop_txt == "!") ? y - 42 : obj_max.y - 58) - (45 - pop_t) * 0.3;
    draw_set_color(c_black); draw_text(_px + 1, _py + 1, pop_txt);
    draw_set_color(pop_txt == "!" ? make_color_rgb(255, 230, 120) : make_color_rgb(255, 110, 110)); draw_text(_px, _py, pop_txt);
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
// взмах меча у Макс — дугой в сторону Гилберта
if (swing_t > 0 && instance_exists(obj_max)) {
    var _dir = point_direction(obj_max.x, obj_max.y - 14, x, y - 10), _k = 1 - swing_t / 14, _ang = _dir + 70 - 140 * _k;
    draw_sprite_ext(spr_item_hero_sword, 0, obj_max.x + lengthdir_x(10, _ang), obj_max.y - 14 + lengthdir_y(10, _ang), 1, 1, _ang - 45, c_white, 1);
    draw_set_alpha(0.5 * (1 - _k)); draw_set_color(c_white);
    for (var a = -60; a <= 60; a += 12) draw_circle(obj_max.x + lengthdir_x(22, _dir + a), obj_max.y - 14 + lengthdir_y(22, _dir + a), 1.5, false);
    draw_set_alpha(1);
}
// подсказка, пока не ударила ни разу
if (hits == 0 && state != "idle" && state != "talk" && instance_exists(obj_max) && point_distance(x, y, obj_max.x, obj_max.y) < 50) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_color(c_black); draw_text(x + 1, y - 45, "[E] Мечом!");
    draw_set_color(make_color_rgb(255, 230, 140)); draw_text(x, y - 46, "[E] Мечом!");
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
draw_set_color(c_white);
