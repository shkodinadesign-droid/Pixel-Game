// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ТИШ И МЕЧ ГЕРОЯ (вид сбоку, как начало пещеры) =====
// Маршрут: серебряная дверь (rm_trial_2_ice) -> коридор (rm_trial3_corridor, obj_trial3_corridor: прогулка, встреча
// с Тишем) -> площадка с настилом (rm_trial3_tish, obj_trial3_tish: кража фонаря, выбор, спасение) -> зал хранителя
// (rm_trial3_sword, obj_trial3_sword: Меч героя) -> выход наружу, к скалам тайного леса.
// Единственный источник правды — global.trial3. Сохранений на диск в проекте нет: состояние живёт в сеансе.
// Тиш — утконос (tools/village/b44_tish_sprites.py: spr_tish 8 кадров, портрет spr_tish_face).

/// Состояние третьего испытания (вызывается из forest_episode_init)
function trial3_init() {
    if (!variable_global_exists("trial3")) global.trial3 = {
        stage:               "corridor",   // corridor, following, choice, rescue, resolved, rewarded
        corridor_line_seen:  false,        // «Интересно, бабушка тоже здесь проходила?..»
        tish_intro_seen:     false,        // знакомство закончено
        tish_walk_talk_seen: false,        // разговор о героях
        theft_done:          false,        // кража и падение позади: настил сломан, фонарь у Макс
        tish_intent:         "undecided",  // undecided, help, leave — намерение до итога
        rescue_step:         "none",       // none, rope_taken, box_placed, rope_fixed
        tish_outcome:        "pending",    // pending, rescued, left — после итога не меняется
        keeper_talk_seen:    false,        // хранитель в зале меча уже говорил
        sword_received:      false         // Меч героя действительно выдан
    };
    // фонарь временно не у Макс (катсцена кражи) — obj_max_side не рисует его на поясе
    if (!variable_global_exists("lantern_away")) global.lantern_away = false;
}

/// Третье испытание пройдено (исход зафиксирован)
function trial3_done() {
    trial3_init();
    return global.trial3.tish_outcome != "pending";
}

/// Шаг спасения числом: 0 нет, 1 верёвка у Макс, 2 ящик у края, 3 верёвка закреплена
function trial3_rescue_n() {
    switch (global.trial3.rescue_step) {
        case "rope_taken": return 1;
        case "box_placed": return 2;
        case "rope_fixed": return 3;
    }
    return 0;
}

/// Цель для карты/дневника (пусто — третье испытание ещё не началось)
function trial3_goal() {
    trial3_init();
    var T3 = global.trial3;
    if (!global.trial2.door_open) return "";
    if (T3.sword_received) {
        if (forest_area() == "cave")      return "вернуться из пещеры. Выход наружу - справа в зале хранителя.";
        return "Меч героя у меня. Хранитель сказал: дальше лес будет сложнее.";
    }
    if (room == rm_trial3_sword)          return "получить Меч героя.";
    if (T3.tish_outcome != "pending")     return "продолжить путь к мечу.";
    if (T3.theft_done) {
        if (T3.tish_intent == "help")     return "вытащить Тиша.";
        if (T3.tish_intent == "leave")    return "продолжить путь или вернуться к Тишу.";
        return "решить, как поступить с Тишем.";
    }
    if (T3.tish_intro_seen)               return "пройти дальше вместе с Тишем.";
    return "продолжить путь по пещере.";
}

/// Тиш: _fy — низ (пол), _face 1 — вправо. Кадры: 0-1 ждёт, 2-3 бег, 4 хитрый, 5-6 висит, 7 сидит
function tish_draw(_x, _fy, _frame, _face, _alpha = 1) {
    draw_sprite_ext(spr_tish, _frame, round(_x), round(_fy), _face, 1, 0, c_white, _alpha);
}

/// Фонарь отдельно от Макс (в лапах у Тиша, в полёте, на полу): _y — низ фонаря
function trial3_lantern_draw(_x, _y, _flick) {
    var _lx = round(_x), _ly = round(_y);
    draw_set_color(make_color_rgb(70, 52, 34)); draw_rectangle(_lx - 4, _ly - 11, _lx + 4, _ly, false);
    draw_set_color(make_color_rgb(255, 214, 130)); draw_rectangle(_lx - 2, _ly - 9, _lx + 2, _ly - 2, false);
    draw_set_color(make_color_rgb(70, 52, 34)); draw_line(_lx - 3, _ly - 11, _lx, _ly - 16); draw_line(_lx, _ly - 16, _lx + 3, _ly - 11);
    gpu_set_blendmode(bm_add);
    draw_set_color(make_color_rgb(255, 190, 90)); draw_set_alpha(0.14 + 0.05 * sin(_flick / 7));
    draw_circle(_lx, _ly - 6, 16, false);
    gpu_set_blendmode(bm_normal); draw_set_alpha(1); draw_set_color(c_white);
}

/// Тиш идёт рядом с Макс (вызывать из контроллера: tish_x, tish_fy, tish_face, tish_run).
/// Держится на _ahead px правее Макс (по ходу маршрута), не дальше _max_x. Тел не толкает — коллизии нет.
function tish_follow(_mx, _ahead, _max_x) {
    var _tx = min(_mx + _ahead, _max_x);
    var _d = _tx - tish_x;
    tish_run = abs(_d) > 4;
    if (tish_run) {
        tish_x += sign(_d) * min(abs(_d), clamp(abs(_d) * 0.1, 1, 3.6));
        tish_face = sign(_d);
    } else if (abs(_mx - tish_x) > 6) tish_face = sign(_mx - tish_x);   // стоит — смотрит на Макс
    var _g = side_ground_below(tish_x - 3, tish_x + 3, tish_fy - 50, true);   // только пол, уступы — для Макс
    tish_fy = (_g < tish_fy) ? max(_g, tish_fy - 6) : min(_g, tish_fy + 6);    // ступеньки — подскоком
}

/// Перейти в другую комнату пещеры с видом сбоку
function trial3_goto(_room, _spawn) {
    global.side_spawn     = _spawn;
    global.control_locked = true;
    global.lantern_away   = false;
    room_goto(_room);
}
