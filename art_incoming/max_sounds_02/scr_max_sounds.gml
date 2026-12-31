// Звуки Макс, версия 2. Для GameMaker 2022.8 и новее.
// Импортируй все .wav, имя звука = имя файла без .wav. Старый набор 1 удали.

/// Шаг. Поверхность: "grass", "dirt", "wood", "stone".
/// Вызывать один раз на кадр анимации, где нога касается земли, а не каждый Step.
function max_step(_surface) {
    static _last = -1;
    var _count = (_surface == "dirt") ? 6 : 5;
    var _n;
    do { _n = irandom_range(1, _count); } until (_n != _last);
    _last = _n;
    var _snd = asset_get_index("snd_step_" + _surface + "_" + string(_n));
    if (_snd != -1) audio_play_sound(_snd, 1, false, random_range(0.85, 1), 0, random_range(0.94, 1.06));
}

/// Звук буквы в диалоге. Вызывать на каждую вторую букву, пробелы и знаки пропускать.
/// _snd: snd_talk_wood, snd_talk_kalimba или snd_talk_pixel. Разным героям можно дать разную высоту.
function talk_tick(_snd, _mood = "normal", _voice = 1) {
    var _p = _voice;
    switch (_mood) {
        case "happy": _p *= 1.12; break;
        case "sad": _p *= 0.89; break;
        case "surprised": _p *= 1.19; break;
    }
    audio_play_sound(_snd, 5, false, 0.9, 0, _p * random_range(0.97, 1.03));
}

// Чувства играть один раз, когда меняется портрет или появляется значок над головой:
// audio_play_sound(snd_emo_surprise_1, 8, false);
