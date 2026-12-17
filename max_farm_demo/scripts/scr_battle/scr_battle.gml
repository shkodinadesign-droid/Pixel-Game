// =====================================================================================================
// ===== ВСТРЕЧИ В ЛЕСУ МАГИИ: сначала разговор, потом бой (12-17) =====
// Враг бродит у тропы (obj_enemy_pufik / obj_enemy_shish, родитель obj_enemy). Макс подошла — экран встречи obj_battle.
// Ход Макс: Поговорить / Меч / Сумка / Отпустить. Ход врага: увернуться искоркой в рамке от его снарядов.
// Успокоила врага разговором — можно отпустить: он дарит волшебный ингредиент. Победа мечом — только монеты.
// Здоровье — обычное hp Макс (еда и снадобья из сумки лечат). Проигрыш — Макс отступает к началу тропы.
// Побеждённый или отпущенный враг до конца дня не появляется (global.battle_cleared).
// Графика: если в проекте есть спрайты (см. docs/art/GPT_BRIEF_FOREST_ENEMIES_RU.md) — рисуются они, иначе
// временные фигурки кодом (enemy_draw_placeholder).

function battle_init() {
    if (!variable_global_exists("battle_cleared"))  global.battle_cleared  = {};    // ключ встречи -> день
    if (!variable_global_exists("battle_tutorial")) global.battle_tutorial = false; // подсказка о разговоре — один раз
}
function battle_day() { return instance_exists(obj_day_controller) ? obj_day_controller.day_index : 0; }
function battle_key(_inst) { return room_get_name(room) + "_" + string(round(_inst.home_x)) + "_" + string(round(_inst.home_y)); }
function battle_is_cleared(_inst) {
    battle_init(); var _k = battle_key(_inst);
    return variable_struct_exists(global.battle_cleared, _k) && global.battle_cleared[$ _k] == battle_day();
}
function battle_mark_cleared(_key) { battle_init(); global.battle_cleared[$ _key] = battle_day(); }

/// Спрайт по имени, если он есть в проекте (иначе -1)
function spr_opt(_name) { var _s = asset_get_index(_name); return (_s != -1 && sprite_exists(_s)) ? _s : -1; }

/// Враги. talks: варианты разговора (calm — сколько спокойствия даёт; food — нужна и тратится порция еды)
function enemy_def(_id) {
    switch (_id) {
        case "shish": return {
            id: "shish", name: "Шиш", hp: 12, atk: 8, calm_need: 3, coins: 6, drop: "dew_leaf", attack: "acorns",
            col: make_color_rgb(96, 186, 120), col2: make_color_rgb(170, 232, 120),
            intro: "Шиш выпрыгнул на тропу и упёр руки в бока!",
            idle: ["Шиш ворчит что-то про чужаков.", "Шиш недовольно шевелит ушами-листьями.", "Шиш делает вид, что он тут главный."],
            calm_line: "Шиш больше не ворчит. Кажется, он готов пропустить.",
            talks: [
                { label: "Спросить дорогу",   text: "Ты, наверное, знаешь здесь каждую тропинку?", reply: "Шиш важно показывает ухом в чащу. Ему приятно, что спросили.", calm: 1 },
                { label: "Похвалить уши",     text: "Какие у тебя красивые уши - как настоящие листья!", reply: "Шиш гордо шевелит ушами.", calm: 1 },
                { label: "Угостить едой",     text: "Хочешь? Я сама готовила.", reply: "Шиш чавкает. Кажется, он подобрел.", calm: 2, food: true },
                { label: "Посмеяться",        text: "Макс хихикает над его ушами.", reply: "Шиш обиделся и злится ещё сильнее!", calm: -1 }
            ],
            spare_line: "Шиш буркнул: \"Ладно уж, проходи\" - и оставил росный лист.",
            fight_line: "Шиш шлёпнулся в траву и убежал, ворча."
        };
        default: return {
            id: "pufik", name: "Пуфик", hp: 8, atk: 6, calm_need: 2, coins: 4, drop: "moon_feather", attack: "feathers",
            col: make_color_rgb(170, 120, 230), col2: make_color_rgb(228, 210, 252),
            intro: "Пуфик выкатился из-за куста и надулся!",
            idle: ["Пуфик часто моргает огромными глазами.", "Пуфик пытается казаться больше.", "Пуфик дрожит пёрышками."],
            calm_line: "Пуфик успокоился и тихонько ухает.",
            talks: [
                { label: "Похвалить пёрышки", text: "Какие у тебя мягкие пёрышки!", reply: "Пуфик смущённо распушился.", calm: 1 },
                { label: "Посидеть тихо",     text: "Макс просто сидит рядом и не шевелится.", reply: "Пуфик перестал дрожать.", calm: 1 },
                { label: "Скорчить рожицу",   text: "Макс корчит страшную рожицу.", reply: "Пуфик в ужасе! Он злится ещё сильнее.", calm: -1 }
            ],
            spare_line: "Пуфик ухнул на прощание и уронил лунное пёрышко.",
            fight_line: "Пуфик сдулся и укатился в кусты."
        };
    }
}

