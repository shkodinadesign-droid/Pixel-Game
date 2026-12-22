// ===== ПУФ (DRAW) — кадры Puf_Chase (spr_puf_*); подсказка «поймать» =====
// Булочка нарисована в кадрах как знак еды; украдена и вернётся настоящая еда (global.puf.stolen).
var _spr = spr_puf_wave_escape, _img = (tt div 40) mod 2;     // до кражи: машет и болтает (кадры без булочки)
switch (state) {
    case "steal":  _spr = spr_puf_steal;  _img = min(3, anim_t div 9); break;
    case "talk2":  _spr = spr_puf_steal;  _img = 3; break;
    case "flee":
        if (tired > 0)    { _spr = spr_puf_breath;   _img = 2 + (tt div 12) mod 2; }   // запыхался — тут и ловить
        else if (moving)  { _spr = spr_puf_run_down; _img = (tt div 6) mod 4; }
        else              { _spr = spr_puf_breath;   _img = (tt div 12) mod 2; }       // Макс отстала — ждёт, дразнится
        break;
    case "hit":    _spr = spr_puf_scared; _img = min(3, (36 - hit_t) div 9); break;
    case "return": _spr = spr_puf_return; _img = min(3, anim_t div 10); break;
    case "talk3":  _spr = spr_puf_return; _img = 3; break;
    case "wave":   _img = min(3, anim_t div 9); break;
    case "leave":  _img = 3; break;
}
var _shake = (state == "hit" && hit_t > 24) ? irandom_range(-1, 1) : 0;
draw_set_alpha(0.25 * leave_a); draw_set_color(c_black); draw_ellipse(x - 10, y - 3, x + 10, y + 2, false); draw_set_alpha(1);
draw_sprite_ext(_spr, _img, x + _shake, y, 1, 1, 0, c_white, leave_a);
if (state == "flee" && instance_exists(obj_max) && point_distance(x, y, max_fx(), max_fy()) < PUF_CATCH_R) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_color(c_black); draw_text(x + 1, y - 37, "[E] Поймать Пуфа");
    draw_set_color(make_color_rgb(255, 230, 140)); draw_text(x, y - 38, "[E] Поймать Пуфа");
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}
draw_set_color(c_white);
