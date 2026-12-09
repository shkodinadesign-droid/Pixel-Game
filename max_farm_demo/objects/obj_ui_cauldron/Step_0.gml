// ===== КОТЕЛОК СОНИ — КНИГА ЗЕЛИЙ (STEP) =====
var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
var click_now = mouse_check_button(mb_left), click_press = (click_now && !_click_prev);
_click_prev = click_now;

// инвентарь зелий: только то, что есть в рюкзаке
items = [];
var _ids = potion_items();
for (var i = 0; i < array_length(_ids); i++) {
    var _q = inventory_get_amount(_ids[i][0]);
    if (_q > 0) array_push(items, { id: _ids[i][0], qty: _q, desc: _ids[i][1] });
}
if (selected_item >= array_length(items)) selected_item = -1;

// пузырьки котелка на листе (во время варки)
var _pcx = book_x + (ui_sheet[0] + ui_sheet[2]) / 2, _pmy = book_y + ui_sheet[1] + 62;
if (brew_anim > 0 && random(1) < 0.6)
    array_push(bubbles, { x: _pcx + random_range(-36, 36), y: _pmy, r: irandom_range(2, 4), v: random_range(0.4, 1.2), life: irandom_range(30, 55) });
for (var i = array_length(bubbles) - 1; i >= 0; i--) {
    bubbles[i].y -= bubbles[i].v; bubbles[i].life--;
    if (bubbles[i].life <= 0) array_delete(bubbles, i, 1);
}

var _close = function() { if (owns_lock) global.control_locked = false; instance_destroy(); };

// --- варка ---
if (brew_anim > 0) {
    brew_anim--;
    if (brew_anim == 0) {
        if (potion_brew(recipes[selected_recipe])) audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.8);
        brew_done = true; brew_done_timer = 100;
    }
    exit;
}
if (brew_done) {
    brew_done_timer--;
    if (brew_done_timer <= 0 || click_press) {
        brew_done = false; bubbles = [];
        if (!global.potions.first_brew) {             // первое снадобье — реплика Макс, задание «Котелок Сони»
            global.potions.first_brew = true;
            _close();
            dialog_seq_start([forest_page("max", ["Получилось! Теперь у меня есть запас", "для следующего похода."])], "cauldron_done");
        }
    }
    exit;
}

// --- закрыть: Esc, E, крестик, щелчок мимо книги ---
var _cl_x = book_x + ui_close[0], _cl_y = book_y + ui_close[1];
if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E"))
|| (click_press && mx >= _cl_x && mx < _cl_x + 30 && my >= _cl_y && my < _cl_y + 30)
|| (click_press && (mx < book_x || mx > book_x + book_w || my < book_y || my > book_y + book_h))) {
    _close();
    exit;
}
if (array_length(recipes) == 0) exit;

// --- стрелки рецептов (когда их больше одного) ---
if (click_press && array_length(recipes) > 1 && my >= book_y + ui_arrows[2] && my < book_y + ui_arrows[2] + 32) {
    var _n = array_length(recipes);
    if (mx >= book_x + ui_arrows[0] && mx < book_x + ui_arrows[0] + 32) { selected_recipe = (selected_recipe - 1 + _n) mod _n; selected_item = -1; exit; }
    if (mx >= book_x + ui_arrows[1] && mx < book_x + ui_arrows[1] + 32) { selected_recipe = (selected_recipe + 1) mod _n; selected_item = -1; exit; }
}

// --- сетка: выбрать предмет (повторный щелчок — снова рецепт) ---
if (click_press) {
    var _gx = book_x + ui_inv[0], _gy = book_y + ui_inv[1], _st = ui_inv[2] + ui_inv[3];
    for (var i = 0; i < 20; i++) {
        var _sx = _gx + (i mod 5) * _st, _sy = _gy + (i div 5) * _st;
        if (mx >= _sx && mx < _sx + ui_inv[2] && my >= _sy && my < _sy + ui_inv[2]) {
            if (i < array_length(items)) { selected_item = (selected_item == i) ? -1 : i; audio_play_sound(snd_ui_click, 0, false, 0.4); }
            exit;
        }
    }
    // щелчок по ячейке ингредиента — показать его на листе
    var _r = recipes[selected_recipe];
    for (var k = 0; k < array_length(_r.needs); k++) {
        var _ix = ing_x + k * ing_step;
        if (mx >= _ix && mx < _ix + 48 && my >= ing_y && my < ing_y + 48) {
            for (var i = 0; i < array_length(items); i++) if (items[i].id == _r.needs[k][0]) selected_item = i;
            exit;
        }
    }
}

// --- «Варить» ---
if (click_press && potion_can_brew(recipes[selected_recipe])
&&  mx >= btn_x && mx < btn_x + btn_w && my >= btn_y && my < btn_y + btn_h) {
    selected_item = -1;
    brew_anim = BREW_LEN;
    audio_play_sound(snd_ui_click, 0, false, 0.6);
}
