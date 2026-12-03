// ===== ВТОРОЕ ИСПЫТАНИЕ (CLEAN UP): вернуть время и управление следующей локации =====
if (owns_lock) global.control_locked = false;
global.clock_paused = clock_prev;
if (surface_exists(light_surf)) surface_free(light_surf);
audio_stop_sound(snd_amb);
