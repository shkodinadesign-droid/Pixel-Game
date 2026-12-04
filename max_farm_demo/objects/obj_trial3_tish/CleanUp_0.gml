// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ПЛОЩАДКА С НАСТИЛОМ (CLEAN UP) =====
if (surface_exists(light_surf)) surface_free(light_surf);
audio_stop_sound(snd_amb);
global.lantern_away = false;
if (!is_undefined(choice)) global.control_locked = false;
side_room_end();
