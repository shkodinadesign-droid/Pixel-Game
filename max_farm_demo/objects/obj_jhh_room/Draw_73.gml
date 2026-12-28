// ===== ДОМ ДЖАСТИНА (DRAW END): мерцание света печи и лампы — слой автора, обычное смешивание =====
draw_sprite(spr_jh_light, (t div max(1, round(game_get_speed(gamespeed_fps) / 4))) mod 8, 192, 62);
