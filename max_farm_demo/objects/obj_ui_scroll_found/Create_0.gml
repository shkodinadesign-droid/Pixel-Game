// ===== НАХОДКА: СТАРЫЙ СВИТОК (CREATE) — из последнего сундука в лесу =====
// Свиток разворачивается (spr_forest_scroll 0 -> 1 -> 2), сверху — реплика Макс в стандартном окне.
owns_lock = !global.control_locked;
global.control_locked = true;
t = 0;
btn_x1 = -1; btn_y1 = -1; btn_x2 = -1; btn_y2 = -1;
_click_prev = true;
