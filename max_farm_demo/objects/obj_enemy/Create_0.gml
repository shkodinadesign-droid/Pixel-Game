// ===== ВРАГ В ЛЕСУ МАГИИ (CREATE) — бродит у своего места; Макс подошла — встреча (battle_start, scr_battle) =====
// Наследники задают enemy_id до event_inherited(): obj_enemy_pufik ("pufik"), obj_enemy_shish ("shish").
if (!variable_instance_exists(id, "enemy_id")) enemy_id = "pufik";
home_x = x; home_y = y;
battle_init();
if (battle_is_cleared(id)) { instance_destroy(); exit; }    // сегодня уже встречались
tx = x; ty = y; wait = irandom_range(30, 120); spd = 0.45; face = 1; tt = irandom(100);
spr_walk = spr_opt("spr_enemy_" + enemy_id + "_walk");
depth = -y;
