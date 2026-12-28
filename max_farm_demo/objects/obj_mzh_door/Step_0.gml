// ===== ДВЕРЬ ХИЖИНЫ (STEP) =====
near = false;
if (!keyboard_check(ord("E"))) e_armed = true;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near = (_fx >= 584 && _fx <= 636 && _fy >= 284 && _fy <= 328);
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (!keyboard_check_pressed(ord("E")) || !e_armed) exit;
e_armed = false;
if (mz_chase_active()) { dialog_seq_start([forest_page("max", ["Сначала нужно оторваться от преследователей."], 2)], ""); exit; }
global.next_spawn_tag = undefined;
global.next_spawn_x   = MZ_HUT_SPAWN_X;
global.next_spawn_y   = MZ_HUT_SPAWN_Y;
global.spawn_facing   = "up";
global.control_locked = true;           // снимет obj_spawn_controller в хижине
with (obj_max) { direction_facing = "up"; sprite_index = spr_max_idle_up; image_index = 0; }
audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.6);
room_goto(rm_mazagor_hut);
