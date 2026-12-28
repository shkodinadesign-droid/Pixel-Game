// ===== ЛЯГУШОНОК С ПРЫГ-ПЕЧЕНЬЕМ (STEP) =====
tt++; if (hint_t > 0) hint_t--;
var _m = instance_exists(obj_max) ? obj_max : noone;
switch (state) {
    case "hidden":
        room_t++;                                    // сразу после входа (или когда Макс пошла вправо) — выпрыгивает к ней
        // подстраховка (12-28): если управление так и осталось заблокированным, а диалога нет — через 3 с выходит всё равно
        var _free = !global.control_locked || room_t > 180;
        if (_m != noone && (max_fx() > spot_x - 110 || room_t > 60) && _free && !instance_exists(obj_ui_dialog_seq)) {
            // встаёт рядом с Макс: справа, потом снизу, сверху, слева — первое свободное место не у края комнаты
            var _try = [[56, 0], [40, 36], [40, -36], [0, 52], [0, -52], [-56, 0]];
            spot_x = max_fx() + 56; spot_y = max_fy();
            for (var k = 0; k < array_length(_try); k++) {
                var _sx = max_fx() + _try[k][0], _sy = max_fy() + _try[k][1];
                if (_sx < 40 || _sy < 60 || _sx > room_width - 40 || _sy > room_height - 10) continue;
                if (collision_rectangle(_sx - 10, _sy - 8, _sx + 10, _sy, obj_solid, false, true) != noone) continue;
                spot_x = _sx; spot_y = _sy; break;
            }
            hide_x = spot_x + 24; hide_y = spot_y - 70; x = hide_x; y = hide_y;
            state = "hop_in"; t = 0; global.control_locked = true;
            with (obj_max) { direction_facing = "right"; sprite_index = spr_max_idle_right; }
            audio_play_sound(snd_footstep_grass_2, 0, false, 0.8);
        }
        break;
    case "hop_in":                                   // прыжок из кустов на тропу
        t++;
        var _k = min(1, t / 30);
        x = lerp(hide_x, spot_x, _k); y = lerp(hide_y, spot_y, _k); z = sin(_k * pi) * 22;
        spr = spr_frog_walk_down;
        if (t >= 40) { z = 0; spr = spr_frog_wave; state = "talk1"; global.control_locked = false; dialog_seq_start(frog_cookie_pages1(), ""); }
        break;
    case "talk1":
        if (instance_exists(obj_ui_dialog_seq)) break;
        state = "eat"; t = 0; global.control_locked = true; spr = spr_frog_happy;
        audio_play_sound(snd_ui_click, 0, false, 0.7, 0, 1.3);
        break;
    case "eat":                                      // Макс ест печенье: печенье над ней тает, искорки
        t++;
        if (t >= 80) { state = "talk2"; global.control_locked = false; dialog_seq_start(frog_cookie_pages2(), ""); }
        break;
    case "talk2":
        if (instance_exists(obj_ui_dialog_seq)) break;
        global.run_unlocked = true; hint_t = 300;
        state = "leave"; t = 0; spr = spr_frog_walk_down;
        break;
    case "leave":                                    // упрыгивает обратно в кусты
        t++;
        var _k2 = min(1, t / 34);
        x = lerp(spot_x, hide_x, _k2); y = lerp(spot_y, hide_y, _k2); z = sin(_k2 * pi) * 22;
        if (t >= 34 && hint_t <= 0) instance_destroy();
        break;
}
depth = -y;
