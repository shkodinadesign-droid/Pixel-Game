// ===== ГРИБЫ У ДОМА ЕЖОНКА (STEP) =====
hh_trip_update();
depth = -y;
near = false;
if (global.hhp.stash <= 0 || !instance_exists(obj_max)) exit;
near = point_distance(x, y, max_fx(), max_fy()) < 36;
with (obj_mz_friend) if (farm && fstate != "gone" && point_distance(x, y, max_fx(), max_fy()) < point_distance(other.x, other.y, max_fx(), max_fy())) other.near = false;   // ежонок ближе — подсказка у него
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (keyboard_check_pressed(ord("E"))) hh_on_event("hh_take_mushrooms");
