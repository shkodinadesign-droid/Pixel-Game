// ===== ГИЛБЕРТ (CREATE) — лесной росток-задира на тропе в лес магии (rm_magic_path) =====
// Бой прямо в мире, без экрана встречи: Гилберт подбегает и прыгает на Макс (урон по hp Макс).
// Макс отбивается мечом (удар — у Макс, scr_battle). HP 40 = 4 удара мечом 1-го уровня — рассыпается на росточки,
// Макс получает рубинчик (ruby — для крафта). Побеждённый до конца дня не появляется (battle_cleared).
// Спрайты spr_gilbert_down/left/right/up (tools/characters/gilbert_v1.py).
home_x = x; home_y = y;
battle_init();
if (battle_is_cleared(id)) { instance_destroy(); exit; }
talked = false;   // перед первой атакой — короткая перепалка (gilbert_meet_pages)
state = "idle"; tt = 0; dir = "down"; moving = false;
hp_max = GILBERT_HP; hp = hp_max; DMG = GILBERT_DMG;   // 40 = 4 удара мечом 1-го уровня (scr_battle)
hurt_dmg = 0; hurt_fx = x; hurt_fy = y; last_swing = -1;   // урон приносит удар Макс (sword_hit_scan)
wind_t = 0; jump_t = 0; JUMP_LEN = 26; jx0 = x; jy0 = y; jx1 = x; jy1 = y; jz = 0;
rest_t = 0; stun_t = 0; flash_t = 0;
pop_t = 0; pop_txt = "";
sprouts = []; ruby_x = x; ruby_y = y; ruby_z = 0; ruby_vz = 0; ruby_t = 0; note_t = 0;
depth = -y;
