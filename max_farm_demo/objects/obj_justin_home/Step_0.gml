// ===== ДЖАСТИН ДОМА (STEP) =====
talking = instance_exists(obj_ui_dialog_seq);   // во время разговора откладывает подкову
near_player = false;
if (!instance_exists(obj_max)) exit;
var _p  = instance_find(obj_max, 0);
var _fx = (_p.bbox_left + _p.bbox_right) * 0.5, _fy = _p.bbox_bottom;
near_player = point_distance(x, y, _fx, _fy) < 70;

if (global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;

// «Геройские будни»: Макс пришла рассказать о приключении — Джастин заговаривает сам, как только она вошла
if (ch2_active() && global.ch2.frog_met && global.ch2.justin != "done") {
    if (greet_wait > 0) { greet_wait -= 1; exit; }
    dialog_seq_start(justin_home_pages(), "ch2_justin_home");
    exit;
}

if (!near_player || !keyboard_check_pressed(ord("E"))) exit;
if (ch2_active() && global.ch2.justin == "done") {
    prep_init();
    dialog_seq_start(justin_repeat_pages(), "");          // подсказка по ближайшему незавершённому пункту (scr_chapter2)
} else {
    dialog_seq_start([forest_page("justin", ["Привет, Макс! Я тут читаю.", "Заходи, если что - чайник на плите."])], "");
}
