// ===== ХИЖИНА (DRAW END): пульсация света свечей и котла — слой автора spr_mz_lights =====
draw_sprite(spr_mz_lights, (t div max(1, round(game_get_speed(gamespeed_fps) / 5))) mod 8, 192, 62);
