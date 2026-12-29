// ===== ЛЕСНИК (STEP) =====
// пока идёт разговор — ставит кружку и смотрит на Макс (spr_fr_keeper)
talking = instance_exists(obj_ui_dialog_seq);

near_player = false;
if (!instance_exists(obj_max)) exit;
near_player = point_distance(x, y, max_fx(), max_fy()) < 70;

if (global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;

if (!global.forester_talk_done) {        // первый заход — заговаривает сам
    if (greet_wait > 0) { greet_wait -= 1; exit; }
    dialog_seq_start(forester_pages(), "forester_gift");
    exit;
}
if (near_player && keyboard_check_pressed(ord("E")) && !backpack_owned()) {   // знакомство было до рюкзака (b80): только рюкзак
    dialog_seq_start(array_concat([forester_page(["А, Макс! Хорошо, что заглянула."], 5, 3)], forester_backpack_pages()), "forester_backpack");
    exit;
}
if (near_player && keyboard_check_pressed(ord("E"))) {
    dialog_seq_start([forester_page(["Береги себя в лесу, Макс.", "Огонь тут горит всегда - заходи погреться."], 0, 0)], "");
}
