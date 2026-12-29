// ===== ЛЕСНОЙ ЭПИЗОД: карта -> деревня -> лесная опушка -> лягушонок у большого камня =====
// Вся логика продолжения после получения карты живёт здесь и в объектах obj_forest_* / obj_village_forest_gate.
// Состояние хранится в global.* — переживает смену комнат и дней.
// ВАЖНО: сохранений на диск в проекте нет, поэтому после перезапуска игры прогресс не сохраняется.

#macro FOREST_SPAWN_X        96     // точка появления в лесу (вход из деревни)
#macro FOREST_SPAWN_Y        800
// Чаща с пещерой rm_mystic_forest = «Роща» (b66, 12-23, 2688x1536). Точки — левый верх Макс (ноги на 16,48 ниже/правее).
#macro MYSTIC_SPAWN_X        40     // вход слева, с поляны лягушонка (тропа у края)
#macro MYSTIC_SPAWN_Y        440
#macro MYSTIC_CAVE_SPAWN_X   1472   // вышла из пещеры — под скалами вверху средней поляны (скалы 1488,232)
#macro MYSTIC_CAVE_SPAWN_Y   232
#macro MYSTIC_EAST_SPAWN_X   2620   // вернулась с тропы леса магии — у правого края
#macro MYSTIC_EAST_SPAWN_Y   760
#macro MAGIC_PATH_SPAWN_X    60     // тропа в лес магии (rm_magic_path): появление слева, из чащи с пещерой
#macro MAGIC_PATH_SPAWN_Y    430
#macro VILLAGE_FOREST_SPAWN_X 1440  // точка появления в деревне (возврат из леса), левее выхода в лес
#macro VILLAGE_FOREST_SPAWN_Y 360
// Второе испытание «Ледяные пятнашки» (obj_trial2_ice): ID плит по строкам, 0 — пустая ячейка
#macro TRIAL2_GOAL  [1, 2, 3, 4, 0, 5, 6, 7, 8]
#macro TRIAL2_START [2, 3, 5, 1, 4, 8, 6, 7, 0]   // проверено BFS: кратчайшее решение 6 сдвигов (4 — слишком легко, 8 — тяжело)

