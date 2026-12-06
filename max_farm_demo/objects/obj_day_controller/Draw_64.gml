// === КОНТРОЛЛЕР ДНЯ/НОЧИ (DRAW GUI) ===

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

// --- Затемнение экрана (вечер/ночь) ---
var _total_dark = darkness;

// Затемнение при засыпании (поверх обычного)
if (sleep_fade > 0) {
    _total_dark = sleep_fade;
}

if (_total_dark > 0) {
    draw_set_alpha(_total_dark);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
}

// --- Туториал огорода ---
// Нечётные шаги = диалог с кнопкой, чётные = ждём действия игрока
if (room == rm_farm && variable_global_exists("tutorial_farm_step")) {
    var _ts = global.tutorial_farm_step;
    if (_ts == 1 || _ts == 3 || _ts == 5) {
        var _line1 = "";
        var _line2 = "";
        var _btn_label = "Хорошо!";
        switch (_ts) {
            case 1:
                _line1 = "Для начала выберу лопату и нажму [E] -";
                _line2 = "так я вскопаю грядки!";
                break;
            case 3:
                _line1 = "Теперь я посажу все семена -";
                _line2 = "нажми на семена и посади [E]";
                break;
            case 5:
                _line1 = "Теперь нужно полить все семена,";
                _line2 = "чтобы они быстрее росли!";
                break;
        }
        // Стандартное окно внизу экрана (scr_dialog_draw_bg)
        dialog_draw_simple("Макс:", [_line1, _line2], _btn_label, -1, 0, 32, "", _gui_h - DIALOG_H - 70);
    }
}

// --- Попап: все фрукты собраны ---
if (variable_global_exists("show_fruit_done_popup") && global.show_fruit_done_popup) {
    dialog_draw_simple("Макс:", ["Отлично! Собрала все фрукты -", "интересно что с них можно приготовить?"],
                       "Далее", -1, 0, 32, "", _gui_h - DIALOG_H - 70);
}

// --- Диалог Макса: нужно собрать яблоки и груши ---
if (show_fruit_quest_dlg) {
    dialog_draw_simple("Макс:", ["Кажется нужно ещё собрать яблоки и груши -",
                                "и проверить что с них можно приготовить.",
                                "Кажется бабуля будет рада яблочному пирогу по её рецепту =)"],
                       "Хорошо!", -1, 0, 32, "", _gui_h - DIALOG_H - 70);
}

// Подсказки «[E] Войти» у сарая больше нет — вход шагом в сторону двери (scr_doors)

// --- Уведомление: Мэгги принесла дневник ---
if (variable_instance_exists(id, "meggie_diary_msg_timer") && meggie_diary_msg_timer > 0) {
    var _fade = min(1, meggie_diary_msg_timer / 30.0);
    var _mw = 400; var _mh = 44;
    var _mx2 = (_gui_w - _mw) / 2; var _my2 = _gui_h / 2 - 60;
    draw_set_alpha(0.88 * _fade);
    draw_set_color(c_black);
    draw_roundrect_ext(_mx2, _my2, _mx2 + _mw, _my2 + _mh, 8, 8, false);
    draw_set_alpha(_fade);
    draw_set_color(make_color_rgb(120, 200, 240));
    draw_roundrect_ext(_mx2, _my2, _mx2 + _mw, _my2 + _mh, 8, 8, true);
    draw_set_font(fnt_ui);
    draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(c_white);
    text_draw(_mx2 + _mw / 2, _my2 + _mh / 2, "Мэгги принесла тебе дневник!");
    draw_set_alpha(1);
    draw_set_halign(fa_left); draw_set_valign(fa_top);
}

// --- Подсказка: положить пуддинг на огород ---
if (room == rm_farm
&&  global.pudding_ready && !global.pudding_on_porch && !global.frog_night_done
&&  instance_exists(obj_max)
&&  !global.control_locked) {
    var _gx = global.PUDDING_SPOT_X; var _gy = global.PUDDING_SPOT_Y;
    if (point_distance(_gx, _gy, obj_max.x, obj_max.y) < 48) {
        var _cam = view_camera[0];
        var _hx = (_gx - camera_get_view_x(_cam)) / camera_get_view_width(_cam)  * display_get_gui_width();
        var _hy = (_gy - camera_get_view_y(_cam)) / camera_get_view_height(_cam) * display_get_gui_height() - 16;
        draw_hint("[E] Положить пуддинг", _hx, _hy, true);
    }
}

