// ===== ТРЕТЬЕ ИСПЫТАНИЕ — КОРИДОР (CREATE) — rm_trial3_corridor, вид сбоку =====
// За серебряной дверью (rm_trial_2_ice) снова пещерный коридор, как в начале приключения: ~20 с ходьбы,
// два плавных поворота (ступенька вверх и вниз), два узких места, расширение в конце. У входа иней, дальше —
// влажный камень и мох. В расширении среди мха сидит Тиш: знакомство по [E] или окрик, если пройти мимо.
// После знакомства Тиш идёт рядом (tish_follow) — дальше, в rm_trial3_tish.
side_room_begin();
T3 = global.trial3;
global.lantern_away = false;
FLOOR_Y = 470;
TISH_X  = 3150;            // Тиш сидит в расширении — за последним поворотом
LINE_X  = 1300;            // необязательная реплика Макс

// --- поверхности: потолок (узкие места ниже), пол со ступенькой вверх (1100) и вниз (2300) ---
side_solid(0, 0, 600, 150, "stone");
side_solid(600, 0, 1100, 320, "stone");        // узко
side_solid(1100, 0, 1900, 140, "stone");
side_solid(1900, 0, 2300, 290, "stone");       // узко
side_solid(2300, 0, 2700, 170, "stone");
side_solid(2700, 0, 3584, 60, "stone");        // расширение
side_solid(0, FLOOR_Y, 1100, 540, "floor");
side_solid(1100, FLOOR_Y - 40, 2300, 540, "floor");
side_solid(2300, FLOOR_Y, 3584, 540, "floor");
side_solid(1560, 400, 1620, FLOOR_Y - 40, "rock");     // глыба — перепрыгнуть
side_solid(2880, 420, 2960, 432, "ledge", true);       // уступ в расширении

// --- Макс: из ледяного зала (слева) или вернулась с площадки (справа) ---
var _from_right = (global.side_spawn == "right");
global.side_spawn = "";
max_side = instance_create_depth(_from_right ? 3540 : 40, FLOOR_Y - SIDE_BH, -100, obj_max_side);
if (_from_right) max_side.facing = -1;

// --- Тиш: сидит среди мха; после знакомства идёт рядом (если кража ещё впереди) ---
tish_state = !T3.tish_intro_seen ? "sit" : ((T3.stage == "following") ? "follow" : "none");
tish_x    = (tish_state == "follow") ? (_from_right ? max_side.x - 40 : max_side.x + 50) : TISH_X;
tish_fy   = FLOOR_Y;
tish_face = -1;            // сидит лицом к Макс (она приходит слева)
tish_run  = false;
tish_anim = 0;
intro_phase = "";          // "talk" — идёт знакомство

unlock_wait = 3;           // переход блокирует управление — снимаем сами
leaving     = false;
light_surf  = -1;
flick       = 0;
cave_backdrop_init();
// --- убранство: у входа лёд (тот же декор, что в ледяном зале), дальше — мох, корни, грибы ---
deco = [];
var _bg = make_color_rgb(150, 140, 160);
cave_deco_add(spr_trial2_icicles_02, 110, 150);
cave_deco_add(spr_trial2_icicles_01, 250, 150);
cave_deco_add(spr_trial2_icicles_03, 420, 150);
cave_deco_add(spr_trial2_icicles_01, 700, 320);
cave_deco_add(spr_trial2_crystal_02, 180, FLOOR_Y);
cave_deco_add(spr_trial2_crystal_01, 470, FLOOR_Y);
cave_deco_add(spr_trial2_frozen_moss_01, 560, FLOOR_Y);
cave_deco_add(spr_cave_deco_stal_b, 880, 320);
cave_deco_add(spr_cave_deco_moss, 1020, 320);
cave_deco_add(spr_cave_deco_root_a, 1250, 140);
cave_deco_add(spr_cave_deco_mush_a, 1380, FLOOR_Y - 40);
cave_deco_add(spr_cave_deco_stal_c, 1700, 140);
cave_deco_add(spr_cave_deco_flower, 1820, FLOOR_Y - 40);
cave_deco_add(spr_cave_deco_moss, 2000, 290);
cave_deco_add(spr_cave_deco_root_b, 2200, 290, -1);
cave_deco_add(spr_cave_deco_shell, 2420, FLOOR_Y);
cave_deco_add(spr_cave_deco_stal_a, 2520, 170);
cave_deco_add(spr_cave_deco_crystal_mid, 2620, FLOOR_Y, 1, c_white, make_color_rgb(60, 25, 80));
cave_deco_add(spr_cave_deco_stalag_big, 2760, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_moss, 2900, 60);
cave_deco_add(spr_cave_deco_moss, 3080, 60, -1);
cave_deco_add(spr_cave_deco_root_a, 3260, 60);
cave_deco_add(spr_cave_deco_mush_b, 3060, FLOOR_Y);
cave_deco_add(spr_cave_deco_mush_c, 3240, FLOOR_Y);
cave_deco_add(spr_cave_deco_stal_b, 3450, 60);
cave_deco_add(spr_cave_deco_arch, 3540, FLOOR_Y, 1, _bg);      // проход дальше
// мох на полу вокруг Тиша (оливковые кочки, рисуются кодом)
moss = [];
random_set_seed(3301);
for (var i = 0; i < 26; i++) array_push(moss, { x: TISH_X + irandom_range(-150, 150), w: irandom_range(6, 16), h: irandom_range(3, 7), c: choose(make_color_rgb(78, 96, 52), make_color_rgb(98, 116, 60), make_color_rgb(64, 80, 46)) });
randomize();
cave_fx_init();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.5, 1500);
depth = 290;
