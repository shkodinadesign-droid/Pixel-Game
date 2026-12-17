// ===== ПУФ (DRAW GUI) — подсказка о погоне =====
if (note_t <= 0 || global.puf.stolen == "") exit;
var _info = storage_get_item_info(global.puf.stolen), _nm = (_info != undefined) ? _info.name : global.puf.stolen;
draw_set_font(fnt_dialog_ru_bold); draw_set_halign(fa_center); draw_set_valign(fa_top);
draw_set_alpha(min(1, note_t / 30));
draw_set_color(c_black); draw_text(481, 61, "Пуф утащил: " + _nm + "! Догони его!");
draw_set_color(make_color_rgb(255, 220, 120)); draw_text(480, 60, "Пуф утащил: " + _nm + "! Догони его!");
draw_set_alpha(1); draw_set_halign(fa_left); draw_set_color(c_white);