// --- Подсказка: взять карту лягушонка ---
if (room == rm_farm
&&  global.magic_map_placed && !global.magic_map_taken
&&  instance_exists(obj_frog_map) && instance_exists(obj_max)
&&  !global.control_locked) {
    var _map = instance_find(obj_frog_map, 0);
    if (point_distance(_map.x, _map.y, obj_max.x, obj_max.y) < 48) {
        var _cam = view_camera[0];
        var _hx = (_map.x - camera_get_view_x(_cam)) / camera_get_view_width(_cam)  * display_get_gui_width();
        var _hy = (_map.y - camera_get_view_y(_cam)) / camera_get_view_height(_cam) * display_get_gui_height() - 16;
        draw_hint("[E] Взять карту", _hx, _hy, true);
    }
}

// --- UI: Время и день ---
if (show_time_ui && sleep_fade < 0.5) {
    var _margin = 10;
    var _box_w = 100;
    var _box_h = 50;
    var _bx = _gui_w - _box_w - _margin;
    var _by = _margin;

    // Фон
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_roundrect_ext(_bx, _by, _bx + _box_w, _by + _box_h, 8, 8, false);
    draw_set_alpha(1);

    // Текст
    draw_set_font(fnt_ui);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // День
    draw_set_color(c_yellow);
    text_draw(_bx + _box_w/2, _by + 15, "День " + string(day_index));

    // Время
    draw_set_color(c_white);
    text_draw(_bx + _box_w/2, _by + 35, day_get_time_string());

    // Сброс
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}

// --- Утренний диалог Дня 2 ---
if (show_morning_dialog) {
    // Стандартное окно с портретом Макс; последняя строка — янтарная подсказка
    dialog_draw_simple("Макс:", ["Пожалуй надо подкрепиться!",
                                "Я помню, бабуля варила вкуснейшее кофе -",
                                "попробую сварить его сама."],
                       "Далее", spr_max_portrait, 0, 32, "Зёрна в сарае");
}

// --- Подсказка Макс после ухода Джастина (картофель в сарае) ---
if (room == rm_bakery && variable_global_exists("show_potato_hint") && global.show_potato_hint) {
    dialog_draw_simple("Макс:", ["Чтобы приготовить картофельный пирог нужно найти картофель -",
                                "кажется я помню что картофель был у бабули в сарае!"],
                       "Далее", -1, 0, 32, "", _gui_h - DIALOG_H - 70);
}

