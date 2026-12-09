// ===== ГЛАВА «ГЕРОЙСКИЕ БУДНИ» — после Меча героя (этап 1: дом и деревня) =====
// Сценарий: docs/story/PixelGame_After_Sword_Unified_Scenario_RU.md, сцены 1-8. Нижнего города, изобретателя,
// больницы и котелка пока нет — Джастин только рассказывает про изобретателя.
// Порядок: лягушонок у пещеры -> Мэгги (фляга, «Заполнить запасы») -> выйдя от Мэгги, Макс решает зайти к Джастину ->
// дом Джастина (obj_justin_home в rm_justin_house): рассказ о приключении, совет про поливалки и доктора ->
// задания «Купить поливалки» и «Аптечка для похода» / дом: Кекс и письмо Сони -> Джо: новые семена ->
// посадить и полить -> Тоби заказывает картофельный пирог -> запасы собраны -> «Глубже в волшебный лес».
// Всё по действиям игрока, без привязки к номеру дня. (Старый визит Джастина в пекарню за кофе — obj_toby
// visit "coffee" — больше не запускается.)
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
        justin_hint:     false,   // выйдя от Мэгги: «А теперь пора зайти в гости к Джастину...»
        justin:          "none",  // none -> done (рассказ в доме Джастина, совет про поливалки и доктора)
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
        case "medkit":        return 50;   // аптечка доктора — удобно, но дорого
        case "plantain_balm": return 25;   // снадобье подорожника из котелка — дешевле, если сварить самой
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

// ---------- дом Джастина: рассказ о приключении (obj_justin_home) ----------
/// Тот же разговор, что был в пекарне за кофе, + совет про доктора. Тиш — по исходу третьего испытания.
function justin_home_pages() {
    var _tish = (global.trial3.tish_outcome == "rescued")
        ? ["Маленький утконос стащил мой фонарь.", "А потом мне пришлось вытаскивать его из ямы."]
        : ["Маленький утконос стащил мой фонарь.", "Я его вернула и пошла дальше."];
    return [
        forest_page("justin", ["Макс! Заходи. Я тут читаю...", "Подожди. А откуда у тебя меч?"]),
        forest_page("max",    ["Вот с этого и начнём. Помнишь,", "я рассказывала про бабушкину тетрадь?"]),
        forest_page("max",    ["Там был огромный глиняный великан.", "Он катился прямо на меня!"]),
        forest_page("max",    ["Потом - ледяная комната с головоломкой.", "А после неё... ещё одна встреча."]),
        forest_page("max",    _tish),
        forest_page("justin", ["Ничего себе. А я сегодня помогал дедушке.", "После такого мой день звучит довольно скучно."]),
        forest_page("max",    ["Ты бы хотел сам сходить", "в такое приключение?"]),
        forest_page("justin", ["Да. Очень. Только сейчас у меня столько работы...", "Дедушке помогаю, дома тоже всё время что-нибудь нужно."]),
        forest_page("max",    ["У меня похоже. Я уже думаю о лесе, а здесь надо", "полить грядки, собрать урожай, приготовить заказы..."]),
        forest_page("justin", ["Слушай. Кажется, я знаю, как тебе помочь."]),
        forest_page("max",    ["Будешь приходить с лейкой?"]),
        forest_page("justin", ["Есть идея получше. В нижней части города живёт", "один изобретатель. Он продаёт всякие странные устройства."]),
        forest_page("justin", ["У него есть поливалки, которые работают сами.", "Утром включается - и поливает грядки вокруг себя."]),
        forest_page("max",    ["Подожди. Я буду в лесу,", "а они будут поливать?"]),
        forest_page("justin", ["Да. Я видел такую у него во дворе.", "Купить можно - только придётся немного накопить."]),
        forest_page("justin", ["Зато у тебя останется больше времени", "на походы и готовку."]),
        forest_page("max",    ["Как мне его найти?"]),
        forest_page("justin", ["Седые волосы во все стороны, огромные усы,", "белый халат и тяжёлые ботинки."]),
        forest_page("justin", ["А мастерскую ты, скорее всего,", "услышишь раньше, чем увидишь."]),
        forest_page("max",    ["Кажется, это будет ещё одно приключение."]),
        forest_page("justin", ["И ещё. Раз уж ты идёшь в лес - загляни к нашему", "доктору. Он тоже в нижней части города."]),
        forest_page("justin", ["У него аптечная стойка. Аптечка в дорогу", "точно не помешает - мало ли кто там водится."]),
        forest_page("max",    ["Поливалки и аптечка. Записала!", "Спасибо, Джастин."]),
        forest_page("justin", ["Потом расскажешь, что было дальше.", "Я теперь с этой книгой не усну."])
    ];
}

