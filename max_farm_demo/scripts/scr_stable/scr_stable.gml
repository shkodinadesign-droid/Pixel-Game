// ===== КОНЮШНЯ ДЖАСТИНА: выбор Макс у лошади (b77) =====
// События меню obj_ui_choice: mh_pet / mh_apple / mh_carrot / mh_leave -> obj_justin_stable.max_choose.
function stable_on_event(_e) {
    if (string_copy(_e, 1, 3) != "mh_") return false;
    with (obj_justin_stable) max_choose(_e);
    return true;
}
