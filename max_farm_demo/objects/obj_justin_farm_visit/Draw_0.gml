// ===== ДЖАСТИН НА ФЕРМЕ (DRAW) — спрайты 32x56, начало — левый верх =====
var _spr = spr_justin_idle_down, _fr = 0;
var _f = (look != "") ? look : face;
if (moving) {
    switch (_f) {
        case "left":  _spr = spr_justin_idle_walk_left_strip4;   break;
        case "right": _spr = spr_justin_idle_walk_rightt_strip4; break;
        case "up":    _spr = spr_justin_idle_walk_up_strip4;     break;
        default:      _spr = spr_justin_walk_down;
    }
    var _n = sprite_get_number(_spr);
    _fr = (current_time div (600 div _n)) mod _n;   // цикл шага 0.6 с: 4 кадра по 150 мс, 8 кадров по 75 мс
} else {
    // стоит: своя стойка в каждую сторону (v2)
    switch (_f) {
        case "left":  _spr = spr_justin_idle_left;  break;
        case "right": _spr = spr_justin_idle_right; break;
        case "up":    _spr = spr_justin_idle_up;    break;
        default:      _spr = spr_justin_idle_down;
    }
}
draw_sprite(_spr, _fr, x, y);
