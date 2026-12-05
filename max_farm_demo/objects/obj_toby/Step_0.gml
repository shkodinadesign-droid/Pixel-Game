// ===== ТОБИ (STEP) =====
depth = -y;
// кнопку окна диалога ставит dialog_draw_simple в Draw GUI (btn_x1..btn_y2)
var _mx  = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
var _clk = mouse_check_button(mb_left);
var _adv = (!_click_prev && _clk && _mx >= btn_x1 && _mx <= btn_x2 && _my >= btn_y1 && _my <= btn_y2)
        || keyboard_check_pressed(vk_return) || keyboard_check_pressed(vk_space);
_click_prev = _clk;

var _walk = function(_pts) {                       // шаг к текущей точке пути; true — путь пройден
    var _t = _pts[wp];
    if (point_distance(x, y, _t[0], _t[1]) > spd) {
        var _d = point_direction(x, y, _t[0], _t[1]);
        x = round(x + lengthdir_x(spd, _d)); y = round(y + lengthdir_y(spd, _d));
        if (abs(lengthdir_x(1, _d)) > 0.2) face = (lengthdir_x(1, _d) < 0) ? -1 : 1;
        move_v = abs(lengthdir_x(1, _d)) < 0.5;
        vdir   = (lengthdir_y(1, _d) < 0) ? -1 : 1;
        return false;
    }
    x = _t[0]; y = _t[1]; wp++;
    return (wp >= array_length(_pts));
};

switch (state) {
    case "enter":
        if (_walk(path_in)) {
            if (visit == "coffee" && global.ch2.justin == "waiting") {      // вернулась в пекарню — Джастин всё ещё ждёт
                state = "wait"; break;
            }
            state = "talk"; dlg_i = 0; _click_prev = true;
            global.control_locked = true;
            if (instance_exists(obj_max)) {                       // Макс поворачивается к посетителю
                obj_max.sprite_index = spr_max_idle_up; obj_max.direction_facing = "up";
                obj_max.image_speed = 0; obj_max.image_index = 0;
            }
        }
        break;
    case "talk":
        if (_adv) {
            dlg_i++;
            if (dlg_i >= array_length(lines)) {
                if (visit == "coffee") {                          // Джастин: «вари кофе» — ждёт у прилавка
                    if (global.ch2.justin == "none") { global.ch2.justin = "waiting"; ch2_diary_new(); }
                    global.justin_waiting_for_coffee = true;
                    global.control_locked = false;
                    state = "wait";
                    break;
                } else if (visit == "story") {                    // рассказ и совет — глава «Геройские будни»
                    global.ch2.justin = "done";
                    ch2_diary_new();
                } else if (visit == "pie_order") {
                    global.ch2.toby = "ordered";
                    ch2_diary_new();
                } else if (visit == "pie_pickup") {
                    if (inventory_remove("potato_pie", 1)) {
                        global.coins += 14;
                        global.ch2.toby = "done";
                        ch2_diary_new();
                    }
                } else if (visit == "order") {
                    global.toby_order_taken = true;               // задание в дневнике + рецепт пиццы
                    global.toby_order_day   = obj_day_controller.day_index;   // в следующие дни заберёт пиццу без ожидания вечера
                    global.coins += 8;                            // аванс на колбасу
                    global.diary_has_new = true; global.diary_was_read = false;
                } else if (inventory_remove(ITEM_PIZZA, 1)) {
                    global.coins += 15;
                    global.toby_pizza_done = true;
                    global.diary_has_new = true; global.diary_was_read = false;
                }
                global.control_locked = false;
                state = "leave"; wp = 0;
            }
        }
        break;
    case "wait":                                      // Джастин ждёт кофе (Макс свободна, варит на кофемашине)
        if (variable_global_exists("justin_coffee_ready") && global.justin_coffee_ready) {
            global.justin_coffee_ready = false;
            visit = "story"; lines = story_lines;
            state = "talk"; dlg_i = 0; _click_prev = true;
            global.control_locked = true;
            if (instance_exists(obj_max)) {
                obj_max.sprite_index = spr_max_idle_up; obj_max.direction_facing = "up";
                obj_max.image_speed = 0; obj_max.image_index = 0;
            }
        }
        break;
    case "leave":
        if (_walk(path_out)) {
            if (visit == "order" && inventory_get_amount("pepperoni") < 1) {
                state = "note"; _click_prev = true; global.control_locked = true;
            } else instance_destroy();
        }
        break;
    case "note":
        if (_adv) { global.control_locked = false; instance_destroy(); }
        break;
}
