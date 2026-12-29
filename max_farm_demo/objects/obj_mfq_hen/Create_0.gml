// ===== ФЕРМА: КУРИЦА / ЦЫПЛЁНОК ВО ДВОРЕ (CREATE), b94 — только декор, без взаимодействия =====
// x, y — точка ног. kind 0 — курица (бродит по двору у курятника), 1 — цыплёнок part 0/1 (бежит за leader).
kind = 0; part = 0; leader = noone; face = 1;
st = "idle"; st_t = irandom_range(30, 120); tx = x; ty = y;
t = irandom(100); dip = 0; bob = 0;
