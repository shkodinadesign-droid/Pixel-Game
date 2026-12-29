// === КОНТРОЛЛЕР ДНЯ/НОЧИ (STEP) ===
if (!quest_sync_done && instance_exists(obj_max)) { quest_sync_done = true; quest_items_sync(); }

// --- F1: экран отладки квестовых флагов (см. Draw_64) ---
if (keyboard_check_pressed(vk_f1)) show_debug_flags = !show_debug_flags;

// --- Туториал: кнопка на нечётных шагах → переход к следующему ---
var _ts = global.tutorial_farm_step;
if (room == rm_farm && (_ts == 1 || _ts == 3 || _ts == 5)) {
    if (mouse_check_button_pressed(mb_left)) {
        if (dialog_btn_hit()) {   // кнопку ставит dialog_draw_simple в Draw GUI
            global.tutorial_farm_step++; // 1→2, 3→4, 5→6
        }
    }
}

// --- Квест: проверить пекарню — завершается заходом в пекарню ---
if (room == rm_bakery && global.bakery_check_started && !global.bakery_check_done) {
    global.bakery_check_done = true;
}

// --- Квест: собрать яблоки и груши — выполнен, когда в саду фермы не осталось несобранных плодов ---
// Плоды висят на деревьях как obj_apple_on_tree / obj_pear_on_tree (собираются через
// obj_apple_tree_fruit / obj_pear_tree). Пока плод не прочитал своё состояние (collected) — не считаем.
if (room == rm_farm && global.fruit_quest_started && !global.fruit_quest_done
&&  (instance_exists(obj_apple_on_tree) || instance_exists(obj_pear_on_tree))) {
    var _fruit_left  = false;
    var _fruit_ready = true;
    with (obj_apple_on_tree) {
        if (!variable_instance_exists(id, "collected")) _fruit_ready = false;
        else if (!collected) _fruit_left = true;
    }
    with (obj_pear_on_tree) {
        if (!variable_instance_exists(id, "collected")) _fruit_ready = false;
        else if (!collected) _fruit_left = true;
    }
    if (_fruit_ready && !_fruit_left) {
        global.fruit_quest_done      = true;
        global.show_fruit_done_popup = true;
    }
}

// --- Кнопка "Далее" попапа про фрукты ---
if (variable_global_exists("show_fruit_done_popup") && global.show_fruit_done_popup) {
    if (mouse_check_button_pressed(mb_left)) {
        if (dialog_btn_hit()) {
            global.show_fruit_done_popup = false;
        }
    }
}

// --- Кнопка "Далее" подсказки про картофель ---
if (room == rm_bakery && variable_global_exists("show_potato_hint") && global.show_potato_hint) {
    if (mouse_check_button_pressed(mb_left)) {
        if (dialog_btn_hit()) {
            global.show_potato_hint = false;
        }
    }
}

// --- Туториал огорода: запустить шаг 1 когда Макс пришёл в огород с семенами ---
if (room == rm_farm && global.tutorial_farm_step == 0 && instance_exists(obj_max)) {
    if (variable_global_exists("player_inventory")) {
        var _seeds = inventory_get_amount(ITEM_SEED)
                   + inventory_get_amount(ITEM_POTATO_SEED)
                   + inventory_get_amount(ITEM_STRAWBERRY_SEED);
        if (_seeds > 0) global.tutorial_farm_step = 1;
    }
}

// --- Туториал огорода: чётные шаги ждут действия игрока (копать -> сажать -> полить) ---
if (room == rm_farm && variable_global_exists("player_inventory")
&&  (global.tutorial_farm_step == 2 || global.tutorial_farm_step == 4 || global.tutorial_farm_step == 6)) {
    var _seeds_left = inventory_get_amount(ITEM_SEED)
                    + inventory_get_amount(ITEM_POTATO_SEED)
                    + inventory_get_amount(ITEM_STRAWBERRY_SEED);
    var _dug_empty = 0, _planted = 0, _planted_dry = 0;
    with (obj_soil) {
        if (dug && !has_seed) _dug_empty++;
        if (has_seed) { _planted++; if (!watered) _planted_dry++; }
    }
    switch (global.tutorial_farm_step) {
        case 2: // вскопать: хватит ямок под все семена (но не больше 5)
            if (_dug_empty + _planted > 0 && _dug_empty >= min(5, _seeds_left)) global.tutorial_farm_step = 3;
            break;
        case 4: // посадить: семена кончились или вскопанные ямки заняты
            if (_planted > 0 && (_seeds_left <= 0 || _dug_empty == 0)) global.tutorial_farm_step = 5;
            break;
        case 6: // полить: все посаженные грядки политы
            if (_planted > 0 && _planted_dry == 0) global.tutorial_farm_step = 7;
            break;
    }
}

