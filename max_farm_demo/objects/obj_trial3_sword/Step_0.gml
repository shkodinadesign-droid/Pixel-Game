// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ЗАЛ ХРАНИТЕЛЯ (STEP) =====
flick += 1;
if (unlock_wait > 0) { unlock_wait -= 1; if (unlock_wait == 0) global.control_locked = false; }
if (float_t > 0) float_t -= 1;
cave_fx_step();
var _m = max_side;
if (!instance_exists(_m) || leaving) exit;
var _mx = _m.x + SIDE_BW * 0.5;
if (!T3.keeper_talk_seen) keeper_alpha = clamp(1 - (abs(_mx - KEEPER_X) - 360) / 160, 0, 1);   // проявляется в свете фонаря

// разговор закончился — меч
if (talk_phase == "talk" && !instance_exists(obj_ui_dialog_seq)) {
    talk_phase = "";
    T3.keeper_talk_seen = true;
    give_sword();
}
near_keeper = false; near_altar = false;
if (unlock_wait > 0 || global.control_locked) exit;

// хранитель: реакция на исход + общая часть (один раз)
if (!T3.keeper_talk_seen && _mx > KEEPER_X - 220) {
    keeper_alpha = 1; _m.facing = 1;
    var _pages = [];
    if (T3.tish_outcome == "rescued") {
        array_push(_pages,
            forest_page("keeper", ["Ты вернулась, хотя могла уйти."]),
            forest_page("max",    ["Я всё ещё на него злюсь."]),
            forest_page("keeper", ["И всё-таки протянула верёвку."]));
    } else {
        array_push(_pages,
            forest_page("keeper", ["Дальше тебе самой решать, кому доверять."]),
            forest_page("max",    ["После этой пещеры я буду осторожнее."]));
    }
    array_push(_pages,
        forest_page("keeper", ["Три испытания позади. Держи - Меч героя.", "Дальше лес будет сложнее."]),
        forest_page("max",    ["Надеюсь, мне не придётся сразу им махать."]));
    talk_phase = "talk";
    dialog_seq_start(_pages, "");
    exit;
}
// меч на алтаре (если выдача не удалась — взять позже)
near_altar  = T3.keeper_talk_seen && !T3.sword_received && abs(_mx - ALTAR_X) < 40;
near_keeper = T3.keeper_talk_seen && !near_altar && abs(_mx - KEEPER_X) < 50;
if (keyboard_check_pressed(ord("E"))) {
    if (near_altar) { give_sword(); exit; }
    if (near_keeper) { dialog_seq_start([forest_page("keeper", ["Иди. Выход наружу - справа, где светлее."])], ""); exit; }
}

// переходы: налево — назад к настилу, направо — наружу, к скалам тайного леса
if (_m.x <= 0 && (keyboard_check(vk_left) || keyboard_check(ord("A")))) {
    leaving = true;
    trial3_goto(rm_trial3_tish, "right");
} else if (_m.x >= room_width - SIDE_BW - 1 && T3.keeper_talk_seen) {
    leaving = true;
    global.next_spawn_tag = undefined;
    global.next_spawn_x   = MYSTIC_CAVE_SPAWN_X;
    global.next_spawn_y   = MYSTIC_CAVE_SPAWN_Y;
    global.spawn_facing   = "down";
    global.control_locked = true;
    room_goto(rm_mystic_forest);
}
