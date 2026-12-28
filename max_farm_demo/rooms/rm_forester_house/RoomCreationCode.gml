// rm_forester_house — Creation Code
// Дом лесника в Роще (b69): мебель как у Джастина, камин, лесник.
if (instance_exists(obj_max) && variable_global_exists("spawn_x")) {
    obj_max.x = global.spawn_x;
    obj_max.y = global.spawn_y;
}
with (obj_soil) visible = false;
with (obj_crop) visible = false;
