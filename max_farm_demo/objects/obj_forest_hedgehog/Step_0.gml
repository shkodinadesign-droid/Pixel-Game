// ===== ЁЖИК (STEP) =====
depth = -y;
var _d = 9999;
if (instance_exists(obj_max)) _d = point_distance(x, y, obj_max.x + 16, obj_max.y + 47);   // до ног Макс
if (state == "sit") {
    image_index = ((current_time div 500) mod 5 == 0) ? 3 : 2;      // изредка шевелит носом
    if (_d < 56) { state = "ball"; image_index = 0; calm_timer = 0; }
} else {
    image_index = 0;
    calm_timer = (_d > 96) ? calm_timer + 1 : 0;
    if (calm_timer > 120) state = "sit";                            // ~2 с без Макс рядом
}

// мирное лесное существо (b71): до дара Мазагора "Голос леса" только фырчит, после — с Макс можно поговорить
near_talk = (_d < 44);
if (near_talk && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice) && keyboard_check_pressed(ord("E"))) {
    if (forest_voice_on()) dialog_seq_start([forest_page("hedgehog", ["Фыр! Ты Макс? Про тебя тут все шепчутся. Только не наступи на меня!"], 3)], "");
    else dialog_seq_start([mz_note("", ["Ёжик сердито фырчит: фыр-фыр!"])], "");
}
