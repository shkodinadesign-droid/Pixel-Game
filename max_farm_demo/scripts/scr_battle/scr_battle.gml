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

/// Где ноги Макс (у её спрайтов начало в левом верхнем углу, поэтому obj_max.x/y — это не центр)
function max_fx() { return instance_exists(obj_max) ? (obj_max.bbox_left + obj_max.bbox_right) * 0.5 : 0; }
function max_fy() { return instance_exists(obj_max) ? obj_max.bbox_bottom : 0; }

/// Спрайт по имени, если он есть в проекте (иначе -1)
function spr_opt(_name) { var _s = asset_get_index(_name); return (_s != -1 && sprite_exists(_s)) ? _s : -1; }

/// Враги. talks: варианты разговора (calm — сколько спокойствия даёт; food — нужна и тратится порция еды)
function enemy_def(_id) {
    switch (_id) {
        case "shish": return {
            id: "shish", name: "Шиш", field: true, chase: 1.05, dash: 3.4, hp: 30, atk: 8, calm_need: 3, coins: 6, drop: "dew_leaf", attack: "acorns",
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
            id: "pufik", name: "Пуфик", field: true, chase: 1.3, dash: 3.0, hp: 20, atk: 6, calm_need: 2, coins: 4, drop: "moon_feather", attack: "feathers",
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

// =====================================================================================================
// ===== БАЛАНС БОЯ В МИРЕ (ТЗ «боевая система и первый магический лес», 12-21) =====
// Время — в кадрах (room_speed 60). HP врагов — в enemy_def (Шиш 30, Пуфик 20) и GILBERT_HP.
// Урон меча — sword_damage() по уровню у кузнеца: уровень 1 (обязателен для леса) = 10 -> Шиш 3 удара, Гилберт 4;
// каждый следующий уровень +5 (Шиш 2 удара, Гилберт 3). Экран встречи считает урон от того же sword_damage().
#macro SWORD_WINDUP    6      // подготовка 0,10 с
#macro SWORD_ACTIVE    6      // активное окно попадания 0,10 с
#macro SWORD_RECOVER   15     // восстановление 0,25 с
#macro SWORD_REACH     22     // центр зоны удара — на столько px впереди ног Макс
#macro SWORD_RADIUS    24     // радиус зоны удара
#macro MAX_IFRAMES     60     // неуязвимость Макс после попадания (1 с)
#macro MAX_FAINT_HP    50     // с таким здоровьем Макс приходит в себя в начале тропы
#macro SHISH_TELL      30     // Шиш трясётся перед рывком 0,5 с
#macro SHISH_RECOVER   24     // после рывка стоит 0,4 с — окно для ответа
#macro GILBERT_HP      40
#macro GILBERT_DMG     10
#macro GILBERT_WIND    20     // приседает 0,33 с
#macro GILBERT_REST    45     // отдыхает после прыжка 0,75 с
function sword_damage() { var _l = sword_level(); return (_l <= 0) ? 7 : 10 + (_l - 1) * 5; }
/// Можно ли махать мечом здесь: только на тропе леса магии и когда меч у Макс
function sword_can_use() {
    if (room != rm_magic_path) return false;
    return sword_level() >= 1 || (variable_global_exists("ch2") && variable_struct_exists(global.ch2, "final_done") && global.ch2.final_done);
}
/// Есть ли рядом то, с чем E взаимодействует (тогда E — не удар): Пуф в погоне, закрытый сундук, лавка Мау
function sword_interact_near() {
    var _fx = max_fx(), _fy = max_fy(), _near = false;
    with (obj_puf) if (state == "flee" && point_distance(x, y, _fx, _fy) < PUF_CATCH_R) _near = true;
    with (obj_treasure_chest) if (!opened && point_distance(x, y, _fx, _fy) < 48) _near = true;
    with (obj_wander_shop) if (point_distance(x, y, obj_max.x, obj_max.y) < talk_radius) _near = true;
    with (obj_mzh_door) if (near) _near = true;                          // дверь хижины Мазагора (b71)
    with (obj_mz_friend) if (near) _near = true;                         // ежонок у фонаря
    return _near;
}
/// Переменные боя у obj_max (один раз)
function max_combat_init() {
    with (obj_max) if (!variable_instance_exists(id, "sw_t")) {
        sw_t = -1; sw_dir = "down"; sw_id = 0; hurt_if = 0; sw_block = 0;
        faint_t = -1; faint_dir = "left"; pick_t = -1; pick_obj = noone; pick_side = 1; max_flip = 1;
    }
}
#macro MAX_FALL_T   66     // падение: 4 кадра по 10 + лежит, потом — в начало тропы
#macro MAX_PICK_T   36     // подбор: 4 кадра по 9; предмет в руке с кадра 2
/// Удар мечом Макс (из obj_max Step, до движения). true — идёт подготовка/удар: Макс стоит, направление зафиксировано.
/// Так же ведёт падение (здоровье кончилось) и подбор листа — в это время Макс тоже стоит.
function max_combat_step() {
    max_combat_init();
    with (obj_max) {
        if (faint_t >= 0) {                                        // падает
            faint_t++;
            if (faint_t >= MAX_FALL_T) max_faint();
            return true;
        }
        if (hurt_if > 0) hurt_if--;
        if (pick_t >= 0) {                                         // поднимает росный лист
            pick_t++;
            if (pick_t == 18 && instance_exists(pick_obj)) {
                inventory_add(pick_obj.item, 1);
                audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.5);
                instance_destroy(pick_obj);
            }
            if (pick_t >= MAX_PICK_T) pick_t = -1;
            return true;
        }
        if (sw_t >= 0) {
            sw_t++;
            if (sw_t >= SWORD_WINDUP && sw_t < SWORD_WINDUP + SWORD_ACTIVE) sword_hit_scan();
            if (sw_t >= SWORD_WINDUP + SWORD_ACTIVE + SWORD_RECOVER) sw_t = -1;
            return (sw_t >= 0 && sw_t < SWORD_WINDUP + SWORD_ACTIVE);
        }
        if (!sword_can_use()) return false;
        if (global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_battle) || instance_exists(obj_diary)) {
            sw_block = 6; return false;                            // диалог/меню: не бить и чуть после (E закрыло реплику)
        }
        if (sw_block > 0) { sw_block--; return false; }
        var _e = keyboard_check_pressed(ord("E")), _sp = keyboard_check_pressed(vk_space);
        if (!_e && !_sp) return false;
        if (_e && sword_interact_near()) return false;             // E — сначала взаимодействие
        sw_t = 0; sw_dir = direction_facing; sw_id++;
        audio_play_sound(snd_footstep_grass_2, 0, false, 0.5, 0, 1.6);
        return true;
    }
    return false;
}
/// Центр зоны удара (перед Макс по зафиксированному направлению)
function sword_hit_point() {
    var _dx = 0, _dy = 0;
    switch (obj_max.sw_dir) { case "left": _dx = -1; break; case "right": _dx = 1; break; case "up": _dy = -1; break; default: _dy = 1; }
    return [max_fx() + _dx * SWORD_REACH, max_fy() - 8 + _dy * SWORD_REACH];
}
/// Активная фаза: каждый враг в зоне получает не больше одного попадания за взмах
function sword_hit_scan() {
    var _p = sword_hit_point(), _hx = _p[0], _hy = _p[1], _sid = obj_max.sw_id, _dmg = sword_damage();
    var _fx = max_fx(), _fy = max_fy();
    with (obj_enemy) {
        if (!field || !emerged || state == "dead" || state == "talk" || state == "wander" || last_swing == _sid) continue;
        if (point_distance(x, y - 8, _hx, _hy) > SWORD_RADIUS + 6) continue;
        last_swing = _sid; hurt_dmg += _dmg; hurt_fx = _fx; hurt_fy = _fy;
    }
    with (obj_gilbert) {
        if (state == "burst" || state == "idle" || state == "talk" || jz > 8 || last_swing == _sid) continue;
        if (point_distance(x, y - 8, _hx, _hy) > SWORD_RADIUS + 6) continue;
        last_swing = _sid; hurt_dmg += _dmg; hurt_fx = _fx; hurt_fy = _fy;
    }
}
/// След удара (кадры удара — спрайты spr_max_sword_attack_*, max_sword_pose): светлая дуга в активной фазе
function max_combat_draw() {
    if (!variable_instance_exists(id, "sw_t") || sw_t < 0) return;
    var _base = 270;
    switch (sw_dir) { case "left": _base = 180; break; case "right": _base = 0; break; case "up": _base = 90; break; }
    var _cx = max_fx(), _cy = max_fy() - 14;
    if (sw_t >= SWORD_WINDUP && sw_t < SWORD_WINDUP + SWORD_ACTIVE + 4) {
        draw_set_alpha(0.35); draw_set_color(c_white);
        for (var a = -60; a <= 60; a += 12) draw_circle(_cx + lengthdir_x(22, _base + a), _cy + lengthdir_y(22, _base + a), 1.5, false);
        draw_set_alpha(1);
    }
}
/// Сдвинуть экземпляр на _len px по направлению _a, не заходя в препятствия и за край комнаты
function push_safe(_inst, _a, _len, _is_max = false) {
    with (_inst) {
        for (var k = 0; k < _len; k += 2) {
            var _nx = x + lengthdir_x(2, _a), _ny = y + lengthdir_y(2, _a);
            if (_nx < 8 || _ny < 8 || _nx > room_width - 8 || _ny > room_height - 2) break;
            if (_is_max ? place_meeting(_nx, _ny, obj_solid) : (collision_point(_nx, _ny, obj_solid, false, true) != noone)) break;
            x = _nx; y = _ny;
        }
    }
}
/// Враг попал по Макс. Общая неуязвимость: пока она идёт — урона нет (false). Иначе — урон, отбрасывание.
function max_hurt(_dmg, _from_x, _from_y) {
    if (!instance_exists(obj_max)) return false;
    max_combat_init();
    if (obj_max.hurt_if > 0 || obj_max.faint_t >= 0) return false;
    with (obj_max) { hp = max(0, hp - _dmg); hurt_if = MAX_IFRAMES; }
    audio_play_sound(snd_rock_land, 0, false, 0.5, 0, 1.1);
    push_safe(obj_max, point_direction(_from_x, _from_y, max_fx(), max_fy()), 24, true);
    if (obj_max.hp <= 0) with (obj_max) {                       // падает (spr_max_fall), потом max_faint
        faint_t = 0; faint_dir = direction_facing; sw_t = -1; pick_t = -1; hurt_if = 9999;
    }
    return true;
}
/// Здоровье кончилось: один раз — в начало тропы с MAX_FAINT_HP. Деньги, вещи и флаги не трогаем;
/// враги, побеждённые сегодня, не возвращаются (battle_cleared), остальные начинают заново на своих местах.
function max_faint() {
    with (obj_max) { hp = min(hp_max, MAX_FAINT_HP); sw_t = -1; hurt_if = 0; faint_t = -1; pick_t = -1; max_flip = 1; }
    global.next_spawn_tag = undefined;
    global.next_spawn_x = MAGIC_PATH_SPAWN_X; global.next_spawn_y = MAGIC_PATH_SPAWN_Y; global.spawn_facing = "right";
    room_goto(rm_magic_path);
}

/// Начать подбор лежащего листа (obj_loot_leaf Step): лист прячется сразу, в сумку — на кадре 2
function max_pickup_start(_leaf) {
    if (!sword_can_use()) { inventory_add(_leaf.item, 1); instance_destroy(_leaf); return; }   // без меча — просто в сумку
    max_combat_init();
    with (obj_max) {
        if (faint_t >= 0 || pick_t >= 0 || sw_t >= 0 || global.control_locked) return;
        pick_t = 0; pick_obj = _leaf; pick_side = (_leaf.x < max_fx()) ? -1 : 1;
    }
    _leaf.visible = false;
}
/// Спрайт Макс с мечом (конец obj_max Step и стоп-кадр при блокировке). _locked — диалог/сцена: просто стойка.
/// Кадры 64x64 с origin (16,8) стоят там же, где обычные 32x48 с origin (0,0). Падение и подбор нарисованы
/// в одну сторону — в другую отражаем (max_flip, obj_max Draw).
function max_sword_pose(_locked = false) {
    max_combat_init();
    with (obj_max) {
        max_flip = 1;
        // маска — всегда ноги обычной Макс (как вне леса), чтобы смена спрайтов удара/урона не меняла столкновения
        mask_index = sword_can_use() ? spr_max_idle_down : -1;
        if (!sword_can_use()) return;
        var _d = direction_facing;
        if (faint_t >= 0) {
            sprite_index = spr_max_fall; image_speed = 0; image_index = min(3, faint_t div 10);
            max_flip = (faint_dir == "right") ? -1 : 1; return;              // нарисовано падение влево
        }
        if (pick_t >= 0) {
            sprite_index = spr_max_pickup; image_speed = 0; image_index = min(3, pick_t div 9);
            max_flip = pick_side; return;                                     // нарисовано вправо
        }
        if (!_locked && sw_t >= 0 && (sw_t < SWORD_WINDUP + SWORD_ACTIVE || state == "idle")) {
            switch (sw_dir) {
                case "left":  sprite_index = spr_max_sword_attack_left;  break;
                case "right": sprite_index = spr_max_sword_attack_right; break;
                case "up":    sprite_index = spr_max_sword_attack_up;    break;
                default:      sprite_index = spr_max_sword_attack_down;
            }
            image_speed = 0;   // подготовка, замах, удар (= активная фаза, попадание), возврат
            if (sw_t < 3) image_index = 0;
            else if (sw_t < SWORD_WINDUP) image_index = 1;
            else if (sw_t < SWORD_WINDUP + SWORD_ACTIVE + 3) image_index = 2;
            else image_index = 3;
            return;
        }
        if (!_locked && hurt_if > MAX_IFRAMES - 12) {                        // урон: 2 кадра по 6
            switch (_d) {
                case "left":  sprite_index = spr_max_hurt_left;  break;
                case "right": sprite_index = spr_max_hurt_right; break;
                case "up":    sprite_index = spr_max_hurt_up;    break;
                default:      sprite_index = spr_max_hurt_down;
            }
            image_speed = 0; image_index = (hurt_if > MAX_IFRAMES - 6) ? 0 : 1; return;
        }
        // 12-28: ходьба и стойка с мечом — обычные спрайты Макс (как в Роще и дома), а не отдельные «с мечом»:
        // те нарисованы в другом стиле (крупная голова, кадр 64x64) и в игре выглядели «побитыми».
        // Прежний вариант: spr_max_sword_walk_* / spr_max_sword_idle_* (спрайты оставлены в проекте).
        if (!_locked && state == "walk") return;                              // спрайт ходьбы уже выбрал obj_max (spr_max_walk_*)
        switch (_d) {
            case "left":  sprite_index = spr_max_idle_left;  break;
            case "right": sprite_index = spr_max_idle_right; break;
            case "up":    sprite_index = spr_max_idle_up;    break;
            default:      sprite_index = spr_max_idle_down;
        }
        image_speed = 0; image_index = 0;
    }
}

/// Глубина леса магии: 1 — обычные враги, 2 — сильные (большая тропа rm_magic_path, ниже y = 1750, b64)
function magic_tier(_x, _y) { return (room == rm_magic_path && _y >= 1750) ? 2 : 1; }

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
// Каждый день — с шансом WSHOP_CHANCE — лавка стоит в одной случайной точке в глубине большой тропы леса магии
// (rm_magic_path). Найти её трудно: место каждый день другое. obj_wander_shop — магазин (родитель obj_joshua_npc).
#macro WSHOP_CHANCE 0.7
function wshop_spots() {
    // 12-28: только глубина большой тропы — не у входа и не в Роще: игрок находит лавку случайно, каждый день в другом месте
    return [
        { room: rm_magic_path, x: 882,  y: 1506 },   // поляна внизу слева, за первой развилкой (b64)
        { room: rm_magic_path, x: 1590, y: 742 },    // поляна Гилберта (b64)
        { room: rm_magic_path, x: 2438, y: 1964 },   // большая нижняя поляна у конца тропы (b64)
        { room: rm_magic_path, x: 352,  y: 1262 },   // западная поляна в тупике слева (12-28)
        { room: rm_magic_path, x: 2530, y: 1822 }    // карман над нижней дорогой справа (12-28)
    ];
}
/// Тест-старт: лавка сегодня точно есть, но в случайном месте из wshop_spots
function wshop_force_random() {
    wshop_init();
    var _s = wshop_spots(), _p = _s[irandom(array_length(_s) - 1)];
    global.wshop.room = _p.room; global.wshop.x = _p.x; global.wshop.y = _p.y;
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
#macro PUF_CATCH_R 44      // на таком расстоянии Пуфа можно поймать (E)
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
        forest_page("puf", ["Ай! Поймала! Ух-ух...", "Вот, забирай. Я просто очень голодный..."]),
        forest_page("puf", ["В лесу магии одни поганки растут.", "А у тебя пахнет как дома!"]),
        forest_page("max", ["В следующий раз просто попроси!"], 1),
        forest_page("puf", ["Ладно-ладно! До встречи, Макс!"])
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

/// Шиш (зелёный гоблин): пара фраз — и в драку (бой прямо в мире, как с Гилбертом)
function shish_meet_pages() {
    return [
        forest_page("shish", ["А ну стой! Это тропа Шиша!", "Кто идёт - платит шишками!"]),
        forest_page("max",   ["У меня нет шишек. Пропусти, пожалуйста."], 1),
        forest_page("shish", ["Нет шишек?! Тогда получай!"])
    ];
}

// =====================================================================================================
// ===== БЕГ: прыг-печенье лягушонка (obj_frog_cookie, начало тропы в лес магии) =====
// Shift — бег (obj_max Step), открывается, когда Макс съела печенье. global.frog_cookie_eaten.
// (флаг НЕ может зваться run_unlocked: функция скрипта — тоже global.run_unlocked, и проверка всегда была «правдой»)
#macro RUN_MULT 1.5   // 2*1.5 = 3 px/кадр — целое, пиксели не плывут
function run_unlocked() { return variable_global_exists("frog_cookie_eaten") && global.frog_cookie_eaten == true; }
function frog_cookie_pages1() {
    return [
        forest_page("frog", ["Макс, привет! Я очень рад, что ты готова", "к большому приключению.", "Но там, впереди, опасно!"]),
        forest_page("frog", ["Поэтому я решил помочь тебе.", "Вот волшебное печенье. Съешь - и будешь", "бегать гораздо быстрее."]),
        forest_page("frog", ["Эта способность останется у тебя навсегда!"]),
        forest_page("max",  ["Спасибо, друг! Мне и правда это поможет."], 4)
    ];
}
function frog_cookie_pages2() {
    return [
        forest_page("max",  ["Ой... ноги будто сами бегут!"], 3),
        forest_page("frog", ["Зажми Shift - и беги!", "Только в дерево не врежься. Ква!"]),
        forest_page("max",  ["Ух ты! Теперь меня никто не догонит!"], 4)
    ];
}
