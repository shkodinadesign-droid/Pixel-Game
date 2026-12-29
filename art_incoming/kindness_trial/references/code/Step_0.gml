// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ПЛОЩАДКА С НАСТИЛОМ (STEP) =====
flick += 1; tish_anim += 1;
if (unlock_wait > 0) { unlock_wait -= 1; if (unlock_wait == 0) global.control_locked = false; }
if (float_t > 0) float_t -= 1;
if (say_cd > 0) say_cd -= 1;
cave_fx_step();
for (var i = array_length(planks) - 1; i >= 0; i--) {
    var p = planks[i]; p.vy += 0.35; p.x += p.vx; p.y += p.vy; p.a += p.va;
    if (p.y > room_height + 20) array_delete(planks, i, 1);
}
var _m = max_side;
if (!instance_exists(_m) || leaving) exit;
var _mx = _m.x + SIDE_BW * 0.5;
var _dlg = instance_exists(obj_ui_dialog_seq);
hint_txt = "";

// ---------- ОКНО ВЫБОРА (владеет вводом, пока открыто) ----------
if (!is_undefined(choice)) {
    if (choice.delay > 0) { choice.delay -= 1; exit; }       // нажатие, открывшее окно, не выбирает
    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"))) choice.sel = 0;
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) choice.sel = 1;
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace)) { close_choice(); exit; }   // без решения
    if (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter)) {
        var _sel = choice.sel;
        close_choice();
        if (_sel == 0) { T3.tish_intent = "help";  T3.stage = "rescue"; }
        else           { T3.tish_intent = "leave"; T3.stage = "choice"; }
        diary_ping();
    }
    exit;
}

