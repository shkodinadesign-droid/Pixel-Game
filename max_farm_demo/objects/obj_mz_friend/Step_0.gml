// ===== ЕЖОНОК (STEP) =====
t++; depth = -y;
if (fade_in < 1) fade_in = min(1, fade_in + 0.03);
image_index = ((t div 40) mod 4 == 0) ? 3 : 2;                  // принюхивается
if (leave_t >= 0) {                                              // подружились — убегает (дальше живёт у дома Макс)
    leave_t++; image_index = 0; x += 1.5; image_alpha = max(0, 1 - leave_t / 40);
    if (leave_t >= 40) instance_destroy();
    exit;
}
near = false;
if (!instance_exists(obj_max)) exit;
near = point_distance(x, y, max_fx(), max_fy()) < 44;
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (!keyboard_check_pressed(ord("E"))) exit;
if (!forest_voice_on()) { dialog_seq_start([mz_note("", ["Ежонок пищит и шуршит: фыр-фыр-пи!"])], ""); exit; }
if (global.mz.friend == "tamed") { dialog_seq_start([forest_page("hedgehog", ["Макс! Ты пришла! Тут у крыльца тепло-тепло. Фыр!"], 3)], ""); exit; }
dialog_seq_start([forest_page("hedgehog", ["Ты меня понимаешь? Тогда скажи... у тебя дома есть тёплый уголок?"], 3)], "mz_friend_ask");
