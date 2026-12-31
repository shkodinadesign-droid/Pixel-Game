// ===== СУНДУК С СОКРОВИЩЕМ (STEP) =====
if (coin_t > 0) coin_t -= 1;
if (open_t >= 0) {
    open_t += 1;
    image_index = mf ? min(3, open_t div 5) : ((open_t < 14) ? 1 : 2);
    if (open_t == 14) {
        audio_play_sound(snd_rock_land, 0, false, 0.25, 0, 1.8);   // глухой стук крышки
        global.coins += reward;
        coin_txt = "+" + string(reward) + " монет"; coin_t = 90;
        // все сундуки открыты — в последнем свиток
        var _all = true;
        with (obj_treasure_chest) if (!opened) _all = false;
        if (_all && !is_magic && !global.forest_scroll_found) {
            global.forest_scroll_found = true;
            instance_create_depth(0, 0, -9999, obj_ui_scroll_found);
        }
    }
    if (open_t >= 20) open_t = -1;
    exit;
}
if (opened || global.control_locked || !instance_exists(obj_max)) exit;
var _p = instance_find(obj_max, 0);
var _fx = (_p.bbox_left + _p.bbox_right) * 0.5, _fy = _p.bbox_bottom;
if (point_distance(x, y, _fx, _fy) < 48 && keyboard_check_pressed(ord("E"))) {
    opened = true; open_t = 0; audio_play_sound(snd_chest, 2, false, 0.8);   // b109
    array_push(global.forest_chests, chest_key);
}