/// @func forest_episode_init()
/// @desc Флаги эпизода. Вызывается из obj_day_controller (Create) и из всех функций ниже — на случай,
///       если карта была получена до этого обновления (флаги появятся сами, повторять пуддинг не нужно).
function forest_episode_init() {
    mfqwood_init();                                         // b98: этап «Лунной тропы» (0 в новой игре)
    if (!variable_global_exists("magic_map_taken"))       global.magic_map_taken       = false;
    if (!variable_global_exists("forest_found"))          global.forest_found          = false; // Макс дошла до леса
    if (!variable_global_exists("forest_glade_found"))    global.forest_glade_found    = false; // дошла до поляны с камнем
    if (!variable_global_exists("frog_talk_done"))        global.frog_talk_done        = false; // поговорила с лягушонком
    if (!variable_global_exists("map_hotkey_hint_shown")) global.map_hotkey_hint_shown = false; // подсказка про клавишу M
    if (!variable_global_exists("door_sign_found"))       global.door_sign_found       = false; // Макс узнала знак на двери пекарни
    // Ключ от тайной комнаты: Мэгги -> фотография -> тайник под камнем у яблони -> записка Сони -> комната -> зелёная тетрадь
    if (!variable_global_exists("maggie_home_greeted"))   global.maggie_home_greeted   = false; // Макс пришла к Мэгги домой спросить про знак
    if (!variable_global_exists("maggie_sign_talk_done")) global.maggie_sign_talk_done = false; // Мэгги рассказала про знак (ставит конец её разговора)
    if (!variable_global_exists("secret_cache_found"))    global.secret_cache_found    = false; // жестяная коробка найдена
    if (!variable_global_exists("has_secret_key"))        global.has_secret_key        = false; // ключ от тайной комнаты
    if (!variable_global_exists("secret_room_opened"))    global.secret_room_opened    = false; // комната открыта, зелёная тетрадь прочитана
    // Зелёная тетрадь -> Джо -> старая пещера за расколотым камнем в лесу
    if (!variable_global_exists("jack_cave_talk_done"))   global.jack_cave_talk_done   = false; // Джо рассказал про пещеру и отметил её на карте
    if (!variable_global_exists("cave_entered"))          global.cave_entered          = false; // Макс вошла в пещеру
    // Пещера (вид сбоку, scr_cave_side): фонарь -> хранитель -> испытания (первое — глиняный страж)
    if (!variable_global_exists("has_lantern"))           global.has_lantern           = false; // старинный фонарь у входа
    if (!variable_global_exists("keeper_talk_done"))      global.keeper_talk_done      = false; // хранитель рассказал про три испытания
    if (!variable_global_exists("trial1_done"))           global.trial1_done           = false; // первое испытание пройдено
    // Второе испытание — единственный источник правды о его прогрессе (unsolved -> solved -> key_collected -> door_open)
    if (!variable_global_exists("trial2")) global.trial2 = {
        board:            TRIAL2_START,  // текущая раскладка (всегда перестановка 0..8)
        intro_seen:       false,         // «Бр-р… А снаружи вообще-то лето»
        key_seen:         false,         // «Вот и ключ…» + «Ого. Они сами скользят…»
        frozen_hint_seen: false,         // «Всё ещё примёрз…» (центр открыт до решения)
        solved:           false,         // узор собран, ледяная корка снята
        key_collected:    false,         // серебряный ключ у Макс (исторический флаг — остаётся после двери)
        door_open:        false          // серебряная дверь открыта = второе испытание пройдено
    };
    if (!variable_global_exists("side_view"))             global.side_view             = false; // сейчас комната с видом сбоку
    if (!variable_global_exists("side_spawn"))            global.side_spawn            = "";    // "left"/"right" — откуда входит в комнату пещеры
    // Тайный лес: на середине пути лягушонок даёт волшебный сироп — у Макс 3 сердечка (для испытаний)
    if (!variable_global_exists("frog_syrup_done"))       global.frog_syrup_done       = false;
    if (!variable_global_exists("hearts_max"))            global.hearts_max            = 0;
    if (!variable_global_exists("hearts"))                global.hearts                = 0;
    if (!variable_global_exists("control_locked"))        global.control_locked        = false;
    // Дом лесника в Роще (b69): Макс заметила избушку / лесник рассказал о лесе и дал снадобье
    if (!variable_global_exists("forester_seen"))         global.forester_seen         = false;
    if (!variable_global_exists("forester_talk_done"))    global.forester_talk_done    = false;
    if (!variable_global_exists("grove_rune_seen"))       global.grove_rune_seen       = false; // Макс узнала знак на камне в Роще
    trial3_init();                                         // третье испытание — Тиш и Меч героя (scr_trial3)
}

/// @func forest_area()
/// @desc Текущая область для отметки "Вы здесь" на карте: "farm" / "village" / "forest"
function forest_area() {
    if (room == rm_mystic_forest || room == rm_magic_path || room == rm_forester_house || room == rm_mazagor_hut) return "mystic";
    if (room == rm_cave || room == rm_cave_arena || room == rm_trial_2_ice || room == rm_trial3_corridor || room == rm_trial3_tish || room == rm_trial3_sword) return "cave";
    if (room == rm_forest_entrance) return "forest";
    if (room == rm_village || room == rm_joshua_shop || room == rm_butcher_shop || room == rm_maggie_house || room == rm_justin_house) return "village";
    return "farm";
}

