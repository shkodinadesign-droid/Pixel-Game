// ===== ИЗОБРЕТАТЕЛЬ (STEP) — знакомство по E, дальше магазин родителя =====
var _near = instance_exists(obj_max) && point_distance(x, y, obj_max.x, obj_max.y) < talk_radius;
if (!variable_global_get(first_visit_key) && shop_state == 0 && !global.control_locked && _near
&&  !instance_exists(obj_ui_dialog_seq) && keyboard_check_pressed(ord("E"))) {
    if (!ch2_active()) {                       // до меча — занят экспериментом
        dialog_seq_start([forest_page("inventor", ["Не сейчас, не сейчас! У меня тут", "эксперимент в самом разгаре."])], "");
        exit;
    }
    variable_global_set(first_visit_key, true);
    dialog_seq_start(inventor_intro_pages(), "inventor_intro");
    exit;
}
// первая покупка — совет, когда витрина закрыта
if (after_buy && shop_state == 0 && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) {
    after_buy = false;
    dialog_seq_start([
        forest_page("inventor", ["Ставь возле грядок. А урожай собирать всё равно тебе -", "до этого я пока не добрался."]),
        forest_page("max",      ["Уже и так станет гораздо проще. Спасибо!"])
    ], "");
    exit;
}
event_inherited();
