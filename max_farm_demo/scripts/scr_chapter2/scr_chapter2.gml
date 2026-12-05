// ===== ГЛАВА «ГЕРОЙСКИЕ БУДНИ» — после Меча героя (этап 1: дом и деревня) =====
// Сценарий: docs/story/PixelGame_After_Sword_Unified_Scenario_RU.md, сцены 1-8. Нижнего города, изобретателя,
// больницы и котелка пока нет — Джастин только рассказывает про изобретателя.
// Порядок: лягушонок у пещеры -> Мэгги (фляга, «Заполнить запасы») / дом: Кекс и письмо Сони -> Джо: новые семена ->
// посадить и полить -> Тоби заказывает картофельный пирог -> Джастин приходит за кофе, рассказ и совет ->
// запасы собраны -> «Глубже в волшебный лес». Всё по действиям игрока, без привязки к номеру дня.
// Прогресс — только global.ch2. Сцены: obj_mystic_frog, obj_maggie_home, obj_maggie_village, obj_mail_box,
// obj_joe_seller, obj_soil, obj_toby (Тоби и Джастин), obj_ui_coffee_maker, obj_well; ch2_step — из obj_day_controller.

function ch2_init() {
    if (!variable_global_exists("ch2")) global.ch2 = {
        frog_met:        false,   // лягушонок встретил Макс у выхода из пещеры
        maggie_done:     false,   // Мэгги дала флягу — задание «Заполнить запасы»
        kex_seen:        false,   // дома: «Привет, Кекс...»
        letter_read:     false,   // письмо Сони прочитано — «Новые посадки»
        joe_talk_done:   false,   // разговор с Джо о новых семенах
        seeds_bought:    false,   // после письма куплены семена у Джо
        planted_watered: false,   // после покупки что-то посажено и полито
        toby:            "none",  // none -> ordered -> done (картофельный пирог)
        justin:          "none",  // none -> waiting (ждёт кофе) -> done (рассказ и совет)
        final_done:      false    // «Меч со мной, еда и вода тоже...»
    };
}

/// Глава открыта: Меч героя получен
function ch2_active() {
    forest_episode_init();
    ch2_init();
    return global.trial3.sword_received;
}

function ch2_diary_new() { global.diary_has_new = true; global.diary_was_read = false; }

// ---------- еда и вода ----------
#macro CH2_FOODS ["pizza", "potato_pie", "carrot_pie", "carrot_muffin", "pudding", "apple_bun", "pear_bun", "apple_jam", "pear_jam"]

/// Сколько здоровья даёт блюдо Макс (из 100). Не всё сразу: самое сытное — треть.
function food_heal(_id) {
    switch (_id) {
        case "pizza":         return 35;
        case "potato_pie":    return 30;
        case "carrot_pie":    return 25;
        case "carrot_muffin": return 20;
        case "pudding":       return 20;
        case "apple_bun":     return 15;
        case "pear_bun":      return 15;
        case "apple_jam":     return 10;
        case "pear_jam":      return 10;
        case "flask_water":   return 10;   // вода из фляги
    }
    return 0;
}

/// Съесть блюдо / выпить из фляги (хотбар, второй щелчок). true — получилось.
function food_eat(_id) {
    var _h = food_heal(_id);
    if (_h <= 0 || !instance_exists(obj_max) || inventory_get_amount(_id) < 1) return false;
    inventory_remove(_id, 1);
    if (_id == "flask_water") inventory_add("flask", 1);     // фляга остаётся, пустая
    with (obj_max) hp = min(hp_max, hp + _h);
    audio_play_sound(snd_ui_click, 0, false, 0.5, 0, 1.4);
    return true;
}

/// Порций готовой еды в рюкзаке
function ch2_food_count() {
    var _ids = CH2_FOODS, _n = 0;
    for (var i = 0; i < array_length(_ids); i++) _n += inventory_get_amount(_ids[i]);
    return _n;
}

/// Запасы для похода: 2 порции еды и полная фляга (считается по тому, что сейчас в рюкзаке)
function ch2_supplies_ok() {
    return ch2_food_count() >= 2 && inventory_get_amount("flask_water") >= 1;
}

// ---------- письмо Сони ----------
/// Письмо с полем require ждёт сюжетного условия (кроме дня)
function letter_ready(_lt) {
    if (!variable_struct_exists(_lt, "require")) return true;
    switch (_lt.require) {
        case "ch2_frog": return ch2_active() && global.ch2.frog_met;
    }
    return true;
}

// ---------- события диалогов (forest_on_dialog_finished -> default) ----------
function ch2_on_event(_event) {
    if (!ch2_active()) return;
    var C = global.ch2;
    switch (_event) {
        case "ch2_frog":
            C.frog_met = true;
            with (obj_mystic_frog) { state = "leave"; t = 0; }
            ch2_diary_new();
            break;
        case "ch2_maggie":
            C.maggie_done = true;
            inventory_add("flask", 1);                          // пустая фляга — наполнить у колодца
            ch2_diary_new();
            break;
        case "ch2_kex":
            C.kex_seen = true;
            break;
        case "ch2_joe":
            C.joe_talk_done = true;
            with (obj_joe_seller) {                             // сразу — витрина с семенами
                shop_state = 4;
                global.control_locked = true;
                rebuild_sell_items();
            }
            break;
        case "ch2_final":
            C.final_done = true;
            ch2_diary_new();
            break;
    }
}

