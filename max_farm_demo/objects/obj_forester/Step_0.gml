// ===== ЛЕСНИК (STEP) =====
// моргание: кадр 1 примерно на 0,12 с
blink_t -= 1;
if (blink_t <= 0) { image_index = 1; if (blink_t <= -7) { image_index = 0; blink_t = irandom_range(120, 260); } }

// жест, пока на экране его реплика
talking = false;
with (obj_ui_dialog_seq) {
    if (array_length(pages) > 0 && page < array_length(pages) && pages[page].who == "forester") {
        other.talking = true;
        other.gesture = variable_struct_exists(pages[page], "gesture") ? pages[page].gesture : 0;
    }
}

near_player = false;
if (!instance_exists(obj_max)) exit;
near_player = point_distance(x, y, max_fx(), max_fy()) < 70;

if (global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;

if (!global.forester_talk_done) {        // первый заход — заговаривает сам
    if (greet_wait > 0) { greet_wait -= 1; exit; }
    dialog_seq_start(forester_pages(), "forester_gift");
    exit;
}
if (near_player && keyboard_check_pressed(ord("E"))) {
    dialog_seq_start([forester_page(["Береги себя в лесу, Макс.", "Огонь тут горит всегда - заходи погреться."], 0, 0)], "");
}
