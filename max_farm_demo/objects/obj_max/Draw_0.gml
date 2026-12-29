if (variable_global_exists("side_view") && global.side_view) exit;   // в пещере рисуется obj_max_side
// после попадания врага мигает, пока неуязвима (scr_battle max_hurt)
image_alpha = (variable_instance_exists(id, "hurt_if") && hurt_if > 0 && (hurt_if div 5) mod 2 == 0) ? 0.45 : 1;
var _dx = pix_x(x), _dy = pix_y(y);   // целые пиксели — без пропуска строк при отрисовке (scr_pixel_output)
if (PIX_DEBUG && global.pix_freeze)   // ВРЕМЕННО: контрольный кадр для сравнения
    draw_sprite_ext(spr_max_idle_left, 1, round(x), round(y), 1, 1, 0, c_white, 1);
else {
    hh_draw_backpack(_dx, _dy, false);   // рюкзак лесника за спиной (сбоку) — scr_hedgehog_pet, b80
    if (variable_instance_exists(id, "max_flip") && max_flip < 0)
        draw_sprite_ext(sprite_index, image_index, _dx + 32, _dy, -1, 1, 0, c_white, image_alpha);   // зеркально (origin 16 в кадре 64)
    else draw_sprite_ext(sprite_index, image_index, _dx, _dy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    hh_draw_backpack(_dx, _dy, true);    // рюкзак со спины / лямки спереди, мордочка ежонка
}
image_alpha = 1;
max_combat_draw();   // след удара (scr_battle)
