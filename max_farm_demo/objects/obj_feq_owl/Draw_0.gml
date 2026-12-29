// ===== ПРЕДЛЕСЬЕ: СОВА (DRAW), b96 — пень всегда на месте, сова сидит или летит (взмах — шаг 1 px) =====
draw_sprite(spr_feq_owl_stump, 0, home_x, home_y);
if (alpha <= 0 || st == "gone") exit;
var _bob = (st == "away" || st == "back" || st == "home") ? (((t div 4) mod 2) ? -1 : 1) : 0;
var _x = round(fx), _y = round(fy) + _bob;
if (face >= 0) draw_sprite_ext(spr_feq_owl_bird, 0, _x, _y, 1, 1, 0, c_white, alpha);
else draw_sprite_ext(spr_feq_owl_bird, 0, _x + 61, _y, -1, 1, 0, c_white, alpha);