// ---------- СЦЕНА: ИДУТ ВМЕСТЕ -> КРАЖА -> ПАДЕНИЕ ----------
switch (scene) {
    case "follow":
        tish_follow(_mx, 50, WAIT_X);
        tish_frame = tish_run ? 2 + ((tish_anim div 6) mod 2) : (tish_anim div 30) mod 2;
        if (_dlg || global.control_locked || unlock_wait > 0) break;
        if (!T3.tish_walk_talk_seen && _mx > 420) {                 // разговор о героях — один раз
            T3.tish_walk_talk_seen = true;
            dialog_seq_start([
                forest_page("tish", ["Значит, ты будущий герой?", "А герои ведь помогают всем?"]),
                forest_page("max",  ["Наверное. Я пока только учусь."])
            ], "");
            break;
        }
        if (_mx > WAIT_X - 110 && abs(tish_x - WAIT_X) < 6) {      // у настила — просьба
            _m.facing = 1; tish_face = -1;
            scene = "ask"; scene_t = 0;
            dialog_seq_start([
                forest_page("tish", ["Дай фонарь на секундочку.", "Я маленький, быстро пролезу."]),
                forest_page("max",  ["Только осторожно."])
            ], "");
        }
        break;
    case "ask":                                                     // Макс отдаёт фонарь
        _m.frozen = true;
        if (_dlg) break;
        scene_t += 1;
        if (scene_t == 12) {
            lamp_mode = "tish"; global.lantern_away = true;
            audio_play_sound(snd_ui_click, 0, false, 0.5, 0, 1.7);   // звякнула ручка фонаря
        }
        if (scene_t > 12 && scene_t <= 30) { tish_x += 1.6; tish_fy = FLOOR_Y - round(sin((scene_t - 12) / 18 * pi) * 10); tish_face = -1; }   // отскочил
        tish_frame = (scene_t > 30) ? 4 : 0;
        if (scene_t == 44) {
            scene = "taunt"; scene_t = 0;
            dialog_seq_start([
                forest_page("tish", ["Вот и отлично! Теперь у меня есть свет."], 1),
                forest_page("max",  ["Эй! Мы же собирались идти вместе!"]),
                forest_page("tish", ["Это ты собиралась."], 1)
            ], "");
        }
        break;
    case "taunt":
        _m.frozen = true; tish_frame = 4;
        if (!_dlg) { scene = "run"; scene_t = 0; }
        break;
    case "run":                                                     // убегает по настилу — доски трещат и ломаются
        _m.frozen = true;
        scene_t += 1;
        tish_face = 1; tish_x += 3.4; tish_fy = FLOOR_Y;
        tish_frame = 2 + ((tish_anim div 5) mod 2);
        if (crack == 0 && tish_x > CH_X1 + 30) { crack = 1; audio_play_sound(snd_rock_land, 0, false, 0.35, 0, 2.4); }   // треск
        if (tish_x > CH_X1 + 90) {
            crack = 2;
            audio_play_sound(snd_rock_land, 0, false, 0.6, 0, 1.6);
            for (var i = 0; i < 7; i++) array_push(planks, { x: CH_X1 + 20 + i * 24, y: FLOOR_Y + 2, vx: random_range(-0.6, 0.6), vy: random_range(-1.5, 0), a: 0, va: random_range(-6, 6) });
            lamp_mode = "fly"; lamp_x0 = tish_x; lamp_y0 = FLOOR_Y - 12;   // фонарь вылетает на целый край
            scene = "fall"; scene_t = 0;
        }
        break;
    case "fall":
        _m.frozen = true;
        scene_t += 1;
        var _k = min(1, scene_t / 22);                              // Тиш проваливается и цепляется за корень
        tish_x = lerp(CH_X1 + 90, HANG_X, _k); tish_fy = lerp(FLOOR_Y, HANG_Y, _k * _k);
        tish_frame = 5;
        var _f = min(1, scene_t / 36);                              // фонарь — дугой на край
        lamp_x = lerp(lamp_x0, LAMP_X, _f); lamp_y = lerp(lamp_y0, FLOOR_Y, _f) - sin(_f * pi) * 70;
        if (_f >= 1 && lamp_mode == "fly") { lamp_mode = "ground"; audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 1.2); }
        if (scene_t > 50) { scene = "pick"; scene_t = 0; }
        break;
    case "pick":                                                    // Макс делает шаг и поднимает фонарь
        _m.frozen = true;
        tish_frame = 5 + ((tish_anim div 24) mod 2);
        var _tx = LAMP_X - 18 - SIDE_BW * 0.5;
        if (abs(_m.x - _tx) > 2) { _m.auto_move = sign(_tx - _m.x) * 2; }
        else {
            _m.auto_move = 0;
            scene_t += 1;
            _m.facing = 1;
            if (scene_t == 10) {
                lamp_mode = "max"; global.lantern_away = false;
                audio_play_sound(snd_ui_click, 0, false, 0.5, 0, 1.9);
                T3.theft_done = true; T3.stage = "choice";              // устойчивая точка: фонарь у Макс
                diary_ping();
            }
            if (scene_t == 30) {
                scene = "help_call";
                dialog_seq_start([
                    forest_page("tish", ["Макс... Помоги!"], 2),
                    forest_page("max",  ["Ты украл мой фонарь."]),
                    forest_page("tish", ["Знаю! Только... корень сейчас оборвётся."], 2)
                ], "");
            }
        }
        break;
    case "help_call":
        tish_frame = 5 + ((tish_anim div 24) mod 2);
        if (!_dlg) { scene = "free"; _m.frozen = false; }
        break;

    // ---------- спасение: короткие сценарные действия ----------
    case "box":                                                     // Макс двигает ящик к краю
        _m.frozen = true; scene_t += 1;
        box_x = lerp(BOX_X0, BOX_X1, min(1, scene_t / 50));
        _m.x = box_x - 16 - SIDE_BW; _m.facing = 1;
        if (scene_t == 1) audio_play_sound(snd_stone_slide, 0, false, 0.4, 0, 1.6);
        if (scene_t >= 50) { T3.rescue_step = "box_placed"; scene = "free"; _m.frozen = false; }
        break;
    case "tie":                                                     // верёвка к столбу, конец — вниз к Тишу
        _m.frozen = true; scene_t += 1;
        rope_drop = min(1, scene_t / 40);
        if (scene_t == 40) { T3.rescue_step = "rope_fixed"; audio_play_sound(snd_ui_click, 0, false, 0.4, 0, 0.9); }
        if (scene_t >= 60) {
            scene = "free"; _m.frozen = false;
            dialog_seq_start([forest_page("tish", ["Держу!"], 2)], "");
        }
        break;
    case "pull":                                                    // вытащить: короткое усилие, без быстрых нажатий
        _m.frozen = true; scene_t += 1;
        _m.facing = -1;
        if (scene_t mod 30 == 1) audio_play_sound(snd_stone_slide, 0, false, 0.25, 0, 0.7);   // натяжение верёвки
        pull_k = min(1, scene_t / 110);
        tish_x = lerp(HANG_X, SIT_X, max(0, (pull_k - 0.7) / 0.3));
        tish_fy = lerp(HANG_Y, FLOOR_Y, min(1, pull_k / 0.7));
        tish_frame = (pull_k < 0.7) ? 5 : 7; tish_face = -1;
        if (scene_t == 130) {
            T3.tish_outcome = "rescued"; T3.stage = "resolved";      // итог фиксируется после вытягивания
            diary_ping();
            scene = "rescued_talk";
            dialog_seq_start([
                forest_page("tish", ["Ты сейчас столкнёшь меня обратно?"], 2),
                forest_page("max",  ["Нет."]),
                forest_page("tish", ["Тогда зачем ты помогла?"]),
                forest_page("max",  ["Потому что ты мог упасть.", "Но фонарь я тебе больше не дам."])
            ], "");
        }
        break;
    case "rescued_talk":
        tish_frame = 7;
        if (!_dlg) { scene = "free"; _m.frozen = false; }
        break;
    case "leave_talk":                                              // уход: итог — только на пути к мечу
        _m.frozen = true;
        if (!_dlg) {
            T3.tish_outcome = "left"; T3.stage = "resolved";
            diary_ping();
            leaving = true; _m.frozen = false;
            trial3_goto(rm_trial3_sword, "left");
        }
        break;
}
if ((scene != "free" && scene != "follow") || _dlg || global.control_locked || unlock_wait > 0) exit;   // в «follow» — только переходы

