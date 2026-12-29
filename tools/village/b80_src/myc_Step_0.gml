// ===== ГРИБНИЦА (STEP) =====
t++; if (plant_fx > 0) plant_fx--;
near = false;
if (!instance_exists(obj_max)) exit;
var _md = point_distance(x, y - 2, max_fx(), max_fy());
near = _md < 40;
with (obj_mz_friend) if (farm && point_distance(x, y, max_fx(), max_fy()) <= _md) other.near = false;   // ежонок ближе — подсказка у него
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (keyboard_check_pressed(ord("E"))) hhp_bed_interact();