/// Начать встречу с врагом в мире
function battle_start(_enemy) {
    if (instance_exists(obj_battle)) return;
    battle_init();
    var _b = instance_create_depth(0, 0, -12000, obj_battle);
    _b.enemy_inst = _enemy;
    _b.key        = battle_key(_enemy);
    _b.setup(_enemy.enemy_id);
}

/// Что можно применить из сумки в бою (еда и лекарства с лечением)
function battle_bag_items() {
    var _ids = CH2_FOODS, _out = [];
    var _more = inventory_spiced_foods();                      // блюда с приправой
    array_push(_more, "ivan_tea", "honey_balm", "plantain_balm", "medkit", "flask_water");
    for (var k = 0; k < array_length(_more); k++) array_push(_ids, _more[k]);
    for (var i = 0; i < array_length(_ids); i++)
        if (inventory_get_amount(_ids[i]) > 0 && food_heal(_ids[i]) > 0) array_push(_out, _ids[i]);
    return _out;
}
/// Потратить одну порцию еды (вариант разговора «Угостить едой»); true — было что дать
function battle_spend_food() {
    var _ids = CH2_FOODS, _sp = inventory_spiced_foods();
    for (var k = 0; k < array_length(_sp); k++) array_push(_ids, _sp[k]);
    for (var i = 0; i < array_length(_ids); i++) if (inventory_get_amount(_ids[i]) > 0) { inventory_remove(_ids[i], 1); return true; }
    return false;
}

/// Временная фигурка врага (пока нет спрайтов). _s — масштаб, _t — время для анимации, _face — 1/-1
function enemy_draw_placeholder(_id, _x, _y, _s, _t, _face, _a = 1) {
    var _d = enemy_def(_id), _bob = sin(_t / 10) * 1.5 * _s, _o = make_color_rgb(40, 20, 60);
    draw_set_alpha(0.25 * _a); draw_set_color(c_black); draw_ellipse(_x - 10 * _s, _y - 3 * _s, _x + 10 * _s, _y + 2 * _s, false);
    draw_set_alpha(_a);
    if (_id == "shish") {
        var _cy = _y - 14 * _s + _bob;
        draw_set_color(_o);
        draw_triangle(_x - 6 * _s, _cy - 6 * _s, _x - 20 * _s, _cy - 14 * _s, _x - 4 * _s, _cy + 1 * _s, false);   // уши-листья
        draw_triangle(_x + 6 * _s, _cy - 6 * _s, _x + 20 * _s, _cy - 14 * _s, _x + 4 * _s, _cy + 1 * _s, false);
        draw_set_color(_d.col2);
        draw_triangle(_x - 6 * _s, _cy - 6 * _s, _x - 18 * _s, _cy - 12 * _s, _x - 5 * _s, _cy, false);
        draw_triangle(_x + 6 * _s, _cy - 6 * _s, _x + 18 * _s, _cy - 12 * _s, _x + 5 * _s, _cy, false);
        draw_set_color(_o); draw_rectangle(_x - 5 * _s, _y - 6 * _s, _x + 5 * _s, _y, false);                 // ножки
        draw_set_color(_o); draw_circle(_x, _cy, 9 * _s, false);
        draw_set_color(_d.col); draw_circle(_x, _cy, 8 * _s, false);
        draw_set_color(_d.col2); draw_circle(_x - 3 * _s, _cy - 3 * _s, 3 * _s, false);
        draw_set_color(_o); draw_rectangle(_x + (_face * 2 - 2) * _s, _cy - 1 * _s, _x + (_face * 2 + 1) * _s, _cy + 1 * _s, false);   // глаз-щёлочка
    } else {
        var _cy = _y - 10 * _s + _bob;
        draw_set_color(_o); draw_ellipse(_x - 11 * _s, _cy - 10 * _s, _x + 11 * _s, _cy + 10 * _s, false);
        draw_set_color(_d.col); draw_ellipse(_x - 10 * _s, _cy - 9 * _s, _x + 10 * _s, _cy + 9 * _s, false);
        draw_set_color(_d.col2); draw_ellipse(_x - 6 * _s, _cy - 3 * _s, _x + 6 * _s, _cy + 8 * _s, false);   // животик
        var _blink = ((_t div 6) mod 40 == 0);
        for (var k = -1; k <= 1; k += 2) {
            var _ex = _x + k * 5 * _s + _face * _s, _ey = _cy - 6 * _s;
            draw_set_color(_o);   draw_circle(_ex, _ey, 4.5 * _s, false);
            draw_set_color(c_white); draw_circle(_ex, _ey, 3.8 * _s, false);
            draw_set_color(c_black);
            if (_blink) draw_rectangle(_ex - 3 * _s, _ey, _ex + 3 * _s, _ey + 0.6 * _s, false);
            else draw_circle(_ex + _face * 0.6 * _s, _ey, 2 * _s, false);
        }
        draw_set_color(make_color_rgb(150, 60, 40)); draw_rectangle(_x - 0.5 * _s, _cy - 5 * _s, _x + 0.5 * _s, _cy - 3 * _s, false);   // клювик
    }
    draw_set_alpha(1); draw_set_color(c_white);
}

