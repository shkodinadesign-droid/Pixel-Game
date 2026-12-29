// ВСТАВКА в начало существующего Draw End. Штатный код ниже оставить без изменений.
// С новыми слоями сохраняем штатных подвижных светлячков и пропускаем второй сумрак.
if (room == rm_mystic_forest && instance_exists(obj_mfqwood_decor)) {
    var _mf_cam = view_camera[0];
    var _mf_x = camera_get_view_x(_mf_cam), _mf_y = camera_get_view_y(_mf_cam);
    var _mf_w = camera_get_view_width(_mf_cam), _mf_h = camera_get_view_height(_mf_cam);
    gpu_set_blendmode(bm_add);
    for (var i = 0; i < array_length(fireflies); i++) {
        var f = fireflies[i];
        if (f.x < _mf_x - 10 || f.x > _mf_x + _mf_w + 10 || f.y < _mf_y - 10 || f.y > _mf_y + _mf_h + 10) continue;
        var _tw = 0.5 + 0.5 * sin(f.ph / 22 + i);
        var _col = (f.c == 1) ? make_color_rgb(200, 150, 255) : make_color_rgb(210, 255, 140);
        draw_set_color(_col);
        draw_set_alpha(0.18 * _tw); draw_circle(f.x, f.y, 6, false);
        draw_set_alpha(0.9 * _tw);  draw_rectangle(floor(f.x), floor(f.y), floor(f.x) + 1, floor(f.y) + 1, false);
    }
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1); draw_set_color(c_white);
    
    exit;
}