/// @func forest_current_goal()
/// @desc Строка "Сейчас нужно: ..." для карты — зависит от этапа и текущей области
function forest_current_goal() {
    forest_episode_init();
    var _a = forest_area();
    if (global.frog_talk_done) {
        if (global.trial2.door_open)      return trial3_goal();
        if (global.trial2.key_collected)  return "открыть серебряную дверь в ледяном зале.";
        if (global.trial2.solved)         return "забрать серебряный ключ в середине ледяного узора.";
        if (global.trial1_done)           return (room == rm_trial_2_ice) ? "разгадать ледяной узор: собрать рисунок с таблички на стене." : "второе испытание - ледяной зал. Выход с верхней площадки арены стража, справа.";
        if (global.keeper_talk_done)      return "пройти испытания хранителя. Проход открыт - вперёд, вглубь пещеры.";
        if (global.cave_entered)          return global.has_lantern ? "идти вглубь пещеры." : "взять старый фонарь на каменном выступе у входа в пещеру.";
        if (global.jack_cave_talk_done) {
            if (room == rm_mystic_forest)   return "пройти тайный лес до конца. За расколотым камнем - проход между скалами, вход в пещеру.";
            if (room == rm_forest_entrance) return "с поляны лягушонка (у большого камня) - направо, в тайный лес. Пещера - в его конце.";
            return "найти вход в старую пещеру: через лес к поляне лягушонка, оттуда - в тайный лес.";
        }
        if (global.secret_room_opened)    return "расспросить Джо о пещере и Мече героя. Он продаёт семена у вагончика в деревне.";
        if (global.has_secret_key)        return (room == rm_secret_room) ? "прочитать зелёную тетрадь на столе." : "открыть тайную комнату в пекарне ключом из тайника.";
        if (global.maggie_sign_talk_done) return "найти старый тайник у яблони на ферме: камень со звёздочкой у корней, как на фотографии.";
        return "поговорить с бабушкой Мэгги о тайном знаке. Её дом - в деревне.";
    }
    if (global.forest_glade_found) return "поговорить с лягушонком у большого камня.";
    switch (_a) {
        case "farm":    return "дойти до деревни: по дороге направо, к правому краю фермы.";
        case "village": return "пройти деревню направо, до указателя \"Лесная тропа\" у правого края.";
        case "forest":  return "идти по тропе до развилки и свернуть направо, к большому камню.";
    }
    return "";
}

/// @func map_can_open()
/// @desc Карту можно открыть клавишей M: только после получения и когда управление ничем не занято
function map_can_open() {
    forest_episode_init();
    if (!global.magic_map_taken) return false;
    if (global.control_locked)   return false;
    if (instance_exists(obj_ui_fullscreen_map)) return false;
    if (instance_exists(obj_ui_dialog_seq))     return false;
    if (instance_exists(obj_diary))             return false;
    if (instance_exists(obj_day_controller) && obj_day_controller.is_sleeping) return false;
    return true;
}

/// @func map_open(_owns_lock)
/// @desc Открыть окно карты (одна копия). _owns_lock = true, если блокировку управления карте передал
///       предыдущий диалог (например, диалог подбора карты) — тогда карта снимет её при закрытии.
function map_open(_owns_lock) {
    if (instance_exists(obj_ui_fullscreen_map)) return noone;
    var _m = instance_create_depth(0, 0, -10000, obj_ui_fullscreen_map);
    if (_owns_lock) _m.owns_lock = true;
    return _m;
}

