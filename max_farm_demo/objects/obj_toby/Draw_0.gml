// ===== ТОБИ (DRAW) — спрайты spr_toby_* 56x56, рост 53 (v2, tools/characters/toby_v2.py), начало — низ по центру =====
if (state == "note") exit;                                   // уже ушёл — только мысль Макс в GUI
// Джастин (визит за кофе, «Геройские будни»): его спрайты 32x56, начало — левый верх -> ставим ногами в x,y
if (who == "justin") {
    var _js = spr_justin_idle_down, _jf = 0;
    if (state == "enter" || state == "leave") {
        if (move_v) _js = (vdir < 0) ? spr_justin_idle_walk_up_strip4 : spr_justin_walk_down;
        else        _js = (face < 0) ? spr_justin_idle_walk_left_strip4 : spr_justin_idle_walk_rightt_strip4;
        _jf = (current_time div (600 div sprite_get_number(_js))) mod sprite_get_number(_js);
    } else if (state == "wait" || state == "talk") {
        _js = spr_justin_idle_down; _jf = 0;   // у прилавка, лицом к Макс
    }
    draw_sprite(_js, _jf, x - 16, y - 55);
    exit;
}
var _spr = spr_toby_idle_down, _fr = ((current_time div 150) mod 24 == 0) ? 1 : 0;
if (state == "enter" || state == "leave") {
    if (move_v) {
        _spr = (vdir < 0) ? spr_toby_walk_up : spr_toby_walk_down;
        _fr  = (current_time div 150) mod 4;
    } else {
        _spr = (face < 0) ? spr_toby_walk_left : spr_toby_walk_right;
        _fr  = (current_time div 110) mod 8;
    }
} else if (state == "talk" && lines[dlg_i][0] == "Тоби:") {
    _spr = spr_toby_talk; _fr = [0, 1, 2, 1][(current_time div 300) mod 4];
}
draw_sprite(_spr, _fr, x, y);
