// ===== MEGGI DIARY DIALOG DRAW GUI =====

gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);

// фон окна
scr_dialog_draw_bg(win_x, win_y, win_w, win_h);

// имя — жирным, в бирке
scr_dialog_draw_speaker(win_x, win_y, win_w, win_h, line1_bold);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

var tx = scr_dialog_text_x(win_x, win_w);
var ty = scr_dialog_body_top(win_x, win_y, win_w, win_h);

// основной текст
draw_set_font(fnt_ui);
draw_set_color(c_black);
draw_text(tx, ty, line2); ty += line_h;
draw_text(tx, ty, line3); ty += line_h;
draw_text(tx, ty, line4); ty += line_h;
draw_text(tx, ty, line5);

// кнопка
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var hover = (mx >= btn_x1 && mx <= btn_x2 && my >= btn_y1 && my <= btn_y2);

scr_dialog_draw_button(btn_x1, btn_y1, btn_x2, btn_y2, "Спасибо!", hover);

draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
