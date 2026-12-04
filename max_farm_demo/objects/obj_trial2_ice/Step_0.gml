// ===== ВТОРОЕ ИСПЫТАНИЕ (STEP) =====
flick += 1;
if (bad_t > 0) bad_t -= 1;
if (banner_t > 0) banner_t -= 1;
if (float_t > 0) float_t -= 1;
if (doorway_cd > 0) doorway_cd -= 1;
for (var i = array_length(parts) - 1; i >= 0; i--) {
    var p = parts[i]; p.vy += 0.05; p.x += p.vx; p.y += p.vy; p.life -= 1;
    if (p.life <= 0) array_delete(parts, i, 1);
}
if (irandom(14) == 0) array_push(parts, { x: random_range(FLOOR_X1, FLOOR_X2), y: FLOOR_Y1 - 40, vx: random_range(-0.2, 0.2), vy: 0.4, life: 200, c: make_color_rgb(220, 236, 250) });   // редкие снежинки

// --- скольжение плиты ---
if (!is_undefined(anim)) {
    anim.t += 1;
    if (anim.t >= ANIM_LEN) {
        anim = undefined;
        if (is_goal()) { on_solved(); exit; }
        if (exit_pending) leave_puzzle();
    }
}

// --- решение: свечение линий, звон, раскол корки, реплика ---
if (solve_t >= 0 && solve_t < 999) {
    solve_t += 1;
    if (solve_t == 1 || solve_t == 12) audio_play_sound(snd_ui_click, 0, false, 0.6, 0, (solve_t == 1) ? 2.2 : 2.8);   // звон
    if (solve_t == 41) { audio_play_sound(snd_rock_land, 0, false, 0.3, 0, 2.0); add_parts(cell_x(4) + 16, cell_y(4) + 16, 14, make_color_rgb(210, 236, 255)); }
    if (solve_t == 90) { solve_t = 999; say(["Получилось! И пальцы ещё на месте."]); }
}
// --- дверь: приоткрывается -> открыта, потом реплика ---
if (door_t >= 0 && door_t < 999) {
    door_t += 1;
    if (door_t == 70) { door_t = 999; say(["Надеюсь, дальше будет немного теплее."]); }
}

