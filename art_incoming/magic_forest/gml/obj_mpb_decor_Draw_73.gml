// Draw End, координаты мира. В первую очередь отсекаем фрагменты вне камеры.
if (room != rm_magic_path) exit;
var _cam = view_camera[0];
var _l = 0, _t = 0, _r = room_width, _b = room_height;
if (_cam != -1) {
    _l = camera_get_view_x(_cam);
    _t = camera_get_view_y(_cam);
    _r = _l + camera_get_view_width(_cam);
    _b = _t + camera_get_view_height(_cam);
}
var _mx = instance_find(obj_max, 0);
var _gb = instance_find(obj_gilbert, 0);
var _s1 = noone, _s2 = noone;
with (obj_enemy_shish) {
    if (visible && emerged && state != "dead") {
        if (home_x == 848 && home_y == 904) _s1 = id;
        if (home_x == 976 && home_y == 888) _s2 = id;
    }
}
gpu_set_blendmode(bm_normal);
if (_l < 1536 && _r > 0 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_dusk_nw, 0, 0, 0, 1, 1, 0, c_white, 1); // T013
if (_l < 3072 && _r > 1536 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_dusk_ne, 0, 1536, 0, 1, 1, 0, c_white, 1); // T014
if (_l < 1536 && _r > 0 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_dusk_sw, 0, 0, 1152, 1, 1, 0, c_white, 1); // T015
if (_l < 3072 && _r > 1536 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_dusk_se, 0, 1536, 1152, 1, 1, 0, c_white, 1); // T016
gpu_set_blendmode(bm_add);
if (_l < 1536 && _r > 0 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_rays_nw, 0, 0, 0, 1, 1, 0, c_white, 1); // T017
if (_l < 3072 && _r > 1536 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_rays_ne, 0, 1536, 0, 1, 1, 0, c_white, 1); // T018
if (_l < 1536 && _r > 0 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_rays_sw, 0, 0, 1152, 1, 1, 0, c_white, 1); // T019
if (_l < 3072 && _r > 1536 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_rays_se, 0, 1536, 1152, 1, 1, 0, c_white, 1); // T020
for (var _i = 0; _i < array_length(mpb_lights); ++_i) {
    var _g = mpb_lights[_i];
    var _cx = _g[0], _cy = _g[1], _a = _g[5];
    if (_g[7] == 1) {
        if (_mx == noone) continue;
        if (!_mx.visible) continue;
        _cx = pix_x(_mx.x) + _g[8];
        _cy = pix_y(_mx.y) + _g[9];
        _a *= _mx.image_alpha;
    } else if (_g[7] == 2) {
        if (_gb == noone) continue;
        if (!_gb.visible || _gb.state == "burst" || !puf_done()) continue;
        _cx = round(_gb.x) + _g[8];
        _cy = round(_gb.y - _gb.jz) + _g[9];
        _a *= _gb.image_alpha;
    } else if (_g[7] >= 3) {
        var _sh = (_g[7] == 3) ? _s1 : _s2;
        if (_sh == noone || !puf_done()) continue;
        _cx = round(_sh.x) + _g[8];
        _cy = round(_sh.y) + _g[9];
        _a *= _sh.image_alpha;
    }
    if (_cx + _g[2] < _l || _cx - _g[2] > _r || _cy + _g[3] < _t || _cy - _g[3] > _b) continue;
    draw_sprite_ext(_g[6], 0, _cx, _cy, _g[2] / 128, _g[3] / 128, 0, _g[4], _a);
}
if (_l < 1536 && _r > 0 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_glints_nw, 0, 0, 0, 1, 1, 0, c_white, 1); // T021
if (_l < 3072 && _r > 1536 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_glints_ne, 0, 1536, 0, 1, 1, 0, c_white, 1); // T022
if (_l < 1536 && _r > 0 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_glints_sw, 0, 0, 1152, 1, 1, 0, c_white, 1); // T023
if (_l < 3072 && _r > 1536 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_glints_se, 0, 1536, 1152, 1, 1, 0, c_white, 1); // T024
if (_l < 582 && _r > 518 && _t < 148 && _b > 20) draw_sprite_ext(spr_mpb_smoke, 0, 538, 134, 1, 1, 0, c_white, 1); // D006
gpu_set_blendmode(bm_normal);
if (_l < 1536 && _r > 0 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_frame_nw, 0, 0, 0, 1, 1, 0, c_white, 1); // T025
if (_l < 3072 && _r > 1536 && _t < 1152 && _b > 0) draw_sprite_ext(spr_mpb_frame_ne, 0, 1536, 0, 1, 1, 0, c_white, 1); // T026
if (_l < 1536 && _r > 0 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_frame_sw, 0, 0, 1152, 1, 1, 0, c_white, 1); // T027
if (_l < 3072 && _r > 1536 && _t < 2304 && _b > 1152) draw_sprite_ext(spr_mpb_frame_se, 0, 1536, 1152, 1, 1, 0, c_white, 1); // T028
gpu_set_blendmode(bm_add);
if (_l < 60 && _r > 28 && _t < 132 && _b > 108) draw_sprite_ext(spr_mpb_eyes, 0, 39, 119, 1, 1, 0, c_white, 1); // D007
if (_l < 54 && _r > 22 && _t < 632 && _b > 608) draw_sprite_ext(spr_mpb_eyes, 0, 33, 619, 1, 1, 0, c_white, 1); // D008
if (_l < 114 && _r > 82 && _t < 1485 && _b > 1461) draw_sprite_ext(spr_mpb_eyes, 0, 93, 1472, 1, 1, 0, c_white, 1); // D009
if (_l < 363 && _r > 331 && _t < 1809 && _b > 1785) draw_sprite_ext(spr_mpb_eyes, 0, 342, 1796, 1, 1, 0, c_white, 1); // D010
if (_l < 198 && _r > 166 && _t < 2232 && _b > 2208) draw_sprite_ext(spr_mpb_eyes, 0, 177, 2219, 1, 1, 0, c_white, 1); // D011
if (_l < 1130 && _r > 1098 && _t < 2187 && _b > 2163) draw_sprite_ext(spr_mpb_eyes, 0, 1109, 2174, 1, 1, 0, c_white, 1); // D012
if (_l < 1174 && _r > 1142 && _t < 1971 && _b > 1947) draw_sprite_ext(spr_mpb_eyes, 0, 1153, 1958, 1, 1, 0, c_white, 1); // D013
if (_l < 1911 && _r > 1879 && _t < 2219 && _b > 2195) draw_sprite_ext(spr_mpb_eyes, 0, 1890, 2206, 1, 1, 0, c_white, 1); // D014
if (_l < 2445 && _r > 2413 && _t < 2104 && _b > 2080) draw_sprite_ext(spr_mpb_eyes, 0, 2424, 2091, 1, 1, 0, c_white, 1); // D015
if (_l < 3034 && _r > 3002 && _t < 2198 && _b > 2174) draw_sprite_ext(spr_mpb_eyes, 0, 3013, 2185, 1, 1, 0, c_white, 1); // D016
if (_l < 3008 && _r > 2976 && _t < 1407 && _b > 1383) draw_sprite_ext(spr_mpb_eyes, 0, 2987, 1394, 1, 1, 0, c_white, 1); // D017
if (_l < 2923 && _r > 2891 && _t < 293 && _b > 269) draw_sprite_ext(spr_mpb_eyes, 0, 2902, 280, 1, 1, 0, c_white, 1); // D018
if (_l < 2642 && _r > 2610 && _t < 128 && _b > 104) draw_sprite_ext(spr_mpb_eyes, 0, 2621, 115, 1, 1, 0, c_white, 1); // D019
if (_l < 2334 && _r > 2302 && _t < 464 && _b > 440) draw_sprite_ext(spr_mpb_eyes, 0, 2313, 451, 1, 1, 0, c_white, 1); // D020
if (_l < 1691 && _r > 1659 && _t < 234 && _b > 210) draw_sprite_ext(spr_mpb_eyes, 0, 1670, 221, 1, 1, 0, c_white, 1); // D021
if (_l < 1003 && _r > 971 && _t < 380 && _b > 356) draw_sprite_ext(spr_mpb_eyes, 0, 982, 367, 1, 1, 0, c_white, 1); // D022
if (_l < 824 && _r > 792 && _t < 1127 && _b > 1103) draw_sprite_ext(spr_mpb_eyes, 0, 803, 1114, 1, 1, 0, c_white, 1); // D023
if (_l < 410 && _r > 378 && _t < 650 && _b > 626) draw_sprite_ext(spr_mpb_eyes, 0, 389, 637, 1, 1, 0, c_white, 1); // D024
if (_l < 1590 && _r > 1558 && _t < 1162 && _b > 1138) draw_sprite_ext(spr_mpb_eyes, 0, 1569, 1149, 1, 1, 0, c_white, 1); // D025
if (_l < 933 && _r > 901 && _t < 1072 && _b > 1048) draw_sprite_ext(spr_mpb_eyes, 0, 912, 1059, 1, 1, 0, c_white, 1); // D026
if (_l < 632 && _r > 600 && _t < 1748 && _b > 1724) draw_sprite_ext(spr_mpb_eyes, 0, 611, 1735, 1, 1, 0, c_white, 1); // D027
if (_l < 2376 && _r > 2344 && _t < 1292 && _b > 1268) draw_sprite_ext(spr_mpb_eyes, 0, 2355, 1279, 1, 1, 0, c_white, 1); // D028
if (_l < 2493 && _r > 2461 && _t < 1582 && _b > 1558) draw_sprite_ext(spr_mpb_eyes, 0, 2472, 1569, 1, 1, 0, c_white, 1); // D029
if (_l < 1675 && _r > 1643 && _t < 1697 && _b > 1673) draw_sprite_ext(spr_mpb_eyes, 0, 1654, 1684, 1, 1, 0, c_white, 1); // D030
if (_l < 2907 && _r > 2875 && _t < 1155 && _b > 1131) draw_sprite_ext(spr_mpb_eyes, 0, 2886, 1142, 1, 1, 0, c_white, 1); // D031
if (_l < 1286 && _r > 1254 && _t < 156 && _b > 132) draw_sprite_ext(spr_mpb_eyes, 0, 1265, 143, 1, 1, 0, c_white, 1); // D032
if (_l < 1888 && _r > 1856 && _t < 1090 && _b > 1066) draw_sprite_ext(spr_mpb_eyes, 0, 1867, 1077, 1, 1, 0, c_white, 1); // D033
gpu_set_blendmode(bm_normal);