// ---------- события диалогов (forest_on_dialog_finished -> default) ----------
function ch2_on_event(_event) {
    if (potions_on_event(_event)) return;                    // доктор и котелок — не зависят от главы
    if (_event == "ch2_maggie_clinic") { potions_init(); global.potions.maggie_hint = true; _event = "ch2_maggie"; }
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
        case "ch2_justin_hint":
            C.justin_hint = true;
            break;
        case "ch2_justin_home":                                 // рассказ у Джастина дома -> поливалки и аптечка
            C.justin = "done";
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
    // Вышла от Мэгги в деревню: пора к Джастину (один раз)
    if (room == rm_village && C.maggie_done && C.justin != "done" && !C.justin_hint && _free) {
        ch2_t += 1;
        if (ch2_t >= 45) {
            ch2_t = 0;
            dialog_seq_start([forest_page("max", ["А теперь пора зайти в гости к Джастину", "и рассказать ему о приключении!"])], "ch2_justin_hint");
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
    potions_quests(_list);                                   // доктор и котелок (дополнительная ветка)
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
    if (C.justin == "done") {
        potions_init();
        var _kit = inventory_get_amount("medkit") + inventory_get_amount("plantain_balm") >= 1;
        array_push(_list, {
            id: "ch2_sprinklers",
            text: "Купить поливалки",
            desc: "Джастин рассказал про изобретателя из нижней части города. У него есть поливалки, которые работают сами: утром включаются и поливают грядки вокруг себя.\n\n"
                + "Седые волосы во все стороны, огромные усы, белый халат и тяжёлые ботинки. Мастерскую, говорит, я услышу раньше, чем увижу.\n\n"
                + "Придётся немного накопить.",
            done: false,
            category: "main"
        });
        array_push(_list, {
            id: "ch2_medkit",
            text: "Аптечка для похода",
            desc: "Джастин советует перед лесом заглянуть к доктору в нижней части города - у него аптечная стойка.\n\n"
                + _mk(global.potions.doctor_met) + "Познакомиться с доктором\n"
                + _mk(_kit) + "Аптечка или снадобье в рюкзаке\n\nПрименить в походе: щёлкни по ней в нижней панели два раза.",
            done: global.potions.doctor_met && _kit,
            category: "main"
        });
    }
    if (C.final_done) {
        array_push(_list, {
            id: "ch2_deep_forest",
            text: "Глубже в волшебный лес",
            desc: "Меч со мной, еда и вода тоже. Пора отправляться глубже в волшебный лес - за необычными ингредиентами для первого лесного рецепта.",
            done: false,
            category: "main"
        });
    }
}


// =====================================================================================================
// ===== ДОКТОР И КОТЕЛОК СОНИ (сценарий, разделы 10-11) =====
// Доктор — obj_clinic_doctor в rm_clinic_reception (магазин как у Джо, родитель obj_joshua_npc).
// Рецепты покупаются у доктора один раз (global.potions.recipes), котелок — obj_secret_potion_table в тайной
// комнате, окно — obj_ui_cauldron. Это дополнительная ветка: не условие похода в лес.
// Имя «доктор Леон», воск, числа здоровья и цены — предложения сценария, можно менять.

function potions_init() {
    if (!variable_global_exists("potions")) global.potions = {
        maggie_hint:  false,   // Мэгги подсказала про больницу (меняет реплику Макс при знакомстве)
        doctor_met:   false,   // знакомство с доктором прошло
        recipes:      {},      // изученные рецепты: { plantain_balm: true }
        cauldron_seen: false,  // Макс впервые открыла котелок с рецептом
        first_brew:   false    // первое снадобье сварено — задание «Котелок Сони» выполнено
    };
}
function recipe_known(_id) { potions_init(); return variable_struct_exists(global.potions.recipes, _id); }
function recipe_learn(_id) {
    potions_init();
    if (recipe_known(_id)) return;
    global.potions.recipes[$ _id] = true;
    ch2_diary_new();
}

/// Рецепты котелка (по порядку появления). needs: [[id предмета, сколько], ...]
function potion_recipes() {
    return [
        { id: "plantain_balm", name: "Снадобье подорожника", icon: spr_plantain_balm_icon,
          desc: "Наружный бальзам. Применить: +25 здоровья сразу.",
          needs: [["plantain", 1], ["pharm_alcohol", 1], ["wax", 1]] }
    ];
}
/// Инвентарь зелий в книге котелка (obj_ui_cauldron): [id, описание] — подорожник, покупки у доктора, снадобья
function potion_items() {
    return [
        ["plantain",      "Листья подорожника.\nОснова для заживляющих снадобий.\n\nПродаёт доктор."],
        ["pharm_alcohol", "Аптечный спирт.\nВытягивает из трав всё полезное.\n\nПродаёт доктор."],
        ["wax",           "Пчелиный воск.\nДелает из снадобья густой бальзам.\n\nПродаёт доктор."],
        ["plantain_balm", "Снадобье подорожника.\nПрименить: +25 здоровья сразу.\n\nДва щелчка в нижней панели."],
        ["medkit",        "Аптечка доктора.\nПрименить: +50 здоровья сразу.\n\nДва щелчка в нижней панели."]
    ];
}
/// Иконка предмета из базы (-1, если нет)
function potion_icon(_id) {
    var _info = storage_get_item_info(_id);
    return (is_struct(_info) && variable_struct_exists(_info, "icon")) ? _info.icon : -1;
}
function potion_can_brew(_r) {
    for (var i = 0; i < array_length(_r.needs); i++) if (inventory_get_amount(_r.needs[i][0]) < _r.needs[i][1]) return false;
    return true;
}
function potion_brew(_r) {
    if (!potion_can_brew(_r)) return false;
    for (var i = 0; i < array_length(_r.needs); i++) inventory_remove(_r.needs[i][0], _r.needs[i][1]);
    inventory_add(_r.id, 1);
    return true;
}
/// Предмет применяется, а не съедается (подсказка над панелью)
function item_is_medicine(_id) { return _id == "medkit" || _id == "plantain_balm"; }

/// Котелок в тайной комнате доступен: есть рецепт и комната открыта
function cauldron_ready() { forest_episode_init(); potions_init(); return global.secret_room_opened && array_length(variable_struct_get_names(global.potions.recipes)) > 0; }
/// Книгу котелка можно открыть: есть рецепт и куплены все ингредиенты хотя бы для одного (после первого снадобья — всегда)
function cauldron_can_open() {
    if (!cauldron_ready()) return false;
    if (global.potions.first_brew) return true;
    var _r = potion_recipes();
    for (var i = 0; i < array_length(_r); i++) if (recipe_known(_r[i].id) && potion_can_brew(_r[i])) return true;
    return false;
}

/// Знакомство с доктором (E у стойки) — страницы диалога; в конце открывается магазин ("doctor_intro")
function doctor_intro_pages() {
    potions_init();
    var _ask = (variable_global_exists("ch2") && global.ch2.justin == "done")
        ? ["Да. Я уже готовлю для горожан. А теперь ещё собираюсь", "ходить в лес. Джастин сказал, у вас можно собрать аптечку в дорогу."]
        : (global.potions.maggie_hint
        ? ["Да. Я уже готовлю для горожан. А теперь ещё собираюсь", "ходить в лес. Мэгги сказала, у вас можно купить аптечки."]
        : ["Да. Я уже готовлю для горожан. А теперь ещё собираюсь", "ходить в лес. У вас можно купить что-нибудь для походной аптечки?"]);
    return [
        forest_page("doctor", ["Ты, должно быть, Макс?", "Соня рассказывала, что её внучка хочет стать кондитером."]),
        forest_page("max",    _ask),
        forest_page("doctor", ["Можно. Готовые аптечки здесь. А ещё у меня есть травы", "и рецепты снадобий. Соня тоже любила их собирать."]),
        forest_page("max",    ["У неё в доме остался старый котелок.", "Я как раз думала, для чего он."]),
        forest_page("doctor", ["Тогда можешь начать с подорожникового снадобья.", "Вот рецепт, а нужные ингредиенты найдёшь у меня."], 2),
        forest_page("max",    ["Похоже, бабушка оставила мне ещё больше рецептов,", "чем я думала."])
    ];
}

/// События диалогов доктора и котелка (из ch2_on_event)
function potions_on_event(_event) {
    potions_init();
    switch (_event) {
        case "doctor_intro":
            global.potions.doctor_met = true;
            ch2_diary_new();
            with (obj_clinic_doctor) { shop_items = doctor_stock(); shop_state = 4; global.control_locked = true; rebuild_sell_items(); }
            return true;
        case "cauldron_first":
            global.potions.cauldron_seen = true;
            if (!instance_exists(obj_ui_cauldron)) instance_create_depth(0, 0, -10000, obj_ui_cauldron);
            return true;
        case "cauldron_done":
            ch2_diary_new();
            return true;
    }
    return false;
}

/// Витрина доктора: изученные рецепты не показываются
function doctor_stock() {
    var _all = [
        { id: "medkit",          spr: spr_medkit_icon,          col: make_color_rgb(236,232,222), name: "Аптечка",           price: 15 },
        { id: "plantain",        spr: spr_plantain_icon,        col: make_color_rgb(96,160,70),   name: "Подорожник",        price: 2  },
        { id: "pharm_alcohol",   spr: spr_pharm_alcohol_icon,   col: make_color_rgb(200,226,236), name: "Аптечный спирт",    price: 3  },
        { id: "wax",             spr: spr_wax_icon,             col: make_color_rgb(240,200,90),  name: "Воск",              price: 2  },
        { id: "recipe_plantain", spr: spr_recipe_plantain_icon, col: make_color_rgb(244,232,200), name: "Рецепт: снадобье подорожника", price: 20, recipe: "plantain_balm" }
    ];
    var _out = [];
    for (var i = 0; i < array_length(_all); i++)
        if (!variable_struct_exists(_all[i], "recipe") || !recipe_known(_all[i].recipe)) array_push(_out, _all[i]);
    return _out;
}

/// Задания в дневнике (из ch2_quests)
function potions_quests(_list) {
    potions_init();
    var P = global.potions;
    var _mk = function(_ok) { return _ok ? "[x] " : "[ ] "; };
    if (P.maggie_hint && !P.doctor_met && !(variable_global_exists("ch2") && global.ch2.justin == "done")) {   // после Джастина — «Аптечка для похода»
        array_push(_list, { id: "pot_clinic", text: "Аптечка в дорогу",
            desc: "Мэгги говорит: если понадобятся аптечки, загляни в деревенскую больницу в нижней части города. Там есть аптечная стойка.\n\nЭто не обязательно для похода - но с запасом спокойнее.",
            done: false, category: "side" });
    }
    if (recipe_known("plantain_balm")) {
        var _r = potion_recipes()[0], _items = "";
        for (var i = 0; i < array_length(_r.needs); i++) {
            var _n = _r.needs[i], _info = storage_get_item_info(_n[0]);
            _items += _mk(inventory_get_amount(_n[0]) >= _n[1] || P.first_brew) + (is_struct(_info) ? _info.name : _n[0]) + "\n";
        }
        forest_episode_init();
        array_push(_list, { id: "pot_cauldron", text: "Котелок Сони",
            desc: "Доктор продал мне рецепт подорожникового снадобья. В бабушкиной тайной комнате стоит котелок - попробую сварить в нём.\n\n"
                + _items + _mk(global.secret_room_opened) + "Попасть в тайную комнату\n" + _mk(P.first_brew) + "Сварить снадобье в котелке",
            done: P.first_brew, category: "side" });
    }
}
