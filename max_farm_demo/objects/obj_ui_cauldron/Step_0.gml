// ===== КОТЕЛОК СОНИ (STEP) =====
var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
var click_now = mouse_check_button(mb_left), click_press = (click_now && !_click_prev);
_click_prev = click_now;

// пузырьки над варевом (во время варки — гуще)
var _rate = (brew_anim > 0) ? 0.7 : (array_length(pot_items) > 0 ? 0.15 : 0.04);
if (random(1) < _rate) array_push(bubbles, { x: mouth_x + random_range(-40, 40), y: mouth_y, r: irandom_range(2, 5), v: random_range(0.5, 1.5), life: irandom_range(40, 70) });
for (var i = array_length(bubbles) - 1; i >= 0; i--) {
    bubbles[i].y -= bubbles[i].v; bubbles[i].life--;
    if (bubbles[i].life <= 0) array_delete(bubbles, i, 1);
}
for (var i = array_length(fly_anims) - 1; i >= 0; i--) {
    fly_anims[i].t += 0.055;
    if (fly_anims[i].t >= 1) {
        array_push(pot_items, fly_anims[i].item_id);
        array_push(splash_anims, { x: mouth_x, y: mouth_y, t: 0 });
        array_delete(fly_anims, i, 1);
    }
}
for (var i = array_length(splash_anims) - 1; i >= 0; i--) { splash_anims[i].t += 0.07; if (splash_anims[i].t >= 1) array_delete(splash_anims, i, 1); }

if (array_length(recipes) == 0) {                     // на всякий случай: без рецептов — только закрыть
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E")) || click_press) { if (owns_lock) global.control_locked = false; instance_destroy(); }
    exit;
}
var _r = recipes[selected_recipe];

// --- варка ---
if (brew_anim > 0) {
    brew_anim--;
    if (brew_anim == 0) {
        if (potion_brew(_r.src)) { made_count++; audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.8); }
        brew_done = true; brew_done_timer = 90;
    }
    exit;
}
if (brew_done) {
    brew_done_timer--;
    if (brew_done_timer <= 0) {
        brew_done = false; pot_items = [];
        if (!herbal && !global.potions.first_brew) {             // первое снадобье — реплика Макс, задание «Котелок Сони»
            global.potions.first_brew = true;
            if (owns_lock) global.control_locked = false;
            instance_destroy();
            dialog_seq_start([forest_page("max", ["Получилось! Теперь у меня есть запас", "для следующего похода."])], "cauldron_done");
            exit;
        }
    }
    exit;
}

// --- стрелки ---
if (click_press && my >= nav_y && my < nav_y + nav_h && array_length(recipes) > 1) {
    var _n = array_length(recipes), _new = selected_recipe;
    if (mx >= nav_l_x && mx < nav_l_x + nav_w) _new = (selected_recipe - 1 + _n) mod _n;
    if (mx >= nav_r_x && mx < nav_r_x + nav_w) _new = (selected_recipe + 1) mod _n;
    if (_new != selected_recipe) { selected_recipe = _new; pot_items = []; fly_anims = []; splash_anims = []; exit; }
}

// --- закрыть ---
if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E"))
|| (click_press && (mx < panel_x || mx > panel_x + panel_w || my < panel_y || my > panel_y + panel_h))) {
    if (owns_lock) global.control_locked = false;
    instance_destroy();
    exit;
}

// --- ячейки: ингредиент летит в котелок ---
hover_cell = -1;
var _cnt = array_length(_r.ingredients), _all_in = (_cnt > 0);
for (var i = 0; i < _cnt; i++) {
    var _cx = cells_x + (i mod cells_cols) * cell_step_x, _cy = cell_area_y + (i div cells_cols) * cell_step_y;
    var _id = _r.ingredients[i].item;
    var _in = array_contains(pot_items, _id), _fly = false;
    for (var j = 0; j < array_length(fly_anims); j++) if (fly_anims[j].item_id == _id) _fly = true;
    if (!_in) _all_in = false;
    if (mx >= _cx && mx < _cx + cell_w && my >= _cy && my < _cy + cell_h) {
        hover_cell = i;
        if (click_press && !_in && !_fly && inventory_get_amount(_id) >= _r.ingredients[i].amount)
            array_push(fly_anims, { sx: _cx + cell_w / 2, sy: _cy + cell_h / 2, t: 0, item_id: _id });
    }
}
// --- «Варить» ---
if (_all_in && click_press && mx >= btn_x && mx <= btn_x + btn_w && my >= btn_y && my <= btn_y + btn_h)
    brew_anim = BREW_LEN;
