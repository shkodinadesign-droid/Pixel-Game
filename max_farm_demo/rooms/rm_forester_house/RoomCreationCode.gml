// rm_forester_house — Creation Code
// Дом лесника в Роще: интерьер автора (b73) — печка, кровать, стол с картой, лесник с чаем у ковра.
if (instance_exists(obj_max) && variable_global_exists("spawn_x")) {
    obj_max.x = global.spawn_x;
    obj_max.y = global.spawn_y;
}
with (obj_soil) visible = false;
with (obj_crop) visible = false;