// --- Майли: спрайт в мире + диалог ---
if (miley_active && room == rm_bakery) {
    var _cam_x = camera_get_view_x(view_camera[0]);
    var _cam_y = camera_get_view_y(view_camera[0]);
    var _zs    = display_get_gui_width() / camera_get_view_width(view_camera[0]);   // приближение камеры (1 или 2)
    // Спрайты spr_miley_* (48x48, начало — низ по центру). miley_x/y — левый верх прежнего спрайта 32x48
    // (при miley_xscale = -1 он рисовался отражённым влево), отсюда низ по центру: x + 16 * xscale, y + 48.
    var _mspr = spr_miley_idle_left, _mfr = 0;
    switch (miley_state) {
        case "entering": case "leaving":
            var _vy = -dsin(miley_dir), _vx = dcos(miley_dir);   // вниз по экрану — _vy > 0
            if (abs(_vy) > abs(_vx)) _mspr = (_vy < 0) ? spr_miley_walk_up : spr_miley_walk_down;
            else                     _mspr = (miley_xscale < 0) ? spr_miley_walk_left : spr_miley_walk_right;
            _mfr  = (current_time div 150) mod 4;
            break;
        case "talking": case "thanks":
            _mspr = miley_dlg_show ? spr_miley_talk : spr_miley_idle_down;
            _mfr  = miley_dlg_show ? [0, 1, 2, 1][(current_time div 300) mod 4] : 0;
            break;
        default:   // ждёт кофе / получает кружку — стоит лицом к Макс, иногда моргает
            _mspr = (miley_xscale < 0) ? spr_miley_idle_left : spr_miley_idle_right;
            _mfr  = ((current_time div 150) mod 24 == 0) ? 1 : 0;
    }
    draw_sprite_ext(_mspr, _mfr, (miley_x + 16 * miley_xscale - _cam_x) * _zs, (miley_y + 48 - _cam_y) * _zs, _zs, _zs, 0, c_white, 1);

    // --- Подсказка: Майли ждёт кофе ---
    if (miley_state == "waiting_for_coffee") {
        draw_set_font(fnt_ui);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(miley_dlg_col);
        draw_set_alpha(0.85);
        text_draw(display_get_gui_width() / 2, 70, "Майли ждёт кофе - сварите латте!");
        draw_set_alpha(1);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }

    // --- Летящая кружка кофе ---
    if (miley_mug_t >= 0 && miley_mug_t <= 1.0) {
        var _cam_mx = camera_get_view_x(view_camera[0]);
        var _cam_my = camera_get_view_y(view_camera[0]);
        var _mx_s   = (lerp(miley_mug_sx, miley_mug_ex, miley_mug_t) - _cam_mx) * _zs;
        var _my_s   = (lerp(miley_mug_sy, miley_mug_ey, miley_mug_t) - _cam_my - sin(miley_mug_t * pi) * 36) * _zs;
        // Рисуем кружку (размеры — в пикселях мира, x приближение)
        draw_set_alpha(1);
        draw_set_color(make_color_rgb(240, 228, 208));
        draw_roundrect_ext(_mx_s - 10 * _zs, _my_s - 8 * _zs, _mx_s + 10 * _zs, _my_s + 8 * _zs, 3 * _zs, 3 * _zs, false);
        draw_set_color(make_color_rgb(60, 35, 10));
        draw_roundrect_ext(_mx_s - 8 * _zs, _my_s - 6 * _zs, _mx_s + 8 * _zs, _my_s - 1 * _zs, 2 * _zs, 2 * _zs, false);
        draw_set_color(make_color_rgb(200, 165, 105));
        draw_ellipse(_mx_s + 8 * _zs, _my_s - 4 * _zs, _mx_s + 14 * _zs, _my_s + 4 * _zs, true);
        draw_set_color(c_white);
    }

    if (miley_dlg_show) {
        var _msp_col  = miley_dlg_col;
        var _mspeaker = "";
        var _mline1   = "";
        var _mline2   = "";
        var _mbtn_lbl = "Далее";
        switch (miley_dlg_step) {
            case 1:
                _mspeaker = "Майли:";
                _mline1   = "Добрый день! А где бабушка?";
                _mline2   = "Я пришла за любимым ароматным кофе =)";
                break;
            case 2:
                _mspeaker = "Макс:";
                _msp_col  = make_color_rgb(255, 210, 100);
                _mline1   = "Конечно, сейчас сварю для вас кофе!";
                break;
            case 3:
                _mspeaker = "Майли:";
                _mline1   = "Это очень вкусно! Спасибо большое!";
                break;
            case 4:
                _mspeaker = "Майли:";
                _mline1   = "Обязательно приду завтра за кофе! =)";
                _mbtn_lbl = "Пока!";
                break;
        }
        // Стандартное окно (scr_dialog_draw_bg); текст правее портрета/кружки слева
        dialog_draw_simple(_mspeaker, [_mline1, _mline2], _mbtn_lbl, -1, 0, 100);
        var _mwx = win_x, _mwy = win_y, _mwh = win_h;

        // Слева: портрет Майли в её репликах (говорит — улыбка <-> смех), в репликах Макс — иконка кружки кофе
        var _mcx = _mwx + 52;
        var _mcy = _mwy + _mwh / 2 + 4;
        if (_mspeaker == "Майли:") {
            draw_set_color(make_color_rgb(60, 38, 20));
            draw_roundrect_ext(_mcx - 34, _mcy - 34, _mcx + 34, _mcy + 34, 10, 10, false);
            draw_sprite(spr_miley_portrait_anim, ((current_time div 250) mod 2 == 0) ? 0 : 1, _mcx - 28, _mcy - 28);
        } else {
        draw_set_color(make_color_rgb(220, 200, 165));
        draw_ellipse(_mcx-24, _mcy+16, _mcx+24, _mcy+22, false);
        draw_set_color(make_color_rgb(240, 228, 208));
        draw_roundrect_ext(_mcx-18, _mcy-16, _mcx+18, _mcy+16, 4, 4, false);
        draw_set_color(make_color_rgb(200, 165, 105));
        draw_ellipse(_mcx+14, _mcy-8, _mcx+28, _mcy+8, true);
        draw_set_color(make_color_rgb(240, 228, 208));
        draw_ellipse(_mcx+16, _mcy-5, _mcx+25, _mcy+5, true);
        draw_set_color(make_color_rgb(90, 52, 18));
        draw_rectangle(_mcx-16, _mcy-13, _mcx+16, _mcy-7, false);
        draw_set_color(make_color_rgb(60, 35, 10));
        draw_ellipse(_mcx-16, _mcy-15, _mcx+16, _mcy-9, false);
        draw_set_color(make_color_rgb(200, 200, 215));
        draw_set_alpha(0.35);
        draw_circle(_mcx-5, _mcy-22, 3, false);
        draw_circle(_mcx+5, _mcy-26, 2, false);
        draw_set_alpha(1);
        }

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
        draw_set_alpha(1);
    }
}

