// ===== КОТЕЛОК СОНИ (STEP) =====
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
var _now = mouse_check_button(mb_left), _press = _now && !_click_prev; _click_prev = _now;
if (open_delay > 0) { open_delay--; exit; }
if (msg_t > 0) msg_t--;

// пузырьки (и во время варки — чаще)
if (random(1) < ((brew_t >= 0) ? 0.6 : 0.08))
    array_push(bubbles, { x: px + 130 + random_range(-46, 46), y: py + ph - 96, r: random_range(2, 5), v: random_range(0.6, 1.6), life: 50 });
for (var i = array_length(bubbles) - 1; i >= 0; i--) {
    var _b = bubbles[i]; _b.y -= _b.v; _b.x += sin((current_time / 200) + i) * 0.3; _b.life--;
    if (_b.life <= 0) array_delete(bubbles, i, 1);
}

if (brew_t >= 0) {
    brew_t++;
    if (brew_t >= BREW_LEN) {
        brew_t = -1;
        var _r = recipes[sel];
        if (potion_brew(_r)) {
            audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.8);
            if (!global.potions.first_brew) {
                global.potions.first_brew = true;
                if (owns_lock) global.control_locked = false;
                instance_destroy();
                dialog_seq_start([forest_page("max", ["Получилось! Теперь у меня есть запас", "для следующего похода."])], "cauldron_done");
                exit;
            }
            msg = "Готово: " + _r.name + " +1"; msg_t = 120;
        }
    }
    exit;
}

var _close = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E"))
          || (_press && _mx >= close_x && _mx < close_x + 30 && _my >= close_y && _my < close_y + 30);
if (_close) { if (owns_lock) global.control_locked = false; instance_destroy(); exit; }

if (_press) {
    for (var i = 0; i < array_length(recipes); i++) {
        var _ry = py + 70 + i * 44;
        if (_mx >= px + 230 && _mx < px + 560 && _my >= _ry && _my < _ry + 38) { sel = i; }   // список справа сверху не нужен: рецепт выбирается в ряду
    }
    if (array_length(recipes) > 0 && _mx >= btn_x && _mx < btn_x + btn_w && _my >= btn_y && _my < btn_y + btn_h) {
        if (potion_can_brew(recipes[sel])) brew_t = 0;
        else { msg = "Не хватает ингредиентов - они есть у доктора."; msg_t = 150; }
    }
}
