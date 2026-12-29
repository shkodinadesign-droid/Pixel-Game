// ===== ДОМ МАКС (DRAW END): вечером светятся лампы и печка (слой автора, обычное смешивание) =====
var _dk = instance_exists(obj_day_controller) ? obj_day_controller.darkness : 0;
if (_dk <= 0.01) exit;
draw_sprite_ext(spr_mh_lights, (t div max(1, round(game_get_speed(gamespeed_fps) / 4))) mod 8, 240, 0, 1, 1, 0, c_white, min(1, _dk / 0.4));
