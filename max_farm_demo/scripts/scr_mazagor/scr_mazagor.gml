// ===== МАЗАГОР: хижина в лесу магии, снадобья-дары, лесной друг (b71, 12-28) =====
// Хижина — на большой тропе rm_magic_path, над Т-развилкой справа от стрелки (дверь ~ 609,284; obj_mzh_door).
// Интерьер — rm_mazagor_hut (obj_mazagor: колдун + котёл, obj_mzh_exit). Дары — данные mz_gift_defs():
// одна сдача трофеев = один постоянный дар (global.mz.gifts). Первый дар — "Голос леса": Макс понимает мирных
// лесных существ и может с ними подружиться (ежонок obj_mz_friend, ID MZ_FRIEND_ID).
// Сохранений в проекте нет — всё в global.mz; mz_init() дописывает недостающие поля, ничего не сбрасывая.

#macro MZ_FRIEND_ID      "hedgehog_hut_1"   // устойчивый ID первого лесного друга
#macro MZ_HUT_SPAWN_X    464                // Макс в хижине: вход снизу, лицом вверх (левый верх Макс)
#macro MZ_HUT_SPAWN_Y    365
#macro MZ_OUT_SPAWN_X    593                // Макс снаружи: перед дверью хижины, лицом вниз (ноги ~ 609,330)
#macro MZ_OUT_SPAWN_Y    283
#macro MZ_FRIEND_WAIT_X  668                // ежонок ждёт снаружи у фонаря
#macro MZ_FRIEND_WAIT_Y  372
#macro MZ_FRIEND_FARM_X  500                // ежонок на ферме: справа от крыльца дома Макс, вне прохода и грядок
#macro MZ_FRIEND_FARM_Y  252

function mz_init() {
    if (!variable_global_exists("mz")) global.mz = {};
    var _d = { met: false, task: false, gifts: {}, friend: "none" };
    var _k = variable_struct_get_names(_d);
    for (var i = 0; i < array_length(_k); i++)
        if (!variable_struct_exists(global.mz, _k[i])) global.mz[$ _k[i]] = _d[$ _k[i]];
    if (!variable_global_exists("forest_friends")) global.forest_friends = [];   // ID приручённых существ
}

