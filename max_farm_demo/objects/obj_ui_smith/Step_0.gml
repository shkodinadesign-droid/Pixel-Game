// ===== КУЗНЕЦ — ОКНО УСЛУГИ (STEP) =====
var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
var _cn = mouse_check_button(mb_left), _cp = _cn && !_click_prev;
_click_prev = _cn;
var _close = function() { if (owns_lock) global.control_locked = false; instance_destroy(); };

if (work_t > 0) {                                     // кузнец работает
    work_t--;
    if (work_t mod 20 == 0) audio_play_sound(snd_ui_click, 0, false, 0.7, 0, 0.6);
    if (work_t == 0) {
        global.prep.sword_level = 1;
        _close();
        dialog_seq_start([
            forest_page("smith", ["Держи. Попробуй, как лежит в руке."]),
            forest_page("max",   ["Ух ты... Намного удобнее!"]),
            forest_page("smith", ["А дальше уже дело за тобой. Замечай, как двигается", "противник, и не спеши подставляться под удар."])
        ], "smith_upgrade");
    }
    exit;
}
if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E"))
|| (_cp && mx >= b2x && mx < b2x + bw && my >= by && my < by + bh)) { _close(); exit; }
if ((_cp && mx >= b1x && mx < b1x + bw && my >= by && my < by + bh) || keyboard_check_pressed(vk_enter)) {
    if (sword_level() >= 1) { _close(); exit; }
    if (global.coins < SWORD_UPGRADE_PRICE) {
        _close();
        dialog_seq_start([forest_page("smith", ["Ничего, зайдёшь, когда накопишь.", "Твой меч никуда не денется."])], "");
        exit;
    }
    global.coins -= SWORD_UPGRADE_PRICE;              // оплата — один раз, до анимации
    work_t = WORK_LEN;
}
