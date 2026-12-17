// ===== ГИЛБЕРТ (STEP) =====
tt++;
if (swing_t > 0) swing_t--; if (swing_cd > 0) swing_cd--; if (max_iframes > 0) max_iframes--;
if (flash_t > 0) flash_t--; if (pop_t > 0) pop_t--; if (note_t > 0) note_t--;
var _m = instance_exists(obj_max) ? obj_max : noone;
var _d = (_m != noone) ? point_distance(x, y, _m.x, _m.y) : 9999;
moving = false;

// ---- рассыпался: росточки разлетаются, рубинчик подлетает к Макс ----
if (state == "burst") {
    for (var i = array_length(sprouts) - 1; i >= 0; i--) {
        var _s = sprouts[i];
        if (_s.z > 0 || _s.vz > 0) { _s.vz -= 0.25; _s.z = max(0, _s.z + _s.vz); _s.x += _s.vx; _s.y += _s.vy; }
        _s.life--;
        if (_s.life <= 0) array_delete(sprouts, i, 1);
    }
    ruby_t++;
    if (ruby_t < 50) { ruby_vz -= 0.3; ruby_z = max(0, ruby_z + ruby_vz); if (ruby_z == 0 && ruby_vz < -1) ruby_vz = -ruby_vz * 0.5; }
    else if (ruby_t < 9999 && _m != noone) {
        var _a = point_direction(ruby_x, ruby_y, _m.x, _m.y - 20);
        ruby_x += lengthdir_x(4, _a); ruby_y += lengthdir_y(4, _a);
        if (point_distance(ruby_x, ruby_y, _m.x, _m.y - 20) < 6) {
            inventory_add("ruby", 1); audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.6);
            ruby_t = 9999; note_t = 180;
        }
    }
    if (ruby_t >= 9999 && array_length(sprouts) == 0 && note_t <= 0) instance_destroy();
    exit;
}
if (global.control_locked || instance_exists(obj_battle) || !puf_done() || _m == noone) exit;

// ---- удар мечом Макс ----
if (state != "idle" && state != "talk" && !instance_exists(obj_ui_dialog_seq) && swing_cd <= 0 && (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space))) {
    swing_t = 14; swing_cd = 20;
    if (_d < 46 && stun_t <= 0) {
        hits++; flash_t = 12; stun_t = 26; state = "hurt";
        audio_play_sound(snd_rock_land, 0, false, 0.7, 0, 1.5);
        var _a = point_direction(_m.x, _m.y, x, y);
        for (var k = 0; k < 26; k += 2) {                       // отлетает назад, не сквозь стены
            var _nx = x + lengthdir_x(2, _a), _ny = y + lengthdir_y(2, _a);
            if (collision_point(_nx, _ny, obj_solid, false, true) != noone) break;
            x = _nx; y = _ny;
        }
        jz = 0;
        if (hits >= HITS_NEED) {                                // рассыпается на росточки
            state = "burst"; battle_mark_cleared(battle_key(id));
            for (var k = 0; k < 16; k++)
                array_push(sprouts, { x: x + irandom_range(-6, 6), y: y - 4, z: 10 + random(10), vz: random_range(1.5, 3.5),
                                      vx: random_range(-1.6, 1.6), vy: random_range(-1, 1), life: 140 + irandom(60), k: irandom(2) });
            ruby_x = x; ruby_y = y; ruby_z = 4; ruby_vz = 4;
            audio_play_sound(snd_rustle, 0, false, 1, 0, 1.2);
            exit;
        }
    }
}

switch (state) {
    case "idle":                                   // покачивается, ждёт; заметил Макс — бежит
        if (_d < 170) {
            pop_txt = "!"; pop_t = 40;
            if (!talked) { talked = true; state = "talk"; dialog_seq_start(gilbert_meet_pages(), "", false, "В бой!"); }
            else state = "chase";
        }
        break;
    case "talk":                                   // перепалка кончилась — в атаку
        if (!instance_exists(obj_ui_dialog_seq)) state = "chase";
        break;
    case "chase":
        if (_d > 260) { state = "idle"; break; }
        if (_d < 64) { state = "wind"; wind_t = 22; break; }
        var _a = point_direction(x, y, _m.x, _m.y), _nx = x + lengthdir_x(1.3, _a), _ny = y + lengthdir_y(1.3, _a);
        if (collision_point(_nx, _ny, obj_solid, false, true) == noone) { x = _nx; y = _ny; moving = true; }
        else if (collision_point(_nx, y, obj_solid, false, true) == noone) { x = _nx; moving = true; }
        else if (collision_point(x, _ny, obj_solid, false, true) == noone) { y = _ny; moving = true; }
        break;
    case "wind":                                   // приседает перед прыжком
        wind_t--; if (wind_t <= 0) { state = "jump"; jump_t = 0; jx0 = x; jy0 = y; jx1 = _m.x; jy1 = _m.y; }
        break;
    case "jump":                                   // прыжок дугой туда, где стояла Макс
        jump_t++;
        var _k = jump_t / JUMP_LEN, _nx = lerp(jx0, jx1, _k), _ny = lerp(jy0, jy1, _k);
        if (collision_point(_nx, _ny, obj_solid, false, true) == noone) { x = _nx; y = _ny; }
        jz = sin(_k * pi) * 26;
        if (jump_t >= JUMP_LEN) {
            jz = 0; state = "rest"; rest_t = 45;
            audio_play_sound(snd_rock_land, 0, false, 0.4, 0, 0.9);
            if (point_distance(x, y, _m.x, _m.y) < 20 && max_iframes <= 0) {   // приземлился на Макс
                max_iframes = 60;
                with (obj_max) hp = max(0, hp - other.DMG);
                pop_txt = "-" + string(DMG); pop_t = 45;
                if (_m.hp <= 0) {                               // Макс устала — к началу тропы
                    with (obj_max) hp = max(1, round(hp_max / 2));
                    global.next_spawn_tag = undefined;
                    global.next_spawn_x = MAGIC_PATH_SPAWN_X; global.next_spawn_y = MAGIC_PATH_SPAWN_Y; global.spawn_facing = "right";
                    room_goto(rm_magic_path);
                    exit;
                }
            }
        }
        break;
    case "rest":                                   // после прыжка отдыхает — самое время бить
        rest_t--; if (rest_t <= 0) state = "chase";
        break;
    case "hurt":
        stun_t--; if (stun_t <= 0) state = "chase";
        break;
}
// направление спрайта — к Макс
var _dx = _m.x - x, _dy = _m.y - y;
dir = (abs(_dx) > abs(_dy)) ? ((_dx < 0) ? "left" : "right") : ((_dy < 0) ? "up" : "down");
depth = -y;