/// Дары Мазагора: id, название, карточка, порядок, стоимость (ID предметов из global.item_database), эффект
/// Следующие дары — новыми записями сюда (order 2, 3...). Лунное пёрышко (moon_feather) падает с Пуфиков.
function mz_gift_defs() {
    return [
        { id: "forest_voice", name: "Голос леса", order: 1, effect: "forest_voice",
          card: "Теперь Макс понимает речь мирных лесных существ и может с ними подружиться.",
          cost: [
            { item: "dew_leaf", n: 4, src: "Шиш",     title: "Росный лист", forms: ["росный лист", "росных листа", "росных листьев"] },
            { item: "ruby",     n: 1, src: "Гилберт", title: "Рубин",       forms: ["рубин", "рубина", "рубинов"] }
          ] }
    ];
}
function mz_gift(_id) {
    var _g = mz_gift_defs();
    for (var i = 0; i < array_length(_g); i++) if (_g[i].id == _id) return _g[i];
    return undefined;
}
function mz_has_gift(_id) { mz_init(); return variable_struct_exists(global.mz.gifts, _id) && global.mz.gifts[$ _id]; }
/// Постоянный эффект первого дара: Макс понимает мирных лесных существ
function forest_voice_on() { return mz_has_gift("forest_voice"); }
/// Следующий неизученный дар (по order) или undefined
function mz_next_gift() {
    var _g = mz_gift_defs(), _best = undefined;
    for (var i = 0; i < array_length(_g); i++)
        if (!mz_has_gift(_g[i].id) && (is_undefined(_best) || _g[i].order < _best.order)) _best = _g[i];
    return _best;
}
function mz_plural(_n, _forms) {
    var _a = _n mod 100, _b = _n mod 10;
    if (_a >= 11 && _a <= 14) return _forms[2];
    if (_b == 1) return _forms[0];
    if (_b >= 2 && _b <= 4) return _forms[1];
    return _forms[2];
}
/// Хватает ли предметов в сумке (только рюкзак Макс, не домашние сундуки)
function mz_cost_ok(_g) {
    for (var i = 0; i < array_length(_g.cost); i++) if (inventory_get_amount(_g.cost[i].item) < _g.cost[i].n) return false;
    return true;
}
/// "4 росных листа и 1 рубин"
function mz_cost_text(_g) {
    var _s = "";
    for (var i = 0; i < array_length(_g.cost); i++) {
        var _c = _g.cost[i];
        if (i > 0) _s += (i == array_length(_g.cost) - 1) ? " и " : ", ";
        _s += string(_c.n) + " " + mz_plural(_c.n, _c.forms);
    }
    return _s;
}
/// Строки рецепта: "Росный лист: в сумке 2 / нужно 4 - Шиш"
function mz_recipe_lines(_g) {
    var _l = [];
    for (var i = 0; i < array_length(_g.cost); i++) {
        var _c = _g.cost[i];
        array_push(_l, _c.title + ": в сумке " + string(inventory_get_amount(_c.item)) + " / нужно " + string(_c.n) + " - " + _c.src);
    }
    return _l;
}
/// Чего не хватает: "Ещё 2 росных листа - Шиш"
function mz_missing_lines(_g) {
    var _l = [];
    for (var i = 0; i < array_length(_g.cost); i++) {
        var _c = _g.cost[i], _left = _c.n - inventory_get_amount(_c.item);
        if (_left > 0) array_push(_l, "Ещё " + string(_left) + " " + mz_plural(_left, _c.forms) + " - " + _c.src);
    }
    return _l;
}
/// Обмен: повторная проверка, списание полного набора одной операцией, открытие дара. false — ничего не изменилось.
function mz_exchange(_id) {
    mz_init();
    var _g = mz_gift(_id);
    if (is_undefined(_g) || mz_has_gift(_id) || !mz_cost_ok(_g)) return false;
    var _taken = [], _ok = true;
    for (var i = 0; i < array_length(_g.cost); i++) {
        if (inventory_remove(_g.cost[i].item, _g.cost[i].n)) array_push(_taken, _g.cost[i]);
        else { _ok = false; break; }
    }
    if (!_ok) {                                                       // откат: вернуть уже списанное
        for (var j = 0; j < array_length(_taken); j++) inventory_add(_taken[j].item, _taken[j].n);
        return false;
    }
    global.mz.gifts[$ _id] = true;
    global.mz.task = false;
    return true;
}

/// Идёт бой или погоня — в хижину нельзя (сбросить встречу дверью)
function mz_chase_active() {
    if (instance_exists(obj_battle)) return true;
    puf_init(); if (global.puf.state == "flee") return true;
    var _fx = max_fx(), _fy = max_fy(), _on = false;
    with (obj_enemy) if (state != "wander" && state != "dead" && point_distance(x, y, _fx, _fy) < 700) _on = true;
    with (obj_gilbert) if (state != "idle" && state != "burst" && point_distance(x, y, _fx, _fy) < 700) _on = true;
    return _on;
}

/// Окно выбора (obj_ui_choice): вопрос и варианты; выбранный вариант -> событие forest_on_dialog_finished
function mz_choice(_speaker, _question, _opts, _events) {
    var _c = instance_create_depth(0, 0, -9999, obj_ui_choice);
    _c.speaker = _speaker; _c.question = _question; _c.opts = _opts; _c.events = _events;
    return _c;
}

/// Страница-надпись без портрета (рецепт, карточка дара, уведомление)
function mz_note(_speaker, _lines) { return { who: "sign", speaker: _speaker, lines: _lines }; }

