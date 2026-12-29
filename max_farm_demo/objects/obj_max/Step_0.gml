// В пещере (вид сбоку) Макс — obj_max_side, обычный Макс стоит невидимым
if (variable_global_exists("side_view") && global.side_view) exit;

// Сидит на стуле — всем управляет obj_chair
if (sit_chair != noone) {
    if (instance_exists(sit_chair)) exit;
    sit_chair = noone;
}

// ---------- сон в кровати (obj_bed): лежит, пока темнеет и снова светлеет, потом встаёт там, где легла ----------
if (sleep_bed != noone) {
    var _dc = instance_find(obj_day_controller, 0);
    if (room != sleep_room) {                                  // ночная сцена увела в другую комнату
        sleep_bed = noone; sprite_index = spr_max_idle_down; direction_facing = "down"; image_index = 0;
    } else if (_dc == noone || (!_dc.is_sleeping && _dc.sleep_fade <= 0)) {
        x = sleep_x; y = sleep_y; sleep_bed = noone;
        sprite_index = spr_max_idle_down; direction_facing = "down"; image_index = 0;
    } else {
        sprite_index = spr_max_sleep; image_speed = 0; image_index = 0;
        exit;
    }
}

// ---------- полив / копание: замах -> рабочая фаза (эффект на грядке один раз) -> снова стойка ----------
if (act != "") {
    act_t += 1;
    image_speed = 0;
    image_index = (act_t < ACT_WORK) ? 0 : 1;
    if (act_t == ACT_WORK && instance_exists(act_soil)) {
        if (act == "dig") { with (act_soil) dig_cell(); }
        else max_water(act_soil);
    }
    if (act_t < ACT_END) exit;
    act = ""; act_soil = noone; image_index = 0;
    direction_facing = (act_side < 0) ? "left" : "right";
    sprite_index = (act_side < 0) ? spr_max_idle_left : spr_max_idle_right;
}

// ---------- радость (max_joy): сжимает кулачки, потом подпрыгивает с поднятыми руками ----------
if (joy_t > 0) {
    joy_t -= 1;
    var _jk = JOY_LEN - joy_t;
    sprite_index = spr_max_joy; image_speed = 0;
    image_index = (_jk < 16) ? 0 : ((((_jk - 16) div 12) mod 2 == 0) ? 1 : 0);
    if (joy_t == 0) { sprite_index = spr_max_idle_down; direction_facing = "down"; image_index = 0; }
    exit;
}


if (global.control_locked) {
    sw_block = 6;                                              // после диалога/сцены меч не срабатывает от той же E (scr_battle)
    if (sprite_index == spr_max_drink_strip4) exit;            // пьёт кофе — анимацию ведёт кофемашина / пекарня
    // Остановить анимацию — не ходить на месте
    image_speed = 0;
    image_index = 0;
    // говорит в диалоге и смотрит на игрока — поза под реплику (dialog_draw_simple: global.max_talk_*)
    if (direction_facing == "down" && variable_global_exists("max_talk_t") && current_time - global.max_talk_t < 200) {
        sprite_index = spr_max_gesture; image_index = global.max_talk_gesture;
        exit;
    }
    switch (direction_facing) {
        case "down":  sprite_index = spr_max_idle_down;  break;
        case "up":    sprite_index = spr_max_idle_up;    break;
        case "left":  sprite_index = spr_max_idle_left;  break;
        case "right": sprite_index = spr_max_idle_right; break;
    }
    max_sword_pose(true);                                      // на тропе леса магии — стойка с мечом (scr_battle)
    exit;
}

// ---------- карта лягушонка: M — открыть (scr_forest_episode) ----------
if (keyboard_check_pressed(ord("M")) && map_can_open()) {
    map_open(false);
    exit;
}


// ===============================================================


// ---------- вспомогательные функции ----------
function soil_under_feet() {
    var cx = floor(x / CELL) * CELL + CELL/2;
    var cy = floor(y / CELL) * CELL + CELL/2;
    var _s = instance_position(cx, cy, obj_soil);
    if (_s == noone) _s = collision_circle(x, y, 32, obj_soil, false, true);
    return _s;
}

function soil_in_front() {
    var tx = floor((x + facing[0]*CELL) / CELL) * CELL + CELL/2;
    var ty = floor((y + facing[1]*CELL) / CELL) * CELL + CELL/2;
    return instance_position(tx, ty, obj_soil);
}

