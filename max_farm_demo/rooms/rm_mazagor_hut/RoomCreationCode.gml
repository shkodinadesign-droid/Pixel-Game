// rm_mazagor_hut — Creation Code
// Хижина Мазагора на тропе леса магии (b71): колдун у котла, книги, травы, снадобья.
if (instance_exists(obj_max) && variable_global_exists("spawn_x")) {
    obj_max.x = global.spawn_x;
    obj_max.y = global.spawn_y;
}
with (obj_soil) visible = false;
with (obj_crop) visible = false;
