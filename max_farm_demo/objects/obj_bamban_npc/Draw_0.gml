// ===== МАДАМ БАМБАН (DRAW) — как у obj_joshua_npc, свой порядок жестов: ждёт, руки сложены, у щеки, приглашает к витрине =====
// Продавец: спрайты npc_spr_idle / npc_spr_talk 48x48, начало — низ по центру (x, y).
// Во время разговора (shop_state != 0) — позы разговора по кругу, иначе стоит лицом и иногда улыбается-моргает.
var _sh = sprite_get_height(npc_spr_idle);   // для подписи имени над головой
if (shop_state != 0) {
    draw_sprite(npc_spr_talk, [0, 1, 0, 2, 0, 3, 0][(current_time div 300) mod 7], x, y);
} else {
    draw_sprite(npc_spr_idle, ((current_time div 150) mod 24 == 0) ? 1 : 0, x, y);
}

// Имя
draw_set_font(fnt_dialog);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_color(make_color_rgb(40, 20, 10));
if (show_name) text_draw(x, y - _sh - 6, npc_name);

// Речевой пузырь
if (say_timer > 0) {
    var _msg = "Come back later!";
    var _mw  = string_width(_msg) + 16;
    var _mh  = string_height(_msg) + 10;
    var _mx  = x - _mw / 2;
    var _my  = y - _sh - 28 - _mh;
    draw_set_color(make_color_rgb(255, 250, 235));
    draw_roundrect_ext(_mx, _my, _mx + _mw, _my + _mh, 4, 4, false);
    draw_set_color(make_color_rgb(200, 160, 210));
    draw_roundrect_ext(_mx, _my, _mx + _mw, _my + _mh, 4, 4, true);
    draw_set_color(make_color_rgb(80, 40, 90));
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    text_draw_ext(x, _my + 5, _msg, -1, _mw - 10);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);
depth = -y;
