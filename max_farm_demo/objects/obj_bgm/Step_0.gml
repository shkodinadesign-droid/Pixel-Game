// ===== ФОНОВАЯ МУЗЫКА ПО ЗОНАМ (STEP) — b106 =====
// Зона комнаты: [песня, на улице?]. Комнаты без зоны — тишина.
var _snd = -1, _out = true;
switch (room) {
    case rm_farm:            _snd = snd_music_farm; break;
    case rm_house_inside:
    case room_barn:          _snd = snd_music_farm; _out = false; break;
    case rm_village:
    case rm_lower_town:      _snd = snd_music_village; break;
    case rm_bakery:
    case rm_joshua_shop:
    case rm_butcher_shop:
    case rm_bamban_shop:
    case rm_clinic_reception:
    case rm_inventor_workshop:
    case rm_maggie_house:
    case rm_justin_house:    _snd = snd_music_village; _out = false; break;
    // b107: леса
    case rm_forest_entrance:
    case rm_mystic_forest:   _snd = snd_music_magic_forest; break;
    case rm_forester_house:
    case rm_mazagor_hut:     _snd = snd_music_magic_forest; _out = false; break;
    case rm_magic_path:      _snd = snd_music_scary_forest; break;
    // b108: пещеры и испытания — одна песня на всю цепочку
    case rm_cave:
    case rm_cave_arena:
    case rm_trial_2_ice:
    case rm_trial3_corridor:
    case rm_trial3_tish:
    case rm_trial3_sword:
    case rm_forest_pit:      _snd = snd_music_cave; break;
}

// Песня заставки ещё затихает — не перебиваем
if (instance_exists(obj_music)) exit;

var _dc   = instance_exists(obj_day_controller);
var _day  = _dc ? obj_day_controller.day_index : 0;
var _hour = _dc ? obj_day_controller.hour : 12;
var _rain = variable_global_exists("rain_day") && (_day == global.rain_day);
var _may_start = !_rain && _hour < BGM_EVENING && !instance_exists(obj_cutscene_frog_night);
if (_day != last_day) { last_day = _day; wait_t = min(wait_t, BGM_GAP); }   // новое утро — без долгой паузы

var _playing = (cur_id >= 0 && audio_is_playing(cur_id));
if (!_playing && cur_id >= 0) {                      // доиграла (или остановлена)
    cur_id = -1;
    if (!fading && cur_snd == _snd) wait_t = room_speed * irandom_range(BGM_PAUSE_MIN, BGM_PAUSE_MAX);
    else wait_t = BGM_GAP;
    if (fading) cur_snd = -1;
    fading = false;
}

// Другая зона (или тишина) — текущая песня затихает
if (_playing && cur_snd != _snd && !fading) {
    fading = true;
    audio_sound_gain(cur_id, 0, BGM_FADE_OUT);
}
if (_playing && fading && audio_sound_get_gain(cur_id) <= 0.01) {
    audio_stop_sound(cur_id);
    cur_id = -1; cur_snd = -1; fading = false;
    wait_t = BGM_GAP;
    _playing = false;   // остановлена — громкость ниже не трогаем
}

// Та же зона: улица / помещение — только громкость
if (_playing && !fading) {
    var _v = BGM_VOL * (_out ? 1 : BGM_IN);
    if (_v != cur_vol) { cur_vol = _v; audio_sound_gain(cur_id, _v, 800); }
}

// Тишина — ждём; потом новая песня (если можно)
if (cur_id < 0) {
    if (_snd != cur_snd) wait_t = min(wait_t, BGM_GAP);   // ушла в другую зону во время паузы
    if (wait_t > 0) wait_t--;
    else if (_snd != -1 && _may_start) {
        cur_snd = _snd;
        cur_vol = BGM_VOL * (_out ? 1 : BGM_IN);
        cur_id  = audio_play_sound(_snd, 1, false, 0);
        audio_sound_gain(cur_id, cur_vol, BGM_FADE_IN);
    }
}
