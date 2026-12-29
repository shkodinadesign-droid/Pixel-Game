// ===== ПРЕДЛЕСЬЕ: ЯМКА (STEP), b97 =====
t++;
if (++spark_t > 36) { spark_t = -irandom_range(90, 200); spark_x = x + irandom_range(-12, 12); spark_y = y + irandom_range(-6, 4); }
near = false;
if (!instance_exists(obj_max) || global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;
var _p = instance_find(obj_max, 0);
var _fx = (_p.bbox_left + _p.bbox_right) * 0.5, _fy = _p.bbox_bottom;
near = point_distance(_fx, _fy, x, y + 8) < 34;
if (near && keyboard_check_pressed(ord("E"))) {
    global.pit_id = pit_id;
    global.pit_return_x = x - 16; global.pit_return_y = y + 22 - 45;      // выход: Макс у южного края ямки
    global.side_spawn = "pit";
    global.control_locked = true;
    audio_play_sound(snd_dig_soil, 0, false, 0.4, 0, 0.7);
    room_goto(rm_forest_pit);
}
