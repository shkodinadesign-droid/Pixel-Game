// ===== АНАЛИЗАТОР ТРАВ (STEP) =====
in_range = instance_exists(obj_max) && !global.control_locked
    && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice)
    && !(instance_exists(obj_clinic_doctor) && obj_clinic_doctor.shop_state != 0)   // открыт разговор или витрина доктора
    && point_distance(x+32,y+113,obj_max.x,obj_max.y) < 61;
if (phase == 1) {
    elapsed += delta_time / 1000000;
    image_index = min(23, floor(elapsed * 6));
    if (elapsed >= 4) phase = 2;
    exit;
}
if (!in_range) {
    if (phase == 3) phase = 0;
    exit;
}
if (keyboard_check_pressed(ord("E"))) {
    switch (phase) {
        case 0: phase = 1; elapsed = 0; break;
        case 2: phase = 3; image_index = 0; break;
        case 3: phase = 0; break;
    }
}