/// @func forest_page(_who, _lines)
/// @desc Страница диалога для dialog_seq_start: _who = "max" / "frog"
function forest_page(_who, _lines, _face = -1) {
    var _name = "Макс:";
    switch (_who) {
        case "frog":   _name = "Лягушонок:"; break;
        case "maggie": _name = "Мэгги:";     break;
        case "jack":   _name = "Джо:";       break;   // Джо — продавец семян (в сценарии — «Джек»)
        case "keeper": _name = "Хранитель:"; break;
        case "clay":   _name = "Страж:";     break;
        case "tish":   _name = "Тиш:";       break;
        case "doctor": _name = "Доктор:";    break;   // доктор в лечебнице нижнего города
        case "justin": _name = "Джастин:";   break;
        case "smith":    _name = "Кузнец:";       break;
        case "inventor": _name = "Изобретатель:"; break;
        case "bear":     _name = "Медвежонок:";   break;   // медовая лавка в нижнем городе
        case "mau":      _name = "Мау:";          break;   // кот с бродячей лавкой приправ в лесу магии
        case "puf":      _name = "Пуф:";          break;   // совёнок Пуф — первая встреча на тропе (obj_puf)
        case "gilbert":  _name = "Гилберт:";      break;   // росток-задира на тропе (obj_gilbert)
        case "shish":    _name = "Шиш:";          break;   // зелёный гоблин с ушами-листьями (obj_enemy_shish, бой в мире)
        case "forester": _name = "Лесник:";       break;   // лесник в избушке в Роще (obj_forester, b69)
        case "grandpa":  _name = "Дедушка:";      break;   // дедушка Джастина (obj_jh_grandpa, b75)
        case "wizard_x": _name = "Колдун:";       break;   // Мазагор до того, как представился (b71)
        case "wizard":   _name = "Мазагор:";      break;   // колдун в хижине на тропе леса магии (obj_mazagor)
        case "voice":    _name = "Неизвестный голос:"; break;   // ежонок, которого Макс впервые поняла
        case "hedgehog": _name = "Ежонок:";       break;   // лесной друг (obj_mz_friend) и ёжики Рощи
        case "owl":      _name = "Сова:";         break;   // сова на пне в Предлесье (obj_feq_owl, b96)
        case "mfqwood_moth":  _name = "Фитиль:"; break;   // мотылёк в Роще (квест «Лунная тропа», b98)
        case "mfqwood_otter": _name = "Лунка:";  break;   // выдра у озера Рощи (b98)
    }
    if (_face >= 0) return { who: _who, speaker: _name, lines: _lines, face: _face };   // кадр портрета
    return { who: _who, speaker: _name, lines: _lines };
}

/// @func dialog_seq_start(_pages, _on_finish, _owns_lock)
/// @desc Диалог из нескольких страниц (obj_ui_dialog_seq). _on_finish — событие для forest_on_dialog_finished.
function dialog_seq_start(_pages, _on_finish, _owns_lock = false, _last = "Хорошо") {
    var _d = instance_create_depth(0, 0, -9999, obj_ui_dialog_seq);
    _d.last_label = _last;                                   // надпись кнопки на последней странице
    _d.pages     = _pages;
    _d.on_finish = _on_finish;
    if (_owns_lock) _d.owns_lock = true;
    return _d;
}

