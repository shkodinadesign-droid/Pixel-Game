// ===== ДНЕВНИК: ДАННЫЕ И РАСКЛАДКА ВКЛАДКИ "ЗАДАНИЯ" =====

/// @func diary_get_quest_list()
/// @desc Собирает текущий список заданий на основе глобальных флагов прогресса.
/// Каждое задание: { id, text, desc, done, category ("main"/"side") }
function diary_get_quest_list() {
    var _list = [];

    array_push(_list, {
        id: "plant_seeds",
        text: "Посадить зерна",
        desc: "Бабуля просила посадить зерна.\n\nДля этого надо взять зерна в сарае, раскопать землю в огороде, посадить и полить.",
        done: variable_global_exists("grain_planted") && global.grain_planted,
        category: "main"
    });

    var _justin_done = variable_global_exists("justin_bakery_intro_done") && global.justin_bakery_intro_done;
    array_push(_list, {
        id: "bakery_intro",
        text: "Изучить пекарню",
        desc: "Нужно осмотреться и узнать, что где лежит - рабочий стол, холодильник, ингредиенты.",
        done: _justin_done,
        category: "main"
    });

    if (_justin_done) {
        array_push(_list, {
            id: "potato_pie",
            text: "Приготовить картофельный пирог",
            desc: "Любимый пирог Джастина.\n\nНужны картофель, молоко, яйцо, мука и дрожжи.\n\nПриготовить его можно на рабочем столе в пекарне.",
            done: variable_global_exists("potato_pie_done") && global.potato_pie_done,
            category: "main"
        });
    }

    if (_justin_done && variable_global_exists("coffee_letter_read") && global.coffee_letter_read) {
        array_push(_list, {
            id: "coffee",
            text: "Приготовить себе кофе",
            desc: "Бабушка прислала письмо про кофе.\n\nНужно сварить себе чашечку - зёрна, молоко и сахар найдутся на кухне.",
            done: variable_global_exists("coffee_made") && global.coffee_made,
            category: "main"
        });
    }

    if (_justin_done && variable_global_exists("plant_quest_started") && global.plant_quest_started) {
        array_push(_list, {
            id: "plant_quest",
            text: "Посади клубнику и картофель",
            desc: "На грядках ещё есть место.\n\nПора посадить клубнику и картофель - скоро будет новый урожай.",
            done: variable_global_exists("plant_quest_done") && global.plant_quest_done,
            category: "main"
        });
    }

    if (variable_global_exists("fruit_quest_started") && global.fruit_quest_started) {
        array_push(_list, {
            id: "fruit_quest",
            text: "Собери яблоки и груши с деревьев",
            desc: "В саду поспели яблоки и груши.\n\nНужно собрать урожай с деревьев, пока он не осыпался.",
            done: variable_global_exists("fruit_quest_done") && global.fruit_quest_done,
            category: "side"
        });
    }

    if (variable_global_exists("bakery_check_started") && global.bakery_check_started) {
        array_push(_list, {
            id: "bakery_check",
            text: "Проверь пекарню",
            desc: "Бабуля просила заглянуть в пекарню и проверить, всё ли в порядке.",
            done: variable_global_exists("bakery_check_done") && global.bakery_check_done,
            category: "side"
        });
    }

    // --- День 2: первый необычный заказ — пицца для почтальона Тоби ---
    if (variable_global_exists("toby_order_taken") && global.toby_order_taken) {
        array_push(_list, {
            id: "toby_pizza",
            text: "Приготовить пиццу для Тоби",
            desc: "Тоби, деревенский почтальон, заказал пиццу с колбасой и оставил аванс.\n\nНужны мука, вода, яйцо, помидор и колбаса. Колбасы на ферме нет - её продаёт Иван в мясной лавке, рядом с магазином Майли.\n\nТоби вернётся в пекарню вечером, после 17:00.",
            done: variable_global_exists("toby_pizza_done") && global.toby_pizza_done,
            category: "main"
        });
    }

    // --- Эпизод "Пуддинг -> лягушонок -> карта" ---
    var _pud_ready  = variable_global_exists("pudding_ready")   && global.pudding_ready;
    var _frog_done  = variable_global_exists("frog_night_done") && global.frog_night_done;
    var _map_taken  = variable_global_exists("magic_map_taken") && global.magic_map_taken;
    if (variable_global_exists("pudding_quest") && global.pudding_quest) {
        array_push(_list, {
            id: "pudding_cook",
            text: "Приготовить пуддинг",
            desc: "Бабуля прислала рецепт пуддинга.\n\nНужны молоко, яйцо, сахар и яблоко.\n\nПриготовить можно на рабочем столе в пекарне.",
            done: _pud_ready,
            category: "main"
        });
    }
    if (_pud_ready) {
        array_push(_list, {
            id: "pudding_leave",
            text: "Поставить пуддинг на камень у огорода",
            desc: "Бабуля просила поставить миску с пуддингом на плоский камень у забора огорода, а самой лечь спать.\n\nУтром меня ждёт сюрприз!",
            done: (variable_global_exists("pudding_on_porch") && global.pudding_on_porch) || _frog_done,
            category: "main"
        });
    }
    if (_frog_done) {
        array_push(_list, {
            id: "find_map",
            text: "Проверить огород",
            desc: "Миска на камне пустая... А рядом с ней что-то лежит.",
            done: _map_taken,
            category: "main"
        });
    }
    // --- Лесной эпизод: карта -> лесная тропа -> большой камень -> лягушонок (scr_forest_episode) ---
    // Появляется и тогда, когда карта была взята до этого обновления: всё считается от magic_map_taken.
    if (_map_taken) {
        forest_episode_init();
        var _forest_desc;
        if (global.forest_found) {
            _forest_desc = "Я на лесной тропе.\n\nНа развилке тропа ведёт вверх, в тупик, и направо - к большому камню с крестиком.\n\nКарта открывается клавишей [M].";
        } else {
            _forest_desc = "На карте лягушонка отмечен крестик у большого камня в лесу.\n\nДорога: ферма -> деревня (направо) -> указатель \"Лесная тропа\" у правого края деревни.\n\nКарта открывается клавишей [M].";
        }
        array_push(_list, {
            id: "forest_find_stone",
            text: "Найти место с крестиком",
            desc: _forest_desc,
            done: global.forest_glade_found,
            category: "main"
        });
        if (global.forest_glade_found) {
            array_push(_list, {
                id: "forest_frog_talk",
                text: "Поговорить с лягушонком",
                desc: "У большого камня сидит тот самый лягушонок!\n\nНадо узнать, зачем он оставил мне карту.",
                done: global.frog_talk_done,
                category: "main"
            });
        }
        if (global.frog_talk_done) {
            array_push(_list, {
                id: "forest_hero_sword",
                text: "Найти Меч героя",
                desc: "Лягушонок разговаривает! Карту оставил он - за пуддинг. И он знает бабушку Соню.\n\nТропа идёт только по краю леса. Глубже растут необычные ингредиенты - например, лунная ягода, - но там живут разные существа, и не все дружелюбные.\n\nДальше края леса без Меча героя мне пока рано. Где он - лягушонок не знает, но помнит знак его прежнего хозяина." + (global.secret_room_opened ? "\n\nВ зелёной тетради бабушки нашёлся рисунок меча - с тем самым знаком на гарде. Бабушка с Джо ходили его искать: Джо знал дорогу к пещере среди скал." : ""),
                done: global.trial3.sword_received,
                category: "main"
            });
            array_push(_list, {
                id: "ask_maggie_sign",
                text: "Поговорить с бабушкой Мэгги о тайном знаке",
                desc: "На большом камне в лесу загорелся знак - спираль с лучами. Лягушонок сказал: \"Ищи такую отметку. Соня знала, что она означает\".\n\nА подсказать может кто-то из старых друзей бабушки. Мэгги дружит с ней с детства. Её дом - в деревне." + (global.door_sign_found ? "\n\nИ ещё: такой же знак вырезан на запертой двери в пекарне!" : ""),
                done: global.maggie_sign_talk_done,
                category: "main"
            });
            if (global.maggie_sign_talk_done) {
                array_push(_list, {
                    id: "find_old_cache",
                    text: "Найти старый тайник в саду",
                    desc: "За дверью Соня хранила свои особенные рецепты и записи, где находила ингредиенты. Ключ она спрятала в их с Мэгги старом тайнике.\n\nНа старой фотографии бабушка и Мэгги совсем маленькие - у молодой яблони. У корней - большой плоский камень со звёздочкой.\n\nЯблоня теперь большая. Наверное, это одна из яблонь на ферме.",
                    done: global.secret_cache_found,
                    category: "main"
                });
            }
            if (global.secret_cache_found) {
                array_push(_list, {
                    id: "open_secret_room",
                    text: "Открыть тайную комнату",
                    desc: "В жестяной коробке под камнем - ключ, пара стеклянных шариков и свежая записка от бабушки.\n\nОна просит начать с тетради в зелёной обложке и не пробовать ингредиенты, названий которых я не знаю.",
                    done: global.secret_room_opened,
                    category: "main"
                });
            }
            if (global.secret_room_opened) {
                array_push(_list, {
                    id: "ask_jack_cave",
                    text: "Расспросить Джо о пещере и Мече героя",
                    desc: "В зелёной тетради бабушка пишет, что Джо всегда ходил с ней в приключения. Однажды они искали Меч героя - Джо нашёл дорогу к пещере среди скал и ждал её снаружи.\n\nДорогу бабушка советует спросить у него: \"Джо помнит поворот у расколотого камня\".\n\nДжо продаёт семена у своего вагончика в деревне.",
                    done: global.jack_cave_talk_done,
                    category: "main"
                });
            }
            if (global.jack_cave_talk_done) {
                array_push(_list, {
                    id: "find_cave_entrance",
                    text: "Найти вход в пещеру",
                    desc: "Джо отметил путь на карте: от поляны с большим камнем тропа уходит дальше, в старый тайный лес. В его конце - расколотый камень, за ним проход между скалами. Вход низкий, с дороги почти не видно.\n\nГоворят, в пещере хранитель испытывает тех, кто приходит за мечом. Бабушке там пришлось испугаться.\n\nЕсли пойму, что не готова, - можно вернуться. Дорога обратно - тоже дорога.",
                    done: global.cave_entered,
                    category: "main"
                });
            }
            if (global.keeper_talk_done) {
                var _n = (global.trial1_done ? 1 : 0) + (global.trial2.door_open ? 1 : 0) + (trial3_done() ? 1 : 0);
                array_push(_list, {
                    id: "keeper_trials",
                    text: "Пройти испытания хранителя",
                    desc: "В пещере меня встретил хранитель меча - странный старичок в синем одеянии и высокой шляпе. Меч - в конце пути, а на пути три испытания. Какие - он не сказал: ему интересно, что я сделаю сама.\n\nЕсли захочу вернуться - дорогу назад найду.\n\nПройдено испытаний: " + string(_n) + " из 3." + (global.trial1_done ? "\n\nПервое - глиняный страж. Катился на меня, кидал камни и чуть не утопил в глине. Говорил, что я маленькая и слабая. Я дошла наверх. А сердиться на него я всё равно имею право." : ""),
                    done: (_n >= 3),
                    category: "main"
                });
            }
            // Второе испытание — ледяные пятнашки: одна цель за раз (по global.trial2)
            if (global.trial1_done) {
                var _t2 = global.trial2;
                var _t2_text = "Разгадать ледяной узор";
                var _t2_desc = "За верхней площадкой арены стража - ледяной зал. В полу - каменная рамка с ледяными плитами, на стене - табличка с рисунком: луна, горы и ветер.\n\n\"Верни зиме её рисунок - и она отпустит то, что хранит\".\n\nВ середине, подо льдом, - серебряный ключ.";
                if (_t2.door_open) {
                    _t2_text = "Пройти к третьему испытанию";
                    _t2_desc = "Серебряная дверь открыта. Второе испытание пройдено - 2 из 3.\n\nЧто там дальше - пока не видно. Надеюсь, хотя бы потеплее.";
                } else if (_t2.key_collected) {
                    _t2_text = "Открыть серебряную дверь";
                    _t2_desc = "Серебряный ключ у меня. Дверь с серебряным замком - в дальней стене ледяного зала.";
                } else if (_t2.solved) {
                    _t2_text = "Забрать серебряный ключ";
                    _t2_desc = "Узор собран, лёд над ключом раскололся. Ключ лежит в середине рамки - надо подойти и взять.";
                }
                array_push(_list, { id: "trial2_ice", text: _t2_text, desc: _t2_desc, done: _t2.door_open, category: "main" });
            }
            // Третье испытание — Тиш (scr_trial3): одна цель за раз, название испытания и обман заранее не раскрываются
            if (global.trial2.door_open) {
                var _t3 = global.trial3;
                var _t3_text = "Продолжить путь по пещере";
                var _t3_desc = "За серебряной дверью - снова пещерный коридор. Сначала ещё холодно, дальше - влажный камень и мох.";
                var _t3_done = false;
                if (_t3.sword_received) {
                    _t3_text = "Вернуться из пещеры"; _t3_done = true;
                    _t3_desc = "Меч героя у меня! Хранитель сказал, что дальше лес будет сложнее.\n\nВыход наружу - справа в зале хранителя, к скалам тайного леса.";
                } else if (_t3.tish_outcome != "pending") {
                    _t3_text = (room == rm_trial3_sword) ? "Получить Меч героя" : "Продолжить путь к мечу";
                    _t3_desc = (_t3.tish_outcome == "rescued")
                        ? "Тиш украл мой фонарь, а потом провалился сквозь старый настил. Я его вытащила. Я всё ещё злюсь - но бросить его не смогла.\n\nТретье испытание позади - 3 из 3. Дальше - зал хранителя."
                        : "Тиш украл мой фонарь и провалился сквозь старый настил. Я ушла. Как он выбрался - не знаю.\n\nТретье испытание позади - 3 из 3. Дальше - зал хранителя.";
                } else if (_t3.theft_done) {
                    _t3_desc = "Тиш попросил фонарь \"на секундочку\" - и убежал с ним. Старый настил под ним сломался, фонарь упал на край, а Тиш повис на корне над расщелиной.";
                    if (_t3.tish_intent == "help") {
                        _t3_text = "Вытащить Тиша";
                        _t3_desc += "\n\nУ настила лежит верёвка, рядом - ящик и прочный каменный столб.";
                    } else if (_t3.tish_intent == "leave") _t3_text = "Продолжить путь или вернуться к Тишу";
                    else _t3_text = "Решить, как поступить с Тишем";
                } else if (_t3.tish_intro_seen) {
                    _t3_text = "Пройти дальше вместе с Тишем";
                    _t3_desc = "В коридоре среди мха сидел Тиш - маленький утконос с зелёным платком на шее. Он знает дорогу и попросился идти рядом с моим фонарём.";
                }
                array_push(_list, { id: "trial3_tish", text: _t3_text, desc: _t3_desc, done: _t3_done, category: "main" });
            }
        }
    }

    if (variable_global_exists("ivan_quest_started") && global.ivan_quest_started) {
        array_push(_list, {
            id: "ivan_carrots",
            text: "Морковь для Ивана",
            desc: "Иван из мясной лавки готовит рагу к открытию, и ему не хватает моркови.\n\nНужно отнести ему 5 морковок в деревню - он заплатит 25 монет.",
            done: variable_global_exists("ivan_quest_done") && global.ivan_quest_done,
            category: "side"
        });
    }

    mz_quests(_list);                        // дары Мазагора: "Голос леса" (scr_mazagor, b71)
    hh_quests(_list);                        // ежонок в рюкзаке — отнести домой (scr_hedgehog_pet, b80)
    ch2_quests(_list);                       // «Геройские будни» — после Меча героя (scr_chapter2)
    // --- Роща: «Лунная тропа» (Фитиль и Лунка, b98) — с этапа 1, описание только текущей цели ---
    mfqwood_init();
    if (global.mfqwood_stage >= 1) {
        var _mq = ["", "Найти Лунку у озера.", "Лунка дала ключ. Осмотреть отражение в озере с южного берега.",
                   "В отражении домик с окошком-месяцем. Найти пень на востоке Рощи.",
                   "Ключ подошёл. В пне лежала записка бабушки Сони — рецепт «Лунная булочка» теперь в пекарне."];
        array_push(_list, {
            id: "mfqwood_moon_path",
            text: "Лунная тропа",
            desc: "Фитиль потерял огонёк в воде.\n\n" + _mq[global.mfqwood_stage],
            done: global.mfqwood_stage >= 4,
            category: "side",
            icon: (global.mfqwood_stage >= 4) ? spr_mfqwood_recipe : (mfqwood_has_key() ? spr_mfqwood_key : -1)
        });
    }
    return _list;
}

