// ===== ПУФ (STEP) =====
tt++; if (swing_t > 0) swing_t--; if (hit_t > 0) hit_t--; if (note_t > 0) note_t--;
var _m = instance_exists(obj_max) ? obj_max : noone;
var _d = (_m != noone) ? point_distance(x, y, _m.x, _m.y) : 9999;
switch (state) {
    case "wait":                                   // сидит на тропе, ждёт
        if (_m != noone) face = (_m.x < x) ? -1 : 1;
        if (_d < 70 && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) {
            state = "talk1";
            dialog_seq_start(puf_meet_pages(), "");
        }
        break;
    case "talk1":                                  // разговор кончился — хватает еду
        if (instance_exists(obj_ui_dialog_seq)) break;
        global.puf.stolen = puf_pick_food();
        if (global.puf.stolen == "") { state = "talk_empty"; dialog_seq_start(puf_empty_pages(), ""); break; }
        inventory_remove(global.puf.stolen, 1);
        audio_play_sound(snd_rustle, 0, false, 0.9, 0, 1.3);
        state = "talk2"; dialog_seq_start(puf_steal_pages(), "");
        break;
    case "talk_empty":
        if (instance_exists(obj_ui_dialog_seq)) break;
        global.puf.state = "done"; state = "leave";
        break;
    case "talk2":                                  // Макс крикнула — погоня
        if (instance_exists(obj_ui_dialog_seq)) break;
        global.puf.state = "flee"; state = "flee"; note_t = 240; run_t = 0;
        break;
    case "flee":
        if (global.control_locked) break;
        // удар мечом
        if (_d < 38 && (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space))) {
            swing_t = 14; hit_t = 30; state = "hit";
            audio_play_sound(snd_rock_land, 0, false, 0.7, 0, 1.5);
            global.control_locked = true;
            break;
        }
        // бежит рывками: 80 кадров бега, потом 55 кадров устал (тут его и догнать)
        if (tired > 0) { tired--; break; }
        if (_d > 190) break;                        // Макс отстала — ждёт и дразнится
        if (wp >= array_length(route)) break;       // загнан в конец тропы
        run_t++;
        if (run_t > 90) { run_t = 0; tired = 40; break; }   // устаёт реже и ненадолго — бегом (Shift) догнать проще
        var _tx = route[wp][0], _ty = route[wp][1], _sp = (_d < 60) ? 2.7 : 2.1;   // быстрее шага Макс (2), медленнее бега (3.2)
        if (point_distance(x, y, _tx, _ty) <= _sp) { x = _tx; y = _ty; wp++; }
        else { var _a = point_direction(x, y, _tx, _ty); x += lengthdir_x(_sp, _a); y += lengthdir_y(_sp, _a); if (abs(_tx - x) > 1) face = sign(_tx - x); }
        break;
    case "hit":                                    // отлетел — отдаёт еду
        if (hit_t > 0) { x += face * -0.6; break; }
        global.control_locked = false;
        state = "talk3"; dialog_seq_start(puf_caught_pages(), "");
        break;
    case "talk3":
        if (instance_exists(obj_ui_dialog_seq)) break;
        if (global.puf.stolen != "") inventory_add(global.puf.stolen, 1);
        global.puf.state = "done"; state = "leave"; face = 1;
        break;
    case "leave":                                  // убегает в чащу и тает
        x += 2.4; y += 0.6; leave_a -= 0.02;
        if (leave_a <= 0) instance_destroy();
        break;
}
depth = -y;