// --- Сообщение "Засыпаем..." ---
if (is_sleeping && sleep_fade > 0.3) {
    draw_set_font(fnt_ui);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_set_alpha(min(1, (sleep_fade - 0.3) * 2));
    text_draw(_gui_w/2, _gui_h/2, "Zzz...");
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// --- ПРЕДУПРЕЖДЕНИЕ: тестовый режим активен ---
// TEST_DAY в Create_0 стоит не на 1 — билд пропускает часть сюжета.
// Баннер держит это на виду, чтобы такое не ушло в релиз незамеченным.
if (variable_instance_exists(id, "test_day_value") && test_day_value != 1) {
    // Заметная плашка: "ТЕСТ: ДЕНЬ N" — обычная игра начинается при TEST_DAY = 1 (obj_day_controller / Create)
    var _tb_text = "ТЕСТ: ДЕНЬ " + string(test_day_value);
    draw_set_font(fnt_dialog_ru_bold);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    var _tb_w = string_width(_tb_text) + 20;
    var _tb_h = string_height(_tb_text) + 10;
    var _tb_x = (display_get_gui_width() - _tb_w) / 2;   // сверху по центру — не перекрывает HUD
    draw_set_alpha(0.85);
    draw_set_color(make_color_rgb(150, 20, 20));
    draw_rectangle(_tb_x, 8, _tb_x + _tb_w, 8 + _tb_h, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_rectangle(_tb_x, 8, _tb_x + _tb_w, 8 + _tb_h, true);
    text_draw(_tb_x + 10, 13, _tb_text);
    draw_set_color(c_white);
}

// --- ЭКРАН ОТЛАДКИ КВЕСТОВЫХ ФЛАГОВ (F1) ---
// Показывает все ключевые глобальные флаги сюжета разом, чтобы сразу
// было видно, какой из них не выставился и где цепочка квеста остановилась.
if (variable_instance_exists(id, "show_debug_flags") && show_debug_flags) {
    var _flag_names = [
        "meggi_intro_done", "tutorial_farm_step",
        "has_diary", "diary_has_new", "diary_was_read",
        "bakery_check_started", "bakery_check_done",
        "coffee_letter_read", "coffee_made",
        "fruit_quest_started", "fruit_quest_pending", "fruit_quest_done",
        "secret_quest_started",
        "pudding_quest", "pudding_ready", "pudding_on_porch",
        "frog_night_pending", "frog_night_done", "frog_morning_dialog",
        "magic_map_placed", "magic_map_taken",
        "forest_found", "forest_glade_found", "frog_talk_done", "map_hotkey_hint_shown",
        "kitten_arrived", "maggie_day2_started",
        "ivan_quest_started", "ivan_quest_done",
        "letters_read"
    ];

    var _px = 8; var _py = 30;
    var _row_h = 16;
    var _panel_w = 300;
    var _panel_h = 20 + array_length(_flag_names) * _row_h;

    draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(_px, _py, _px + _panel_w, _py + _panel_h, false);
    draw_set_alpha(1);

    draw_set_font(fnt_ui);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_yellow);
    text_draw(_px + 6, _py + 4, "F1: день " + string(day_index) + " " + day_get_time_string());

    for (var _i = 0; _i < array_length(_flag_names); _i++) {
        var _name = _flag_names[_i];
        var _val_text;
        if (!variable_global_exists(_name)) {
            _val_text = "-- (не создан)";
            draw_set_color(c_gray);
        } else {
            var _val = variable_global_get(_name);
            if (is_array(_val)) {
                _val_text = "[" + string(array_length(_val)) + "] " + string(_val);
                draw_set_color(c_white);
            } else if (is_bool(_val)) {
                _val_text = string(_val);
                draw_set_color(_val ? c_lime : c_red);
            } else {
                _val_text = string(_val);
                draw_set_color(c_white);
            }
        }
        text_draw(_px + 6, _py + 20 + _i * _row_h, _name + " = " + _val_text);
    }
    draw_set_color(c_white);
}
