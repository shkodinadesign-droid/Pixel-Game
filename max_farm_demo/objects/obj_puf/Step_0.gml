// ===== ПУФ (STEP) =====
tt++; anim_t++; moving = false; if (hit_t > 0) hit_t--; if (note_t > 0) note_t--;
var _m = instance_exists(obj_max) ? obj_max : noone;
var _d = (_m != noone) ? point_distance(x, y, max_fx(), max_fy()) : 9999;
switch (state) {
    case "wait":                                   // сидит на тропе, ждёт
        if (_m != noone) face = (max_fx() < x) ? -1 : 1;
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
        global.puf.state = "flee";                  // сразу: если сцена прервётся, еда не потеряется (вернёт при поимке)
        audio_play_sound(snd_footstep_grass_2, 0, false, 0.9, 0, 1.3);
        state = "steal"; anim_t = 0;               // хватает булочку (spr_puf_steal, 4 кадра по 9), потом Макс кричит
        break;
    case "steal":
        if (anim_t < 48) break;
        state = "talk2"; dialog_seq_start(puf_steal_pages(), "");
        break;
    case "talk_empty":
        if (instance_exists(obj_ui_dialog_seq)) break;
        global.puf.state = "done"; state = "leave";
        break;
    case "talk2":                                  // Макс крикнула — погоня
        if (instance_exists(obj_ui_dialog_seq)) break;
        state = "flee"; note_t = 240; run_t = 0;
        break;
    case "flee":
        if (global.control_locked) break;
        // поймать: E рядом — не удар мечом (меч на тропе не срабатывает, пока Пуфа можно поймать — scr_battle sword_interact_near)
        if (_d < PUF_CATCH_R && keyboard_check_pressed(ord("E")) && !instance_exists(obj_ui_dialog_seq)) {
            hit_t = 36; state = "hit";             // пугается (spr_puf_scared), потом отдаёт (spr_puf_return)
            if (global.puf.stolen != "") inventory_add(global.puf.stolen, 1);   // ровно та еда, ровно один раз
            global.puf.stolen_back = global.puf.stolen; global.puf.stolen = ""; global.puf.state = "done";
            audio_play_sound(snd_ui_click, 0, false, 0.7, 0, 1.3);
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
        moving = true;
        if (point_distance(x, y, _tx, _ty) <= _sp) { x = _tx; y = _ty; wp++; }
        else { var _a = point_direction(x, y, _tx, _ty); x += lengthdir_x(_sp, _a); y += lengthdir_y(_sp, _a); if (abs(_tx - x) > 1) face = sign(_tx - x); }
        break;
    case "hit":                                    // пойман — вздрагивает (еда уже в сумке — вернули при поимке)
        if (hit_t > 0) break;
        state = "return"; anim_t = 0;
        break;
    case "return":                                 // протягивает булочку (4 кадра по 10), потом разговор
        if (anim_t < 44) break;
        global.control_locked = false;
        state = "talk3"; dialog_seq_start(puf_caught_pages(), "");
        break;
    case "talk3":
        if (instance_exists(obj_ui_dialog_seq)) break;
        state = "wave"; anim_t = 0;
        break;
    case "wave":                                   // машет, разворачивается спиной (spr_puf_wave_escape)
        if (anim_t >= 36) state = "leave";
        break;
    case "leave":                                  // уходит вверх в чащу и тает
        y -= 1.6; leave_a -= 0.02;
        if (leave_a <= 0) instance_destroy();
        break;
}
depth = -y;
