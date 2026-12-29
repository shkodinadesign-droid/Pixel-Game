// ===== АНАЛИЗАТОР ТРАВ (DRAW) =====
draw_self();
if (!in_range) exit;
var _c = draw_get_color(), _h = draw_get_halign(), _v = draw_get_valign();
draw_set_font(fnt_ui);   // шрифт проекта с кириллицей
var _s = ["[E] Проверить образец", "Анализ...", "[E] Забрать подсказку", "Подорожник, спирт и воск.\nРецепт бальзама есть у Леона.\n[E] Закрыть"];
var _txt = _s[phase], _w = string_width(_txt)+20, _height=string_height(_txt)+14;
var _cx = clamp(x+32, _w/2+8, room_width-_w/2-8);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(37,54,51));
draw_rectangle(_cx-_w/2,y-10-_height,_cx+_w/2,y-10,false);
draw_set_color(c_white);
draw_text(_cx,y-10-_height/2,_txt);
draw_set_color(_c);
draw_set_halign(_h);
draw_set_valign(_v);
