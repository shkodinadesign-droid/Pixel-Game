// ===== КАМЕНЬ СО ЗНАКОМ (STEP) =====
near_player = false;
if (!instance_exists(obj_max)) exit;
var _d = point_distance(x, y - 4, max_fx(), max_fy());
near_player = _d < 70;
if (global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;
if (!global.grove_rune_seen && _d < 90) {
    global.grove_rune_seen = true;
    dialog_seq_start([
        forest_page("max", ["Этот знак... Я его уже видела!", "Точно такой же - на двери бабушкиной пекарни."], 3),
        forest_page("max", ["Откуда он здесь, посреди леса?", "Наверняка этому есть какое-то объяснение."], 2),
        forest_page("max", ["Ничего. Я обязательно во всём разберусь!"], 4)
    ], "");
    exit;
}
if (global.grove_rune_seen && near_player && keyboard_check_pressed(ord("E")))
    dialog_seq_start([forest_page("max", ["Тот же знак, что на двери пекарни.", "Я обязательно узнаю, что он значит."], 2)], "");
