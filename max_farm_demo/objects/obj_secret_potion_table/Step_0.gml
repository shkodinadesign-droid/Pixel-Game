// Макс подошёл к мебели — показать его мысль
near_player = furniture_remark_near();
// Котелок Сони: с изученным рецептом (доктор) — [E] окно варки; в первый раз — реплика Макс (scr_chapter2)
if (near_player && cauldron_ready() && keyboard_check_pressed(ord("E"))
&&  !instance_exists(obj_ui_cauldron) && !instance_exists(obj_ui_dialog_seq)) {
    if (!global.potions.cauldron_seen)
        dialog_seq_start([forest_page("max", ["Значит, в нём можно готовить снадобья...", "Посмотрим, что получится."])], "cauldron_first");
    else instance_create_depth(0, 0, -10000, obj_ui_cauldron);
}