// Тест: ингредиенты для пуддинга (старт с письма, TEST_FROM_PUDDING_LETTER)
if (variable_instance_exists(id, "_need_pudding_ingredients") && _need_pudding_ingredients) {
    if (variable_global_exists("player_inventory")) {
        _need_pudding_ingredients = false;
        inventory_add("milk",     1);
        inventory_add("egg",      1);
        inventory_add("sugar",    1);
        inventory_add(ITEM_APPLE, 1);
    }
}

// Добавить пуддинг в инвентарь для тестирования (после инициализации)
if (variable_instance_exists(id, "_need_pudding_in_inv") && _need_pudding_in_inv) {
    if (variable_global_exists("player_inventory")) {
        _need_pudding_in_inv = false;
        inventory_add("pudding", 1);
    }
}

// --- Положить пуддинг в огород (единственная точка — global.PUDDING_SPOT_X/Y) ---
if (room == rm_farm
&&  global.pudding_ready && !global.pudding_on_porch && !global.frog_night_done
&&  !global.control_locked && instance_exists(obj_max)) {
    var _gx = global.PUDDING_SPOT_X; var _gy = global.PUDDING_SPOT_Y;
    if (point_distance(_gx, _gy, obj_max.x, obj_max.y) < 48 && keyboard_check_pressed(ord("E"))) {
        if (inventory_remove(ITEM_PUDDING, 1)) {
            global.pudding_on_porch = true;
            if (instance_exists(obj_pudding_icon)) {
                obj_pudding_icon.x       = _gx;
                obj_pudding_icon.y       = _gy;
                obj_pudding_icon.visible = true;
            }
            var _dlg = instance_create_depth(0, 0, -9999, obj_ui_dialog_max_pudding_porch);
            _dlg.line1 = "Ну вот. Ужин для неизвестного гостя готов.";
            _dlg.line2 = "";
        } else {
            var _dlg_no = instance_create_depth(0, 0, -9999, obj_ui_dialog_max_pudding_porch);
            _dlg_no.line1 = "Ой, у меня нет пуддинга...";
            _dlg_no.line2 = "Сначала приготовлю его в пекарне.";
        }
    }
}

// --- Взять карту лягушонка (один раз) ---
if (room == rm_farm
&&  global.magic_map_placed && !global.magic_map_taken
&&  !global.control_locked
&&  instance_exists(obj_frog_map) && instance_exists(obj_max)) {
    var _map = instance_find(obj_frog_map, 0);
    if (point_distance(_map.x, _map.y, obj_max.x, obj_max.y) < 48) {
        if (keyboard_check_pressed(ord("E"))) {
            global.magic_map_taken = true;
            global.diary_has_new   = true;  // новая цель: "Показать карту Джастину"
            global.diary_was_read  = false;
            instance_destroy(_map);
            instance_create_depth(0, 0, -9999, obj_ui_dialog_max_map);
        }
    }
}

// --- Ночная сцена: запускается на ферме после сна (см. обработку сна) ---
if (room == rm_farm && global.frog_night_pending && !instance_exists(obj_cutscene_frog_night)) {
    global.frog_night_pending = false;
    instance_create_depth(0, 0, -9999, obj_cutscene_frog_night);
}

// --- Утро после ночной сцены: Макс просыпается и вспоминает про пуддинг ---
if (room == rm_house_inside && global.frog_morning_dialog && !global.control_locked) {
    global.frog_morning_dialog = false;
    dialog_seq_start([
        forest_page("max", ["Ох... Уже утро?", "Ничего себе, как льёт."]),
        forest_page("max", ["Всю ночь снилось что-то странное.", "Будто кто-то шуршал в огороде", "и чавкал. Очень довольно чавкал."]),
        forest_page("max", ["Пуддинг! Я же оставила его на камне."]),
        forest_page("max", ["Если его съели ежи, я обижусь.", "Бабушка обещала сюрприз, а не ежей."]),
        forest_page("max", ["Ладно. Надо сходить к огороду,", "пока дождь не размыл всё до крошки."])
    ], "");
}