/// @func diary_quest_is_read(_id)
function diary_quest_is_read(_id) {
    if (!variable_global_exists("quests_read")) global.quests_read = ds_map_create();
    return ds_map_exists(global.quests_read, _id) && ds_map_find_value(global.quests_read, _id);
}

/// @func diary_quest_mark_read(_id)
function diary_quest_mark_read(_id) {
    if (!variable_global_exists("quests_read")) global.quests_read = ds_map_create();
    ds_map_set(global.quests_read, _id, true);
}

/// @func diary_quest_build_rows(_content_x, _content_y, _bs)
/// @desc Строит плоский список строк (заголовки секций + задания) с координатами Y
/// для вкладки "Задания": Основные -> Дополнительные -> Выполненные.
/// Каждая строка: { type:"header"/"quest", text, q, y, h }
function diary_quest_build_rows(_content_x, _content_y, _bs) {
    var _list = diary_get_quest_list();

    var _main = [];
    var _side = [];
    var _done = [];

    for (var i = 0; i < array_length(_list); i++) {
        var _q = _list[i];
        if (_q.done) {
            array_push(_done, _q);
        } else if (_q.category == "main") {
            array_push(_main, _q);
        } else {
            array_push(_side, _q);
        }
    }

    var _rows = [];
    var _rh     = round(20 * _bs);
    var _hh     = round(16 * _bs);
    var _gap    = round(8  * _bs);
    var _y      = _content_y;

    var _groups = [
        ["Основные",       _main],
        ["Дополнительные", _side],
        ["Выполненные",    _done],
    ];

    for (var g = 0; g < array_length(_groups); g++) {
        var _gname  = _groups[g][0];
        var _gitems = _groups[g][1];
        if (array_length(_gitems) == 0) continue;

        array_push(_rows, {type: "header", text: _gname, q: undefined, y: _y, h: _hh});
        _y += _hh;

        for (var j = 0; j < array_length(_gitems); j++) {
            array_push(_rows, {type: "quest", text: _gitems[j].text, q: _gitems[j], y: _y, h: _rh});
            _y += _rh;
        }
        _y += _gap;
    }

    return _rows;
}

