// ===== МУЗЫКА (CREATE) — тема «Alla Max Main Theme» на экране заставки =====
// Старая мелодия snd_music_title выключена (12-29). На заставке играет snd_music_main (12-30, вместо snd_music_island); когда начинается
// игра (уход с экрана заставки), музыка плавно затихает и объект удаляется (Step).
fading = false;
if (!variable_global_exists("music") || !audio_is_playing(global.music)) {
    global.music = audio_play_sound(snd_music_main, 1, true);
    audio_sound_gain(global.music, 0, 0);
    audio_sound_gain(global.music, 0.5, 1200);           // мягкое появление
}
