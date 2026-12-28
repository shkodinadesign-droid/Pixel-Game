// ===== МАЗАГОР (STEP) =====
t++;
var _dlg = instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice);
talking = _dlg;                                                  // в хижине любой разговор — с ним

for (var i = array_length(sparks) - 1; i >= 0; i--) {
    var _s = sparks[i]; _s.x += _s.vx; _s.y += _s.vy; _s.vy += 0.04; _s.t++;
    if (_s.t > 34) array_delete(sparks, i, 1);
}
// знакомство: после "Подслушивает" — большой пузырь (pop), кадр 5 держится, хлопок, кадры 6-7, разговор дальше
if (pop_t >= 0) {
    pop_t++;
    if (pop_t == POP_HIT) audio_play_sound(snd_ui_click, 0, false, 1, 0, 0.45);
    if (pop_t >= POP_HIT + fx_n * 2 + 20) { pop_t = -1; global.control_locked = false; dialog_seq_start(mz_intro_pages2(), "mz_intro_done"); }
}
// варка дара: вспышка gift над котлом, пузырёк летит к Макс и рассыпается искрами
if (brew_t >= 0) {
    brew_t++;
    var _g_end = fx_n * 8;
    if (brew_t == 1) audio_play_sound(snd_ui_click, 0, false, 0.9, 0, 0.7);
    if (brew_t >= _g_end && brew_t < _g_end + 44 && instance_exists(obj_max)) {
        var _k = (brew_t - _g_end) / 44;
        fly_x = lerp(cx, max_fx(), _k); fly_y = lerp(liq_y - 6, max_fy() - 34, _k) - sin(_k * pi) * 46;
    }
    if (brew_t == _g_end + 44 && instance_exists(obj_max)) {
        audio_play_sound(snd_ui_click, 0, false, 1, 0, 1.6);
        repeat (16) array_push(sparks, { x: max_fx(), y: max_fy() - 34, vx: random_range(-1.6, 1.6), vy: random_range(-1.8, 0.6), t: 0, c: choose(0, 1, 2) });
        max_joy();
    }
    if (brew_t >= _g_end + 84) { brew_t = -1; global.control_locked = false; forest_on_dialog_finished("mz_after_brew"); }
}

near_player = false;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near_player = point_distance(x + 68, y + 140, _fx, _fy) < 72 || point_distance(x + 52, y + 78, _fx, _fy) < 60;   // спереди котла ~ (292,265) интерьера
if (global.control_locked || _dlg || pop_t >= 0 || brew_t >= 0) exit;
if (near_player && keyboard_check_pressed(ord("E"))) mz_talk();