/// @func diary_quest_build_pages(_x, _y, _max_h)
/// @desc Задания для дневника v2, по страницам: плашка группы (20 px) и карточки (56 px), промежуток 2 px.
/// Страница заполняется сверху вниз от _y, пока ряды помещаются в _max_h. Плашка группы не остаётся одна внизу страницы.
/// Возвращает массив страниц, страница — массив рядов { type: "header"/"quest", text, q, x, y, h }.
function diary_quest_build_pages(_x, _y, _max_h) {
    var _list = diary_get_quest_list();
    var _main = [], _side = [], _done = [];
    for (var i = 0; i < array_length(_list); i++) {
        var _q = _list[i];
        if (_q.done)                     array_push(_done, _q);
        else if (_q.category == "main")  array_push(_main, _q);
        else                             array_push(_side, _q);
    }
    var _groups = [["Основные", _main], ["Дополнительные", _side], ["Выполненные", _done]];

    var _hh = 20, _ch = 56, _gap = 2;
    var _pages = [], _page = [], _cy = _y;
    for (var g = 0; g < 3; g++) {
        var _items = _groups[g][1];
        if (array_length(_items) == 0) continue;
        // плашка группы: переносим на новую страницу, если под ней не влезет хотя бы одна карточка
        if (_cy + _hh + _gap + _ch > _y + _max_h && array_length(_page) > 0) {
            array_push(_pages, _page); _page = []; _cy = _y;
        }
        array_push(_page, {type: "header", text: _groups[g][0], q: undefined, x: _x, y: _cy, h: _hh});
        _cy += _hh + _gap;
        for (var j = 0; j < array_length(_items); j++) {
            if (_cy + _ch > _y + _max_h) {
                array_push(_pages, _page); _page = []; _cy = _y;
            }
            array_push(_page, {type: "quest", text: _items[j].text, q: _items[j], x: _x, y: _cy, h: _ch});
            _cy += _ch + _gap;
        }
    }
    if (array_length(_page) > 0 || array_length(_pages) == 0) array_push(_pages, _page);
    return _pages;
}
