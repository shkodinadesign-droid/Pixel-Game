// ===== ОКНО ВЫБОРА (CREATE) — mz_choice(speaker, question, opts, events) =====
// Стрелки/W/S — выбор, E/Enter/Space/клик — ответ, Esc — последний вариант (отказ).
// Выбранный вариант -> forest_on_dialog_finished(events[i]) на следующем кадре (то же нажатие не сработает в мире).
speaker = ""; question = ""; opts = []; events = [];
sel = 0; delay = 10; closing = -1;
owns_lock = !global.control_locked;
global.control_locked = true;
_click_prev = mouse_check_button(mb_left);
mx_prev = device_mouse_x_to_gui(0); my_prev = device_mouse_y_to_gui(0);
row_y = []; box_x1 = 0; box_x2 = 0;
