// ===== КОТЕЛОК СОНИ (DRAW GUI) — фиолетовая версия окна готовки =====
var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
var _ink = make_color_rgb(62, 32, 78), _mid = make_color_rgb(120, 92, 140), _ok_c = make_color_rgb(70, 130, 80);

draw_set_alpha(0.55); draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_sprite(spr_cauldron_bg, 0, panel_x, panel_y);

ui_font_fit("Котелок Сони", 150);
draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(_ink);
text_draw(title_x, title_y, "Котелок Сони");
draw_set_halign(fa_right); draw_set_color(_mid);
text_draw(close_rx, close_cy, "[E] закрыть");

var _icon = function(_item_id, _cx, _cy, _a) {
    var _s = ingredient_icon(_item_id);
    if (_s == -1) return;
    var _sw = sprite_get_width(_s), _sh = sprite_get_height(_s), _sc = (max(_sw, _sh) <= 40) ? 1 : 36 / max(_sw, _sh);
    draw_sprite_ext(_s, 0, round(_cx - _sw * _sc / 2) + sprite_get_xoffset(_s) * _sc, round(_cy - _sh * _sc / 2) + sprite_get_yoffset(_s) * _sc, _sc, _sc, 0, c_white, _a);
};

if (array_length(recipes) == 0) {
    draw_set_halign(fa_center); draw_set_color(_mid); draw_set_font(fnt_ui);
    text_draw(panel_x + 430, panel_y + 200, "Нужен какой-нибудь рецепт.");
    draw_sprite(spr_cauldron_big, 0, round(frame_cx - 68), pot_y);
    draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_font(-1); draw_set_color(c_white);
    exit;
}
var _r = recipes[selected_recipe], _cnt = array_length(_r.ingredients);
var _all_in = (_cnt > 0);
for (var i = 0; i < _cnt; i++) if (!array_contains(pot_items, _r.ingredients[i].item)) _all_in = false;
var _stage = brew_done ? 4 : ((brew_anim > 0) ? 3 : (_all_in ? 2 : 1));

// ===== ЛЕВАЯ РАМКА — КОТЕЛОК =====
var _tick = current_time div 16, _ay = 0;
if (_stage >= 2) {                                        // свечение варева
    var _ga = (_stage == 3) ? 0.28 + 0.14 * sin(current_time / 110) : 0.14;
    draw_set_alpha(_ga); draw_set_color(make_color_rgb(210, 120, 240));
    draw_ellipse(frame_cx - 86, mouth_y - 70, frame_cx + 86, mouth_y + 60, false);
    draw_set_alpha(1);
}
if (_stage == 3) _ay = ((_tick div 6) mod 2 == 0) ? 0 : -1;      // котелок «кипит»
if (_stage == 2) _ay = ((_tick div 20) mod 2 == 0) ? 0 : -1;
draw_sprite((_stage >= 2) ? spr_cauldron_big_lit : spr_cauldron_big, 0, round(frame_cx - 68), pot_y + _ay);
for (var i = 0; i < array_length(bubbles); i++) {
    var _b = bubbles[i];
    draw_set_alpha(clamp(_b.life / 25, 0, 1));
    draw_set_color((_stage >= 2) ? make_color_rgb(240, 180, 250) : make_color_rgb(170, 120, 180));
    draw_circle(round(_b.x + sin((_b.y + i * 7) / 9) * 2), round(_b.y), _b.r, true);
}
draw_set_alpha(1);
// стадии точками внизу рамки
for (var i = 1; i <= 4; i++) {
    var _dx = frame_cx + (i - 2.5) * 16, _dy = frame_y1 - 14;
    draw_set_color(make_color_rgb(110, 70, 130)); draw_circle(_dx, _dy, 5, false);
    draw_set_color((i == _stage) ? make_color_rgb(200, 120, 230) : make_color_rgb(240, 230, 248)); draw_circle(_dx, _dy, 4, false);
}
// полёт и всплески
for (var i = 0; i < array_length(fly_anims); i++) {
    var _fa = fly_anims[i];
    _icon(_fa.item_id, lerp(_fa.sx, mouth_x, _fa.t), lerp(_fa.sy, mouth_y, _fa.t) - sin(_fa.t * pi) * 45, 1);
}
for (var i = 0; i < array_length(splash_anims); i++) {
    var _sa = splash_anims[i];
    draw_set_alpha((1 - _sa.t) * 0.7); draw_set_color(make_color_rgb(230, 160, 245));
    draw_ellipse(_sa.x - lerp(6, 46, _sa.t), _sa.y - lerp(2, 12, _sa.t), _sa.x + lerp(6, 46, _sa.t), _sa.y + lerp(2, 12, _sa.t), true);
    draw_set_alpha(1);
}
// «Готово!» — снадобье над котелком
if (brew_done) {
    var _s = _r.icon, _bob = ((_tick div 12) mod 2 == 0) ? 0 : -2;
    if (sprite_exists(_s)) draw_sprite_ext(_s, 0, round(frame_cx - 32), frame_y0 + 52 + _bob, 2, 2, 0, c_white, 1);
    draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(_ok_c); text_draw(frame_cx, frame_y0 + 18, "Готово!");
    draw_set_font(fnt_ui); draw_set_color(_ink); text_draw(frame_cx, frame_y0 + 38, "+ " + _r.name);
}

