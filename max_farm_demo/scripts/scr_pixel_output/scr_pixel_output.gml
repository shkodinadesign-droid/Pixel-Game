// Чёткий вывод пиксель-арта (12-28).
// Игра рисуется на application_surface ровно 960x540 (1 пиксель спрайта = 1 пиксель поверхности),
// потом поверхность выводится в окно ЦЕЛЫМ множителем, одинаковым по X и Y (на Retina это 2x).
// Раньше размер поверхности брался из настроек комнат (1280x720 / 1366x768), а камера потом
// переставляла вывод на 960x540 — кадр масштабировался с дробным коэффициентом,
// и часть строк/столбцов пикселей пропадала, а соседние дублировались.
#macro PIX_W 960
#macro PIX_H 540
#macro PIX_DEBUG true    // ВРЕМЕННО: F8 — вкл/выкл исправление, F9 — заморозить Макс (стойка влево, кадр 1), F10 — снимок

function pixel_output_init() {
    if (!variable_global_exists("pix_fix")) global.pix_fix = true;   // чёткий вывод всегда (F8 в отладке — сравнить со старым)
    if (!variable_global_exists("pix_freeze")) global.pix_freeze = false;
    if (!variable_global_exists("pix_dump")) global.pix_dump = 0;
}

// Create и Room Start камеры
function pixel_output_setup() {
    pixel_output_init();
    if (!global.pix_fix) { application_surface_draw_enable(true); return; }
    view_enabled = true;
    view_set_visible(0, true);
    view_set_xport(0, 0); view_set_yport(0, 0);
    view_set_wport(0, PIX_W); view_set_hport(0, PIX_H);
    application_surface_draw_enable(false);   // сами выводим в Post Draw
    if (surface_get_width(application_surface) != PIX_W || surface_get_height(application_surface) != PIX_H)
        surface_resize(application_surface, PIX_W, PIX_H);
}

// Post Draw камеры: вывод поверхности в окно
function pixel_output_draw() {
    pixel_output_init();
    var _ww = window_get_width(), _wh = window_get_height();
    if (global.pix_fix) {
        if (surface_get_width(application_surface) != PIX_W || surface_get_height(application_surface) != PIX_H)
            surface_resize(application_surface, PIX_W, PIX_H);   // вступит со следующего кадра
        var _s = max(1, floor(min(_ww / PIX_W, _wh / PIX_H)));
        var _ox = floor((_ww - PIX_W * _s) / 2), _oy = floor((_wh - PIX_H * _s) / 2);
        var _f = gpu_get_texfilter(), _b = gpu_get_blendenable();
        gpu_set_texfilter(false);
        gpu_set_blendenable(false);
        draw_surface_ext(application_surface, _ox, _oy, _s, _s, 0, c_white, 1);
        gpu_set_blendenable(_b);
        gpu_set_texfilter(_f);
    }
    if (PIX_DEBUG && global.pix_dump > 0) pixel_debug_dump(_ww, _wh);
    if (PIX_DEBUG && room == rm_mystic_forest) {   // ВРЕМЕННО: почему не появляется лягушонок
        var _st = instance_exists(obj_frog_cookie) ? (obj_frog_cookie.state + " " + string(round(obj_frog_cookie.x)) + "," + string(round(obj_frog_cookie.y))) : "NONE";
        var _txt = "frog: " + _st + " | run=" + string(run_unlocked()) + " lock=" + string(global.control_locked)
            + " dlg=" + string(instance_exists(obj_ui_dialog_seq)) + " mf=" + string(instance_number(obj_mystic_forest))
            + " | surf " + string(surface_get_width(application_surface)) + "x" + string(surface_get_height(application_surface))
            + " win " + string(_ww) + "x" + string(_wh) + " fix=" + string(global.pix_fix);
        draw_set_font(-1); draw_set_halign(fa_left); draw_set_valign(fa_top);
        draw_set_color(c_black); draw_text(9, _wh - 21, _txt);
        draw_set_color(c_yellow); draw_text(8, _wh - 22, _txt);
        draw_set_color(c_white);
    }
}

// Координата отрисовки персонажа: целый пиксель (без дробного сэмплинга)
function pix_x(_v) { return (variable_global_exists("pix_fix") && global.pix_fix) ? round(_v) : _v; }
function pix_y(_v) { return (variable_global_exists("pix_fix") && global.pix_fix) ? round(_v) : _v; }

// ---- ВРЕМЕННАЯ проверка (PIX_DEBUG) ----
function pixel_debug_keys() {
    if (!PIX_DEBUG) return;
    pixel_output_init();
    if (keyboard_check_pressed(vk_f8)) { global.pix_fix = !global.pix_fix; pixel_output_setup(); }
    if (keyboard_check_pressed(vk_f9)) global.pix_freeze = !global.pix_freeze;
    if (keyboard_check_pressed(vk_f10)) global.pix_dump = 1;
}

function pixel_debug_dump(_ww, _wh) {
    global.pix_dump = 0;
    var _tag = global.pix_fix ? "after" : "before";
    var _dir = game_save_id;
    surface_save(application_surface, _dir + "pix_" + _tag + "_appsurf.png");
    screen_save(_dir + "pix_" + _tag + "_window.png");
    var _cam = view_camera[0];
    var _t = "fix=" + string(global.pix_fix) + " room=" + room_get_name(room)
        + "\nappsurf=" + string(surface_get_width(application_surface)) + "x" + string(surface_get_height(application_surface))
        + "\nview_enabled=" + string(view_enabled) + " cam=" + string(camera_get_view_width(_cam)) + "x" + string(camera_get_view_height(_cam))
        + " campos=" + string(camera_get_view_x(_cam)) + "," + string(camera_get_view_y(_cam))
        + "\nport=" + string(view_get_xport(0)) + "," + string(view_get_yport(0)) + " " + string(view_get_wport(0)) + "x" + string(view_get_hport(0))
        + "\nwindow=" + string(window_get_width()) + "x" + string(window_get_height()) + " (" + string(_ww) + "x" + string(_wh) + ")"
        + "\ndisplay=" + string(display_get_width()) + "x" + string(display_get_height())
        + " dpi=" + string(display_get_dpi_x()) + " fullscreen=" + string(window_get_fullscreen())
        + "\ngui=" + string(display_get_gui_width()) + "x" + string(display_get_gui_height())
        + "\ntexfilter=" + string(gpu_get_texfilter());
    if (instance_exists(obj_max)) _t += "\nmax=" + string(obj_max.x) + "," + string(obj_max.y)
        + " spr=" + sprite_get_name(obj_max.sprite_index) + " img=" + string(obj_max.image_index);
    var _fh = file_text_open_write(_dir + "pix_" + _tag + "_log.txt");
    file_text_write_string(_fh, _t); file_text_close(_fh);
    show_debug_message("PIXDUMP " + _dir + "\n" + _t);
}