// ---------- РЕЖИМ ГОЛОВОЛОМКИ ----------
if (mode == "puzzle") {
    if (instance_exists(obj_ui_dialog_seq)) { dlg_cd = 2; exit; }
    if (dlg_cd > 0) { dlg_cd -= 1; exit; }
    if (hint_t > 0) hint_t -= 1;
    // застряли (12 сдвигов или минута) — Макс один раз говорит, и дальше нужная плита мигает сама после каждого хода
    puzzle_t += 1;
    if (!help_said && (moves_n >= 12 || puzzle_t >= 3600) && is_undefined(anim)) {
        help_said = true;
        say(["Хм. Кажется, я хожу по кругу.", "Подскажу себе: мигает та плита, которую надо сдвинуть."]);
        exit;
    }
    if (help_said && hint_t == 0 && is_undefined(anim)) {
        hint_cell = next_hint();
        if (hint_cell >= 0) { hint_t = 100000; cur = hint_cell; }   // мигает и рамка на ней, пока не сдвинут (try_move сбрасывает hint_t)
    }
    var _ok  = keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter);
    var _esc = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace);
    if (confirm_reset) {                                           // «Сбросить узор?»
        if (_ok) {
            T2.board = TRIAL2_START; cur = 7; confirm_reset = false; hint_t = 0;
            audio_play_sound(snd_stone_slide, 0, false, 0.4, 0, 1.2);
        } else if (_esc || keyboard_check_pressed(ord("N"))) confirm_reset = false;
        exit;
    }
    if (_esc) { if (is_undefined(anim)) leave_puzzle(); else exit_pending = true; exit; }
    if (keyboard_check_pressed(ord("R")) && is_undefined(anim)) { confirm_reset = true; exit; }
    if (keyboard_check_pressed(ord("H")) && is_undefined(anim)) {    // подсказка: курсор на нужную плиту и мигание
        hint_cell = next_hint();
        if (hint_cell >= 0) { cur = hint_cell; hint_t = 90; audio_play_sound(snd_ui_click, 0, false, 0.4, 0, 1.8); }
        exit;
    }
    // курсор
    var _cx = cur mod 3, _cy = cur div 3;
    if (keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"))) _cx = max(0, _cx - 1);
    if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) _cx = min(2, _cx + 1);
    if (keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"))) _cy = max(0, _cy - 1);
    if (keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"))) _cy = min(2, _cy + 1);
    cur = _cy * 3 + _cx;
    if (_ok) try_move(cur);
    // мышь — тот же обработчик хода
    if (mouse_check_button_pressed(mb_left)) {
        var _mx = mouse_x - CX, _my = mouse_y - CY;
        if (_mx >= 0 && _my >= 0 && _mx < 96 && _my < 96) { cur = (_my div 32) * 3 + (_mx div 32); try_move(cur); }
    }
    exit;
}

// ---------- ОБЫЧНЫЙ РЕЖИМ: Макс ходит ----------
if (!instance_exists(obj_max)) exit;
var _f = max_feet(), _fx = _f[0], _fy = _f[1];

// после вступительных реплик — сразу в режим головоломки (то же нажатие E не делает ход: ввод со следующего кадра)
if (pending_puzzle && !instance_exists(obj_ui_dialog_seq)) { pending_puzzle = false; enter_puzzle(); exit; }

// первая реплика при входе
if (!T2.intro_seen && intro_t > 0) {
    intro_t -= 1;
    if (intro_t == 0 && !global.control_locked) { T2.intro_seen = true; say(["Бр-р... А снаружи вообще-то лето."]); }
}

// назад, в арену стража (проход внизу)
if (_fy > FLOOR_Y2 + 14 && _fx > ENT_X1 && _fx < ENT_X2 && !global.control_locked) {
    global.side_spawn = "trial2";
    global.control_locked = true;
    room_goto(rm_cave_arena);
    exit;
}
// открытая дверь: проход в коридор третьего испытания (вид сбоку). Само отпирание не переносит Макс.
if (T2.door_open && _fy < FLOOR_Y1 - 6 && abs(_fx - DOOR_X) < 26 && !global.control_locked) {
    trial3_goto(rm_trial3_corridor, "left");
    exit;
}

if (global.control_locked || !keyboard_check_pressed(ord("E"))) exit;

// 1) ключ в середине поля (центр должен быть свободен)
var _kx = cell_x(4) + 16, _ky = cell_y(4) + 16;
if (T2.board[4] == 0 && !T2.key_collected && abs(_fx - _kx) < 20 && _fy > _ky - 18 && _fy < _ky + 22) {
    if (!T2.solved) {
        if (!T2.frozen_hint_seen) { T2.frozen_hint_seen = true; say(["Всё ещё примёрз. Значит, дело в рисунке..."]); }
    } else if (solve_t >= 999) {
        quest_item_add("silver_key");
        if (array_contains(global.quest_items, "silver_key")) {         // флаг — только после успешной выдачи
            T2.key_collected = true;
            float_txt = "Серебряный ключ"; float_t = 100;
            add_parts(_kx, _ky, 12, make_color_rgb(236, 240, 250));
            audio_play_sound(snd_ui_click, 0, false, 0.5, 0, 2.4);
            global.diary_has_new = true; global.diary_was_read = false;
        }
    }
    exit;
}
// 2) передний край поля — режим головоломки
if (!T2.solved && _fx > BX && _fx < BX + 128 && _fy >= BY + 120 && _fy < BY + 160) {
    if (!T2.key_seen) {
        T2.key_seen = true;
        dialog_seq_start([
            forest_page("max", ["Вот и ключ. Конечно, просто на полочке", "его оставить было нельзя."]),
            forest_page("max", ["Ого. Они сами скользят. Только подтолкнуть надо."])
        ], "");
        pending_puzzle = true;
    } else enter_puzzle();
    exit;
}
// 3) табличка-образец на стене
if (_fx > HX && _fx < HX + 112 && _fy < FLOOR_Y1 + 40) {
    dialog_seq_start([{ who: "sign", speaker: "Надпись на табличке:", lines: ["«Верни зиме её рисунок -", "и она отпустит то, что хранит»."] }], "");
    exit;
}
// 4) серебряная дверь
if (!T2.door_open && abs(_fx - DOOR_X) < 40 && _fy < FLOOR_Y1 + 40) {
    if (!T2.key_collected || !array_contains(global.quest_items, "silver_key")) {
        say(["Серебряный замок. Кажется, ключ как раз подо льдом."]);
    } else {
        // один шаг: ключ проверен -> дверь открыта, испытание пройдено, ключ израсходован, проём свободен
        T2.door_open = true;
        quest_item_remove("silver_key");
        if (instance_exists(door_block)) instance_destroy(door_block);
        door_block = noone;
        door_t = 0; banner_t = 240;
        audio_play_sound(snd_stone_slide, 0, false, 0.6, 0, 1.3);
        global.diary_has_new = true; global.diary_was_read = false;
    }
    exit;
}
