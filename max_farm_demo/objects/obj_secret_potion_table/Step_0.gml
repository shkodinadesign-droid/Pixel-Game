// Макс подошёл к мебели — показать его мысль
near_player = furniture_remark_near();
// Котелок Сони: рецепт от доктора + все ингредиенты куплены -> [E]; в первый раз — реплика Макс («Далее» ->
// книга зелий obj_ui_cauldron, событие cauldron_first), потом — сразу книга (scr_chapter2)
if (near_player && cauldron_can_open() && keyboard_check_pressed(ord("E"))
&&  !instance_exists(obj_ui_cauldron) && !instance_exists(obj_ui_dialog_seq) && !global.control_locked) {
    if (!global.potions.cauldron_seen)
        dialog_seq_start([forest_page("max", ["Вот теперь я могу попробовать", "сварить первое зелье!"])], "cauldron_first", false, "Далее");
    else instance_create_depth(0, 0, -10000, obj_ui_cauldron);
}
