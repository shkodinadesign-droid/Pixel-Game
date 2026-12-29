// Только тень Макс на земле. У Гилберта уже есть тень в боевом Draw.
if (room != rm_magic_path) exit;
var _mx = instance_find(obj_max, 0);
if (_mx == noone) exit;
if (_mx.visible && _mx.image_alpha > 0) {
    draw_sprite_ext(spr_mpb_foot_max, 0, pix_x(_mx.x) + 16, pix_y(_mx.y) + 46, 1, 1, 0, c_white, _mx.image_alpha);
}