// --- Утро после сцены: Макс подходит к камню и видит пустую миску (один раз) ---
if (room == rm_farm && global.frog_night_done && global.pudding_bowl_empty && !global.magic_map_taken
&&  !global.frog_bowl_seen && !global.control_locked && instance_exists(obj_max)
&&  point_distance(global.PUDDING_SPOT_X, global.PUDDING_SPOT_Y, obj_max.x, obj_max.y) < 100) {
    global.frog_bowl_seen = true;
    dialog_seq_start([
        forest_page("max", ["Миска пустая. Вылизана до блеска."]),
        forest_page("max", ["Ни крошки... Даже дождь не помог", "ничего тут спрятать."]),
        forest_page("max", ["Кто бы это ни был, вкус у него", "хороший."]),
        forest_page("max", ["А это что? Под миской что-то лежит.", "И оно совсем сухое."])
    ], "");
}

// Тест-старт: день 4 сразу в тайной комнате (TEST_DAY4_SECRET_ROOM)
if (variable_instance_exists(id, "_need_secret_room_start") && _need_secret_room_start) {
    _need_secret_room_start = false;
    global.next_spawn_tag = undefined;
    global.next_spawn_x   = 288;
    global.next_spawn_y   = 430;
    global.spawn_facing   = "up";
    room_goto(rm_secret_room);
    exit;
}

// Вход в новую комнату: бродячая лавка кота Мау, если она сегодня здесь (scr_battle)
if (!variable_instance_exists(id, "_ws_room") || _ws_room != room) { _ws_room = room; wshop_room_enter(); }

// Тест-старт: подготовка к лесу вся сделана (TEST_FROM_SORTIE) — на ферме у дома; ch2_step сам запустит «Макс достаёт меч»
if (variable_instance_exists(id, "_need_sortie_start") && _need_sortie_start) {
    _need_sortie_start = false;
    if (inventory_get_amount("flask") + inventory_get_amount("flask_water") < 1) inventory_add("flask_water", 1);
    if (ch2_food_count() < 2) { inventory_add("potato_pie", 1); inventory_add("carrot_muffin", 1); }
    if (inventory_get_amount("plantain_balm") < PREP_BALMS) inventory_add("plantain_balm", PREP_BALMS - inventory_get_amount("plantain_balm"));
    var _sp = SPICE_IDS; for (var k = 0; k < array_length(_sp); k++) if (inventory_get_amount(_sp[k]) < 1) inventory_add(_sp[k], 1);   // тест: по приправе Мау — попробовать в готовке
    wshop_force_random();   // тест: лавка Мау сегодня точно есть — в случайном месте в глубине тропы (12-28)
    global.coins = max(global.coins, 500);
    global.next_spawn_tag = undefined;
    global.control_locked = true;
    if (variable_instance_exists(id, "_sortie_in_mystic") && _sortie_in_mystic) {   // TEST_START_MYSTIC: начало чащи с пещерой
        global.next_spawn_x = MYSTIC_SPAWN_X; global.next_spawn_y = MYSTIC_SPAWN_Y; global.spawn_facing = "right";
        room_goto(rm_mystic_forest);
        exit;
    }
    global.next_spawn_x   = 454;
    global.next_spawn_y   = 227;
    global.spawn_facing   = "down";
    room_goto(rm_farm);
    exit;
}

// Тест-старт: Мэгги в «Геройских буднях» пройдена (TEST_FROM_MAGGIE_CH2) — как выход из дома Мэгги
if (variable_instance_exists(id, "_need_maggie_start") && _need_maggie_start) {
    _need_maggie_start = false;
    if (inventory_get_amount("flask") + inventory_get_amount("flask_water") < 1) inventory_add("flask_water", 1);   // фляга с водой от Мэгги
    global.coins = max(global.coins, 500);  // тест подготовки (с запасом): меч, поливалка, рецепты доктора, травы и мёд медвежонка
    global.next_spawn_tag = undefined;
    global.next_spawn_x   = 423;
    global.next_spawn_y   = 626;
    global.spawn_facing   = "down";
    global.control_locked = true;
    room_goto(rm_village);
    exit;
}

