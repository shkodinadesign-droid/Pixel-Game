// ===== UI COFFEE MAKER STEP =====

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var click_now   = mouse_check_button(mb_left);
var click_press = (click_now && !_click_prev);
_click_prev = click_now;

// --- Анимация питья кофе (после "Готово!") ---
if (drink_phase) {
    drink_timer--;
    if (drink_timer <= 0) {
        if (instance_exists(obj_max)) {
            obj_max.sprite_index = spr_max_idle_up;
            obj_max.image_speed  = 0;
            obj_max.image_index  = 0;
        }
        var _lyr = layer_get_id("GUI");
        if (_lyr == -1) _lyr = layer_get_id("Instances_2");
        if (_lyr == -1) _lyr = layer;
        instance_create_layer(0, 0, _lyr, obj_ui_dialog_coffee_done);
        instance_destroy();
        exit;
    }
    exit;
}

// --- Анимация готовки ---
if (cook_anim > 0) {
    cook_anim--;
    if (cook_anim == 0 && !cook_done) {
        cook_done       = true;
        cook_done_timer = 80;
    }
}

// --- Таймер авто-закрытия после "Готово!" ---
if (cook_done && cook_done_timer > 0) {
    cook_done_timer--;
    if (cook_done_timer == 0) {
        // Списываем ингредиенты и добавляем результат
        var _r = coffee_recipes[selected_recipe];
        for (var i = 0; i < array_length(_r.ingredients); i++) {
            inventory_remove(_r.ingredients[i].item, _r.ingredients[i].amount);
        }
        if (variable_struct_exists(_r, "result")) {
            inventory_add(_r.result.item, _r.result.amount);
        }
        // Устанавливаем флаг
        if (!variable_global_exists("coffee_made")) global.coffee_made = false;
        global.coffee_made = true;

        // Кофе для Джастина («Геройские будни») — отдаём ему, Макс не пьёт
        if (variable_global_exists("justin_waiting_for_coffee") && global.justin_waiting_for_coffee) {
            global.justin_waiting_for_coffee = false;
            global.justin_coffee_ready       = true;
            if (variable_struct_exists(_r, "result")) inventory_remove(_r.result.item, _r.result.amount);
            global.control_locked            = false;
            instance_destroy();
            exit;
        }
        // Кофе для Майли — пропускаем анимацию питья Макс
        if (variable_global_exists("miley_waiting_for_coffee") && global.miley_waiting_for_coffee) {
            global.miley_waiting_for_coffee = false;
            global.miley_coffee_ready       = true;
            global.control_locked           = false;
            instance_destroy();
            exit;
        }

        // Обычный режим — Макс пьёт кофе
        drink_phase = true;
        drink_timer = 120;
        if (instance_exists(obj_max)) {
            obj_max.sprite_index = spr_max_drink_strip4;
            obj_max.image_speed  = 0.05;
            obj_max.image_index  = 0;
        }
    }
    exit;
}

// --- Обновляем полёт ингредиентов ---
for (var i = array_length(fly_anims) - 1; i >= 0; i--) {
    fly_anims[i].t += 0.055;
    if (fly_anims[i].t >= 1) {
        array_push(bowl_items, fly_anims[i].item_id);
        array_push(splash_anims, {
            x:       bowl_cx,
            y:       bowl_cy + 10,
            item_id: fly_anims[i].item_id,
            t:       0
        });
        array_delete(fly_anims, i, 1);
    }
}

// --- Обновляем сплеши ---
for (var i = array_length(splash_anims) - 1; i >= 0; i--) {
    splash_anims[i].t += 0.07;
    if (splash_anims[i].t >= 1) array_delete(splash_anims, i, 1);
}

// --- Переключение рецепта (стрелки) ---
if (cook_anim == 0 && !cook_done && click_press && my >= nav_y && my < nav_y + nav_h) {
    var _count = array_length(coffee_recipes);
    var _new   = selected_recipe;
    if (mx >= nav_l_x && mx < nav_l_x + nav_w) _new = (selected_recipe - 1 + _count) mod _count;
    if (mx >= nav_r_x && mx < nav_r_x + nav_w) _new = (selected_recipe + 1) mod _count;
    if (_new != selected_recipe) {
        selected_recipe = _new;
        bowl_items   = [];
        fly_anims    = [];
        splash_anims = [];
    }
}

// --- Закрытие ---
if (cook_anim == 0 && !cook_done) {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E"))) {
        global.control_locked = false;
        instance_destroy();
        exit;
    }
    if (click_press) {
        var _out = (mx < panel_x || mx > panel_x + panel_w ||
                    my < panel_y || my > panel_y + panel_h);
        if (_out) {
            global.control_locked = false;
            instance_destroy();
            exit;
        }
    }
}

// --- Hover и клики по ячейкам ---
hover_cell = -1;
if (cook_anim == 0 && !cook_done) {
    var _r = coffee_recipes[selected_recipe];
    var _ing_count = array_length(_r.ingredients);

    for (var i = 0; i < _ing_count; i++) {
        var _col = i mod cells_cols;
        var _row = i div cells_cols;
        var _cx  = cells_x + _col * cell_step_x;
        var _cy  = cell_area_y + _row * cell_step_y;

        if (mx >= _cx && mx < _cx + cell_w &&
            my >= _cy && my < _cy + cell_h) {
            hover_cell = i;
            if (click_press) {
                var _item_id = _r.ingredients[i].item;
                var _needed  = _r.ingredients[i].amount;
                var _in_bowl = false;
                for (var j = 0; j < array_length(bowl_items); j++) {
                    if (bowl_items[j] == _item_id) { _in_bowl = true; break; }
                }
                var _in_fly = false;
                for (var j = 0; j < array_length(fly_anims); j++) {
                    if (fly_anims[j].item_id == _item_id) { _in_fly = true; break; }
                }
                if (!_in_bowl && !_in_fly && inventory_get_amount(_item_id) >= _needed) {
                    array_push(fly_anims, {
                        sx:      _cx + cell_w / 2,
                        sy:      _cy + cell_h / 2,
                        t:       0,
                        item_id: _item_id
                    });
                }
            }
        }
    }

    // --- Кнопка Готовить ---
    var _all_added = true;
    for (var i = 0; i < _ing_count; i++) {
        var _id    = _r.ingredients[i].item;
        var _found = false;
        for (var j = 0; j < array_length(bowl_items); j++) {
            if (bowl_items[j] == _id) { _found = true; break; }
        }
        if (!_found) { _all_added = false; break; }
    }

    if (_all_added && click_press) {
        if (mx >= btn_x && mx <= btn_x + btn_w &&
            my >= btn_y && my <= btn_y + btn_h) {
            cook_anim = 90;
        }
    }
}
