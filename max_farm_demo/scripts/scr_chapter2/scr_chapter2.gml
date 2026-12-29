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
#macro CH2_FOODS ["pizza", "potato_pie", "carrot_pie", "carrot_muffin", "pudding", "apple_bun", "pear_bun", "apple_jam", "pear_jam", "moon_bun"]

/// Сколько здоровья даёт блюдо Макс (из 100). Не всё сразу: самое сытное — треть.
function food_heal(_id) {
    if (item_is_spiced(_id)) return food_heal(spiced_base(_id)) + spice_def(spiced_spice(_id)).heal;   // с приправой — сытнее
    switch (_id) {
        case "pizza":         return 35;
        case "potato_pie":    return 30;
        case "carrot_pie":    return 25;
        case "carrot_muffin": return 20;
        case "pudding":       return 20;
        case "apple_bun":     return 15;
        case "moon_bun":      return 15;   // b98: как яблочная булочка
        case "pear_bun":      return 15;
        case "apple_jam":     return 10;
        case "pear_jam":      return 10;
        case "flask_water":   return 10;   // вода из фляги
        case "medkit":        return 50;   // аптечка доктора — удобно, но дорого
        case "plantain_balm": return 25;   // снадобье подорожника из котелка — дешевле, если сварить самой
        case "honey_balm":    return 20;   // медовый бальзам со стола травника
        case "ivan_tea":      return 15;   // иван-чай с мёдом со стола травника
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
    var _sp = inventory_spiced_foods();
    for (var k = 0; k < array_length(_sp); k++) array_push(_ids, _sp[k]);   // блюда с приправой — тоже еда
    for (var i = 0; i < array_length(_ids); i++) _n += inventory_get_amount(_ids[i]);
    return _n;
}

// ---------- приправы кота Мау (лавка в лесу магии, scr_battle) ----------
// Приправу можно добавить в миску при готовке любого блюда (окно пекарни, obj_ui_bakery) — получится то же блюдо
// «с приправой»: дороже продаётся и чуть сытнее. Предмет блюда с приправой: "<блюдо>__<метка приправы>",
// например "apple_bun__lav"; запись в базе предметов создаётся сама (spiced_register).
#macro SPICE_IDS ["spice_lavender", "spice_ginger", "spice_pepper"]
function spice_def(_sid) {
    switch (_sid) {
        case "spice_lavender": return { id: _sid, tag: "lav", name: "Лунная лаванда",  suffix: "с лунной лавандой",  price: 6,  bonus: 8,  heal: 5,  spr: spr_spice_lavender_icon };
        case "spice_ginger":   return { id: _sid, tag: "gin", name: "Золотой имбирь",  suffix: "с золотым имбирём",  price: 10, bonus: 14, heal: 8,  spr: spr_spice_ginger_icon };
        case "spice_pepper":   return { id: _sid, tag: "pep", name: "Драконий перчик", suffix: "с драконьим перчиком", price: 15, bonus: 20, heal: 10, spr: spr_spice_pepper_icon };
    }
    return undefined;
}
function item_is_spiced(_id) { return is_string(_id) && string_pos("__", _id) > 0; }
function spiced_base(_id) { var _p = string_pos("__", _id); return (_p > 0) ? string_copy(_id, 1, _p - 1) : _id; }
/// id приправы по блюду с приправой
function spiced_spice(_id) {
    var _tag = string_delete(_id, 1, string_pos("__", _id) + 1), _ids = SPICE_IDS;
    for (var i = 0; i < array_length(_ids); i++) if (spice_def(_ids[i]).tag == _tag) return _ids[i];
    return _ids[0];
}
function spiced_id(_base, _sid) { return _base + "__" + spice_def(_sid).tag; }
/// Запись в базе предметов для блюда с приправой: имя «… с лавандой», цена выше, иконка блюда
function spiced_register(_id) {
    if (!item_is_spiced(_id) || ds_map_exists(global.item_database, _id)) return;
    var _b = ds_map_find_value(global.item_database, spiced_base(_id));
    if (_b == undefined) return;
    var _s = spice_def(spiced_spice(_id));
    ds_map_add(global.item_database, _id, { name: _b.name + " " + _s.suffix, category: _b.category,
        sell_price: (variable_struct_exists(_b, "sell_price") ? _b.sell_price : 10) + _s.bonus, grow_days: 0,
        icon: variable_struct_exists(_b, "icon") ? _b.icon : -1, spiced: true });
}
/// Какие приправы есть у Макс
function spices_owned() {
    var _ids = SPICE_IDS, _out = [];
    for (var i = 0; i < array_length(_ids); i++) if (inventory_get_amount(_ids[i]) > 0) array_push(_out, _ids[i]);
    return _out;
}
/// Блюда с приправой в рюкзаке
function inventory_spiced_foods() {
    var _out = [];
    if (!variable_global_exists("player_inventory")) return _out;
    var _k = ds_map_find_first(global.player_inventory);
    repeat (ds_map_size(global.player_inventory)) {
        if (item_is_spiced(_k) && ds_map_find_value(global.player_inventory, _k) > 0) array_push(_out, _k);
        _k = ds_map_find_next(global.player_inventory, _k);
    }
    return _out;
}

/// Запасы для похода: 2 порции еды (фляга с водой — от Мэгги, в условия не входит; 12-17)
function ch2_supplies_ok() {
    return ch2_food_count() >= 2;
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
        forest_page("justin", ["Есть идея получше. В нижней части города живёт один изобретатель.", "Он продаёт всякие странные устройства. У него есть поливалки, которые работают сами."]),
        forest_page("max",    ["Подожди. Я буду в лесу,", "а они будут поливать?"]),
        forest_page("justin", ["Да. Я видел такую у него во дворе.", "Утром включается - и поливает грядки вокруг себя."]),
        forest_page("max",    ["И у него можно купить такую же?"]),
        forest_page("justin", ["Можно. Только придётся немного накопить.", "Зато у тебя останется больше времени на походы и готовку."]),
        forest_page("max",    ["Как мне его найти?"]),
        forest_page("justin", ["Седые волосы во все стороны, огромные усы,", "белый халат и тяжёлые ботинки."]),
        forest_page("justin", ["А мастерскую ты, скорее всего,", "услышишь раньше, чем увидишь."]),
        forest_page("max",    ["Кажется, это будет ещё одно приключение."]),
        forest_page("justin", ["Только ближе к дому. А когда ферма разрастётся,", "можно будет подумать и о теплице."]),
        forest_page("justin", ["И ещё. Раз уж ты идёшь в лес - загляни к нашему", "доктору. Он тоже в нижней части города."]),
        forest_page("justin", ["У него аптечная стойка. Аптечка в дорогу", "точно не помешает - мало ли кто там водится."]),
        forest_page("justin", ["И покажи меч кузнецу. Он тоже в нижней части города.", "Проверит клинок и подгонит его под твою руку."]),
        forest_page("max",    ["Доктор, кузнец и поливалки. Записала!", "Спасибо, Джастин."]),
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
            inventory_add("flask_water", 1);                    // Мэгги даёт флягу уже с водой; пустую можно наполнить у колодца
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
        case "smith_intro":                                  // знакомство с кузнецом -> окно услуги
            prep_init(); global.prep.smith_met = true;
            if (!instance_exists(obj_ui_smith)) instance_create_depth(0, 0, -10000, obj_ui_smith);
            break;
        case "smith_upgrade":                                // кузнец вернул меч
            ch2_diary_new();
            break;
        case "inventor_intro":                               // знакомство с изобретателем -> его магазин
            prep_init(); global.prep.inventor_met = true;
            with (obj_lt_inventor) { shop_items = inventor_stock(); shop_state = 4; global.control_locked = true; rebuild_sell_items(); }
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
    // Полная готовность (все галочки зелёные, prep_ready): Макс достаёт меч (obj_fx_sword_raise) и говорит, что пора
    // в первую вылазку; карточка — «Отправиться в волшебный лес». Один раз.
    if (!C.final_done && _free && prep_ready() && !instance_exists(obj_fx_sword_raise)) {
        ch2_t += 1;
        if (ch2_t >= 60) {
            ch2_t = 0;
            instance_create_depth(obj_max.x, obj_max.y, obj_max.depth - 1, obj_fx_sword_raise);
        }
        exit;
    }
    ch2_t = 0;
}

// ---------- задания в дневнике ----------
// Одна карточка «Подготовиться к лесу» (ТЗ 11.12, раздел 10): сначала Мэгги, потом Джастин, потом четыре направления
// с ближайшим шагом в каждом. Готово всё — заголовок «Отправиться в волшебный лес»; выполнена — при первом входе.
// Тоби — обычный заказ (side). Доктор, рецепт и котелок отдельных карточек не создают — они внутри «Лечения».
function ch2_quests(_list) {
    if (!ch2_active()) return;
    var C = global.ch2;
    if (!C.frog_met) return;
    prep_init(); potions_init();
    var _desc, _title = "Подготовиться к лесу", _check = [];
    if (!C.maggie_done) {
        _desc = "Меч героя у меня! Пора готовиться к лесу.\n\nПоговорить с Мэгги.";
    } else {
        // явный чек-лист (пункты автора, 12-17): дневник рисует галочки (obj_diary), подсказка — под первым невыполненным
        var _food = ch2_food_count(), _balm = inventory_get_amount("plantain_balm");
        var _sup_hint = prep_hint_supplies();
        if (_sup_hint == "Приготовить еду в пекарне") _sup_hint = "Готово " + string(min(_food, 2)) + " из 2 - пекарня";
        var _heal_hint = prep_hint_heal();
        if (_heal_hint == "Сварить в котелке Сони") _heal_hint = "Готово " + string(min(_balm, PREP_BALMS)) + " из " + string(PREP_BALMS) + " - котелок Сони";
        var _seeds_ok = C.letter_read && C.seeds_bought && C.planted_watered;
        _desc  = "";
        _check = [
            { ok: C.justin == "done",  text: "Поговорить с Джастином", hint: "Его дом - в деревне" },
            { ok: prep_supplies_ok(),  text: "Приготовить 2 блюда",    hint: _sup_hint },
            { ok: prep_heal_ok(),      text: "Сварить 2 зелья",        hint: _heal_hint },
            { ok: prep_sword_ok(),     text: "Улучшить меч",           hint: prep_hint_sword() },
            { ok: _seeds_ok,           text: "Посадить новые семена",  hint: _seeds_ok ? "" : prep_hint_farm() },
            { ok: prep_farm_ok(),      text: "Купить поливалки",       hint: prep_hint_farm() }
        ];
        if (C.justin == "done" && (prep_ready() || global.prep.forest_entered)) {
            _title = "Отправиться в волшебный лес";
            _desc  = "Всё готово!\n\nЧерез лес - к чаще с пещерой. Тропа за пещерой ведёт в лес магии."
                   + (run_unlocked() ? "\nShift - бег (прыг-печенье лягушонка)." : "");
            _check = [];
        }
    }
    array_push(_list, { id: "ch2_prep", text: _title, desc: _desc, checklist: _check, done: global.prep.forest_entered, category: "main" });

    if (C.toby != "none") {
        array_push(_list, {
            id: "ch2_toby_pie",
            text: "Заказ: пирог для Тоби",
            desc: "Картофельный пирог для семьи Тоби.\n\nКартофель, молоко, яйцо, мука, дрожжи. Готовить в пекарне - Тоби зайдёт сам.",
            done: C.toby == "done",
            category: "side"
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
function item_is_medicine(_id) { return _id == "medkit" || _id == "plantain_balm" || _id == "honey_balm"; }
/// Предмет выпивают («Выпить:»)
function item_is_drink(_id) { return _id == "flask_water" || _id == "ivan_tea"; }

/// Котелок в тайной комнате доступен: есть рецепт и комната открыта
function cauldron_ready() {
    forest_episode_init(); potions_init();
    if (!global.secret_room_opened) return false;
    var _r = potion_recipes();
    for (var i = 0; i < array_length(_r); i++) if (recipe_known(_r[i].id)) return true;
    return false;
}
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
        forest_page("max",    ["Я могу приготовить его сама?"]),
        forest_page("doctor", ["В котелке Сони. Возьми рецепт, подорожник,", "аптечный спирт и воск. Список останется у тебя."]),
        forest_page("max",    ["Тогда попробую. Пригодится для походов."])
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
        case "wshop_intro":                                   // кот Мау -> лавка приправ (scr_battle)
            with (obj_wander_shop) { shop_items = wshop_stock(); shop_state = 4; global.control_locked = true; rebuild_sell_items(); }
            return true;
        case "bear_intro":                                    // знакомство с медвежонком -> его витрина
            with (obj_lt_honey_bear) { shop_items = bear_stock(); shop_state = 4; global.control_locked = true; rebuild_sell_items(); }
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
        { id: "recipe_plantain", spr: spr_recipe_plantain_icon, col: make_color_rgb(244,232,200), name: "Рецепт: снадобье подорожника", price: 20, recipe: "plantain_balm" },
        // рецепты для стола травника (мёд и иван-чай — у медвежонка)
        { id: "recipe_ivan_tea",   spr: spr_recipe_ivan_tea_icon, col: make_color_rgb(244,232,200), name: "Рецепт: иван-чай с мёдом", price: 10, recipe: "ivan_tea" },
        { id: "recipe_honey_balm", spr: spr_recipe_honey_balm_icon, col: make_color_rgb(244,232,200), name: "Рецепт: медовый бальзам",  price: 15, recipe: "honey_balm" }
    ];
    var _out = [];
    for (var i = 0; i < array_length(_all); i++)
        if (!variable_struct_exists(_all[i], "recipe") || !recipe_known(_all[i].recipe)) array_push(_out, _all[i]);
    return _out;
}

// ===== МЕДВЕЖОНОК И СТОЛ ТРАВНИКА =====
// Медвежонок — obj_lt_honey_bear у медовой лавки в нижнем городе (сам нарисован в spr_lt_honey_kiosk), магазин как
// у доктора. Стол травника — obj_secret_plant_table в тайной комнате, окно obj_ui_herbal (зелёный котелок).
// Рецепты стола покупаются у доктора, как снадобье подорожника. Цены и числа здоровья — предложения, можно менять.

/// Рецепты стола травника (формат как potion_recipes)
function herbal_recipes() {
    return [
        { id: "ivan_tea", name: "Иван-чай с мёдом", icon: spr_ivan_tea_icon,
          desc: "Тёплый чай в дорогу. Выпить: +15 здоровья.",
          needs: [["ivan_chai", 1], ["honey", 1]] },
        { id: "honey_balm", name: "Медовый бальзам", icon: spr_honey_balm_icon,
          desc: "Подорожник на мёду. Применить: +20 здоровья.",
          needs: [["plantain", 1], ["honey", 1]] }
    ];
}
function herbal_known_any() {
    var _r = herbal_recipes();
    for (var i = 0; i < array_length(_r); i++) if (recipe_known(_r[i].id)) return true;
    return false;
}
/// Витрина медвежонка
function bear_stock() {
    return [
        { id: "honey",     spr: spr_honey_icon,     col: make_color_rgb(236,170,40), name: "Мёд",        price: 4 },
        { id: "plantain",  spr: spr_plantain_icon,  col: make_color_rgb(96,160,70),  name: "Подорожник", price: 2 },
        { id: "ivan_chai", spr: spr_ivan_chai_icon, col: make_color_rgb(214,92,160), name: "Иван-чай",   price: 2 }
    ];
}
/// Знакомство с медвежонком (E у лавки); в конце — витрина ("bear_intro").
/// Лицо (spr_bear_face): 0 спокоен, 1 смеётся, 2 задумался, 3 удивился, 4 подмигивает, 5 показывает мёд
function bear_intro_pages() {
    return [
        forest_page("max",  ["Привет! Ого, ты такой маленький,", "а уже бизнесмен =)"]),
        forest_page("bear", ["Ха-ха! Да, я взрослый!", "Я собираю травы в горах и продаю нашим жителям."], 1),
        forest_page("bear", ["Травы целебные - их можно использовать в варке", "лекарств и чая. А рецепт ты можешь купить у доктора =)"], 4),
        forest_page("bear", ["Могу предложить свои товары!"], 5)
    ];
}

// =====================================================================================================
// ===== ПОДГОТОВКА К ЛЕСУ (ТЗ 11.12, docs/story/PixelGame_Unified_Claude_TZ_RU.md, разделы 2, 5, 10) =====
// Одна карточка «Подготовиться к лесу»: Мэгги -> Джастин -> четыре направления (припасы, лечение, меч, хозяйство).
// Первый вход в волшебный лес после меча (obj_forest_to_mystic) — только при полной готовности (prep_gate).
// Кузнец — obj_lt_smith + окно obj_ui_smith; изобретатель — obj_lt_inventor (магазин); поливалки — global.sprinklers,
// рисует и ставит obj_sprinkler_ctrl, поливают по утрам (sprinkler_water_all из day_start_new).
// Числа ниже — настройки: менять здесь.

#macro PREP_BALMS           2     // сколько снадобий подорожника взять в первый поход
#macro SWORD_UPGRADE_PRICE  25    // первое улучшение меча у кузнеца, монет
#macro SPRINKLER_PRICE      35    // «Дождик номер один», монет
#macro KIT_PEN_PRICE        120   // набор «Домик и загон» (b86, цена предварительная)
#macro SPRINKLER_FIRST_SPRAY 240  // кадров брызг сразу после установки поливалки
#macro SPRINKLER_RADIUS     2     // клеток во все стороны (квадрат 5x5)
#macro SOIL_CELL            32    // клетка грядки, пикселей

function prep_init() {
    if (!variable_global_exists("prep")) global.prep = {
        smith_met:      false,   // знакомство с кузнецом
        sword_level:    0,       // 0 — как из пещеры, 1 — первое улучшение (подогнан)
        inventor_met:   false,   // знакомство с изобретателем
        sprinkler_bought: false, // хоть одна поливалка куплена
        sprinkler_said: false,   // «Вот теперь мои грядки будут поливаться...» — один раз
        forest_entered: false    // первый вход в волшебный лес после подготовки — карточка выполнена
    };
    if (!variable_global_exists("sprinklers")) global.sprinklers = [];   // [{x, y}] — центры клеток на ферме
    if (!variable_global_exists("sprinkler_ver"))     global.sprinkler_ver     = 0;   // растёт при каждом изменении списка
    if (!variable_global_exists("sprinkler_morning")) global.sprinkler_morning = 0;   // кадры брызг после утреннего полива
}

/// Характеристики меча по уровню (боевой системы пока нет — числа для будущего боя и для окна кузнеца)
function sword_stats(_lvl) {
    var _all = [
        { name: "Меч героя",             damage: 2, swing: "обычный" },
        { name: "Меч героя (подогнан)",  damage: 3, swing: "быстрее" }
    ];
    return _all[clamp(_lvl, 0, array_length(_all) - 1)];
}
function sword_level() { prep_init(); return global.prep.sword_level; }

// ---------- поливалки ----------
function sprinkler_snap(_v) { return round(_v / SOIL_CELL) * SOIL_CELL; }
function sprinkler_at(_x, _y) {
    prep_init();
    for (var i = 0; i < array_length(global.sprinklers); i++)
        if (global.sprinklers[i].x == _x && global.sprinklers[i].y == _y) return i;
    return -1;
}
/// Клетка (центр _cx,_cy) в зоне хотя бы одной поливалки
function sprinkler_covers(_cx, _cy) {
    prep_init();
    var _r = SPRINKLER_RADIUS * SOIL_CELL + 2;
    for (var i = 0; i < array_length(global.sprinklers); i++) {
        var _s = global.sprinklers[i];
        if (abs(_cx - _s.x) <= _r && abs(_cy - _s.y) <= _r) return true;
    }
    return false;
}
/// Сколько засаженных грядок вне автополива
function sprinkler_uncovered() {
    var _n = 0;
    with (obj_soil) if (has_seed && !sprinkler_covers(x, y)) _n++;
    return _n;
}
/// Утро: поливалки поливают вскопанные клетки в своей зоне (после высыхания, day_start_new) — Макс может быть где угодно
function sprinkler_water_all() {
    prep_init();
    if (array_length(global.sprinklers) == 0) return;
    with (obj_soil) if (dug && sprinkler_covers(x, y)) { watered = true; soil_update_sprite(); }
    global.sprinkler_morning = 180;          // короткая анимация брызг, если Макс на ферме
}

// ---------- состояние подготовки ----------
function prep_intro_ok()    { return global.ch2.maggie_done && global.ch2.justin == "done"; }
function prep_supplies_ok() { return ch2_supplies_ok(); }
function prep_heal_ok()     { return inventory_get_amount("plantain_balm") >= PREP_BALMS; }
function prep_sword_ok()    { return sword_level() >= 1; }
function prep_farm_ok() {
    var C = global.ch2;
    return C.letter_read && C.planted_watered && array_length(global.sprinklers) > 0 && sprinkler_uncovered() == 0;
}
function prep_ready() {
    if (!ch2_active()) return false;
    prep_init();
    return prep_intro_ok() && prep_supplies_ok() && prep_heal_ok() && prep_sword_ok() && prep_farm_ok();
}

/// Ближайший шаг каждого направления (для дневника и подсказок)
function prep_hint_supplies() {
    var _food = ch2_food_count();
    if (_food < 2) return "Приготовить еду в пекарне";
    return "";
}
function prep_hint_heal() {
    potions_init();
    if (prep_heal_ok()) return "";
    if (!recipe_known("plantain_balm")) return "Рецепт - у доктора";
    if (!potion_can_brew(potion_recipes()[0])) return "Купить ингредиенты у доктора";
    return "Сварить в котелке Сони";
}
function prep_hint_sword() { return prep_sword_ok() ? "" : "Кузнец - в нижнем городе"; }
function prep_hint_farm() {
    var C = global.ch2;
    if (!C.letter_read)     return "Прочитать письмо Сони";
    if (!C.seeds_bought)    return "Купить семена у Джо";
    if (!C.planted_watered) return "Посадить семена и полить";
    if (array_length(global.sprinklers) == 0)
        return (inventory_get_amount("sprinkler") > 0) ? "Поставить поливалку у грядок" : "Поливалка - у изобретателя";
    var _u = sprinkler_uncovered();
    if (_u > 0) return "Без полива грядок: " + string(_u);
    return "";
}

/// Первая вылазка: страницы после того, как Макс достала меч (obj_fx_sword_raise)
function ch2_final_pages() {
    return [
        forest_page("max", ["Теперь пора в путь!", "Моя первая вылазка в магический лес =)"], 1),
        forest_page("max", ["Карты у меня нет, но я точно знаю:", "надо идти через лес и через чащу с пещерой."], 2)
    ];
}

/// Реплика Макс у входа в лес — по ближайшему недостающему пункту
function prep_missing_line() {
    var C = global.ch2;
    if (!C.maggie_done) return ["Сначала зайду к Мэгги.", "Она знает, что взять с собой."];
    if (C.justin != "done") return ["Сначала зайду к Джастину.", "Обещала рассказать ему о приключении."];
    if (ch2_food_count() < 2) return ["Я ещё не собрала еду в дорогу.", "Сначала вернусь на кухню."];
    if (!prep_heal_ok()) return recipe_known("plantain_balm")
        ? ["Нужно взять запас подорожникового снадобья.", "Загляну к котелку."]
        : ["Нужно взять запас подорожникового снадобья.", "Сначала - к доктору за рецептом."];
    if (!prep_sword_ok()) return ["Сначала подготовлю меч у кузнеца.", "Потом отправлюсь в лес."];
    if (!C.letter_read || !C.planted_watered) return ["Сначала закончу дела на ферме."];
    if (array_length(global.sprinklers) == 0) return ["Грядки ещё без полива.", "Сначала установлю поливалку."];
    if (sprinkler_uncovered() > 0) return ["Поливалка достаёт не до всех грядок.", "Надо поставить её иначе или купить ещё одну."];
    return ["Кажется, я что-то забыла..."];
}

/// Вход в волшебный лес (obj_forest_to_mystic): true — можно идти
function prep_gate() {
    if (!ch2_active()) return true;
    prep_init();
    if (!global.ch2.frog_met || global.prep.forest_entered) return true;
    if (prep_ready()) { global.prep.forest_entered = true; ch2_diary_new(); return true; }
    dialog_seq_start([forest_page("max", prep_missing_line())], "");
    return false;
}

/// Повторная реплика Джастина — про ближайший незавершённый пункт
function justin_repeat_pages() {
    if (prep_ready() || global.prep.forest_entered)
        return [forest_page("justin", ["Ну что, всё готово?", "Потом расскажешь, что было в лесу!"])];
    if (!prep_heal_ok())  return [forest_page("justin", ["За рецептами - к доктору.", "Он в нижней части города."])];
    if (!prep_sword_ok()) return [forest_page("justin", ["Кузнец тоже в нижнем городе.", "Покажи ему меч."])];
    if (array_length(global.sprinklers) == 0 || sprinkler_uncovered() > 0)
        return [forest_page("justin", ["Поливалки продаёт изобретатель.", "Его мастерскую трудно не заметить."])];
    return [forest_page("justin", ["Еда, вода - и можно в путь.", "А я пока дочитаю."])];
}

// ---------- кузнец ----------
function smith_intro_pages() {
    return [
        forest_page("smith", ["Погоди-ка. Покажешь клинок?"]),
        forest_page("max",   ["Это Меч героя. Мне пришлось пройти", "три испытания, чтобы его получить."]),
        forest_page("smith", ["Значит, он тебе непросто достался. Хорошая работа...", "Только рукоять великовата для твоей руки."]),
        forest_page("max",   ["А вы можете его улучшить?", "Я собираюсь дальше в волшебный лес."]),
        forest_page("smith", ["Могу. Подгоню рукоять, поправлю кромку, проверю баланс.", "Будет удобнее держать и легче управляться в бою."]),
        forest_page("max",   ["Он ведь останется тем же мечом?"]),
        forest_page("smith", ["Конечно. Просто теперь будет лучше подходить тебе.", "Посмотри, сколько стоит работа."])
    ];
}

// ---------- изобретатель ----------
function inventor_intro_pages() {
    var C = global.ch2;
    var _hello = (C.justin == "done")
        ? ["Здравствуйте. Джастин сказал, у вас есть поливалки,", "которые работают сами."]
        : ["Здравствуйте. Эта штука сама поливает грядки?"];
    var _p = [
        forest_page("inventor", ["На грядку! Ботинки уже политы!"]),
        forest_page("max",      _hello),
        forest_page("inventor", ["\"Дождик номер один\"!", "Личный маленький дождь для твоего огорода."]),
        forest_page("max",      ["Мне нужно иногда уходить в лес.", "А грядки сами себя не польют."]),
        forest_page("inventor", ["Без него - не польют. А с ним будут получать воду", "каждое утро. Даже когда ты далеко."]),
        forest_page("max",      ["Значит, я смогу уходить", "и не переживать за полив?"]),
        forest_page("inventor", ["Если правильно поставишь. Видишь, куда долетает вода?", "Всё, что снаружи, придётся поливать самой или поставить ещё одну."]),
        forest_page("max",      ["Тогда покажите, как выбрать место."]),
        forest_page("inventor", ["Сначала выбери поливалку. При установке увидишь её зону.", "Расположи так, чтобы твои грядки попадали внутрь."])
    ];
    if (global.coins < SPRINKLER_PRICE) array_push(_p,
        forest_page("max",      ["Мне нужно ещё немного накопить."]),
        forest_page("inventor", ["Приходи! Только не слишком поздно.", "Я могу успеть придумать поливалку с зонтиком."]));
    return _p;
}
function inventor_stock() {
    var _s = [{ id: "sprinkler", spr: spr_sprinkler_icon, col: make_color_rgb(176,120,56), name: "Дождик номер один", price: SPRINKLER_PRICE }];
    hhp_init();                                       // домик ежонка: один на ферму — пока не поставлен и не лежит в сумке (b86)
    if (!global.hhp.house_built && inventory_get_amount("kit_pen") == 0)
        array_push(_s, { id: "kit_pen", spr: spr_kit_pen_case_icon, col: make_color_rgb(150,90,50), name: "Домик и загон", price: KIT_PEN_PRICE });
    return _s;
}