// ---------- открытие дневника ----------
if (variable_global_exists("has_diary") && global.has_diary) {
    var _diary_alpha = variable_global_exists("diary_appear_alpha") ? global.diary_appear_alpha : 1;
    if (_diary_alpha >= 1 && mouse_check_button_pressed(mb_left)) {
        var _gui_w   = display_get_gui_width();
        var _gui_h   = display_get_gui_height();
        var _panel_h = 48;
        var _slot_w  = 72;
        var _total   = array_length(hotbar_items);
        var _eff_vis = min(hotbar_visible, _total - hotbar_scroll);
        var _can_l   = hotbar_scroll > 0;
        var _can_r   = hotbar_scroll + hotbar_visible < _total;
        var _panel_w = _slot_w + (_can_l ? 24 : 0) + _slot_w * _eff_vis + (_can_r ? 24 : 0);
        var _panel_x = (_gui_w - _panel_w) / 2;
        var _panel_y = _gui_h - _panel_h - 10;
        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);
        // Дневник теперь в первом слоте (слева)
        if (_mx >= _panel_x && _mx <= _panel_x + _slot_w &&
            _my >= _panel_y && _my <= _panel_y + _panel_h) {
            if (!instance_exists(obj_diary)) {
                if (layer_exists("Instances")) instance_create_layer(0, 0, "Instances", obj_diary); else instance_create_depth(0, 0, -9000, obj_diary);   // в комнатах без слоя Instances (тайная комната) — по глубине
            }
        }
    }
}

// ---------- удар мечом на тропе леса магии (scr_battle max_combat_step): в фазе удара стоит, направление зафиксировано ----------
var _sw_lock = max_combat_step();

// ---------- движение и анимации ----------
var move_x = 0;
var move_y = 0;
state = "idle";

if (keyboard_check(vk_right)) { move_x =  walk_speed; sprite_index = spr_max_walk_right; state = "walk"; image_speed = 0.2; direction_facing = "right"; }
if (keyboard_check(vk_left))  { move_x = -walk_speed; sprite_index = spr_max_walk_left;  state = "walk"; image_speed = 0.2; direction_facing = "left";  }
if (keyboard_check(vk_up))    { move_y = -walk_speed; sprite_index = spr_max_walk_up;    state = "walk"; image_speed = 0.2; direction_facing = "up";    }
if (keyboard_check(vk_down))  { move_y =  walk_speed; sprite_index = spr_max_walk_down;  state = "walk"; image_speed = 0.2; direction_facing = "down";  }

if (_sw_lock) { move_x = 0; move_y = 0; state = "idle"; direction_facing = sw_dir; }

// бег: зажатый Shift — после прыг-печенья лягушонка (obj_frog_cookie, scr_battle run_unlocked)
// (12-28 пробовали «бегать всегда, Shift — шагом», как в Stardew; автор вернул бег на Shift)
var _run = (move_x != 0 || move_y != 0) && keyboard_check(vk_shift) && run_unlocked();
is_running = _run;
if (_run) {
    move_x *= RUN_MULT; move_y *= RUN_MULT; image_speed = 0.34;
    if (current_time div 120 != run_dust_t) {                  // пыль из-под ног
        run_dust_t = current_time div 120;
        effect_create_below(ef_smoke, x + irandom_range(-3, 3), y - 1, 0, make_color_rgb(200, 180, 150));
    }
}

// обновляем направление взгляда (для полива "вперёд")
var dx = keyboard_check(vk_right) - keyboard_check(vk_left);
var dy = keyboard_check(vk_down)  - keyboard_check(vk_up);
if (dx != 0 || dy != 0) {
    facing[0] = sign(dx);
    facing[1] = sign(dy);
}

// ---------- действия (разрешены только когда НЕ заблокирован вход/выход) ----------

// Ищем ближайшую грядку каждый фрейм — как в Stardew:
// радиус 64px = 2 клетки, работает стоя на тайле или рядом
nearest_soil = noone;
var _min_soil_dist = 64;
with (obj_soil) {
    var _d = point_distance(x, y, other.x, other.y);
    if (_d < _min_soil_dist) { _min_soil_dist = _d; other.nearest_soil = id; }
}
var soil_here = (nearest_soil != noone && instance_exists(nearest_soil))
              ? nearest_soil : soil_under_feet();

// Вводный диалог — один раз когда Макс впервые заходит в огород
if (!variable_global_exists("garden_intro_shown")) global.garden_intro_shown = false;
if (!global.garden_intro_shown && nearest_soil != noone && room == rm_farm) {   // грядки persistent — в домах они невидимы, диалог только на ферме
    global.garden_intro_shown = true;
    var _dlg_idx = asset_get_index("obj_ui_dialog_garden_intro");
    if (_dlg_idx != -1) {
        var _lyr = layer_get_id("Instances");
        if (_lyr == -1) _lyr = layer;
        if (layer_exists(_lyr)) instance_create_layer(0, 0, _lyr, _dlg_idx); else instance_create_depth(0, 0, -9000, _dlg_idx);
    }
}

