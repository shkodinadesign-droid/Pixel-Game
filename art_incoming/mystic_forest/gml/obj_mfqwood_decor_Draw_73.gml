// Draw End в координатах мира. Порядок вызовов важен.
if (room != rm_mystic_forest) exit;
var _cam = view_camera[0];
var _l = 0, _t = 0, _r = room_width, _b = room_height;
if (_cam != -1) {
    _l = camera_get_view_x(_cam);
    _t = camera_get_view_y(_cam);
    _r = _l + camera_get_view_width(_cam);
    _b = _t + camera_get_view_height(_cam);
}
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_mfqwood_dusk_west, 0, 0, 0, 1, 1, 0, c_white, 1);
draw_sprite_ext(spr_mfqwood_dusk_east, 0, 1344, 0, 1, 1, 0, c_white, 1);
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_mfqwood_rays_west, 0, 0, 0, 1, 1, 0, c_white, 1);
draw_sprite_ext(spr_mfqwood_rays_east, 0, 1344, 0, 1, 1, 0, c_white, 1);
for (var _i = 0; _i < array_length(mfq_lights); ++_i) {
    var _g = mfq_lights[_i];
    var _cx = _g[0], _cy = _g[1], _a = _g[5];
    if (_g[7] == 1) {
        var _mx = instance_find(obj_max, 0);
        if (_mx == noone || !_mx.visible) continue;
        _cx = pix_x(_mx.x) + 16;
        _cy = pix_y(_mx.y) + 31;
        _a *= _mx.image_alpha;
    } else if (_g[7] == 2) {
        var _fg = instance_find(obj_frog_cookie, 0);
        if (_fg == noone || !_fg.visible) continue;
        _cx = round(_fg.x) + 2;
        _cy = round(_fg.y - _fg.z) - 13;
        _a *= _fg.image_alpha;
        if (_fg.state == "leave") _a *= max(0, 1 - _fg.t / 34);
    }
    if (_cx + _g[2] < _l || _cy + _g[3] < _t || _cx - _g[2] > _r || _cy - _g[3] > _b) continue;
    draw_sprite_ext(_g[6], 0, _cx, _cy, _g[2] / 128, _g[3] / 128, 0, _g[4], _a);
}
draw_sprite_ext(spr_mfqwood_glints_west, 0, 0, 0, 1, 1, 0, c_white, 1);
draw_sprite_ext(spr_mfqwood_glints_east, 0, 1344, 0, 1, 1, 0, c_white, 1);
gpu_set_blendmode(bm_normal);
draw_sprite_ext(spr_mfqwood_frame_west, 0, 0, 0, 1, 1, 0, c_white, 1);
draw_sprite_ext(spr_mfqwood_frame_east, 0, 1344, 0, 1, 1, 0, c_white, 1);
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_mfqwood_eyes_west, 0, 0, 0, 1, 1, 0, c_white, 1);
draw_sprite_ext(spr_mfqwood_eyes_east, 0, 1344, 0, 1, 1, 0, c_white, 1);
gpu_set_blendmode(bm_normal);
