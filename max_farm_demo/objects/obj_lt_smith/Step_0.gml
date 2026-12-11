// ===== КУЗНЕЦ У НАКОВАЛЬНИ (STEP) — разговор по E и первое улучшение меча (scr_chapter2, obj_ui_smith) =====
image_speed = 0;
image_index = ((current_time div 150) mod 30 == 0) ? 1 : 0;   // изредка моргает
near_player = false;
if (!instance_exists(obj_max)) exit;
var _p = instance_find(obj_max, 0);
near_player = point_distance(x, y, (_p.bbox_left + _p.bbox_right) * 0.5, _p.bbox_bottom) < 70;
if (!near_player || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_smith)
||  !keyboard_check_pressed(ord("E"))) exit;
if (!ch2_active()) {                                           // меча ещё нет — просто поздоровается
    dialog_seq_start([forest_page("smith", ["Работы много. Заходи, когда будет", "что подковать или наточить."])], "");
    exit;
}
prep_init();
if (!global.prep.smith_met)  dialog_seq_start(smith_intro_pages(), "smith_intro");
else if (sword_level() < 1)  dialog_seq_start([forest_page("smith", ["Решила подготовить меч? Показывай."])], "smith_intro");
else                         dialog_seq_start([forest_page("smith", ["Ну как, удобнее?", "Для первого похода я его подготовил."])], "");
