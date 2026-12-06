// ===== КАМЕРА (CREATE) =====
// Окно и интерфейс — 960x540. Мир показывается с приближением x2 (вид 480x270, каждый пиксель — ровно 2x2,
// без дробного масштаба). Комнаты, собранные под весь экран (пещера с видом сбоку, арена стража, испытания,
// титры), остаются 1:1 — camera_zoom_for_room().
port_w = 960;
port_h = 540;
follow_obj = obj_max;

/// приближение для текущей комнаты
camera_zoom_for_room = function() {
    if (room == rm_cave || room == rm_cave_arena || room == rm_trial_2_ice || room == rm_trial3_corridor
    ||  room == rm_trial3_tish || room == rm_trial3_sword || room == room_title || room == room_splash || room == room_video_intro) return 1;
    return 2;
};
zoom   = camera_zoom_for_room();
view_w = port_w / zoom;
view_h = port_h / zoom;

gpu_set_texfilter(false);

// Стартовая позиция — сразу на игроке, не в (0,0)
var _start_x = 0;
var _start_y = 0;
if (instance_exists(follow_obj)) {
    _start_x = clamp(follow_obj.x - view_w / 2, 0, max(0, room_width  - view_w));
    _start_y = clamp(follow_obj.y - view_h / 2, 0, max(0, room_height - view_h));
}

var cam = camera_create_view(_start_x, _start_y, view_w, view_h, 0, noone, -1, -1, 0, 0);
view_enabled = true;
view_set_visible(0, true);
view_set_camera(0, cam);
view_set_wport(0, port_w);
view_set_hport(0, port_h);
view_set_xport(0, 0);
view_set_yport(0, 0);

display_set_gui_size(port_w, port_h);
window_set_size(port_w, port_h);
