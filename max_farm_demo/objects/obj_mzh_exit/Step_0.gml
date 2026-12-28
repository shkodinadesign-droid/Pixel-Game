// ===== ВЫХОД ИЗ ХИЖИНЫ (STEP) =====
near = false;
if (!keyboard_check(ord("E"))) e_armed = true;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near = (_fx >= 448 && _fx <= 512 && _fy >= 430);   // низ дорожки (проём 256..320 интерьера)
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (!keyboard_check_pressed(ord("E")) || !e_armed) exit;
e_armed = false;
global.next_spawn_tag = undefined;
global.next_spawn_x   = MZ_OUT_SPAWN_X;
global.next_spawn_y   = MZ_OUT_SPAWN_Y;
global.spawn_facing   = "down";
global.control_locked = true;
with (obj_max) { direction_facing = "down"; sprite_index = spr_max_idle_down; image_index = 0; }
audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.6);
room_goto(rm_magic_path);
