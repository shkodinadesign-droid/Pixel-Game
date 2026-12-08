// ===== КОТЕЛОК СОНИ (DRAW GUI) =====
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
var _ink = make_color_rgb(70, 40, 15), _mid = make_color_rgb(130, 100, 70);
draw_set_alpha(0.55); draw_set_color(c_black); draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
ui_plate(px, py, px + pw, py + ph);
draw_set_alpha(1);
var _clh = (_mx >= close_x && _mx < close_x + 30 && _my >= close_y && _my < close_y + 30);
draw_sprite(_clh ? spr_ui_close_hover : spr_ui_close_normal, 0, close_x, close_y);

draw_set_font(fnt_dialog); draw_set_halign(fa_center); draw_set_valign(fa_top); draw_set_color(_ink);
text_draw(px + pw / 2, py + 16, "Котелок Сони");

// --- котелок слева: свечение, варево, пузырьки (рисуется кодом) ---
var _cx = px + 130, _cy = py + ph - 90;
var _glow = (brew_t >= 0) ? 0.35 + 0.25 * sin(current_time / 90) : 0.12;
gpu_set_blendmode(bm_add);
draw_set_alpha(_glow); draw_set_color(make_color_rgb(120, 220, 140)); draw_circle(_cx, _cy - 20, 70, false);
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(make_color_rgb(40, 32, 36)); draw_ellipse(_cx - 62, _cy - 30, _cx + 62, _cy + 50, false);     // чугун
draw_set_color(make_color_rgb(70, 60, 66)); draw_ellipse(_cx - 56, _cy - 24, _cx + 56, _cy + 40, false);
draw_set_color((brew_t >= 0) ? make_color_rgb(120, 210, 120) : make_color_rgb(70, 130, 90));
draw_ellipse(_cx - 52, _cy - 16, _cx + 52, _cy + 4, false);                                            // варево
draw_set_color(make_color_rgb(30, 24, 28)); draw_ellipse(_cx - 66, _cy - 22, _cx + 66, _cy - 6, true);  // край
for (var i = 0; i < array_length(bubbles); i++) {
    var _b = bubbles[i];
    draw_set_alpha(clamp(_b.life / 30, 0, 1));
    draw_set_color(make_color_rgb(200, 255, 200)); draw_circle(_b.x, _b.y, _b.r, true);
}
draw_set_alpha(1);

// --- рецепты и ингредиенты справа ---
draw_set_font(fnt_ui); draw_set_halign(fa_left); draw_set_valign(fa_middle);
if (array_length(recipes) == 0) {
    draw_set_color(_mid); text_draw(px + 240, py + 90, "Нужен какой-нибудь рецепт.");
} else {
    for (var i = 0; i < array_length(recipes); i++) {
        var _r = recipes[i], _ry = py + 70 + i * 44;
        draw_sprite(i == sel ? spr_ui_inventory_slot_selected : spr_ui_inventory_slot_item, 0, px + 236, _ry - 5);
        draw_sprite(_r.icon, 0, px + 244, _ry + 3);
        draw_set_color(_ink); text_draw(px + 296, _ry + 18, _r.name);
    }
    var _rs = recipes[sel], _iy = py + 70 + array_length(recipes) * 44 + 12;
    draw_set_color(_mid); text_draw_ext(px + 240, _iy, _rs.desc, -1, 320);
    _iy += 34;
    for (var k = 0; k < array_length(_rs.needs); k++) {
        var _n = _rs.needs[k], _have = inventory_get_amount(_n[0]), _info = storage_get_item_info(_n[0]);
        var _sp = (is_struct(_info) && variable_struct_exists(_info, "icon")) ? _info.icon : -1;
        if (sprite_exists(_sp)) draw_sprite_ext(_sp, 0, px + 240, _iy + k * 30 - 12, 0.75, 0.75, 0, c_white, 1);
        draw_set_color(_have >= _n[1] ? _ink : make_color_rgb(180, 60, 60));
        text_draw(px + 270, _iy + k * 30, (is_struct(_info) ? _info.name : _n[0]) + "   " + string(_have) + " / " + string(_n[1]));
    }
    var _ok = potion_can_brew(_rs) && brew_t < 0;
    var _bh = (_mx >= btn_x && _mx < btn_x + btn_w && _my >= btn_y && _my < btn_y + btn_h);
    draw_sprite_stretched_ext(_ok ? spr_ui_recipe_category_active : spr_ui_recipe_category_inactive, 0, btn_x, btn_y, btn_w, btn_h, c_white, (_ok && _bh) ? 0.85 : 1);
    draw_set_halign(fa_center);
    draw_set_color(_ok ? make_color_rgb(60, 35, 10) : make_color_rgb(150, 120, 90));
    text_draw(btn_x + btn_w / 2, btn_y + btn_h / 2, (brew_t >= 0) ? "Варится..." : "Сварить");
}
draw_set_halign(fa_center); draw_set_color(_mid);
if (msg_t > 0) text_draw(px + pw / 2, py + ph - 14, msg);
else           text_draw(px + pw / 2, py + ph - 14, "[E] закрыть");
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white); draw_set_font(-1);