// Тест-старт: Меч героя уже у Макс (TEST_FROM_SWORD) — как выход из зала меча в тайный лес
if (variable_instance_exists(id, "_need_sword_start") && _need_sword_start) {
    _need_sword_start = false;
    global.next_spawn_tag = undefined;
    global.next_spawn_x   = MYSTIC_CAVE_SPAWN_X;
    global.next_spawn_y   = MYSTIC_CAVE_SPAWN_Y;
    global.spawn_facing   = "down";
    global.control_locked = true;
    room_goto(rm_mystic_forest);
    exit;
}

// Тест-старт: сразу во второе испытание (TEST_FROM_TRIAL2) — как выход из арены стража
if (variable_instance_exists(id, "_need_trial2_start") && _need_trial2_start) {
    _need_trial2_start = false;
    global.next_spawn_tag = undefined;
    global.next_spawn_x   = 464;
    global.next_spawn_y   = 430;
    global.spawn_facing   = "up";
    global.control_locked = true;
    room_goto(rm_trial_2_ice);
    exit;
}

// Тест-старт: сразу в пещеру (TEST_FROM_CAVE)
if (variable_instance_exists(id, "_need_cave_start") && _need_cave_start) {
    _need_cave_start = false;
    global.side_spawn = "left";
    room_goto(rm_cave);
    exit;
}

// Тест-старт день 3: перенести Макса в дом на первом кадре
if (variable_instance_exists(id, "_need_house_start") && _need_house_start) {
    _need_house_start = false;
    global.next_spawn_x = 336;   // у кровати (дом по центру, b81)
    global.next_spawn_y = 320;
    room_goto(rm_house_inside);
    exit;
}

// --- Таймер: Мэгги приносит дневник после туториала ---
if (variable_instance_exists(id, "meggie_diary_timer") && meggie_diary_timer > 0) {
    meggie_diary_timer--;
    if (meggie_diary_timer == 0) {
        meggie_diary_timer = -1;
        if (!variable_global_exists("has_diary") || !global.has_diary) {
            global.has_diary          = true;
            global.diary_appear_alpha = 1;
            global.diary_has_new      = true;
            global.diary_was_read     = false;
            if (!variable_global_exists("meggi_intro_done")) global.meggi_intro_done = false;
            global.meggi_intro_done   = true;
        }
        meggie_diary_msg_timer = 210; // ~3.5 сек сообщение
    }
}
if (variable_instance_exists(id, "meggie_diary_msg_timer") && meggie_diary_msg_timer > 0) {
    meggie_diary_msg_timer--;
}

// --- Диалог о фруктах: запустить когда Макс вышла на ферму после пирога ---
if (!show_fruit_quest_dlg
&&  variable_global_exists("fruit_quest_pending") && global.fruit_quest_pending
&&  room == rm_farm && instance_exists(obj_max)
&&  !(variable_global_exists("control_locked") && global.control_locked)) {
    global.fruit_quest_pending  = false;
    show_fruit_quest_dlg        = true;
    fruit_quest_dlg_click_prev  = mouse_check_button(mb_left);
    global.control_locked       = true;
}

// Кнопка диалога о фруктах
if (show_fruit_quest_dlg) {
    var _fclk = mouse_check_button(mb_left);
    var _fadv = (!fruit_quest_dlg_click_prev && _fclk && dialog_btn_hit())
             || keyboard_check_pressed(vk_return)
             || keyboard_check_pressed(vk_space);
    fruit_quest_dlg_click_prev = _fclk;
    if (_fadv) {
        show_fruit_quest_dlg       = false;
        global.control_locked      = false;
        global.fruit_quest_started = true;
        global.diary_has_new       = true;
        global.diary_was_read      = false;
    }
}

// --- Обработка сна ---
if (is_sleeping) {
    sleep_fade += 0.02;
    if (sleep_fade >= 1) {
        // Полное затемнение — переход на новый день
        day_start_new();
        sleep_fade = 1;
        is_sleeping = false;

        // Пуддинг оставлен в огороде — ночью приходит лягушонок (сцена на ферме)
        if (global.pudding_on_porch && !global.frog_night_done) {
            global.frog_night_pending = true;
            global.next_spawn_x = 496;  // у двери дома (Макс скрыта на время сцены)
            global.next_spawn_y = 240;
            room_goto(rm_farm);
        }
    }
    exit;
}