// =====================================================================================================
// ===== БРОДЯЧАЯ ЛАВКА: кот Мау и волшебные приправы для еды (scr_chapter2 spice_def) =====
// Каждый день — с шансом WSHOP_CHANCE — лавка стоит в одной случайной точке леса магии (rm_mystic_forest /
// rm_magic_path). Найти её трудно: место каждый день другое. obj_wander_shop — магазин (родитель obj_joshua_npc).
#macro WSHOP_CHANCE 0.7
function wshop_spots() {
    return [
        { room: rm_magic_path,    x: 360,  y: 420 },  { room: rm_magic_path, x: 690, y: 640 },
        { room: rm_magic_path,    x: 612,  y: 1010 }, { room: rm_magic_path, x: 650, y: 1380 },
        { room: rm_mystic_forest, x: 1100, y: 580 },  { room: rm_mystic_forest, x: 1560, y: 330 },
        { room: rm_mystic_forest, x: 250,  y: 815 }
    ];
}
function wshop_init() {
    if (!variable_global_exists("wshop")) global.wshop = { day: -1, room: -1, x: 0, y: 0, met: false };
    if (global.wshop.day != battle_day()) {
        global.wshop.day = battle_day();
        if (random(1) < WSHOP_CHANCE) {
            var _s = wshop_spots(), _p = _s[irandom(array_length(_s) - 1)];
            global.wshop.room = _p.room; global.wshop.x = _p.x; global.wshop.y = _p.y;
        } else global.wshop.room = -1;
    }
}
/// Вход в комнату (obj_day_controller): поставить лавку, если она сегодня здесь
function wshop_room_enter() {
    wshop_init();
    if (global.wshop.room == room && !instance_exists(obj_wander_shop))
        instance_create_depth(global.wshop.x, global.wshop.y, -global.wshop.y, obj_wander_shop);
}
function wshop_stock() {
    var _ids = SPICE_IDS, _out = [];
    var _cols = [make_color_rgb(190, 110, 240), make_color_rgb(250, 190, 70), make_color_rgb(220, 70, 50)];
    for (var i = 0; i < array_length(_ids); i++) {
        var _d = spice_def(_ids[i]);
        array_push(_out, { id: _d.id, spr: _d.spr, col: _cols[i], name: _d.name, price: _d.price });
    }
    return _out;
}
function wshop_intro_pages() {
    return [
        forest_page("mau", ["Мяу! Гостья! Нашла лавку старого Мау?", "Сегодня я здесь, а завтра - кто знает где."]),
        forest_page("max", ["Ой, какая красивая лавка! А что ты продаёшь?"], 1),
        forest_page("mau", ["Волшебные приправы! Щепотка - и самый простой", "пирог станет таким вкусным, что съедят с тарелкой."]),
        forest_page("mau", ["А продать такое блюдо можно дороже.", "Добавь приправу в миску, когда готовишь."]),
        forest_page("max", ["Здорово! Можно посмотреть?"], 4)
    ];
}