// Диалог-задание посадки: когда Макс подходит к полю после кофе (День 2)
if (!variable_global_exists("plant_task_shown")) global.plant_task_shown = false;
if (!variable_global_exists("coffee_made"))      global.coffee_made      = false;
if (!global.plant_task_shown && global.coffee_made && nearest_soil != noone && room == rm_farm) {
    var _ptlyr = layer_get_id("Instances");
    if (_ptlyr == -1) _ptlyr = layer;
    var _ptdlg = asset_get_index("obj_ui_dialog_plant_task");
    if (_ptdlg != -1 && !instance_exists(_ptdlg)) {
        if (layer_exists(_ptlyr)) instance_create_layer(0, 0, _ptlyr, _ptdlg); else instance_create_depth(0, 0, -9000, _ptdlg);
    }
}

// === ХОТБАР: листание и выбор семян ===
var _total = array_length(hotbar_items);
var _max_scroll = max(0, _total - hotbar_visible);

// Клавиши [ и ] — листание
if (keyboard_check_pressed(ord("["))) hotbar_scroll = max(0, hotbar_scroll - 1);
if (keyboard_check_pressed(ord("]"))) hotbar_scroll = min(_max_scroll, hotbar_scroll + 1);

// Колесо мыши — тоже листает
if (mouse_wheel_up())   hotbar_scroll = max(0, hotbar_scroll - 1);
if (mouse_wheel_down()) hotbar_scroll = min(_max_scroll, hotbar_scroll + 1);

// Клик по панели — стрелки и семена
if (mouse_check_button_pressed(mb_left)) {
    var _gx  = device_mouse_x_to_gui(0);
    var _gy  = device_mouse_y_to_gui(0);
    var _gw  = display_get_gui_width();
    var _gh  = display_get_gui_height();
    var _ph  = 48;
    var _sw  = 72;
    var _arw = 24;
    var _hd  = variable_global_exists("has_diary") && global.has_diary;
    var _doff = _hd ? _sw : 0;
    var _eff_vis   = min(hotbar_visible, _total - hotbar_scroll);
    var _can_left  = hotbar_scroll > 0;
    var _can_right = hotbar_scroll + hotbar_visible < _total;
    var _lpad = _can_left  ? _arw : 0;
    var _rpad = _can_right ? _arw : 0;
    var _pw  = _doff + _lpad + _sw * _eff_vis + _rpad;
    var _px  = (_gw - _pw) / 2;
    var _py  = _gh - _ph - 10;
    var _ix  = _px + _doff + _lpad;

    if (_gy >= _py && _gy <= _py + _ph) {
        // Стрелка влево
        if (_can_left && _gx >= _px + _doff && _gx < _px + _doff + _arw) {
            hotbar_scroll--;
        }
        // Стрелка вправо
        else if (_can_right && _gx >= _ix + _sw * _eff_vis && _gx < _ix + _sw * _eff_vis + _arw) {
            hotbar_scroll++;
        }
        // Слоты предметов
        else {
            var _clicked = false;
            var _food_click = "";
            for (var _i = 0; _i < _eff_vis; _i++) {
                var _idx = hotbar_scroll + _i;
                if (_idx >= _total) break;
                var _slot_x = _ix + _sw * _i;
                if (_gx >= _slot_x && _gx < _slot_x + _sw) {
                    var _e = hotbar_items[_idx];
                    _food_click = _e.item;
                    selected_sprinkler = (_e.item == "sprinkler") ? !selected_sprinkler : false;   // поливалка (scr_chapter2)
                    if (_e.is_seed) {
                        selected_seed         = (selected_seed == _e.item) ? "" : _e.item;
                        selected_shovel       = false;
                        selected_watering_can = false;
                    } else if (_e.item == "shovel") {
                        selected_shovel       = !selected_shovel;
                        selected_seed         = "";
                        selected_watering_can = false;
                    } else if (_e.item == "watering_can") {
                        selected_watering_can = !selected_watering_can;
                        selected_seed         = "";
                        selected_shovel       = false;
                    } else if (food_heal(_e.item) > 0) {
                        // Еда и фляга с водой: первый щелчок — выбрать (подсказка над панелью), второй — съесть
                        selected_seed         = "";
                        selected_shovel       = false;
                        selected_watering_can = false;
                        if (selected_food == _e.item && !global.control_locked) {
                            food_med = item_is_medicine(_e.item);              // аптечка / снадобье — «применить»
                            if (hp >= hp_max) food_msg_t = 90;                 // «Я не голодна»
                            else if (food_eat(_e.item)) { food_ate_t = 60; food_ate_txt = "+" + string(food_heal(_e.item)); }
                            selected_food = "";
                        } else selected_food = _e.item;
                    } else {
                        selected_seed         = "";
                        selected_shovel       = false;
                        selected_watering_can = false;
                        // Старая фотография — посмотреть ещё раз
                        if (_e.item == "old_photo" && !instance_exists(obj_ui_photo) && !global.control_locked) {
                            instance_create_depth(0, 0, -10000, obj_ui_photo);
                        }
                    }
                    _clicked = true;
                    break;
                }
            }
            if (!_clicked) selected_seed = "";
            if (!_clicked || food_heal(_food_click) <= 0) selected_food = "";   // щёлкнули не по еде — выбор еды снят
        }
    }
}

