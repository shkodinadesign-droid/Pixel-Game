// Между землёй и персонажами. У лягушонка собственная тень.
if (room != rm_mystic_forest) exit;
var _mx = instance_find(obj_max, 0);
if (_mx != noone && _mx.visible && _mx.image_alpha > 0) {
    draw_sprite_ext(spr_mfqwood_foot_max, 0, pix_x(_mx.x) + 16, pix_y(_mx.y) + 46,
                    1, 1, 0, c_white, _mx.image_alpha);
}
with (obj_forest_hedgehog) {
    if (visible && image_alpha > 0) {
        draw_sprite_ext(spr_mfqwood_foot_hedgehog, 0, round(x), round(y) - 1, 1, 1, 0, c_white, image_alpha);
    }
}
