// ===== ПУФ (DRAW) — спрайт или временная фигурка; краденая еда над головой; взмах меча =====
var _shake = (hit_t > 0) ? irandom_range(-2, 2) : 0, _pant = (state == "flee" && tired > 0) ? sin(tt / 3) * 1 : 0;
if (spr_walk != -1) draw_sprite_ext(spr_walk, (tt div ((state == "flee" && tired == 0) ? 4 : 8)) mod sprite_get_number(spr_walk), x + _shake, y + _pant, face, 1, 0, (hit_t > 0) ? c_red : c_white, leave_a);
else enemy_draw_placeholder("pufik", x + _shake, y + _pant, 1, tt, face, leave_a);
// краденая еда
if ((state == "flee" || state == "hit") && global.puf.stolen != "") {
    var _info = storage_get_item_info(global.puf.stolen);
    if (_info != undefined && variable_struct_exists(_info, "icon") && _info.icon != -1 && sprite_exists(_info.icon))
        draw_sprite_stretched(_info.icon, 0, x - 8, y - 40 + sin(tt / 6) * 2, 16, 16);
}
// устал — капельки пота; рядом — подсказка
if (state == "flee" && tired > 0) { draw_set_color(make_color_rgb(150, 200, 255)); draw_circle(x + 10 * face, y - 26 - (tt mod 20) / 4, 1.5, false); }
if (state == "flee" && instance_exists(obj_max) && point_distance(x, y, obj_max.x, obj_max.y) < 38) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_color(c_black); draw_text(x + 1, y - 43, "[E] Мечом!");
    draw_set_color(make_color_rgb(255, 230, 140)); draw_text(x, y - 44, "[E] Мечом!");
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
// взмах меча у Макс — дугой в сторону Пуфа
if (swing_t > 0 && instance_exists(obj_max)) {
    var _dir = point_direction(obj_max.x, obj_max.y - 14, x, y - 10), _k = 1 - swing_t / 14;
    var _ang = _dir + 70 - 140 * _k;
    draw_sprite_ext(spr_item_hero_sword, 0, obj_max.x + lengthdir_x(10, _ang), obj_max.y - 14 + lengthdir_y(10, _ang), 1, 1, _ang - 45, c_white, 1);
    draw_set_alpha(0.5 * (1 - _k)); draw_set_color(c_white);
    for (var a = -60; a <= 60; a += 12) draw_circle(obj_max.x + lengthdir_x(22, _dir + a), obj_max.y - 14 + lengthdir_y(22, _dir + a), 1.5, false);
    draw_set_alpha(1);
}
draw_set_color(c_white);
