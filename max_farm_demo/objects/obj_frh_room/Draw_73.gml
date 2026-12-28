// ===== ДОМ ЛЕСНИКА (DRAW END): свет лампы и печки — слой автора, обычное смешивание =====
draw_sprite(spr_fr_lights, (t div max(1, round(game_get_speed(gamespeed_fps) / 4))) mod 8, 192, 62);
