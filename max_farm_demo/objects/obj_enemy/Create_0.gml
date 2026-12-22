// ===== ВРАГ В ЛЕСУ МАГИИ (CREATE) — бродит у своего места. Обычный: встреча на экране (battle_start); field (Шиш): разговор и драка в мире =====
// Наследники задают enemy_id до event_inherited(): obj_enemy_pufik ("pufik"), obj_enemy_shish ("shish").
if (!variable_instance_exists(id, "enemy_id")) enemy_id = "pufik";
home_x = x; home_y = y;
battle_init();
if (battle_is_cleared(id)) { instance_destroy(); exit; }    // сегодня уже встречались
tx = x; ty = y; wait = irandom_range(30, 120); spd = 0.45; face = 1; tt = irandom(100);
spr_walk = spr_opt("spr_enemy_" + enemy_id + "_walk");
look_a = 270; moving = false;   // куда смотрит/идёт (Шиш рисуется в 4 стороны: shish_sprite в Draw)
depth = -y;
// ---- бой прямо в мире (enemy_def field: true — Шиш): пара фраз, потом гонится и бьётся, Макс отбивается мечом ----
def = enemy_def(enemy_id); field = def.field;
state = "wander"; talked = false;
tier = magic_tier(x, y);                       // глубже в лесу — сильнее: больше ударов, больнее, быстрее
hp_max = round(def.hp * ((tier == 2) ? 4 / 3 : 1)); hp = hp_max;   // Шиш 30 = 3 удара мечом 1-го уровня; сильный 40
DMG = round(def.atk * ((tier == 2) ? 1.5 : 1));
chase_sp = def.chase * ((tier == 2) ? 1.2 : 1); dash_sp = def.dash * ((tier == 2) ? 1.15 : 1);
coins_won = def.coins * tier;
hurt_dmg = 0; hurt_fx = x; hurt_fy = y; last_swing = -1; rec_t = 0;   // урон приносит удар Макс (scr_battle sword_hit_scan)
sc = (tier == 2) ? 1.2 : 1;                    // сильные — чуть крупнее
flash_t = 0; stun_t = 0; tell_t = 0; dash_t = 0; dash_a = 0; dash_cd = 90;
pop_t = 0; pop_txt = ""; pop_col = c_white;
puffs = []; dead_t = 0; loot_txt = "";
emerged = false; emerge_t = 0;   // как в шахте Stardew: пока Пуф не пойман — их нет; потом выскакивают из земли, когда Макс рядом