// =====================================================================================================
// ===== ПУФ: первая встреча на тропе (obj_puf) — разговор, кража еды, погоня, удар мечом =====
function puf_init() { if (!variable_global_exists("puf")) global.puf = { state: "", stolen: "" }; }
function puf_done() { puf_init(); return global.puf.state == "done"; }
/// Что Пуф утащит: сначала готовое блюдо, иначе любое съестное из сумки; "" — нечего
function puf_pick_food() {
    var _f = CH2_FOODS, _sp = inventory_spiced_foods();
    for (var k = 0; k < array_length(_sp); k++) array_push(_f, _sp[k]);
    for (var i = 0; i < array_length(_f); i++) if (inventory_get_amount(_f[i]) > 0) return _f[i];
    var _b = battle_bag_items();
    return (array_length(_b) > 0) ? _b[0] : "";
}
function puf_meet_pages() {
    return [
        forest_page("puf", ["Ух! Ух-ух!", "Ты кто такая? Сюда никто не ходит!"]),
        forest_page("max", ["Я Макс. Иду в лес магии.", "А ты кто?"], 1),
        forest_page("puf", ["Я Пуф! Я сторожу эту тропу.", "Ну... почти сторожу. Иногда сплю."]),
        forest_page("max", ["Какие у тебя огромные глаза!"], 4),
        forest_page("puf", ["Это чтобы лучше видеть, что у тебя в сумке!", "Ой... а чем это так вкусно пахнет?"]),
        forest_page("max", ["Это мой обед. Я сама готовила."], 1),
        forest_page("puf", ["Можно только понюхать?", "Совсем чуть-чуть? Одним клювиком?"]),
        forest_page("max", ["Ну... понюхай."], 2),
        forest_page("puf", ["Ух-ух! Теперь это моё!"])
    ];
}
function puf_steal_pages() {
    return [ forest_page("max", ["Эй! Отдай, это моя еда!", "А ну стой, воришка!"], 3) ];
}
function puf_empty_pages() {
    return [
        forest_page("puf", ["Ух... да у тебя ничего вкусного нет.", "Скучно! Пойду спать."]),
        forest_page("max", ["Вот и хорошо, что нет."], 4)
    ];
}
function puf_caught_pages() {
    return [
        forest_page("puf", ["Ай! Ух-ух! Ладно, ладно, забирай!", "Я просто очень голодный..."]),
        forest_page("puf", ["В лесу магии одни поганки растут.", "А у тебя пахнет как дома!"]),
        forest_page("max", ["В следующий раз просто попроси.", "Может, и поделюсь."], 1),
        forest_page("puf", ["Правда?! Ух... Тогда до встречи, Макс!"])
    ];
}

// ===== ГИЛБЕРТ: перепалка перед боем (obj_gilbert) =====
function gilbert_meet_pages() {
    return [
        forest_page("gilbert", ["Эй, ты! Стой! Это моя полянка!", "Тут всё растёт только для Гилберта!"]),
        forest_page("max",     ["Я просто иду мимо. Я ничего не трогаю."], 1),
        forest_page("gilbert", ["Мимо Гилберта никто просто так не ходит!", "Сейчас как прыгну!"]),
        forest_page("max",     ["Ну держись тогда!"], 4)
    ];
}

// =====================================================================================================
// ===== БЕГ: прыг-печенье лягушонка (obj_frog_cookie, начало тропы в лес магии) =====
// Shift — бег (obj_max Step), открывается, когда Макс съела печенье. global.run_unlocked.
#macro RUN_MULT 1.6
function run_unlocked() { return variable_global_exists("run_unlocked") && global.run_unlocked; }
function frog_cookie_pages1() {
    return [
        forest_page("frog", ["Макс! Подожди! Ква!", "Еле тебя догнал!"]),
        forest_page("max",  ["Лягушонок?! Ты что тут делаешь?"], 3),
        forest_page("frog", ["Дальше лес магии. Там все такие шустрые...", "Вот, держи. Прыг-печенье! Мама пекла."]),
        forest_page("max",  ["Ой, спасибо! Ммм... вкусно!"], 1)
    ];
}
function frog_cookie_pages2() {
    return [
        forest_page("max",  ["Ой... ноги будто сами бегут!"], 3),
        forest_page("frog", ["Зажми Shift - и беги!", "Только в дерево не врежься. Ква!"]),
        forest_page("max",  ["Спасибо, Лягушонок! Ты лучший!"], 4)
    ];
}