// Плавное осветление после сна
if (sleep_fade > 0) {
    sleep_fade -= 0.02;
    sleep_fade = max(0, sleep_fade);
}

// --- Тик времени (стоит, пока идёт разговор, который не должен съедать время — global.clock_paused) ---
if (!global.clock_paused) minute_timer += 1;
if (minute_timer >= minute_length) {
    minute_timer = 0;
    minute += 1;

    if (minute >= 60) {
        minute = 0;
        hour += 1;

        // Полночь — принудительный сон
        if (hour >= 24) {
            day_force_sleep();
        }
    }
}

// --- Обновление фазы дня ---
if (hour >= 6 && hour < 12) {
    phase = "morning";
    target_darkness = 0;
} else if (hour >= 12 && hour < 18) {
    phase = "day";
    target_darkness = 0;
} else if (hour >= 18 && hour < 21) {
    phase = "evening";
    // Постепенное затемнение: 18:00=0, 21:00=0.4
    target_darkness = (hour - 18 + minute/60) / 3 * 0.4;
} else {
    phase = "night";
    // Ночь: 21:00=0.4, 24:00=0.7
    target_darkness = 0.4 + (hour - 21 + minute/60) / 3 * 0.3;
}

// --- Утреннее приветствие Дня 2 (встроенный диалог в obj_day_controller) ---
if (day_index == 2 && hour >= 6 && !day2_morning_shown && room == rm_farm) {
    day2_morning_shown  = true;
    show_morning_dialog = true;
    morning_dlg_click_prev = mouse_check_button(mb_left);
    global.control_locked  = true;
}

// Обработка кнопки встроенного утреннего диалога
if (show_morning_dialog) {
    morning_dlg_cup_anim++;
    var _clk = mouse_check_button(mb_left);
    var _adv = (!morning_dlg_click_prev && _clk && dialog_btn_hit())
             || keyboard_check_pressed(vk_return)
             || keyboard_check_pressed(vk_space);
    morning_dlg_click_prev = _clk;

    if (_adv) {
        show_morning_dialog   = false;
        global.control_locked = false;
    }
}

// --- Майли: приходит сразу после того как Макс выпила кофе (День 2) ---
if (!variable_global_exists("miley_visited")) global.miley_visited = false;
if (day_index == 2 && !global.miley_visited && !miley_active && room == rm_bakery) {
    var _dlg_done = variable_global_exists("coffee_dialog_done") && global.coffee_dialog_done;
    if (_dlg_done) {
        miley_active     = true;
        miley_state      = "entering";
        miley_x          = 220;   // вход пекарни (как у Джастина)
        miley_y          = 740;
        miley_xscale     = 1;
        miley_enter_wp   = 0;
        miley_dlg_step   = 1;
        miley_dlg_show   = false;
        miley_brew_timer = 0;
        miley_mug_t      = -1.0;
    }
}

// --- Джастин приходит на ферму поблагодарить за пирог и познакомиться (день 3+, один раз) ---
// Пирог отдан в прошлые дни; с 10:00 до 17:00; Макс свободна (нет диалогов, меню, письма, обучения, сна).
// Не успела — визит переносится на следующий день. Ни на что не влияет: пуддинг и ночь от него не зависят.
if (room == rm_farm && day_index >= 3 && !global.justin_farm_talk_done && global.justin_day2_done
&&  day_index > global.justin_pie_day && hour >= 10 && hour < 17
&&  !global.control_locked && !is_sleeping && sleep_fade <= 0 && instance_exists(obj_max)
&&  global.tutorial_farm_step >= 7
&&  !instance_exists(obj_justin_farm_visit) && !instance_exists(obj_ui_letter) && !instance_exists(obj_diary)
&&  !instance_exists(obj_maggie_day2) && !instance_exists(obj_grandma_Maggie) && !instance_exists(obj_neighbor)
&&  !instance_exists(obj_cutscene_frog_night)) {
    justin_visit_timer++;
    if (justin_visit_timer >= 240) {                              // ~4 с свободной игры на ферме
        justin_visit_timer = 0;
        instance_create_depth(0, 0, 0, obj_justin_farm_visit);
    }
} else justin_visit_timer = 0;