/// @func forest_on_dialog_finished(_event)
function forest_on_dialog_finished(_event) {
    forest_episode_init();
    switch (_event) {
        // --- Роща: квест «Лунная тропа» (scr_mfqwood_quest, b98) ---
        case "mfqwood_moth_done":
        case "mfqwood_otter_done":
        case "mfqwood_lake_done":
        case "mfqwood_stump_done":
            mfqwood_finish(_event);
            break;
        // --- Тайная комната: Мэгги показывает фотографию, потом рассказывает про тайник ---
        case "maggie_show_photo":
            var _ph = instance_create_depth(0, 0, -10000, obj_ui_photo);
            _ph.then_event = "maggie_after_photo";
            break;
        case "maggie_after_photo":
            dialog_seq_start([
                forest_page("maggie", ["Это мы посадили её. Соня тогда уверяла,", "что яблоки вырастут уже к следующему утру."]),
                forest_page("max",    ["Кажется, терпение у нас семейное."]),
                forest_page("maggie", ["Дерево теперь большое.", "А наш тайник всё ещё там.", "Посмотри, что на фотографии лежит у корней."])
            ], "maggie_sign_done");
            break;
        case "maggie_sign_done":
            global.maggie_sign_talk_done = true;
            quest_item_add("old_photo");                 // фотография теперь у Макс (хотбар, клик — посмотреть)
            global.diary_has_new  = true;
            global.diary_was_read = false;
            break;
        // --- Тайник у яблони: коробка, ключ, записка Сони ---
        case "cache_key_anim":                           // Макс достаёт ключ и радуется (obj_cutscene_key_found)
            instance_create_depth(0, 0, -9000, obj_cutscene_key_found);
            break;
        case "cache_after_key":
            dialog_seq_start([
                forest_page("max", ["Ура! Нашла!", "Ключ от тайной комнаты!"]),
                forest_page("max", ["А ещё тут пара стеклянных шариков...", "и записка."]),
                forest_page("max", ["Бумага совсем свежая.", "Значит, бабушка открывала эту коробку", "совсем недавно..."])
            ], "cache_open");
            break;
        case "cache_open":
            global.secret_cache_found = true;
            global.has_secret_key     = true;
            global.diary_has_new      = true;
            global.diary_was_read     = false;
            var _note = instance_create_depth(0, 0, -10000, obj_ui_letter);
            _note.letter_data = {
                sender: "Бабушка Соня",
                title:  "Макс,",
                lines:  [
                    "если ты нашла ключ, значит, у тебя уже появились вопросы.",
                    "В комнате есть мои старые тетради. Начни с той, у которой зелёная обложка.",
                    "Только не верь всему, что я там написала: кое-что я записывала с чужих слов, а кое в чём ошибалась сама.",
                    "И пожалуйста, не пробуй ингредиенты, названий которых не знаешь. Даже если они очень приятно пахнут.",
                    "Бабушка Соня."
                ],
                hint: "Ключ у тебя. Тайная дверь - в пекарне."
            };
            break;
        // --- Тайная комната и зелёная тетрадь ---
        case "secret_room_enter":                        // из пекарни — в тайную комнату
            global.next_spawn_tag = undefined;
            global.next_spawn_x   = 464;   // тайная комната по центру (b82)
            global.next_spawn_y   = 430;
            global.spawn_facing   = "up";
            global.control_locked = true;               // снимет obj_spawn_controller в новой комнате
            room_goto(rm_secret_room);
            break;
        case "secret_room_open":
            var _nb = instance_create_depth(0, 0, -10000, obj_ui_green_notebook);
            _nb.then_event = global.secret_room_opened ? "" : "notebook_first_read";
            break;
        case "notebook_first_read":
            global.secret_room_opened = true;
            global.diary_has_new      = true;
            global.diary_was_read     = false;
            dialog_seq_start([
                forest_page("max", ["Джо ходил с бабушкой в приключения?..", "А мне про это никто не рассказывал."]),
                forest_page("max", ["Если он нашёл эту пещеру тогда,", "может, и сейчас помнит дорогу."])
            ], "");
            break;
        case "jack_cave_talk":
            // Разговор с Джо — продавцом семян у его вагончика (obj_joe_seller, после зелёной тетради)
            dialog_seq_start([
                forest_page("max",  ["Джо, можно тебя кое о чём спросить?"]),
                forest_page("jack", ["Конечно. Что у тебя там?"]),
                forest_page("max",  ["Бабушкина тетрадь. Она пишет,", "что вы вместе искали Меч героя."]),
                forest_page("jack", ["(рассматривает рисунок и улыбается)", "Надо же. Сохранила."]),
                forest_page("max",  ["Вы правда ходили в приключения?"]),
                forest_page("jack", ["Ещё как. Стоило ей услышать", "про необычное место - всё,", "на следующее утро мы уже куда-то шли."]),
                forest_page("max",  ["Она написала, что ты всегда", "брал с собой еду."]),
                forest_page("jack", ["Кто-то же должен был. Соня могла взять", "три пустые тетради и забыть обед."]),
                forest_page("max",  ["А меч? Вы его нашли?"]),
                forest_page("jack", ["(ненадолго задумывается)", "Я довёл её до пещеры. Внутрь она", "пошла одна, а я остался ждать."]),
                forest_page("max",  ["Почему?"]),
                forest_page("jack", ["Дальше каждый должен был идти сам.", "Так нам сказали."]),
                forest_page("max",  ["Кто сказал?"]),
                forest_page("jack", ["Один очень странный старик.", "Если он всё ещё там, ты его", "ни с кем не перепутаешь."]),
                forest_page("max",  ["Покажешь, как туда добраться?"]),
                forest_page("jack", ["Ты собираешься искать меч?"]),
                forest_page("max",  ["Да. Я хочу пройти дальше в лес.", "Лягушонок сказал, что мне нужно", "уметь защищаться."]),
                forest_page("jack", ["Значит, ты уже познакомилась и с ним."]),
                forest_page("max",  ["Такое чувство, что здесь все всё знают,", "кроме меня."]),
                forest_page("jack", ["Мы знаем старые истории. А что там", "сейчас - тебе ещё предстоит выяснить."]),
                forest_page("jack", ["Давай-ка свою карту.", "(отмечает что-то на карте)"]),
                forest_page("jack", ["От поляны с большим камнем тропа", "уходит дальше, в старый тайный лес."]),
                forest_page("jack", ["Пройдёшь его до конца - увидишь", "расколотый камень. За ним -", "проход между скалами."]),
                forest_page("jack", ["Вход низкий, с дороги его почти не видно."]),
                forest_page("max",  ["И там лежит меч?"]),
                forest_page("jack", ["Возможно. Когда мы были молодыми,", "говорили, что в этой пещере его хранитель", "испытывает тех, кто приходит за мечом."]),
                forest_page("jack", ["Обещать, что ты его получишь, я не могу."]),
                forest_page("max",  ["Бабушка рассказывала, что было внутри?"]),
                forest_page("jack", ["Немного. Сказала, что пришлось испугаться.", "А потом попросила меня никого", "заранее не пугать."]),
                forest_page("max",  ["Очень успокаивает."]),
                forest_page("jack", ["Макс, слушай. Если поймёшь, что пока", "не готова, возвращайся.", "Дорога обратно - тоже дорога."]),
                forest_page("jack", ["Доказывать мне ничего не нужно."]),
                forest_page("max",  ["Я сначала хотя бы посмотрю."]),
                forest_page("jack", ["Тогда смотри внимательно.", "И под ноги тоже."])
            ], "jack_cave_done");
            break;
        case "jack_cave_done":
            global.jack_cave_talk_done = true;   // на карте — тайный лес и «Старая пещера», заросли у поляны расступаются
            global.diary_has_new       = true;
            global.diary_was_read      = false;
            map_open(false);                     // Джо отметил путь — карта сразу открывается
            break;
        // ----- тайный лес: лягушонок и волшебный сироп (obj_mystic_frog) -----
        case "frog_syrup":
            global.hearts_max = 3;
            global.hearts     = 3;
            with (obj_mystic_frog) { state = "syrup"; t = 0; }
            break;
        case "frog_syrup_bye":
            global.frog_syrup_done = true;
            with (obj_mystic_frog) { state = "leave"; t = 0; }
            break;
        // ----- пещера (scr_cave_side, obj_cave_controller, obj_clay_arena) -----
        case "keeper_strike":           // хранитель ударяет посохом — проход открывается
            global.keeper_talk_done = true;
            global.diary_has_new    = true;
            global.diary_was_read   = false;
            with (obj_cave_controller) { keeper_state = "strike"; keeper_t = 0; }
            break;
        case "clay_transform": with (obj_clay_arena) { state = "transform"; t = 0; } break;
        case "clay_p2":        with (obj_clay_arena) start_p2(); break;
        case "clay_p3":        with (obj_clay_arena) start_p3(); break;
        case "clay_win":       with (obj_clay_arena) finish_win(); break;
        case "frog_talk":
            global.forest_glade_found = true;
            global.frog_talk_done     = true;  // на камне светится знак; цель — найти такой же (он на тайной двери в пекарне)
            global.diary_has_new      = true;
            global.diary_was_read     = false;
            break;
        // --- Дом лесника (b69): подарок перед лесом с боями ---
        case "forester_gift":
            global.forester_talk_done = true;
            inventory_add("plantain_balm", 1);
            hhp_give_backpack();             // и походный рюкзачок (scr_hedgehog_pet, b80)
            break;
        default:
            if (mz_on_event(_event)) break;   // Мазагор, дары, ежонок (scr_mazagor, b71)
            if (stable_on_event(_event)) break;   // Макс у лошадей конюшни (scr_stable, b77)
            ch2_on_event(_event);              // «Геройские будни» (scr_chapter2)
            break;
    }
}