/// Мазагор говорит с Макс (obj_mazagor, по E)
function mz_talk() {
    mz_init();
    var _g = mz_next_gift();
    if (!global.mz.met) { dialog_seq_start(mz_intro_pages1(), "mz_pop"); return; }
    if (is_undefined(_g)) {                                            // все дары изучены
        dialog_seq_start([forest_page("wizard", ["Ну что, теперь понимаешь, почему я живу один?"], 0)], "");
        return;
    }
    if (mz_cost_ok(_g)) { dialog_seq_start(mz_ready_pages(), "mz_confirm"); return; }
    var _p = [forest_page("wizard", ["Угу. Почти. В прошлый раз я сварил \"почти\" правильное зелье. Три дня икал лягушками."], 0)];
    array_push(_p, mz_note("Не хватает для дара \"" + _g.name + "\":", mz_missing_lines(_g)));
    dialog_seq_start(_p, "");
}

function mz_intro_pages1() {
    return [
        forest_page("wizard_x", ["Дверь прикрой! У меня от сквозняка зелье..."], 0),
        forest_page("max",      ["Остывает?"], 3),
        forest_page("wizard_x", ["Подслушивает."], 0)
    ];
}
function mz_intro_pages2() {
    puf_init();
    var _who = (global.puf.state != "") ? "Особенно один пушистый воришка." : "Сороки ещё утром доложили.";   // до погони с Пуфом
    return [
        forest_page("wizard_x", ["Вот. Теперь можно говорить. Я Мазагор. А ты, стало быть, Макс."], 0),
        forest_page("max",      ["Откуда вы знаете моё имя?"], 3),
        forest_page("wizard",   ["Весь лес только о тебе и болтает. " + _who], 0),
        forest_page("max",      ["А я, кроме шороха, ничего не слышу."], 2),
        forest_page("wizard",   ["Есть у меня одна тайна. Подойди поближе. И локти с книг убери."], 0),
        forest_page("wizard",   ["Я знаю всё о снадобьях, которые дарят волшебные способности. Одну каплю проглотишь, а дар с тобой останется навсегда."], 0),
        forest_page("max",      ["А можно научиться понимать, о чём говорит лес?"], 1),
        forest_page("wizard",   ["Можно. Только предупреждаю, у белок о тебе тоже есть мнение."], 0),
        forest_page("max",      ["Я рискну!"], 4),
        forest_page("wizard",   ["Тогда начнём с \"Голоса леса\". Принеси мне то, что оставляют после себя лесные забияки. А уж сварю я сам."], 0)
    ];
}
function mz_ready_pages() {
    return [
        forest_page("wizard", ["Листья целые, рубин блестит... Ты точно сама это добыла?"], 0),
        forest_page("max",    ["А кто же ещё?"], 4),
        forest_page("wizard", ["Ладно, ладно. Давай сюда. И когда забулькает, не наклоняйся."], 0)
    ];
}
/// После варки: карточка дара, голос, ежонок
function mz_after_brew_pages() {
    var _g = mz_gift("forest_voice");
    return [
        mz_note("Новый дар: \"" + _g.name + "\"", [_g.card]),
        forest_page("voice", ["У неё в кармане крошки. Я точно чую!"]),
        forest_page("max",   ["Вы это слышали?!"], 3),
        forest_page("wizard", ["Я-то давно. А вот ты впервые."], 0)
    ];
}
function mz_peek_pages() {
    return [
        forest_page("wizard", ["Поговори с ним. Если сам захочет пойти с тобой, считай, подружились."], 0),
        forest_page("max",    ["Спасибо, Мазагор!"], 1),
        forest_page("wizard", ["Ступай уже. И... крошки ему оставь."], 0)
    ];
}

