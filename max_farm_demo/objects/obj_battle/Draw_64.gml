// ===== ВСТРЕЧА (DRAW GUI) — фон, враг, рамка с текстом / уклонением, кнопки, здоровье =====
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
var _ink = make_color_rgb(240, 230, 255), _dim = make_color_rgb(150, 130, 180), _gold = make_color_rgb(255, 220, 120);
draw_set_alpha(fade);
// фон
if (spr_bg != -1) draw_sprite_stretched(spr_bg, 0, 0, 0, _gw, _gh);
else {
    draw_rectangle_color(0, 0, _gw, _gh, make_color_rgb(28, 14, 44), make_color_rgb(28, 14, 44), make_color_rgb(54, 26, 70), make_color_rgb(54, 26, 70), false);
    for (var i = 0; i < 40; i++) {                        // светлячки
        var _fx = (i * 137 + t * 0.2 * (1 + i mod 3)) mod _gw, _fy = (i * 89) mod 280 + sin(t / 40 + i) * 6;
        draw_set_color(i mod 2 ? make_color_rgb(200, 170, 255) : make_color_rgb(170, 240, 200));
        draw_set_alpha(fade * (0.3 + 0.3 * sin(t / 25 + i)));
        draw_rectangle(_fx, _fy, _fx + 1, _fy + 1, false);
    }
    draw_set_alpha(fade);
}
// враг
var _ex = _gw / 2 + ((shake > 0) ? irandom_range(-3, 3) : 0), _ey = 250;
var _ea = (end_kind == "fight" && state == "text") ? max(0, 1 - (string_length(msg) > 0 ? msg_shown / string_length(msg) : 1)) * fade : fade;
if (spr_calm != -1 && is_calm()) draw_sprite_ext(spr_calm, 0, _ex, _ey, 2, 2, 0, c_white, _ea);
else if (spr_battle != -1) draw_sprite_ext(spr_battle, (t div 10) mod sprite_get_number(spr_battle), _ex, _ey, 2, 2, 0, (hurt_t > 0) ? c_red : c_white, _ea);
else enemy_draw_placeholder(enemy_id, _ex, _ey, 5, t, 1, _ea);
if (hurt_t > 0 && spr_battle == -1) { draw_set_alpha(0.35 * fade); draw_set_color(c_red); draw_circle(_ex, _ey - 60, 60, false); draw_set_alpha(fade); }
if (dmg_t > 0) {
    draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(dmg_pop == "мимо" ? _dim : make_color_rgb(255, 120, 120));
    text_draw(_ex + 70, _ey - 110 - (50 - dmg_t) * 0.6, dmg_pop);
}
// имя, здоровье и спокойствие врага
draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_top); draw_set_color(is_calm() ? _gold : _ink);
text_draw(_gw / 2, 24, def.name + (is_calm() ? "  (спокоен)" : ""));
var _bw = 160, _bx = _gw / 2 - _bw / 2, _by = 52;
draw_set_color(make_color_rgb(60, 30, 50)); draw_rectangle(_bx, _by, _bx + _bw, _by + 8, false);
draw_set_color(make_color_rgb(230, 90, 110)); draw_rectangle(_bx, _by, _bx + _bw * hp / hp_max, _by + 8, false);
for (var i = 0; i < def.calm_need; i++) {                 // спокойствие — звёздочки
    var _cx = _gw / 2 + (i - (def.calm_need - 1) / 2) * 18, _cy = 74;
    draw_set_color(i < calm ? _gold : make_color_rgb(80, 60, 100));
    draw_triangle(_cx, _cy - 6, _cx - 6, _cy + 4, _cx + 6, _cy + 4, false); draw_triangle(_cx, _cy + 7, _cx - 6, _cy - 2, _cx + 6, _cy - 2, false);
}
// рамка
var _x1 = (state == "enemy") ? box_x1 : 120, _x2 = (state == "enemy") ? box_x2 : _gw - 120;
draw_set_color(make_color_rgb(20, 10, 30)); draw_rectangle(_x1, box_y1, _x2, box_y2, false);
draw_set_color(_ink); draw_rectangle(_x1, box_y1, _x2, box_y2, true); draw_rectangle(_x1 + 1, box_y1 + 1, _x2 - 1, box_y2 - 1, true);
draw_set_font(fnt_ui); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(_ink);
switch (state) {
    case "intro": case "text": case "menu":
        text_draw_ext(_x1 + 16, box_y1 + 12, string_copy(msg, 1, msg_shown), 20, _x2 - _x1 - 32);
        if (state != "menu" && msg_shown >= string_length(msg)) { draw_set_halign(fa_right); draw_set_color(_dim); text_draw(_x2 - 10, box_y2 - 22, "[E]"); }
        break;
    case "talk":
    case "bag":
        var _list = [];
        if (state == "talk") for (var i = 0; i < array_length(def.talks); i++) array_push(_list, def.talks[i].label);
        else {
            var _it = battle_bag_items();
            for (var i = 0; i < array_length(_it); i++) {
                var _inf = storage_get_item_info(_it[i]);
                array_push(_list, ((_inf != undefined) ? _inf.name : _it[i]) + " x" + string(inventory_get_amount(_it[i])) + "  (+" + string(food_heal(_it[i])) + ")");
            }
        }
        var _top = clamp(sub - 3, 0, max(0, array_length(_list) - 5));
        for (var i = _top; i < min(array_length(_list), _top + 5); i++) {
            draw_set_color(i == sub ? _gold : _ink);
            text_draw(_x1 + 36, box_y1 + 10 + (i - _top) * 21, _list[i]);
            if (i == sub) { draw_set_color(_gold); draw_triangle(_x1 + 18, box_y1 + 14 + (i - _top) * 21, _x1 + 18, box_y1 + 26 + (i - _top) * 21, _x1 + 27, box_y1 + 20 + (i - _top) * 21, false); }
        }
        draw_set_halign(fa_right); draw_set_color(_dim); text_draw(_x2 - 10, box_y2 - 22, "Esc - назад");
        break;
    case "sword":
        var _w = _x2 - _x1 - 80, _sx = _x1 + 40, _sy = (box_y1 + box_y2) / 2;
        draw_set_color(make_color_rgb(70, 40, 80)); draw_rectangle(_sx, _sy - 14, _sx + _w, _sy + 14, false);
        draw_set_color(make_color_rgb(120, 80, 60)); draw_rectangle(_sx + _w * 0.3, _sy - 14, _sx + _w * 0.7, _sy + 14, false);
        draw_set_color(make_color_rgb(200, 150, 70)); draw_rectangle(_sx + _w * 0.44, _sy - 14, _sx + _w * 0.56, _sy + 14, false);
        draw_set_color(c_white); draw_rectangle(_sx + _w * bar_x - 2, _sy - 20, _sx + _w * bar_x + 2, _sy + 20, false);
        draw_set_halign(fa_center); draw_set_color(_dim); text_draw((_x1 + _x2) / 2, box_y1 + 8, "Нажми E, когда полоска в середине");
        break;
    case "enemy":
        for (var i = 0; i < array_length(bullets); i++) {
            var _b = bullets[i];
            var _bs = spr_opt(_b.k == "feather" ? "spr_bullet_feather" : "spr_bullet_acorn");
            if (_bs != -1) draw_sprite(_bs, 0, _b.x, _b.y);
            else if (_b.k == "feather") { draw_set_color(def.col2); draw_ellipse(_b.x - 2, _b.y - 6, _b.x + 2, _b.y + 6, false); draw_set_color(def.col); draw_line(_b.x, _b.y - 6, _b.x, _b.y + 6); }
            else { draw_set_color(make_color_rgb(150, 100, 50)); draw_circle(_b.x, _b.y, 5, false); draw_set_color(make_color_rgb(90, 60, 30)); draw_rectangle(_b.x - 5, _b.y - 6, _b.x + 5, _b.y - 3, false); }
        }
        if (iframes <= 0 || (iframes div 4) mod 2 == 0) {     // искорка Макс
            if (spr_spark != -1) draw_sprite(spr_spark, (t div 6) mod sprite_get_number(spr_spark), sp_x, sp_y);
            else {
                draw_set_color(make_color_rgb(255, 230, 140)); draw_circle(sp_x, sp_y, 5, false);
                draw_set_color(c_white); draw_circle(sp_x, sp_y, 2.5, false);
                draw_set_alpha(0.3 * fade); draw_set_color(make_color_rgb(255, 220, 120)); draw_circle(sp_x, sp_y, 9 + sin(t / 6), false); draw_set_alpha(fade);
            }
        }
        break;
}
// кнопки
var _bw2 = 170, _gap = 22, _bx0 = _gw / 2 - (_bw2 * 4 + _gap * 3) / 2, _by2 = 448;
draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_middle);
for (var i = 0; i < 4; i++) {
    var _x = _bx0 + i * (_bw2 + _gap), _on = (state == "menu" && i == sel) || ((state == "talk" && i == 0) || (state == "sword" && i == 1) || (state == "bag" && i == 2));
    draw_set_color(_on ? make_color_rgb(90, 50, 110) : make_color_rgb(40, 20, 55)); draw_rectangle(_x, _by2, _x + _bw2, _by2 + 40, false);
    draw_set_color(_on ? _gold : _dim); draw_rectangle(_x, _by2, _x + _bw2, _by2 + 40, true);
    draw_set_color((i == 3 && is_calm()) ? _gold : (_on ? _gold : _ink));
    text_draw(_x + _bw2 / 2, _by2 + 20, menu[i]);
}
// здоровье Макс
draw_set_font(fnt_ui); draw_set_halign(fa_left); draw_set_valign(fa_middle); draw_set_color(_ink);
text_draw(_bx0, _by2 + 62, "Макс   " + max_hp_text());
if (instance_exists(obj_max)) {
    var _hx = _bx0 + 140, _hw = 200;
    draw_set_color(make_color_rgb(60, 30, 50)); draw_rectangle(_hx, _by2 + 56, _hx + _hw, _by2 + 68, false);
    draw_set_color(make_color_rgb(240, 200, 90)); draw_rectangle(_hx, _by2 + 56, _hx + _hw * clamp(obj_max.hp / obj_max.hp_max, 0, 1), _by2 + 68, false);
}
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_alpha(1); draw_set_color(c_white); draw_set_font(-1);
