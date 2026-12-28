// ===== ОКНО ВЫБОРА (STEP) =====
if (closing >= 0) {
    if (owns_lock) global.control_locked = false;
    var _ev = (closing < array_length(events)) ? events[closing] : "";
    instance_destroy();
    if (_ev != "") forest_on_dialog_finished(_ev);
    exit;
}
var _n = max(1, array_length(opts));
if (delay > 0) { delay--; _click_prev = mouse_check_button(mb_left); exit; }
if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) sel = (sel + _n - 1) mod _n;
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) sel = (sel + 1) mod _n;
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0), _hover = -1;
for (var i = 0; i < array_length(row_y); i++) if (_mx >= box_x1 && _mx <= box_x2 && abs(_my - row_y[i]) <= 13) _hover = i;
if (_hover >= 0 && (_mx != mx_prev || _my != my_prev)) sel = _hover;
mx_prev = _mx; my_prev = _my;
var _click = mouse_check_button(mb_left) && !_click_prev; _click_prev = mouse_check_button(mb_left);
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E")) || (_click && _hover >= 0)) { closing = sel; visible = false; }
else if (keyboard_check_pressed(vk_escape)) { closing = _n - 1; visible = false; }
