// ===== ДВЕРЬ ИЗБУШКИ (STEP) =====
if (!global.forester_seen && instance_exists(obj_max) && !global.control_locked && !instance_exists(obj_ui_dialog_seq)
    && point_distance(797, 430, max_fx(), max_fy()) < 220) {
    global.forester_seen = true;
    dialog_seq_start([forest_page("max", ["Ой, избушка! И дым из трубы...", "Интересно, кто тут живёт?", "Думаю, стоит заглянуть."])], "");
    exit;
}
door_step();