// --- Тоби (почтальон): заказ пиццы — после Джастина и Майли (с дня 2); вечером с 17:00 забирает готовую пиццу,
//     а если Макс опоздала — в любой из следующих дней (заказ не проваливается) ---
if (room == rm_bakery && !instance_exists(obj_toby) && !miley_active
&&  !(variable_global_exists("control_locked") && global.control_locked)) {
    var _justin_ok = variable_global_exists("justin_day2_done") && global.justin_day2_done;
    var _miley_ok  = variable_global_exists("miley_visited")    && global.miley_visited;
    var _visit = "";
    if (!global.toby_order_taken && day_index >= 2 && _justin_ok && _miley_ok && !instance_exists(obj_justin_day2)) {
        _visit = "order";
    } else if (global.toby_order_taken && !global.toby_pizza_done
           && (hour >= 17 || day_index > global.toby_order_day) && inventory_get_amount(ITEM_PIZZA) > 0) {
        _visit = "pickup";
    }
    // «Геройские будни» (scr_chapter2): заказ пирога после новых посадок
    var _who = "toby";
    if (_visit == "" && ch2_active()) {
        var C2 = global.ch2;
        if (C2.toby == "none" && C2.planted_watered)                                     _visit = "pie_order";
        else if (C2.toby == "ordered" && inventory_get_amount("potato_pie") > 0)         _visit = "pie_pickup";
        // Джастин за кофе больше не приходит — Макс сама идёт к нему домой (obj_justin_home, scr_chapter2)
    }
    if (_visit != "") {
        toby_timer++;
        if (toby_timer >= 180) {                                   // ~3 с после того, как всё готово
            toby_timer = 0;
            instance_create_depth(236, 788, -400, obj_toby, { visit: _visit, who: _who });
        }
    } else toby_timer = 0;
}

ch2_step();   // «Геройские будни»: Кекс дома, финальная реплика (scr_chapter2)

// --- Напоминание посадить семена (День 1, полдень) ---
if (day_index == 1 && hour >= 12 && !seed_reminder_shown) {
    seed_reminder_shown = true;
    var _any_seeded = false;
    with (obj_soil) {
        if (has_seed) { _any_seeded = true; break; }
    }
    if (!_any_seeded && !instance_exists(obj_ui_dialog_seed_reminder)) {
        global.control_locked = true;
        var _lyr = layer_get_id("GUI");
        if (_lyr == -1) _lyr = layer_get_id("Instances_2");
        if (_lyr == -1) _lyr = layer_get_id("Instances");
        instance_create_layer(0, 0, _lyr, obj_ui_dialog_seed_reminder);
    }
}

// --- Плавное изменение затемнения ---
if (darkness < target_darkness) {
    darkness = min(darkness + darkness_speed, target_darkness);
} else if (darkness > target_darkness) {
    darkness = max(darkness - darkness_speed, target_darkness);
}


