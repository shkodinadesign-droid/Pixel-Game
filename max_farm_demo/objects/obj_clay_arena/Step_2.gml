// ===== ПЕРВОЕ ИСПЫТАНИЕ (END STEP): камера сразу на Макс (комната высокая), тряска =====
if (!cam_snapped && instance_exists(max_side)) {
    cam_snapped = true;
    camera_set_view_pos(view_camera[0], 0, clamp(max_side.y - 270, 0, room_height - 540));
}
if (shake > 0) {
    var _cam = view_camera[0];
    camera_set_view_pos(_cam, camera_get_view_x(_cam) + random_range(-shake, shake), camera_get_view_y(_cam) + random_range(-shake, shake));
    shake *= 0.85; if (shake < 0.5) shake = 0;
}