/// События Мазагора и ежонка; true — событие обработано (forest_on_dialog_finished)
function mz_on_event(_event) {
    mz_init();
    var _g = mz_next_gift();
    switch (_event) {
        case "mz_pop":                                                 // большой пузырь: Мазагор тычет ложкой — хлопок
            with (obj_mazagor) pop_start();
            return true;
        case "mz_intro_done":
            global.mz.met = true; global.mz.task = true;
            if (!is_undefined(_g) && mz_cost_ok(_g)) { dialog_seq_start(mz_ready_pages(), "mz_confirm"); return true; }   // уже всё собрано
            mz_choice("Макс:", "", ["Посмотреть рецепт", "Я ещё вернусь"], ["mz_recipe", ""]);
            return true;
        case "mz_recipe":
            if (is_undefined(_g)) return true;
            dialog_seq_start([mz_note("Рецепт \"" + _g.name + "\":", mz_recipe_lines(_g))], "");
            return true;
        case "mz_confirm":
            if (is_undefined(_g) || !mz_cost_ok(_g)) { mz_talk(); return true; }
            mz_choice("", "Отдать " + mz_cost_text(_g) + " за дар \"" + _g.name + "\"?", ["Отдать", "Пока нет"], ["mz_give", ""]);
            return true;
        case "mz_give":
            if (is_undefined(_g)) return true;
            if (!mz_exchange(_g.id)) { mz_talk(); return true; }      // что-то пропало из сумки — ничего не списано
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 0.8);
            with (obj_mazagor) brew_start();
            return true;
        case "mz_after_brew":
            dialog_seq_start(mz_after_brew_pages(), "mz_peek");
            return true;
        case "mz_peek":                                                // у двери выглядывает ежонок
            if (global.mz.friend == "none") global.mz.friend = "peek";
            if (!instance_exists(obj_mz_friend)) instance_create_depth(588, 428, -428, obj_mz_friend);
            dialog_seq_start(mz_peek_pages(), "");
            return true;
        case "mz_friend_ask":
            mz_choice("Макс:", "", ["Есть. Хочешь жить у меня?", "Давай ещё погуляем в лесу."], ["mz_friend_yes", ""]);
            return true;
        case "mz_friend_yes":
            dialog_seq_start([forest_page("hedgehog", ["Только я во сне соплю. Совсем немножко."]),
                              mz_note("", ["У Макс появился лесной друг!"])], "mz_friend_done");
            return true;
        case "mz_friend_done":
            global.mz.friend = "tamed";
            if (!array_contains(global.forest_friends, MZ_FRIEND_ID)) array_push(global.forest_friends, MZ_FRIEND_ID);
            with (obj_mz_friend) leave_t = 0;                          // убегает — дальше живёт у дома Макс
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.4);
            return true;
    }
    return false;
}

/// Вход в комнату (obj_camera Room Start): где сейчас ежонок — один экземпляр, по состоянию global.mz.friend
function mz_room_start() {
    mz_init();
    var _f = global.mz.friend;
    if (room == rm_magic_path && _f == "peek") { global.mz.friend = "waiting"; _f = "waiting"; }   // ушла без разговора — ждёт у фонаря
    if (instance_exists(obj_mz_friend)) exit;
    if (room == rm_mazagor_hut && _f == "peek")    instance_create_depth(588, 428, -428, obj_mz_friend);
    if (room == rm_magic_path  && _f == "waiting") instance_create_depth(MZ_FRIEND_WAIT_X, MZ_FRIEND_WAIT_Y, -MZ_FRIEND_WAIT_Y, obj_mz_friend);
    if (room == rm_farm        && _f == "tamed")   instance_create_depth(MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y, -MZ_FRIEND_FARM_Y, obj_mz_friend);
}

/// Журнал: задача "Голос леса" с прогрессом по каждому предмету; изученные дары
function mz_quests(_list) {
    mz_init();
    if (!global.mz.met) return;
    var _defs = mz_gift_defs();
    for (var i = 0; i < array_length(_defs); i++) {
        var _g = _defs[i], _done = mz_has_gift(_g.id);
        var _nx = mz_next_gift();
        if (!_done && (is_undefined(_nx) || _nx.id != _g.id)) continue;
        var _check = [];
        if (!_done) for (var k = 0; k < array_length(_g.cost); k++) {
            var _c = _g.cost[k], _have = inventory_get_amount(_c.item);
            array_push(_check, { ok: _have >= _c.n, text: _c.title + " " + string(min(_have, _c.n)) + "/" + string(_c.n), hint: _c.src });
        }
        array_push(_list, {
            id: "mz_" + _g.id,
            text: _done ? ("Дар Мазагора: " + _g.name) : _g.name,
            desc: _done ? _g.card : "Мазагор сварит снадобье, если принести ему трофеи лесных забияк. Хижина - на тропе леса магии, у развилки со стрелкой.",
            checklist: _check, done: _done, category: "side"
        });
    }
}
