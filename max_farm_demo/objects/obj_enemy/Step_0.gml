// ===== ВРАГ (STEP) — бродит рядом с домом. Обычный враг: при встрече — экран встречи (obj_battle).
// field-враг (Шиш): короткий разговор, потом настоящая драка в мире — гонится, бьёт при касании,
// делает рывки (тряска -> рывок по прямой -> стоит); Макс бьёт мечом (удар — у Макс, scr_battle), враг отлетает.
// HP 30 = 3 удара мечом 1-го уровня — исчезает облачком, монеты и находка.
tt++; moving = false;
if (field) {
    if (flash_t > 0) flash_t--; if (pop_t > 0) pop_t--;
    // ---- побеждён: облачко разлетается, потом исчезает ----
    if (state == "dead") {
        dead_t++;
        for (var i = array_length(puffs) - 1; i >= 0; i--) {
            var _p = puffs[i]; _p.x += _p.vx; _p.y += _p.vy; _p.vx *= 0.92; _p.vy *= 0.92; _p.r += 0.15; _p.life--;
            if (_p.life <= 0) array_delete(puffs, i, 1);
        }
        if (dead_t > 150) instance_destroy();
        exit;
    }
}
if (instance_exists(obj_battle) || global.control_locked) exit;
if (!puf_done()) exit;                       // пока сцена с Пуфом не пройдена — враги спят
var _m = instance_exists(obj_max) ? obj_max : noone;
var _d = (_m != noone) ? point_distance(x, y, max_fx(), max_fy()) : 9999;
if (!emerged) {                                      // выскакивает из земли (облачко земли), потом обычная жизнь
    if (emerge_t > 0) { emerge_t++; if (emerge_t >= 30) emerged = true; exit; }
    if (_d < 170) { emerge_t = 1; audio_play_sound(snd_dig_soil, 0, false, 0.7, 0, 1.2); }
    exit;
}