// ---------- каждый кадр (obj_day_controller Step) ----------
function ch2_step() {
    if (!ch2_active() || !instance_exists(obj_max)) exit;
    var C = global.ch2;
    var _free = !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_letter)
             && !instance_exists(obj_diary);
    if (!variable_instance_exists(id, "ch2_t")) ch2_t = 0;

    // Дома: Кекс встречает Макс (один раз, после лягушонка)
    if (room == rm_farm && C.frog_met && !C.kex_seen && _free) {
        ch2_t += 1;
        if (ch2_t >= 90) {
            ch2_t = 0;
            dialog_seq_start([forest_page("max", ["Привет, Кекс. Я прошла три испытания.", "А ты, кажется, три раза поспал?"])], "ch2_kex");
        }
        exit;
    }
    // Конец главы: Джастин рассказал про изобретателя, посадки политы, запасы в рюкзаке
    if (C.justin == "done" && C.planted_watered && !C.final_done && ch2_supplies_ok() && _free) {
        ch2_t += 1;
        if (ch2_t >= 60) {
            ch2_t = 0;
            dialog_seq_start([forest_page("max", ["Меч со мной, еда и вода тоже.", "Новые семена посажены... Теперь можно отправляться.",
                                                  "Интересно, что я найду для первого лесного рецепта?"])], "ch2_final");
        }
        exit;
    }
    ch2_t = 0;
}

// ---------- задания в дневнике ----------
function ch2_quests(_list) {
    if (!ch2_active()) return;
    var C = global.ch2;
    if (!C.frog_met) return;
    var _mk = function(_ok) { return _ok ? "[x] " : "[ ] "; };
    array_push(_list, {
        id: "ch2_hero_days",
        text: "Геройские будни",
        desc: "Меч героя у меня! Лягушонок говорит, что теперь я смогу добраться до необычных ингредиентов в глубине леса. Но сначала - подготовиться к дороге.\n\n"
            + _mk(C.maggie_done) + "Поговорить с Мэгги\n"
            + _mk(C.letter_read) + "Вернуться домой и проверить хозяйство\n"
            + _mk(C.justin == "done") + "Рассказать Джастину о приключении",
        done: C.maggie_done && C.letter_read && C.justin == "done",
        category: "main"
    });
    if (C.maggie_done) {
        var _food = ch2_food_count(), _water = inventory_get_amount("flask_water") >= 1;
        array_push(_list, {
            id: "ch2_supplies",
            text: "Заполнить запасы",
            desc: "Мэгги говорит: в лес нужны еда, чтобы подкрепиться и восстановить силы, и вода. И время на обратную дорогу.\n\nОна дала мне флягу - наполню её у колодца на ферме. А из еды приготовлю то, что уже хорошо умею.\n\n"
                + _mk(_food >= 2) + "Еда в рюкзаке: " + string(min(_food, 2)) + " из 2\n"
                + _mk(_water) + "Фляга с водой\n\nЕду можно съесть, если устала: щёлкни по ней в нижней панели два раза.",
            done: _food >= 2 && _water,
            category: "main"
        });
    }
    if (C.letter_read) {
        array_push(_list, {
            id: "ch2_new_seeds",
            text: "Новые посадки",
            desc: "Бабушка пишет: среди лесных тайн не забывать про ферму. У Джо должны быть новые семена - выбрать то, чего я ещё не выращивала.\n\n"
                + _mk(C.seeds_bought) + "Купить семена у Джо\n"
                + _mk(C.planted_watered) + "Посадить и полить",
            done: C.planted_watered,
            category: "main"
        });
    }
    if (C.toby != "none") {
        array_push(_list, {
            id: "ch2_toby_pie",
            text: "Пирог для Тоби",
            desc: "Тоби заказал картофельный пирог - для всей семьи.\n\nНужны картофель, молоко, яйцо, мука и дрожжи. Готовить - на рабочем столе в пекарне. Тоби зайдёт сам, когда пирог будет готов.",
            done: C.toby == "done",
            category: "main"
        });
    }
    if (C.justin == "waiting" || C.justin == "done") {
        array_push(_list, {
            id: "ch2_justin_coffee",
            text: "Кофе для Джастина",
            desc: "Джастин пришёл в пекарню за кофе. Сварю ему чашку на кофемашине - и расскажу, откуда у меня меч.",
            done: C.justin == "done",
            category: "main"
        });
    }
    if (C.final_done) {
        array_push(_list, {
            id: "ch2_deep_forest",
            text: "Глубже в волшебный лес",
            desc: "Меч со мной, еда и вода тоже. Пора отправляться глубже в волшебный лес - за необычными ингредиентами для первого лесного рецепта.\n\nА ещё Джастин рассказал про изобретателя из нижней части города: у него есть поливалки, которые поливают грядки сами. Надо будет накопить.",
            done: false,
            category: "main"
        });
    }
}