// ---------- СВОБОДНОЕ УПРАВЛЕНИЕ ----------
var _pending = T3.theft_done && T3.tish_outcome == "pending";
if (_pending) tish_frame = 5 + ((tish_anim div 24) mod 2);     // держится за корень — тихо, без криков
else if (T3.tish_outcome == "rescued") tish_frame = 7;

// ближайший предмет для [E]
var _e = keyboard_check_pressed(ord("E"));
var _best = "", _bd = 999;
var _cand = [];
if (_pending && T3.tish_intent == "help") {
    var _n = trial3_rescue_n();
    if (_n == 0) array_push(_cand, ["rope", ROPE_X]);
    if (_n <= 1) array_push(_cand, ["box", box_x]);
    if (_n <= 2) array_push(_cand, ["pillar", PILLAR_X]);
    if (_n == 3) array_push(_cand, ["pull", BOX_X1]);
} else if (_pending) array_push(_cand, ["edge", CH_X1 - 40]);
if (T3.tish_outcome == "rescued") array_push(_cand, ["tish", SIT_X]);
for (var i = 0; i < array_length(_cand); i++) { var _d = abs(_mx - _cand[i][1]); if (_d < 34 && _d < _bd) { _bd = _d; _best = _cand[i][0]; } }
switch (_best) {
    case "edge":   hint_txt = "[E] Тиш";                 hint_x = CH_X1 - 40; break;
    case "rope":   hint_txt = "[E] Взять верёвку";       hint_x = ROPE_X;     break;
    case "box":    hint_txt = "[E] Подвинуть ящик к краю"; hint_x = box_x;   break;
    case "pillar": hint_txt = "[E] Привязать верёвку";   hint_x = PILLAR_X;   break;
    case "pull":   hint_txt = "[E] Тянуть";              hint_x = BOX_X1;     break;
    case "tish":   hint_txt = "[E] Тиш";                 hint_x = SIT_X;      break;
}
if (_e && _best != "") {
    var _rn = trial3_rescue_n();
    switch (_best) {
        case "edge": open_choice(false); exit;
        case "rope":
            T3.rescue_step = "rope_taken";
            float_txt = "Верёвка"; float_t = 80;
            audio_play_sound(snd_ui_click, 0, false, 0.4, 0, 1.4);
            exit;
        case "box":
            if (_rn == 0) { if (say_cd <= 0) { say_cd = 60; say(["Сначала нужна верёвка."]); } exit; }
            scene = "box"; scene_t = 0; exit;
        case "pillar":
            if (_rn == 0) { if (say_cd <= 0) { say_cd = 60; say(["Сначала нужна верёвка."]); } exit; }
            if (_rn == 1) { if (say_cd <= 0) { say_cd = 60; say(["Сначала подвину ящик к краю.", "С ящика я дотянусь."]); } exit; }
            scene = "tie"; scene_t = 0; exit;
        case "pull":
            scene = "pull"; scene_t = 0; exit;
        case "tish":
            dialog_seq_start([forest_page("tish", ["Я... здесь немного посижу."])], ""); exit;
    }
}

// ---------- ПЕРЕХОДЫ ----------
// назад в коридор — это возврат, не «бросила Тиша»: сцена ждёт
if (_m.x <= 0 && (keyboard_check(vk_left) || keyboard_check(ord("A")))) {
    leaving = true;
    trial3_goto(rm_trial3_corridor, "right");
    exit;
}
// дальше, к мечу: до кражи — не пройти (Тиш ведёт), до итога — выбор
if (_mx >= EXIT_X) {
    if (!T3.theft_done) { _m.x = EXIT_X - 30; exit; }
    if (T3.tish_outcome != "pending") { leaving = true; trial3_goto(rm_trial3_sword, "left"); exit; }
    if (T3.tish_intent == "leave") {
        scene = "leave_talk";
        dialog_seq_start([forest_page("max", ["Я хотела тебе помочь.", "А ты решил оставить меня здесь одну."])], "");
        exit;
    }
    _m.x = EXIT_X - 40 - SIDE_BW;                 // остаётся в комнате
    open_choice(true);
}
