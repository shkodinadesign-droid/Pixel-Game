// ===== УЛИЧНЫЙ ДЖАСТИН У КОНЮШНИ (DRAW) — координаты и кадр задаёт obj_justin_stable =====
if (!instance_exists(owner) || !owner.here) exit;
var _x = round(owner.jx), _y = round(owner.jy);
depth = -_y - 1;                                   // при равной глубине рука поверх мордочки
if (owner.state == "pet") draw_sprite(spr_js_justin_pet, owner.jframe, _x, _y);
else draw_sprite(owner.jdir < 0 ? spr_js_justin_walk_left : spr_js_justin_walk_right, owner.jframe, _x, _y);
