// ===== РЮКЗАК И ЕЖОНОК: СЦЕНЫ (STEP) =====
t++;
switch (mode) {
case "gift":
    if (t >= 110) instance_destroy();
    break;

case "release_wait":                                          // ждём Макс у крыльца, управление свободно
    if (!hh_carried()) { instance_destroy(); break; }
    if (!instance_exists(obj_max) || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) break;
    if (point_distance(max_fx(), max_fy(), MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y) < HH_SCENE_R) scene_init("release");
    break;

case "pickup":
    // 0-12 приседает; 12 — рюкзак на земле, 20 — открыт; потом ежонок идёт к рюкзаку и запрыгивает; Макс встаёт
    mframe = (t < 8) ? 0 : 1;
    if (t == 12) bag_frame = 0;
    if (t == 20) bag_frame = 1;
    if (t > 24 && T_HOP == 0) {                               // идёт к рюкзаку
        var _gx = bag_x - mflip * 0 + (hx < bag_x ? -10 : 10), _gy = bag_y;
        var _d = point_distance(hx, hy, _gx, _gy);
        if (_d > 1) { hx += (_gx - hx) / _d; hy += (_gy - hy) / _d; hflip = (_gx < hx) ? -1 : 1; hframe = 1 + (t div 6) mod 4; }
        else { T_HOP = t; friend_x = hx; friend_y = hy; }
    }
    if (T_HOP > 0) {
        var _k = min(1, (t - T_HOP) / 22);
        hx = lerp(friend_x, bag_x, _k); hy = lerp(friend_y, bag_y - 4, _k); hz = sin(_k * pi) * 16; hframe = 2;
        if (_k >= 1 && bag_frame != 2) { bag_frame = 2; audio_play_sound(snd_ui_click, 0, false, 0.7, 0, 1.8); }
        if (t - T_HOP >= 60) mframe = 0;                          // встаёт
        if (t - T_HOP == 72) {                                    // надела рюкзак — сцена закончена
            bag_frame = -1; mvis = false;
            forest_on_dialog_finished("hh_carried");
            with (obj_mz_friend) instance_destroy();
            with (obj_max) { visible = true; image_index = 0; }
            global.control_locked = false; owns_lock = false;
            dialog_seq_start([forest_page("max", ["Ну что, домой?"], 1), forest_page("hedgehog", ["Домой! Фыр!"], 3)], "");
            instance_destroy();
        }
    }
    break;

case "release":
    // 0-12 приседает; 12 — рюкзак с ежонком; 26 — открыт; 34 — выпрыгивает; нюхает; круг по двору; возвращается
    mframe = (t < 8) ? 0 : 1;
    if (t == 12) bag_frame = 2;
    if (t >= 34 && t < 56) {                                  // выпрыгивает из рюкзака
        bag_frame = 1;
        var _k = (t - 34) / 22;
        hx = lerp(bag_x, bag_x + mflip * 18, _k); hy = lerp(bag_y - 4, bag_y + 6, _k); hz = sin(_k * pi) * 14; hflip = mflip; hframe = 2;
    }
    if (t == 56) {                                            // обнюхивает траву, потом круг по двору
        hz = 0; friend_x = hx; friend_y = hy;
        var _cx = hx, _cy = hy;
        loop = [[_cx + mflip * 40, _cy - 18], [_cx + mflip * 64, _cy + 10], [_cx + mflip * 30, _cy + 30], [bag_x + mflip * 14, bag_y + 4]];
        for (var i = 0; i < array_length(loop); i++) {           // не уходить к краю комнаты
            loop[i][0] = clamp(loop[i][0], 40, room_width - 40); loop[i][1] = clamp(loop[i][1], 80, room_height - 40);
        }
        li = 0; seg_t = 0;
    }
    if (t >= 56 && t < 110) hframe = ((t div 10) mod 2) ? 3 : 2;
    if (t >= 110 && li < array_length(loop)) {               // бежит по двору
        var _g = loop[li], _d = point_distance(hx, hy, _g[0], _g[1]);
        if (_d > 1.6) { hx += (_g[0] - hx) / _d * 1.6; hy += (_g[1] - hy) / _d * 1.6; hflip = (_g[0] < hx) ? -1 : 1; hframe = 1 + (t div 5) mod 4; }
        else li++;
        if (li >= array_length(loop)) { T_HOP = t; hflip = -mflip; hframe = 2; }
    }
    if (T_HOP > 0) {
        if (t - T_HOP >= 10) { mframe = 0; bag_frame = 0; }       // встаёт, рюкзак закрыт
        if (t - T_HOP == 24) {                                    // рюкзак снова на спине, ежонок живёт во дворе
            bag_frame = -1; mvis = false;
            global.mz.friend = "homed";                            // одна транзакция: дальше на ферме один obj_mz_friend
            var _f = instance_create_depth(round(hx), round(hy), -round(hy), obj_mz_friend);
            with (_f) { farm_face = other.hflip; }
            with (obj_max) { visible = true; image_index = 0; }
            global.control_locked = false; owns_lock = false;
            dialog_seq_start([
                forest_page("max",      ["Вот! Теперь это и твой дом."], 1),
                forest_page("hedgehog", ["Фыр! А тут столько земли!", "Я могу помочь тебе с грибами."], 3),
                forest_page("max",      ["Ого! У меня теперь помощник на ферме?"], 4),
                forest_page("hedgehog", ["Только не буди меня слишком рано. Фыр!"], 3)
            ], "hh_home_done");
            instance_destroy();
        }
    }
    break;
}