if (field && _m != noone && state != "wander") {
    // ---- попадание мечом Макс (scr_battle sword_hit_scan): урон, отлёт, короткое оглушение ----
    if (hurt_dmg > 0) {
        hp -= hurt_dmg; hurt_dmg = 0;
        flash_t = 14; stun_t = 22; dash_t = 0; tell_t = 0; state = "hurt";
        audio_play_sound(snd_rock_land, 0, false, 0.7, 0, 1.6);
        push_safe(id, point_direction(hurt_fx, hurt_fy, x, y), 28);         // отлетает назад, не сквозь стены
        if (hp <= 0) {                                                  // побеждён — облачко, монеты, находка (один раз)
            state = "dead"; dead_t = 0; battle_mark_cleared(battle_key(id));
            for (var k = 0; k < 14; k++) { var _pa = random(360), _ps = random_range(0.6, 2.2);
                array_push(puffs, { x: x, y: y - 12, vx: lengthdir_x(_ps, _pa), vy: lengthdir_y(_ps, _pa), r: random_range(3, 6), life: 40 + irandom(30) }); }
            global.coins += coins_won;
            var _info = storage_get_item_info(def.drop);
            if (def.drop == "dew_leaf") {                               // росный лист падает на землю — Макс поднимает (obj_loot_leaf)
                instance_create_depth(x, y, -y, obj_loot_leaf);
                loot_txt = "+" + string(coins_won) + " монет";
            } else {
                inventory_add(def.drop, 1);
                audio_play_sound(snd_item_pickup, 1, false, 0.7);   // b109
                loot_txt = "+" + string(coins_won) + " монет" + (is_struct(_info) ? ", " + _info.name : "");
            }
            audio_play_sound(snd_footstep_grass_2, 0, false, 1, 0, 0.8);
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.5);
            exit;
        }
    }
    switch (state) {
        case "talk":                                 // разговор кончился — в атаку
            if (!instance_exists(obj_ui_dialog_seq)) { state = "chase"; dash_cd = 60; }
            break;
        case "chase":
            if (_d > 300) { state = "wander"; tx = home_x; ty = home_y; wait = 0; break; }   // Макс убежала — домой
            if (dash_cd > 0) dash_cd--;
            if (dash_cd <= 0 && _d < 90) { state = "tell"; tell_t = SHISH_TELL; break; }    // готовится к рывку
            var _a = point_direction(x, y, max_fx(), max_fy()), _sp = chase_sp;
            var _nx = x + lengthdir_x(_sp, _a), _ny = y + lengthdir_y(_sp, _a);
            if (collision_point(_nx, _ny, obj_solid, false, true) == noone) { x = _nx; y = _ny; }
            else if (collision_point(_nx, y, obj_solid, false, true) == noone) x = _nx;
            else if (collision_point(x, _ny, obj_solid, false, true) == noone) y = _ny;
            face = (max_fx() < x) ? -1 : 1; look_a = _a; moving = true;
            break;
        case "tell":                                 // трясётся — сейчас прыгнет вперёд
            tell_t--; if (tell_t <= 0) { state = "dash"; dash_t = 14; dash_a = point_direction(x, y, max_fx(), max_fy()); }
            break;
        case "dash":                                 // быстрый рывок по прямой
            dash_t--;
            var _nx = x + lengthdir_x(dash_sp, dash_a), _ny = y + lengthdir_y(dash_sp, dash_a);
            if (collision_point(_nx, _ny, obj_solid, false, true) == noone) { x = _nx; y = _ny; } else dash_t = 0;
            if (dash_t <= 0) { state = "recover"; rec_t = SHISH_RECOVER; dash_cd = irandom_range(80, 140); }
            break;
        case "recover":                              // после рывка стоит — окно для ответного удара
            rec_t--; if (rec_t <= 0) state = "chase";
            break;
        case "hurt":
            stun_t--; if (stun_t <= 0) { state = "chase"; dash_cd = max(dash_cd, 40); }
            break;
    }
    // ---- касание: урон Макс (общая неуязвимость и отбрасывание — scr_battle max_hurt) ----
    if (state != "hurt" && state != "talk" && state != "wander" && point_distance(x, y, max_fx(), max_fy()) < 15) {
        if (max_hurt(DMG, x, y)) {
            pop_txt = "-" + string(DMG); pop_t = 45; pop_col = make_color_rgb(255, 110, 110);
            if (dash_t > 0) { dash_t = 0; state = "recover"; rec_t = SHISH_RECOVER; dash_cd = irandom_range(80, 140); }
            if (!instance_exists(obj_max) || obj_max.hp <= 0 || room != rm_magic_path) exit;
        }
    }
    depth = -y;
    exit;
}

// ---- бродит у дома ----
if (wait > 0) wait--;
else if (point_distance(x, y, tx, ty) < 2) {
    wait = irandom_range(60, 160);
    tx = home_x + irandom_range(-48, 48); ty = home_y + irandom_range(-20, 20);
} else {
    var _a = point_direction(x, y, tx, ty), _nx = x + lengthdir_x(spd, _a), _ny = y + lengthdir_y(spd, _a);
    if (collision_point(_nx, _ny, obj_solid, false, true) == noone) { x = _nx; y = _ny; face = (tx < x) ? -1 : 1; look_a = _a; moving = true; }
    else { tx = x; ty = y; wait = 30; }
}
depth = -y;
if (_m == noone) exit;
if (field) {                                         // заметил Макс: в первый раз — разговор, потом сразу в драку
    if (_d < 110) {
        pop_txt = "!"; pop_t = 40; pop_col = make_color_rgb(255, 230, 120);
        if (enemy_id == "shish" && (!variable_global_exists("shish_talked") || !global.shish_talked)) { global.shish_talked = true; talked = true; state = "talk"; face = (max_fx() < x) ? -1 : 1; look_a = point_direction(x, y, max_fx(), max_fy()); dialog_seq_start(shish_meet_pages(), "", false, "В бой!"); }
        else { state = "chase"; dash_cd = 60; }
    }
} else if (_d < 24) battle_start(id);
