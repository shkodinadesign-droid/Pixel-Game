// rm_justin_house — Creation Code

// Дом Джастина и дедушки: интерьер автора (b74) — две кровати, печь, стол с хлебом, Джастин чистит подкову.
// Телепортируем игрока к двери
if (instance_exists(obj_max) && variable_global_exists("spawn_x")) {
    obj_max.x = global.spawn_x;
    obj_max.y = global.spawn_y;
}

// Скрываем грядки и растения в доме (но не уничтожаем — они нужны для роста!)
with (obj_soil) {
    visible = false;
}

with (obj_crop) {
    visible = false;
}
