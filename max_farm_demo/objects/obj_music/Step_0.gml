// ===== МУЗЫКА (STEP) — с экрана заставки ушли: затихает за 1.5 с, затем останавливается =====
if (room == room_title || room == room_splash) exit;
if (!fading) { fading = true; audio_sound_gain(global.music, 0, 1500); }
else if (audio_sound_get_gain(global.music) <= 0.01) { audio_stop_sound(global.music); instance_destroy(); }
