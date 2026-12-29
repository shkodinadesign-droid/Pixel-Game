// ===== ГРИБНИЦА (DRAW) =====
var _st = global.hhp.bed_state;
var _f = (_st == "ready") ? 2 : ((_st == "growing") ? 1 : 0);
draw_sprite(spr_mycelium_bed, _f, x, y);
if (_st != "empty") {                                         // лёгкие искорки над грибницей
    var _n = (_st == "ready") ? 5 : 2;
    for (var i = 0; i < _n; i++) {
        var _ph = (t + i * 47) mod 120;
        var _a = sin(_ph / 120 * pi) * ((_st == "ready") ? 0.9 : 0.5);
        draw_set_alpha(_a); draw_set_color(make_color_rgb(150, 255, 230));
        draw_point(round(x - 14 + (i * 13) mod 28), round(y - 4 - _ph / 10));
    }
    draw_set_alpha(1); draw_set_color(c_white);
}
if (plant_fx > 0) {                                           // посадили / собрали — комочки земли разлетаются
    var _k = 1 - plant_fx / 60;
    draw_set_color(make_color_rgb(118, 88, 60));
    for (var i = 0; i < 6; i++) draw_point(round(x + lengthdir_x(4 + _k * 14, i * 60)), round(y - 4 + lengthdir_y(3 + _k * 8, i * 60) - sin(_k * pi) * 6));
    draw_set_color(c_white);
}
if (near && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint(_st == "ready" ? "[E] Собрать гриб" : (_st == "empty" ? "[E] Вырастить гриб" : "[E] Грибница"), x, y - 16, true);
