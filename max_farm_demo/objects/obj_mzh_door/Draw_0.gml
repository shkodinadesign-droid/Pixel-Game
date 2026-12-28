// ===== ДВЕРЬ ХИЖИНЫ (DRAW): подсказка =====
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
draw_hint(mz_chase_active() ? "Сначала нужно оторваться от преследователей" : "[E] Войти в хижину", 609, 240, true);
