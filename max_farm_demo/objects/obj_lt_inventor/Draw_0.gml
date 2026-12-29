// ===== ИЗОБРЕТАТЕЛЬ (DRAW) — как у родителя + показательная поливалка рядом, брызгает (иногда — ему на ботинок) =====
if (room == rm_inventor_workshop) exit;   // b85: в мастерской его рисует анимация сборки за столом (obj_ws_room)
event_inherited();
var _sx = x + 30, _sy = y + 2;
draw_sprite(spr_sprinkler, 0, _sx, _sy);
for (var k = 0; k < 8; k++) {
    var _ph  = ((current_time / 9) + k * 41) mod 50;
    var _ang = (current_time / 5) + k * 45;
    var _px  = _sx + lengthdir_x(_ph * 0.8, _ang);
    var _py  = _sy - 22 + lengthdir_y(_ph * 0.45, _ang) - sin(_ph / 50 * pi) * 10 + _ph * 0.3;
    draw_set_alpha(1 - _ph / 50);
    draw_set_color((k mod 2) ? make_color_rgb(120, 180, 235) : make_color_rgb(190, 225, 250));
    draw_rectangle(_px, _py, _px + 1, _py + 1, false);
}
draw_set_alpha(1); draw_set_color(c_white);