// действия на грядке (E / Space)
if ((keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space)) && soil_here != noone
&&  !selected_sprinkler && sprinkler_at(soil_here.x, soil_here.y) < 0) {        // на клетке с поливалкой не копаем и не сажаем
    if (selected_shovel && !soil_here.dug) {
        // Лопата: вскопать — анимация, грядка копается в рабочей фазе (см. верх Step)
        max_act_start("dig", soil_here);
    } else if (selected_watering_can && soil_here.has_seed) {
        // Лейка: полить — анимация, полив в рабочей фазе
        max_act_start("water", soil_here);
    } else if (selected_seed != "" && soil_here.dug && !soil_here.has_seed) {
        // Семя: посадить в вскопанную грядку
        var _seed_type = "";
        var _seed_item = "";
        if (selected_seed == ITEM_SEED && inventory_get_amount(ITEM_SEED) > 0) {
            _seed_type = "carrot";
            _seed_item = ITEM_SEED;
        } else if (selected_seed == ITEM_POTATO_SEED && inventory_get_amount(ITEM_POTATO_SEED) > 0) {
            _seed_type = "potato";
            _seed_item = ITEM_POTATO_SEED;
        } else if (selected_seed == ITEM_STRAWBERRY_SEED && inventory_get_amount(ITEM_STRAWBERRY_SEED) > 0) {
            _seed_type = "strawberry";
            _seed_item = ITEM_STRAWBERRY_SEED;
        } else if ((selected_seed == "tomato_seed" || selected_seed == "pumpkin_seed" || selected_seed == "onion_seed")
               &&  inventory_get_amount(selected_seed) > 0) {
            // новые культуры из магазина Джо: помидоры, тыква, лук
            _seed_type = string_replace(selected_seed, "_seed", "");
            _seed_item = selected_seed;
        }
        if (_seed_type != "") {
            with (soil_here) plant_crop(_seed_type);
            inventory_remove(_seed_item, 1);
            var hud = instance_find(obj_ui_inventory, 0);
            if (hud != noone) with (hud) show_carrot_pop("-1");
        }
    }
}


// ---------- перемещение (с коллизиями) ----------
var _moved = false;
if (!place_meeting(x + move_x, y, obj_solid)) { x += move_x; if (move_x != 0) _moved = true; }
if (!place_meeting(x, y + move_y, obj_solid)) { y += move_y; if (move_y != 0) _moved = true; }
x = round(x); y = round(y);   // всегда целый пиксель — иначе после дробного сдвига спрайт «ломается»

// ---------- звук шагов ----------
if (_moved && !global.control_locked) {
    footstep_timer -= 1;
    if (footstep_timer <= 0) {
        footstep_timer = _run ? footstep_interval * 0.6 : footstep_interval;   // бегом — шаги чаще
        audio_play_sound(footstep_sounds[irandom(array_length(footstep_sounds) - 1)], 1, false, 0.5);
    }
} else {
    footstep_timer = 0;
}

if (instance_exists(obj_kitten)) {
    var _kd = point_distance(x, y, obj_kitten.x, obj_kitten.y);
    if (_kd < 14 && _kd > 0) {
        var _kdir = point_direction(obj_kitten.x, obj_kitten.y, x, y);
        x = round(obj_kitten.x + lengthdir_x(14, _kdir));
        y = round(obj_kitten.y + lengthdir_y(14, _kdir));
    }
}

// ---------- idle спрайты ----------
if (state == "idle") {
    switch (direction_facing) {
        case "down":  sprite_index = spr_max_idle_down;  break;
        case "up":    sprite_index = spr_max_idle_up;    break;
        case "left":  sprite_index = spr_max_idle_left;  break;
        case "right": sprite_index = spr_max_idle_right; break;
    }
    image_speed = 0;
    image_index = (current_time div 900) mod 2;            // стоит и дышит (2 кадра)
}

// ---------- с мечом на тропе леса магии: ходьба/стойка/удар/урон/падение/подбор (scr_battle max_sword_pose) ----------
max_sword_pose();

// ---------- глубина (сортировка по подошве, как в Stardew Valley) ----------
depth = -bbox_bottom;
