// ===== ПРЕДЛЕСЬЕ: СОВА (STEP), b96 =====
if (variable_global_exists("paused") && global.paused) exit;
t++;
if (!instance_exists(obj_max)) exit;
var _p = instance_find(obj_max, 0);
var _mx = (_p.bbox_left + _p.bbox_right) * 0.5, _my = _p.bbox_bottom;
var _fly = function(_sp) {                                    // полёт к (tx, ty) по дуге, лицом по ходу
    var _d = point_distance(fx, fy, tx, ty);
    if (_d < _sp) { fx = tx; fy = ty; return true; }
    fx += (tx - fx) / _d * _sp; fy += (ty - fy) / _d * _sp - sin(t * 0.25) * 0.6;
    if (abs(tx - fx) > 1) face = sign(tx - fx);
    return false;
};
switch (st) {
    case "perch":
        if (point_distance(_mx, _my, home_x + 34, home_y + 31) < 70 && !global.control_locked) {
            st = "away"; t = 0; face = (_mx > home_x + 34) ? -1 : 1;
            tx = home_x + face * 320; ty = home_y - 300;
            audio_play_sound(snd_owl, 0, false, 0.35);                  // вспугнутая сова ухает
        }
        break;
    case "away":
        alpha = clamp(1 - (t - 40) / 30, 0, 1);
        if (_fly(min(3, 0.8 + t * 0.06)) || alpha <= 0) { st = "gone"; alpha = 0; }
        break;
    case "gone":
        // Макс уходит из Предлесья — к западному выходу; разговор один раз за визит, первая улетевшая сова
        if (!talked && _mx < 170 && _my > 760 && _my < 900 && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) {
            var _first = true;
            with (obj_feq_owl) if (id != other.id && (st == "back" || st == "talk")) _first = false;
            if (!_first) break;
            talked = true; st = "back"; t = 0; alpha = 1;
            var _near = point_distance(home_x, home_y, 334, 674) < 4;       // своя пень у входа или указатель
            tx = _near ? home_x : 206; ty = _near ? home_y : 812;
            fx = tx + 260; fy = ty - 240; face = -1;
            global.control_locked = true;                                    // Макс оборачивается и ждёт
            with (obj_max) { if (variable_instance_exists(id, "facing")) facing = 1; }
        }
        break;
    case "back":
        if (_fly(2.2)) {
            st = "talk"; t = 0; face = (_mx > fx + 34) ? 1 : -1;
            audio_play_sound(snd_owl, 0, false, 0.5);
            global.control_locked = false;                                   // диалог поставит свою блокировку
            var _pages = (variable_global_exists("animal_talk") && global.animal_talk)
                ? [forest_page("owl", ["Уху! Ты меня слышишь? Наконец-то!", "Я присматриваю за Предлесьем."]),
                   forest_page("owl", ["В лесу будь осторожна", "и возвращайся до темноты. Ууу!"]),
                   forest_page("max", ["Спасибо, совушка!", "Я буду осторожна."])]
                : [forest_page("owl", ["Ууу-уууу!"]),
                   forest_page("max", ["Совушка, я не понимаю тебя..."])];
            dialog_seq_start(_pages, "");
        }
        break;
    case "talk":
        if (t > 10 && !instance_exists(obj_ui_dialog_seq)) {
            st = "home"; t = 0; tx = home_x; ty = home_y;
            if (point_distance(fx, fy, tx, ty) < 1) st = "perch";
        }
        break;
    case "home":
        if (_fly(1.8)) { st = "perch"; fx = home_x; fy = home_y; face = 1; }
        break;
}
if (st == "perch" || st == "talk") depth = (point_distance(fx, fy, home_x, home_y) < 1) ? home_depth - 1 : -(round(fy) + 60);
else depth = -1400;                                                         // в полёте — над кронами