/// @func forest_draw_sign(_cx, _cy, _alpha)
/// @desc Знак прежнего владельца Меча героя (временная графика: спираль). Один и тот же — на большом камне
///       в лесу и на тайной двери в пекарне.
function forest_draw_sign(_cx, _cy, _alpha) {
    draw_set_alpha(_alpha);
    draw_set_color(make_color_rgb(150, 235, 220));
    draw_circle(_cx, _cy, 7, true);
    draw_circle(_cx, _cy, 3, true);
    draw_line(_cx - 10, _cy, _cx - 7, _cy);
    draw_line(_cx + 7, _cy, _cx + 10, _cy);
    draw_line(_cx, _cy - 10, _cx, _cy - 7);
    draw_point(_cx, _cy);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

/// @func forest_mark_progress(_flag)
/// @desc Отметить этап (forest_found / forest_glade_found) один раз и подсветить дневник
function forest_mark_progress(_flag) {
    forest_episode_init();
    if (!global.magic_map_taken) return;
    if (variable_global_get(_flag)) return;
    variable_global_set(_flag, true);
    global.diary_has_new  = true;
    global.diary_was_read = false;
}

// ===== СЮЖЕТНЫЕ ПРЕДМЕТЫ В ХОТБАРЕ (ключ, фотография) =====
// Не лежат в global.player_inventory — их нельзя продать, выставить на витрину или убрать в сарай.
// Список — global.quest_items, в хотбар Макс добавляются без счётчика.

/// @func quest_item_sprite(_id)
function quest_item_sprite(_id) {
    switch (_id) {
        case "secret_key": return spr_item_secret_key;
        case "old_photo":  return spr_item_old_photo;
        case "silver_key": return spr_item_silver_key;
        case "hero_sword": return spr_item_hero_sword;   // Меч героя (третье испытание) — сюжетный предмет, боевой системы пока нет   // ключ второго испытания — не тот, что от тайной комнаты
    }
    return -1;
}

/// @func quest_item_add(_id)
function quest_item_add(_id) {
    if (!variable_global_exists("quest_items")) global.quest_items = [];
    if (!array_contains(global.quest_items, _id)) array_push(global.quest_items, _id);
    quest_items_sync();
}

/// @func quest_item_remove(_id)
/// @desc Убрать сюжетный предмет (израсходован): из списка и из хотбара Макс
function quest_item_remove(_id) {
    if (variable_global_exists("quest_items")) {
        for (var _i = array_length(global.quest_items) - 1; _i >= 0; _i--) if (global.quest_items[_i] == _id) array_delete(global.quest_items, _i, 1);
    }
    if (instance_exists(obj_max)) with (obj_max) {
        for (var _i = array_length(hotbar_items) - 1; _i >= 0; _i--) if (hotbar_items[_i].item == _id) array_delete(hotbar_items, _i, 1);
        hotbar_scroll = clamp(hotbar_scroll, 0, max(0, array_length(hotbar_items) - hotbar_visible));
    }
}

/// @func quest_items_sync()
/// @desc Положить все сюжетные предметы в хотбар Макс (если их там ещё нет)
function quest_items_sync() {
    if (!variable_global_exists("quest_items") || !instance_exists(obj_max)) return;
    with (obj_max) {
        for (var _q = 0; _q < array_length(global.quest_items); _q++) {
            var _qid = global.quest_items[_q], _has = false;
            for (var _i = 0; _i < array_length(hotbar_items); _i++) if (hotbar_items[_i].item == _qid) { _has = true; break; }
            if (!_has) array_push(hotbar_items, { item: _qid, spr: quest_item_sprite(_qid), is_seed: false, has_count: false });
        }
    }
}

/// Мебель-«мысль»: Макс стоит у предмета снизу — над предметом табличка с текстом (как сервант в доме Макса).
function furniture_remark_near() {
    if (global.control_locked || !instance_exists(obj_max)) return false;
    var _p = instance_find(obj_max, 0);
    var _fx = (_p.bbox_left + _p.bbox_right) * 0.5, _fy = _p.bbox_bottom;
    return abs(_fx - x) < sprite_width * 0.5 + 8 && _fy > y - 30 && _fy < y + 30;
}

/// Рисует табличку над объектом (вызывать в Draw GUI)
function furniture_remark_draw(_txt) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_middle);
    var _cam = view_camera[0];
    var _cx = 0, _cy = 0, _cw = room_width, _ch = room_height;
    if (_cam != -1 && camera_get_view_width(_cam) > 0) {
        _cx = camera_get_view_x(_cam); _cy = camera_get_view_y(_cam);
        _cw = camera_get_view_width(_cam); _ch = camera_get_view_height(_cam);
    }
    var _gw = display_get_gui_width(), _gh = display_get_gui_height();
    var _pad = 8, _mw = 320;
    var _tw = string_width_ext(_txt, -1, _mw) + _pad * 2;
    var _th = string_height_ext(_txt, -1, _mw) + _pad * 2;
    var _x = clamp((x - _cx) / _cw * _gw, _tw / 2 + 8, _gw - _tw / 2 - 8);
    var _y = clamp((y - sprite_height - 18 - _cy) / _ch * _gh, _th / 2 + 8, _gh - _th / 2 - 8);
    ui_plate(_x - _tw / 2 - 4, _y - _th / 2 - 2, _x + _tw / 2 + 4, _y + _th / 2 + 2);
    draw_set_alpha(1); draw_set_color(UI_PLATE_INK);
    text_draw_ext(_x, _y, _txt, -1, _mw);
    draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
}

