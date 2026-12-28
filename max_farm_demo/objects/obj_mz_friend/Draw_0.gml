draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_white, image_alpha * fade_in);
if (near && leave_t < 0 && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint(forest_voice_on() ? "[E] Поговорить" : "[E] Послушать", x, y - 20, true);
