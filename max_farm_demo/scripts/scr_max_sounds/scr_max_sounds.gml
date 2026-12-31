// Звуки Макс, версия 2 (Max_Sounds_02, b109). max_step и talk_tick — из пакета, ниже — подключение к игре.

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


// ======================================================================
// b109: подключение к игре
// ======================================================================

/// Помещения (дома, лавки, амбар, хижины) — шаги по дереву, двери открываются / закрываются
function room_is_indoor(_r) {
    switch (_r) {
        case rm_house_inside: case room_barn: case rm_bakery: case rm_joshua_shop: case rm_butcher_shop:
        case rm_bamban_shop: case rm_clinic_reception: case rm_inventor_workshop: case rm_maggie_house:
        case rm_justin_house: case rm_forester_house: case rm_mazagor_hut:
            return true;
    }
    return false;
}

/// Поверхность под ногами Макс (вид сверху): "grass", "dirt", "wood", "stone"
function step_surface() {
    if (room_is_indoor(room)) return "wood";
    switch (room) {
        case rm_village:     return "dirt";
        case rm_lower_town:
        case rm_secret_room: return "stone";
    }
    if (room == rm_farm && instance_exists(obj_max)) {     // на грядке — земля
        var _m = instance_find(obj_max, 0);
        if (instance_position((_m.bbox_left + _m.bbox_right) * 0.5, _m.bbox_bottom, obj_soil) != noone) return "dirt";
    }
    return "grass";
}

/// Высота «тика» по имени говорящего: Макс — 1, у остальных свой голос
function talk_voice(_speaker) {
    if (string_pos("Макс", _speaker) == 1)    return 1;
    if (string_pos("Мэгги", _speaker) > 0)    return 0.82;
    if (string_pos("Джастин", _speaker) == 1) return 0.9;
    if (string_pos("Тоби", _speaker) == 1)    return 1.18;
    var _h = 0;
    for (var i = 1; i <= string_length(_speaker); i++) _h = (_h * 31 + ord(string_char_at(_speaker, i))) mod 9973;
    return 0.86 + (_h mod 33) / 100;          // 0.86..1.18
}

/// Звук чувства Макс для реплики (или -1). Играть один раз в начале реплики.
function max_emo_sound(_t) {
    var _l = string_lower(_t);
    if (string_pos("Ура", _t) == 1 || string_pos("ура", _l) == 1)                       return snd_emo_laugh;
    if (string_pos("ничего себе", _l) > 0 || string_pos("Ого", _t) == 1 || string_pos("Ух ты", _t) == 1) return snd_emo_wow;
    if (string_pos("идея", _l) > 0 || string_pos("придумала", _l) > 0)                    return snd_emo_idea;
    if (string_pos("люблю", _l) > 0 || string_pos("♥", _t) > 0)                          return snd_emo_love;
    if (string_pos("Эх", _t) == 1 || string_pos("жаль", _l) > 0 || string_pos("грустно", _l) > 0) return choose(snd_emo_sad_1, snd_emo_sad_2);
    if (string_pos("Ну вот", _t) == 1 || string_pos("Ну уж нет", _t) == 1 || string_pos("Фу,", _t) == 1) return snd_emo_grumpy;
    switch (max_expression(_t)) {
        case 3: return choose(snd_emo_surprise_1, snd_emo_surprise_2);
        case 2: return snd_emo_think;
        case 4: return choose(snd_emo_chuckle_1, snd_emo_chuckle_2);
    }
    if (string_length(_t) <= 30 && string_char_at(_t, string_length(_t)) == "?")        return snd_emo_ask;
    return -1;
}

/// Дверь: в дом — открывается, из дома — закрывается
function sfx_door(_from, _to) {
    var _a = room_is_indoor(_from), _b = room_is_indoor(_to);
    if (_b && !_a)      audio_play_sound(snd_door_open, 2, false, 0.7);
    else if (_a && !_b) audio_play_sound(snd_door_close, 2, false, 0.7);
}
