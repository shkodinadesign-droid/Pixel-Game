// ===== ЯМКА ПРЕДЛЕСЬЯ — МАЛЕНЬКАЯ ПЕЩЕРА (CREATE), b97 =====
// Вид сбоку, один экран. Макс падает из отверстия в потолке (X 128..192), там же лестница наверх.
// Уступы и глыбы, сталактиты и кристаллы как в старой пещере; в каждой ямке 3 камня (рубины, янтарь) —
// подобранные снова появляются на следующий день (global.pit_gems: ключ -> день).
side_room_begin();
FLOOR_Y = 470; HOLE_X1 = 128; HOLE_X2 = 192; LADDER_X = 150;
side_solid(0, 0, HOLE_X1, 90, "stone");
side_solid(HOLE_X2, 0, 960, 90, "stone");
side_solid(0, 90, 24, FLOOR_Y, "stone");              // стены
side_solid(936, 90, 960, FLOOR_Y, "stone");
side_solid(0, FLOOR_Y, 960, 540, "floor");
side_solid(300, 390, 420, 402, "ledge", true);
side_solid(520, 425, 580, FLOOR_Y, "rock");
side_solid(640, 350, 780, 362, "ledge", true);
side_solid(830, 432, 872, FLOOR_Y, "rock");

pit = (variable_global_exists("pit_id")) ? global.pit_id : "A";
if (!variable_global_exists("pit_gems")) global.pit_gems = {};
var _lay = (pit == "B") ? [["amber", 710, 350], ["ruby", 550, 425], ["ruby", 905, 470]]
                        : [["ruby", 710, 350], ["amber", 360, 390], ["amber", 905, 470]];
gems = [];
for (var i = 0; i < array_length(_lay); i++) {
    var _k = pit + "_" + string(i);
    var _got = variable_struct_exists(global.pit_gems, _k) && global.pit_gems[$ _k] == battle_day();
    array_push(gems, { kind: _lay[i][0], x: _lay[i][1], y: _lay[i][2], key: _k, got: _got, ph: random(6.28) });
}
pick_txt = ""; pick_t = 0; pick_x = 0; pick_y = 0;

global.side_spawn = "";
max_side = instance_create_depth(LADDER_X + 4, -60, -100, obj_max_side);   // падает сверху
climb = false; leaving = false; ladder_near = false;
unlock_wait = 3; first = !variable_global_exists("pit_seen"); intro_t = 50;
light_surf = -1; flick = 0;
cave_backdrop_init();
deco = [];
var _bg = make_color_rgb(150, 140, 160);
cave_deco_add(spr_cave_deco_root_a, 230, 90);
cave_deco_add(spr_cave_deco_stal_b, 300, 90);
cave_deco_add(spr_cave_deco_stal_a, 470, 90);
cave_deco_add(spr_cave_deco_moss, 590, 90);
cave_deco_add(spr_cave_deco_stal_c, 820, 90);
cave_deco_add(spr_cave_deco_root_b, 900, 90, -1);
cave_deco_add(spr_cave_deco_mush_b, 70, FLOOR_Y);
cave_deco_add(spr_cave_deco_flower, 260, FLOOR_Y);
cave_deco_add(spr_cave_deco_crystal_small, 450, FLOOR_Y, 1, c_white, make_color_rgb(50, 20, 70));
cave_deco_add(spr_cave_deco_stalag_small, 620, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_shell, 690, FLOOR_Y);
cave_deco_add(spr_cave_deco_stalag_big, 790, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_crystal_mid, 930, FLOOR_Y, -1, c_white, make_color_rgb(60, 25, 80));
cave_fx_init();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.4, 1200);
depth = 290;
