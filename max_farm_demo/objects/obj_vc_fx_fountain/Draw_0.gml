// ===== ФОНТАН (DRAW) =====
var _fa = 1;                                                     // за фонтаном Макс — эффекты тоже прозрачнее
with (obj_vc_decor) if (instance_exists(fountain)) _fa = fountain.image_alpha;
// капли по струям: x — линейно, y — дуга вниз (как у нарисованной струи)
for (var j = 0; j < 2; j++) {
    var J = JETS[j];
    for (var k = 0; k < 9; k++) {
        var _p = frac((t / 60) + k / 9 + j * 0.08);
        var _x = FX + lerp(J[0], J[2], _p), _y = FY + J[1] - 5 * sin(_p * pi * 0.9) + 38 * _p * _p;
        draw_set_alpha(_fa * (0.55 + 0.45 * (k mod 2))); draw_set_color(k mod 2 ? c_white : make_color_rgb(170, 225, 250));
        draw_point(round(_x), round(_y));
        if (k mod 3 == 0) draw_rectangle(round(_x), round(_y), round(_x) + 1, round(_y) + 1, false);   // крупная капля
    }
    // круги от падающих капель
    var _r = (t + j * 23) mod 46;
    draw_set_alpha(_fa * (1 - _r / 46)); draw_set_color(c_white);
    draw_ellipse(FX + J[2] - 2 - _r / 7, FY + J[3] - 1 - _r / 16, FX + J[2] + 2 + _r / 7, FY + J[3] + 1 + _r / 16, true);
}
// блики на воде бассейна и верхней чаши — переливаются по кругу
for (var k = 0; k < 9; k++) {
    var _ang = t * 0.6 + k * 40, _rx = 30 + (k mod 3) * 4;
    var _x = FX + 51 + lengthdir_x(_rx, _ang), _y = FY + 59 + lengthdir_y(_rx * 0.22, _ang);
    draw_set_alpha(_fa * abs(sin((t + k * 19) / 22))); draw_set_color(c_white);
    draw_rectangle(round(_x), round(_y), round(_x) + 2, round(_y), false);
}
for (var k = 0; k < 3; k++) {
    var _x = FX + 44 + k * 6 + round(sin((t + k * 30) / 16) * 2), _y = FY + 36;
    draw_set_alpha(_fa * abs(sin((t + k * 23) / 18)) * 0.8); draw_point(_x, _y);
}
draw_set_alpha(1); draw_set_color(c_white);