/// @func forester_page(_lines, _face, _gesture)
/// @desc Реплика лесника: _face — кадр spr_forester_face (0 спокоен, 1 смеётся, 2 задумался, 3 удивлён, 4 подмигнул,
///       5 касается шляпы), _gesture — кадр spr_forester_talk (0 руки на ремне, 1 ладонь, 2 разводит руками, 3 шляпа)
function forester_page(_lines, _face, _gesture) {
    var _p = forest_page("forester", _lines, _face);
    _p.gesture = _gesture;
    return _p;
}

/// @func forester_pages()
/// @desc Первый разговор с лесником у камина (obj_forester, b69) -> событие forester_gift
function forester_pages() {
    return array_concat([
        forester_page(["А, гостья! Заходи, не стесняйся.", "Погрейся у огня."], 5, 3),
        forest_page("max", ["Здравствуйте! Я Макс.", "Увидела ваш домик и решила заглянуть."]),
        forester_page(["А я здешний лесник.", "Много лет хожу по этим лесам -", "и по тем, что дальше, тоже."], 0, 0),
        forester_page(["Скажу тебе честно: дальше небезопасно.", "Там живут те, кто гостей не любит."], 2, 2),
        forester_page(["Если пойдёшь туда - будь готова к сражению.", "Меч держи под рукой и не теряй голову."], 2, 1),
        forester_page(["Вот, возьми в дорогу.", "Снадобье из подорожника - сам варил.", "Выпьешь - и силы вернутся."], 1, 1),
        forest_page("max", ["Спасибо вам большое!", "Я буду осторожна."])
    ], forester_backpack_pages(), [   // b80: походный рюкзачок
        forester_page(["Ступай. И возвращайся целой."], 4, 3)
    ]);
}

// ---------- дедушка Джастина (obj_jh_grandpa, b75): реплики по очереди ----------
function grandpa_pages(_n) {
    switch (_n mod 2) {
        case 0: return [forest_page("grandpa", ["А, Макс! Проходи, не стесняйся.", "Джастин опять с подковой возится. Весь в меня в молодости."])];
        default: return [forest_page("grandpa", ["Чайник на плите ещё горячий.", "Наливай себе сама, а я дочитаю главу."])];
    }
}
