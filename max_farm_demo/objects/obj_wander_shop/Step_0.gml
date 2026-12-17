// ===== БРОДЯЧАЯ ЛАВКА (STEP) — знакомство по E, дальше магазин родителя =====
var _near = instance_exists(obj_max) && point_distance(x, y, obj_max.x, obj_max.y) < talk_radius;
if (!variable_global_get(first_visit_key) && shop_state == 0 && !global.control_locked && _near
&&  !instance_exists(obj_ui_dialog_seq) && keyboard_check_pressed(ord("E"))) {
    variable_global_set(first_visit_key, true);
    dialog_seq_start(wshop_intro_pages(), "wshop_intro");
    exit;
}
var _coins = global.coins;
event_inherited();
if (global.coins < _coins) happy_t = 70;                 // купили — кот радуется
if (happy_t > 0) happy_t--;
depth = -y;
