/// STEP: Title logic

t += 1;

switch (state) {

    case TitleState.FadeIn:
        fade_alpha = max(0, fade_alpha - fade_in_speed);

        if (fade_alpha <= 0) {
            fade_alpha = 0;

            if (!played_jingle && snd_title_idx != -1) {
                audio_play_sound(snd_title_idx, 1, false);
                played_jingle = true;
            }

            state = TitleState.Wait;
        }
    break;

    case TitleState.Wait:
        // b105: выбор кнопки — стрелки / W S, наведение мыши; нажатие — Enter, пробел, клик по кнопке
        var _n = array_length(buttons);
        if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")))   sel = (sel + _n - 1) mod _n;
        if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) sel = (sel + 1) mod _n;

        var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
        var _over = -1;
        for (var i = 0; i < array_length(btn_rects); i++) {
            var _r = btn_rects[i];
            if (point_in_rectangle(_mx, _my, _r[0], _r[1], _r[2], _r[3])) _over = i;
        }
        if (_over != -1 && (window_mouse_get_delta_x() != 0 || window_mouse_get_delta_y() != 0)) sel = _over;

        var _press = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
        if (mouse_check_button_pressed(mb_left) && _over != -1) { sel = _over; _press = true; }

        if (_press) {
            choice = sel;
            state = TitleState.FadeOut;
        }
    break;

    case TitleState.FadeOut:
        fade_alpha = min(1, fade_alpha + fade_out_speed);

        if (fade_alpha >= 1) {
            if (choice == 1) { game_end(); exit; }

            room_goto(rm_farm);   // ← ПЕРЕХОД В ФЕРМУ
            instance_destroy();
            exit;
        }
    break;
}
