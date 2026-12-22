if (variable_global_exists("side_view") && global.side_view) exit;   // в пещере рисуется obj_max_side
// после попадания врага мигает, пока неуязвима (scr_battle max_hurt)
image_alpha = (variable_instance_exists(id, "hurt_if") && hurt_if > 0 && (hurt_if div 5) mod 2 == 0) ? 0.45 : 1;
if (variable_instance_exists(id, "max_flip") && max_flip < 0)
    draw_sprite_ext(sprite_index, image_index, x + 32, y, -1, 1, 0, c_white, image_alpha);   // зеркально (origin 16 в кадре 64)
else draw_self();
image_alpha = 1;
max_combat_draw();   // след удара (scr_battle)
