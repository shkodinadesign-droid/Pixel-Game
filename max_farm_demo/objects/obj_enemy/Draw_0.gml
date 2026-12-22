// ===== ВРАГ (DRAW) — спрайт, если уже нарисован, иначе временная фигурка =====
// Шиш — кадры Shish_Green (spr_shish_*, tools/characters/shish_green_v1.py): 4 стороны, появление, подготовка, рывок,
// оглушение, исчезновение. Пуфик пока — спрайт spr_enemy_pufik_walk или временная фигурка.
var _shish = (enemy_id == "shish");
if (_shish && field && state == "dead") {                       // исчезает облачком (vanish 12 к/с), потом надпись о добыче
    if (dead_t < 20) draw_sprite_ext(spr_shish_vanish, dead_t div 5, x, y, sc, sc, 0, c_white, 1);
    var _ta = clamp((150 - dead_t) / 40, 0, 1);
    draw_set_alpha(_ta); draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    var _ly = y - 34 - min(dead_t, 60) * 0.3;
    draw_set_color(c_black); draw_text(x + 1, _ly + 1, loot_txt);
    draw_set_color(make_color_rgb(255, 225, 120)); draw_text(x, _ly, loot_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
    exit;
}
if (_shish && !emerged) {                                       // вылезает из земли (emerge 10 к/с, земля в кадрах)
    if (emerge_t <= 0) exit;
    draw_sprite_ext(spr_shish_emerge, min(3, emerge_t div 7), x, y, sc, sc, 0, c_white, 1);
    exit;
}
if (field && state == "dead") {                                 // облачко и надпись о добыче
    for (var i = 0; i < array_length(puffs); i++) { var _p = puffs[i];
        draw_set_alpha(min(1, _p.life / 30) * 0.8); draw_set_color(make_color_rgb(230, 240, 220)); draw_circle(_p.x, _p.y, _p.r, false); }
    var _ta = clamp((150 - dead_t) / 40, 0, 1);
    draw_set_alpha(_ta); draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    var _ly = y - 30 - min(dead_t, 60) * 0.3;
    draw_set_color(c_black); draw_text(x + 1, _ly + 1, loot_txt);
    draw_set_color(make_color_rgb(255, 225, 120)); draw_text(x, _ly, loot_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
    exit;
}
if (!emerged) {                                                 // ещё в земле / выскакивает
    if (emerge_t <= 0) exit;
    var _k = emerge_t / 30;
    draw_set_color(make_color_rgb(92, 64, 44));
    for (var i = 0; i < 6; i++) { var _ea = i * 60 + emerge_t * 4, _er = 4 + _k * 10;
        draw_set_alpha(1 - _k); draw_circle(x + lengthdir_x(_er, _ea), y - 2 + lengthdir_y(_er * 0.5, _ea) - sin(_k * pi) * 6, 2.5, false); }
    draw_set_alpha(1);
    if (spr_walk != -1) draw_sprite_ext(spr_walk, 0, x, y + (1 - _k) * 10, face * sc, _k * sc, 0, c_white, _k);
    else enemy_draw_placeholder(enemy_id, x, y + (1 - _k) * 10, sc, tt, face, _k);
    draw_set_color(c_white);
    exit;
}
var _sx = (field && state == "tell") ? irandom_range(-1, 1) : 0;
var _vis = !(field && flash_t > 0 && flash_t mod 4 < 2);
if (_shish) {
    // сторона: 4 направления по look_a (рывок — только влево/вправо, по горизонтали рывка)
    var _la = (state == "chase" || state == "wander") ? look_a : (instance_exists(obj_max) ? point_direction(x, y, max_fx(), max_fy()) : 270);
    var _spr = spr_shish_walk_down, _img = 0;
    if (_la >= 45 && _la < 135) _spr = spr_shish_walk_up;
    else if (_la >= 135 && _la < 225) _spr = spr_shish_walk_left;
    else if (_la >= 225 && _la < 315) _spr = spr_shish_walk_down;
    else _spr = spr_shish_walk_right;
    if (moving) _img = (tt div 8) mod 4;                        // ходьба 8 к/с; стоит — кадр 0
    _sx = 0;
    if (field) switch (state) {
        case "tell":                                            // подготовка: 0,1,2,1,2,3 за полсекунды + дрожь ±1 px
            var _seq = [0, 1, 2, 1, 2, 3];
            _spr = spr_shish_windup; _img = _seq[clamp((SHISH_TELL - tell_t) div 5, 0, 5)];
            _sx = ((tt mod 4) < 2) ? -1 : 1; break;
        case "dash":
            _spr = (lengthdir_x(1, dash_a) < 0) ? spr_shish_dash_left : spr_shish_dash_right;
            _img = (tt div 4) mod 4; break;
        case "hurt":                                            // оглушение 8 к/с, потом стойка
            _spr = spr_shish_stunned; _img = min(3, (22 - stun_t) div 6); break;
    }
    if (_vis) draw_sprite_ext(_spr, _img, x + _sx, y, sc, sc, 0, (field && flash_t > 0) ? c_red : c_white, 1);
} else if (_vis) {
    if (spr_walk != -1) draw_sprite_ext(spr_walk, (tt div ((field && state == "dash") ? 3 : 8)) mod sprite_get_number(spr_walk), x + _sx, y, face * sc, sc, 0, (field && flash_t > 0) ? c_red : c_white, 1);
    else enemy_draw_placeholder(enemy_id, x + _sx, y, sc, tt, face);
}
if (!field) exit;
if (hp < hp_max) {                                              // полоска сил над головой
    var _w = 20, _k = max(0, hp / hp_max);
    draw_set_color(c_black); draw_rectangle(x - _w / 2 - 1, y - 37, x + _w / 2 + 1, y - 34, false);
    draw_set_color(make_color_rgb(120, 220, 110)); draw_rectangle(x - _w / 2, y - 36, x - _w / 2 + _w * _k, y - 35, false);
}
if (pop_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    var _excl = (pop_txt == "!"), _px = (_excl || !instance_exists(obj_max)) ? x : max_fx();
    var _py = (_excl ? y - 40 : max_fy() - 58) - (45 - pop_t) * 0.3;
    draw_set_color(c_black); draw_text(_px + 1, _py + 1, pop_txt);
    draw_set_color(pop_col); draw_text(_px, _py, pop_txt);
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
if (hp == hp_max && (state == "chase" || state == "tell") && instance_exists(obj_max) && point_distance(x, y, max_fx(), max_fy()) < 50) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_color(c_black); draw_text(x + 1, y - 41, "[E] Удар мечом");
    draw_set_color(make_color_rgb(255, 230, 140)); draw_text(x, y - 42, "[E] Удар мечом");
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
draw_set_color(c_white);
