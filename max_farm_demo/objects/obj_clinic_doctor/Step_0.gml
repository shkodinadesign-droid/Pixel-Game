// ===== ДОКТОР (STEP) — знакомство по E, дальше магазин родителя =====
if (!variable_global_get(first_visit_key) && shop_state == 0 && !global.control_locked && instance_exists(obj_max)
&&  !instance_exists(obj_ui_dialog_seq)
&&  point_distance(x, y, obj_max.x, obj_max.y) < talk_radius && keyboard_check_pressed(ord("E"))) {
    variable_global_set(first_visit_key, true);
    dialog_seq_start(doctor_intro_pages(), "doctor_intro");
    exit;
}
event_inherited();
