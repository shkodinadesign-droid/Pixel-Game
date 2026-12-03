// ===== НАХОДКА: СТАРЫЙ СВИТОК (STEP) =====
t += 1;
var _clk = mouse_check_button(mb_left);
var _ok = (t > 50) && ((!_click_prev && _clk && dialog_btn_hit())
        || keyboard_check_pressed(vk_return) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E")));
_click_prev = _clk;
if (_ok) {
    if (owns_lock) global.control_locked = false;
    instance_destroy();
}
