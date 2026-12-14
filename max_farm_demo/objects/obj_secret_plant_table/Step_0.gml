// ===== СТОЛ ТРАВНИКА (STEP) — бабушкины травы: [E] открывает окно травника (obj_ui_herbal) =====
// Окно открывается всегда: без рецептов в нём подсказка «их продаёт доктор».
near_player = furniture_remark_near();
if (near_player && keyboard_check_pressed(ord("E"))
&&  !instance_exists(obj_ui_cauldron) && !instance_exists(obj_ui_dialog_seq) && !global.control_locked)
    instance_create_depth(0, 0, -10000, obj_ui_herbal);