// --- Майли (встроенная state machine) ---
if (miley_active && room == rm_bakery) {
    switch (miley_state) {

        // --- Майли входит со входа как Джастин: (220,740)→(220,570)→(160,356 прилавок) ---
        case "entering":
            var _entry_tx, _entry_ty;
            if (miley_enter_wp == 0) {
                _entry_tx = 220; _entry_ty = 570; // wp1
            } else {
                _entry_tx = 160; _entry_ty = 356; // прилавок (та же точка что у Джастина)
            }
            var _mdist = point_distance(miley_x, miley_y, _entry_tx, _entry_ty);
            if (_mdist > 8) {
                var _mdir = point_direction(miley_x, miley_y, _entry_tx, _entry_ty);
                miley_x      = round(miley_x + lengthdir_x(miley_move_speed, _mdir));
                miley_y      = round(miley_y + lengthdir_y(miley_move_speed, _mdir));
                miley_xscale = (cos(degtorad(_mdir)) < 0) ? -1 : 1;
                miley_dir    = _mdir;   // для выбора спрайта ходьбы вверх/вниз в Draw_64
            } else {
                if (miley_enter_wp == 0) {
                    miley_enter_wp = 1; // идём к прилавку
                } else {
                    // Дошла до прилавка — запускаем диалог
                    if (instance_exists(obj_max)) {
                        obj_max.sprite_index     = spr_max_idle_up;
                        obj_max.direction_facing = "up";
                        obj_max.image_speed      = 0;
                        obj_max.image_index      = 0;
                    }
                    miley_xscale         = -1;
                    miley_dlg_show       = true;
                    miley_dlg_step       = 1;
                    miley_dlg_click_prev = mouse_check_button(mb_left);
                    global.control_locked = true;
                    miley_state          = "talking";
                }
            }
            break;

        // --- Диалог шаги 1–2: Майли просит кофе, Макс соглашается ---
        case "talking":
            if (miley_dlg_show) {
                var _mclk = mouse_check_button(mb_left);
                var _madv = (!miley_dlg_click_prev && _mclk && dialog_btn_hit())
                          || keyboard_check_pressed(vk_return)
                          || keyboard_check_pressed(vk_space);
                miley_dlg_click_prev = _mclk;
                if (_madv) {
                    if (miley_dlg_step < 2) {
                        miley_dlg_step++;
                        miley_dlg_click_prev = mouse_check_button(mb_left);
                    } else {
                        // После шага 2 — Майли ждёт, Макс идёт варить
                        miley_dlg_show = false;
                        if (!variable_global_exists("miley_waiting_for_coffee")) global.miley_waiting_for_coffee = false;
                        if (!variable_global_exists("miley_coffee_ready"))       global.miley_coffee_ready       = false;
                        global.miley_waiting_for_coffee = true;
                        global.miley_coffee_ready       = false;
                        global.control_locked           = false; // Макс свободна — идёт варить
                        miley_state = "waiting_for_coffee";
                    }
                }
            }
            break;

        // --- Майли стоит, ждёт пока Макс сварит кофе ---
        case "waiting_for_coffee":
            if (variable_global_exists("miley_coffee_ready") && global.miley_coffee_ready) {
                global.miley_coffee_ready = false;
                // Запускаем анимацию летящей кружки
                if (instance_exists(obj_max)) {
                    miley_mug_sx = obj_max.x;
                    miley_mug_sy = obj_max.y - 16;
                } else {
                    miley_mug_sx = miley_x + 80;
                    miley_mug_sy = miley_y;
                }
                miley_mug_ex = miley_x;
                miley_mug_ey = miley_y - 20;
                miley_mug_t  = 0.0;
                global.control_locked = true;
                miley_state = "give_mug";
            }
            break;

        // --- Кружка летит от Макса к Майли ---
        case "give_mug":
            if (miley_mug_t < 1.0) {
                miley_mug_t += 0.025;
            } else {
                miley_mug_t = -1.0;
                // +10 монет
                if (!variable_global_exists("coins")) global.coins = 0;
                global.coins += 10;
                if (!variable_global_exists("coins_anim_target"))  global.coins_anim_target  = 0;
                if (!variable_global_exists("coins_anim_current")) global.coins_anim_current = 0;
                global.coins_anim_target  = global.coins;
                global.coins_anim_current = max(0, global.coins - 10);
                // Запуск диалога благодарности
                miley_dlg_show       = true;
                miley_dlg_step       = 3;
                miley_dlg_click_prev = mouse_check_button(mb_left);
                if (instance_exists(obj_max)) {
                    obj_max.sprite_index     = spr_max_idle_left;
                    obj_max.direction_facing = "left";
                    obj_max.image_speed      = 0;
                    obj_max.image_index      = 0;
                }
                miley_state = "thanks";
            }
            break;

        // --- Диалог шаги 3–4: спасибо и прощание ---
        case "thanks":
            if (miley_dlg_show) {
                var _tclk = mouse_check_button(mb_left);
                var _tadv = (!miley_dlg_click_prev && _tclk && dialog_btn_hit())
                          || keyboard_check_pressed(vk_return)
                          || keyboard_check_pressed(vk_space);
                miley_dlg_click_prev = _tclk;
                if (_tadv) {
                    if (miley_dlg_step < 4) {
                        miley_dlg_step++;
                        miley_dlg_click_prev = mouse_check_button(mb_left);
                    } else {
                        miley_dlg_show        = false;
                        global.control_locked = false;
                        global.miley_visited  = true;
                        miley_state           = "leaving";
                    }
                }
            }
            break;

        // --- Майли уходит тем же путём: прилавок→(220,570)→(220,740) ---
        case "leaving":
            var _leave_tx, _leave_ty;
            if (miley_enter_wp == 1) {
                _leave_tx = 220; _leave_ty = 570; // сначала к wp1
            } else {
                _leave_tx = 220; _leave_ty = 740; // потом к выходу
            }
            var _ldist = point_distance(miley_x, miley_y, _leave_tx, _leave_ty);
            if (_ldist > 8) {
                var _ldir = point_direction(miley_x, miley_y, _leave_tx, _leave_ty);
                miley_x      = round(miley_x + lengthdir_x(miley_move_speed, _ldir));
                miley_y      = round(miley_y + lengthdir_y(miley_move_speed, _ldir));
                miley_xscale = (cos(degtorad(_ldir)) < 0) ? -1 : 1;
                miley_dir    = _ldir;
            } else {
                if (miley_enter_wp == 1) {
                    miley_enter_wp = 0; // дошли до wp1, теперь к выходу
                } else {
                    miley_active = false; // ушла
                }
            }
            break;
    }
}

