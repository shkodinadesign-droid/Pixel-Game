// ===== КОНЕЦ ТРОПЫ (STEP) — реплика Макс один раз за заход, когда она подошла к концу =====
if (said || !instance_exists(obj_max) || global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;
if (point_distance(max_fx(), max_fy(), x, y) < 70) {
    said = true;
    dialog_seq_start([
        forest_page("max", ["Деревья тут совсем другие...", "Кажется, отсюда и начинается лес магии."], 3),
        forest_page("max", ["Дальше пойду в следующий раз."])
    ], "");
}
