// ===== ПРЕДЛЕСЬЕ: СОВА НА ПНЕ (CREATE), b96 =====
// Создаётся obj_feq_decor вместо украшения spr_feq_owl. x, y — левый верх холста 61x60 (пень остаётся на месте).
// st: perch — сидит; away — улетает; gone — улетела; back — летит к Макс у выхода; talk — говорит; home — летит на пень.
home_x = x; home_y = y; home_depth = depth;
st = "perch"; t = 0; fx = x; fy = y; tx = x; ty = y; face = 1; talked = false; alpha = 1;
