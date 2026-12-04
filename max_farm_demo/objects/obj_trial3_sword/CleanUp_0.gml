// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ЗАЛ ХРАНИТЕЛЯ (CLEAN UP) =====
if (surface_exists(light_surf)) surface_free(light_surf);
audio_stop_sound(snd_amb);
global.lantern_away = false;
side_room_end();
