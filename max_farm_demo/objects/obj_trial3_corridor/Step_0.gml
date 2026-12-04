// ===== ТРЕТЬЕ ИСПЫТАНИЕ — КОРИДОР (STEP) =====
flick += 1;
if (unlock_wait > 0) { unlock_wait -= 1; if (unlock_wait == 0) global.control_locked = false; }
cave_fx_step();
var _m = max_side;
if (!instance_exists(_m) || leaving) exit;
var _mx = _m.x + SIDE_BW * 0.5;

// --- Тиш ---
tish_anim += 1;
if (tish_state == "follow") tish_follow(_mx, 46, room_width - 30);

// знакомство закончилось — Тиш идёт рядом
if (intro_phase == "talk" && !instance_exists(obj_ui_dialog_seq)) {
    intro_phase = "";
    T3.tish_intro_seen = true;
    T3.stage = "following";
    tish_state = "follow";
    global.diary_has_new = true; global.diary_was_read = false;
}
if (unlock_wait > 0 || global.control_locked) exit;

// необязательная реплика по пути (один раз, коротко)
if (!T3.corridor_line_seen && _mx > LINE_X) {
    T3.corridor_line_seen = true;
    dialog_seq_start([forest_page("max", ["Интересно, бабушка тоже здесь проходила?.."])], "");
    exit;
}

// знакомство: [E] рядом с Тишем — или он сам тихо окликает, если Макс идёт мимо
if (tish_state == "sit") {
    var _near = abs(_mx - TISH_X) < 60;
    var _pass = _mx > TISH_X - 24;
    if (_pass) _m.x = min(_m.x, TISH_X - 24 - SIDE_BW * 0.5);        // мимо не пройти — сцена одна на всех
    if ((_near && keyboard_check_pressed(ord("E"))) || _pass) {
        var _pages = [];
        if (_pass && !keyboard_check_pressed(ord("E"))) array_push(_pages, forest_page("tish", ["Эй... Подожди."]));
        array_push(_pages,
            forest_page("tish", ["Ты тоже ищешь выход?"]),
            forest_page("max",  ["Я ищу меч. Но выход потом тоже пригодится."]),
            forest_page("tish", ["Я знаю дорогу... Только там темно.", "Можно я пойду рядом с твоим фонарём?"]),
            forest_page("max",  ["Конечно. Я, если честно, тоже", "предпочитаю компанию."]),
            forest_page("tish", ["Меня Тиш зовут."]),
            forest_page("max",  ["А я Макс."]));
        _m.facing = 1;
        intro_phase = "talk";
        dialog_seq_start(_pages, "");
        exit;
    }
}

// переходы: налево — в ледяной зал (к серебряной двери), направо — дальше (только после знакомства)
if (_m.x <= 0 && (keyboard_check(vk_left) || keyboard_check(ord("A")))) {
    leaving = true;
    global.next_spawn_tag = undefined;
    global.next_spawn_x   = 592;           // под открытой серебряной дверью (obj_max — левый верх, ноги на +47)
    global.next_spawn_y   = 186;
    global.spawn_facing   = "down";
    global.control_locked = true;
    room_goto(rm_trial_2_ice);
} else if (_m.x >= room_width - SIDE_BW - 1 && T3.tish_intro_seen) {
    leaving = true;
    trial3_goto(rm_trial3_tish, "left");
}