// ===== ПРАВАЯ КОЛОНКА — РЕЦЕПТ =====
var _can_nav = array_length(recipes) > 1 && brew_anim == 0 && !brew_done;
draw_sprite_ext(spr_cauldron_btn_left,  0, nav_l_x, nav_y, 1, 1, 0, c_white, _can_nav ? 1 : 0.5);
draw_sprite_ext(spr_cauldron_btn_right, 0, nav_r_x, nav_y, 1, 1, 0, c_white, _can_nav ? 1 : 0.5);
draw_sprite(spr_cauldron_name_plaque, 0, name_x, nav_y);
ui_font_fit(_r.name, 200);
draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(_ink);
text_draw(name_x + sprite_get_width(spr_cauldron_name_plaque) / 2, nav_y + nav_h / 2, _r.name);

for (var i = 0; i < _cnt; i++) {
    var _ing = _r.ingredients[i], _in = array_contains(pot_items, _ing.item), _cy2 = check_y + i * check_dy;
    draw_sprite(_in ? spr_cook_check_green : spr_cook_check_red, 0, check_x, _cy2);
    var _info = storage_get_item_info(_ing.item), _nm = (_info != undefined) ? _info.name : _ing.item;
    draw_set_halign(fa_left); draw_set_color(_in ? _ok_c : _ink);
    ui_font_fit(_nm + " x" + string(_ing.amount), 250);
    text_draw(check_tx, _cy2 + 9, _nm + " x" + string(_ing.amount));
}
// что делает снадобье — под чек-листом
draw_set_font(fnt_ui); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(_mid);
text_draw_ext(check_x, check_y + _cnt * check_dy + 6, _r.desc, -1, 300);

for (var i = 0; i < _cnt; i++) {
    var _cx = cells_x + (i mod cells_cols) * cell_step_x, _cy = cell_area_y + (i div cells_cols) * cell_step_y;
    var _id = _r.ingredients[i].item, _need = _r.ingredients[i].amount, _have = inventory_get_amount(_id);
    var _in = array_contains(pot_items, _id), _fly = false;
    for (var j = 0; j < array_length(fly_anims); j++) if (fly_anims[j].item_id == _id) _fly = true;
    var _can = (!_in && !_fly && _have >= _need);
    var _oy = (hover_cell == i && _can) ? -3 : 0, _a = (_in || _fly) ? 0.4 : 1;
    draw_sprite_ext(spr_cauldron_cell, 0, _cx, _cy + _oy, 1, 1, 0, c_white, _a);
    _icon(_id, _cx + cell_w / 2, _cy + cell_h / 2 + 2 + _oy, _a);
    draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_right); draw_set_valign(fa_top);
    draw_set_color(_have >= _need ? _ok_c : make_color_rgb(190, 50, 40));
    text_draw(_cx + cell_w - 6, _cy + 3 + _oy, string(_have));
    if (_in) draw_sprite(spr_cook_check_green, 0, _cx + 4, _cy + 4 + _oy);
    var _info2 = storage_get_item_info(_id), _cn = (_info2 != undefined) ? _info2.name : _id;
    draw_set_halign(fa_center); draw_set_color(_ink);
    ui_font_fit(_cn, cell_step_x - 8);
    text_draw(_cx + cell_w / 2, _cy + cell_h + 2, _cn);
}
// подсказка, где взять недостающее
var _missing = false;
for (var i = 0; i < _cnt; i++) if (!array_contains(pot_items, _r.ingredients[i].item) && inventory_get_amount(_r.ingredients[i].item) < _r.ingredients[i].amount) _missing = true;
if (_missing && !brew_done && brew_anim == 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(_mid);
    text_draw(panel_x + 430, panel_y + 430, "Не хватает - загляни к доктору.");
}

// кнопка «Варить»
if (_all_in && !brew_done) {
    var _hov = (mx >= btn_x && mx < btn_x + btn_w && my >= btn_y && my < btn_y + btn_h), _brewing = (brew_anim > 0);
    draw_sprite(spr_cauldron_btn, 0, btn_x, btn_y);
    if (_hov || _brewing) { draw_set_alpha(0.3); draw_set_color(c_white); draw_roundrect_ext(btn_x + 4, btn_y + 4, btn_x + btn_w - 4, btn_y + btn_h - 4, 4, 4, false); draw_set_alpha(1); }
    draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_middle); draw_set_color(_ink);
    text_draw(btn_x + btn_w / 2, btn_y + btn_h / 2, _brewing ? "Варится..." : "Варить");
}
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_font(-1); draw_set_color(c_white); draw_set_alpha(1);
