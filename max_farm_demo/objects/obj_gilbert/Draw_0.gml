// ===== ГИЛБЕРТ (DRAW) =====
if (state == "idle" && !puf_done()) exit;                    // пока Пуф не пойман — на тропе только Пуф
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
// спрайты — прямыми ссылками: в сборку не попадают ресурсы, найденные только по имени (asset_get_index)
var _spr = spr_gilbert_down;
switch (dir) { case "left": _spr = spr_gilbert_left; break; case "right": _spr = spr_gilbert_right; break; case "up": _spr = spr_gilbert_up; break; }
var _img = (moving || state == "jump") ? (tt div 6) mod 4 : 0;
var _sx = (state == "wind") ? irandom_range(-1, 1) : 0;
var _ys = (state == "wind") ? 0.85 : 1;                        // приседает
if (state == "wind" || state == "jump") {                      // метка: сюда он приземлится
    var _p = 0.35 + 0.2 * sin(tt / 3);
    draw_set_alpha(_p); draw_set_color(make_color_rgb(255, 120, 90)); draw_ellipse(jx1 - 13, jy1 - 5, jx1 + 13, jy1 + 4, true);
    draw_set_alpha(_p * 0.4); draw_ellipse(jx1 - 11, jy1 - 4, jx1 + 11, jy1 + 3, false); draw_set_alpha(1);
}
draw_set_alpha(0.3); draw_set_color(c_black); draw_ellipse(x - 10 + jz / 6, y - 3, x + 10 - jz / 6, y + 2, false); draw_set_alpha(1);
draw_sprite_ext(_spr, _img, x + _sx, y - jz, 1, _ys, 0, (flash_t > 0 && flash_t mod 4 < 2) ? c_red : c_white, 1);
if (hp < hp_max) {                                             // полоска сил над головой
    var _w = 24, _k = max(0, hp / hp_max);
    draw_set_color(c_black); draw_rectangle(x - _w / 2 - 1, y - 49 - jz, x + _w / 2 + 1, y - 46 - jz, false);
    draw_set_color(make_color_rgb(120, 220, 110)); draw_rectangle(x - _w / 2, y - 48 - jz, x - _w / 2 + _w * _k, y - 47 - jz, false);
}
if (state == "rest") {                                         // кружится голова
    for (var k = 0; k < 3; k++) { var _a = tt * 6 + k * 120; draw_set_color(make_color_rgb(255, 230, 120)); draw_circle(x + lengthdir_x(8, _a), y - 42 + lengthdir_y(3, _a), 1.5, false); }
}
if (pop_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    var _px = (pop_txt == "!") ? x : max_fx(), _py = ((pop_txt == "!") ? y - 42 : max_fy() - 58) - (45 - pop_t) * 0.3;
    draw_set_color(c_black); draw_text(_px + 1, _py + 1, pop_txt);
    draw_set_color(pop_txt == "!" ? make_color_rgb(255, 230, 120) : make_color_rgb(255, 110, 110)); draw_text(_px, _py, pop_txt);
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
// подсказка, пока не ударила ни разу
if (hp == hp_max && state != "idle" && state != "talk" && instance_exists(obj_max) && point_distance(x, y, max_fx(), max_fy()) < 50) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_color(c_black); draw_text(x + 1, y - 45, "[E] Удар мечом");
    draw_set_color(make_color_rgb(255, 230, 140)); draw_text(x, y - 46, "[E] Удар мечом");
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
draw_set_color(c_white);