// === ФУНКЦИИ ===

/// @func day_start_new()
/// @desc Начать новый день (вызывается после сна)
function day_start_new() {
    day_index += 1;
    hour = 6;
    minute = 0;
    phase = "morning";
    darkness = 0;
    target_darkness = 0;

    show_debug_message("=== Новый день: " + string(day_index) + " ===");

    // День 2: Макс просыпается в своём доме у кровати
    if (day_index == 2) {
        global.next_spawn_x = 336;   // у кровати (дом по центру, b81)
        global.next_spawn_y = 320;
        room_goto(rm_house_inside);
    }

    // Витрина: продать всё, что выставлено
    vitrina_sell_all();

    // Заказы: сгенерировать новые на день
    orders_generate_daily();

    // Рост растений
    show_debug_message("[GROWTH] Всего растений: " + string(instance_number(obj_crop)));
    with (obj_crop) {
        var _sid_ok  = (soil_id != noone && instance_exists(soil_id));
        var _watered = _sid_ok ? soil_id.watered : false;
        show_debug_message("[GROWTH] crop=" + crop_type + " stage=" + string(stage) + " days=" + string(days) + " dps=" + string(days_per_stage) + " soil_ok=" + string(_sid_ok) + " watered=" + string(_watered));
        if (_sid_ok && _watered) {
            self.days += 1;
            if (self.days >= self.days_per_stage) {
                self.days = 0;
                var _max_stage = array_length(self.spr_stages) - 1;
                self.stage = min(self.stage + 1, _max_stage);
                self.sprite_index = self.spr_stages[self.stage];
                self.image_speed  = 0;
                self.image_index  = 0;
                show_debug_message("[GROWTH] GREW! " + crop_type + " -> stage " + string(self.stage) + "/" + string(_max_stage));
            }
        }
    }

    // Высыхание грядок
    with (obj_soil) {
        watered = false;
        soil_update_sprite();
    }

    // Поливалки изобретателя поливают свою зону — где бы ни была Макс (scr_chapter2)
    sprinkler_water_all();

    // Рост фруктовых деревьев
    with (obj_fruit_tree) {
        if (stage < 2) {
            days_grown++;
            if (days_grown >= days_per_stage) {
                days_grown = 0;
                stage++;
            }
        } else {
            fruit_count = 3;
        }
        tree_update_sprite();
    }

    // Грибница ежонка: утро — гриб готов (scr_hedgehog_pet, b80)
    hhp_new_day();
}

/// @func day_force_sleep()
/// @desc Принудительный сон в полночь
function day_force_sleep() {
    if (!is_sleeping) {
        is_sleeping = true;
        sleep_fade = 0;
        show_debug_message("Полночь! Засыпаем...");
    }
}

/// @func day_go_to_sleep()
/// @desc Добровольный сон (вызывается от кровати)
function day_go_to_sleep() {
    if (!is_sleeping && hour >= 18) {
        is_sleeping = true;
        sleep_fade = 0;
        show_debug_message("Ложимся спать...");
        return true;
    }
    return false;
}

/// @func day_get_time_string()
/// @desc Возвращает время в формате "HH:MM"
function day_get_time_string() {
    var _h = string(hour);
    var _m = string(minute);
    if (hour < 10) _h = "0" + _h;
    if (minute < 10) _m = "0" + _m;
    return _h + ":" + _m;
}
