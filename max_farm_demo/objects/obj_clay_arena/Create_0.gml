// ===== ПЕРВОЕ ИСПЫТАНИЕ — ГЛИНЯНЫЙ СТРАЖ (CREATE) =====
// Вид сбоку, два экрана в высоту: внизу зал боя, над ним шахта к выходу на самом верху справа.
// Удары по стражу не нужны — победа, когда Макс поднимается на самый верх после трёх фаз:
//   1) катящийся шар: раскрутка -> катится -> удар о стену. 5 прокатов, всё быстрее; на 3-м и 5-м — отскок и сразу обратно.
//   2) каменный дождь: тень + струйка крошки -> камень. 3 волны. Ступеней не остаётся.
//   3) затопление: страж бьёт в пол — падают две глыбы-ступени; глина поднимается и идёт за Макс
//      по уступам зала и зигзагу шахты до самого верха. Выбралась в шахту — сброс уже оттуда.
// Попадание = короткий сброс ТЕКУЩЕЙ фазы (пройденные не повторяются, диалоги тоже). Время суток стоит.
side_room_begin();
// Комната в два экрана высотой (960x1080): внизу зал боя (фазы 1–2), над ним шахта до выхода (фаза 3).
// Камера (obj_camera) идёт за Макс; пока она в зале, видно только нижний экран.
OY = 540;                       // верх зала (низ шахты)
ARENA_TOP = OY + 24;            // нижняя кромка потолка зала
F = OY + 480;                   // пол
WALL_L = 32; WALL_R = 928;
SUMMIT = 108;                   // верхняя площадка у выхода
SHAFT_X = 760;                  // проём в потолке зала: SHAFT_X..WALL_R

// --- поверхности ---
side_solid(0, 0, 960, 24, "stone");                         // потолок шахты
side_solid(0, F, 960, F + 60, "floor");                     // пол — коричневая земля
side_solid(0, OY, SHAFT_X, ARENA_TOP, "stone");             // потолок зала = пол верхней части (проём справа)
side_solid(0, 24, WALL_L, OY, "stone");                     // левая стена шахты
side_solid(0, ARENA_TOP, WALL_L, OY + 400, "stone");        // левая стена зала (проём OY+400..F — вход)
side_solid(WALL_R, 24, 960, SUMMIT - 60, "stone");          // правая стена над выходом
side_solid(WALL_R, SUMMIT, 960, F, "stone");                // правая стена под выходом, до пола
// зал (низких уступов нет — от шара не спрятаться, только прыгать)
side_solid(400, OY + 360, 500, OY + 374, "ledge", true);    // M1 — путь наверх (с глыбы B1)
side_solid(560, OY + 288, 660, OY + 302, "ledge", true);    // M2
side_solid(700, OY + 216, 790, OY + 230, "ledge", true);    // M3
side_solid(820, OY + 144, WALL_R, OY + 158, "ledge", true); // M4
side_solid(SHAFT_X, OY + 72, 840, OY + 86, "ledge", true);  // S1 — в проёме; с него налево, на потолок зала
// шахта: зигзаг до самого верха (шаг 72 px вверх, 60 px вбок)
side_solid(560, 468, 680, 482, "ledge", true);              // U1
side_solid(400, 396, 500, 410, "ledge", true);              // U2
side_solid(240, 324, 340, 338, "ledge", true);              // U3
side_solid(80, 252, 180, 266, "ledge", true);               // U4
side_solid(240, 180, 340, 194, "ledge", true);              // U5
side_solid(400, SUMMIT, WALL_R, SUMMIT + 14, "ledge", true);// верхняя площадка, выход справа
exit_block = global.trial1_done ? noone : side_solid(WALL_R, SUMMIT - 60, 960, SUMMIT, "barrier");   // закрытый выход
slab       = noone;                                  // перегородка за спиной (опускается при входе)
slab_k     = 0;
stay_rocks = [];                                     // глыбы-ступени (появляются в фазе 3)
B1_X = 358; B2_X = 600; ROCK_W = 52; ROCK_H = 44;
if (global.trial1_done) {                            // после победы арена безопасна, ступени на месте
    array_push(stay_rocks, side_solid(B1_X - ROCK_W / 2, F - ROCK_H, B1_X + ROCK_W / 2, F, "rock"));
    array_push(stay_rocks, side_solid(B2_X - ROCK_W / 2, F - ROCK_H, B2_X + ROCK_W / 2, F, "rock"));
}

// --- убранство (рисунок автора) — по краям, не мешает читать опасности ---
deco = [];
cave_deco_add(spr_cave_deco_stal_b, 170, ARENA_TOP);
cave_deco_add(spr_cave_deco_root_a, 300, ARENA_TOP);
cave_deco_add(spr_cave_deco_stal_c, 470, ARENA_TOP);
cave_deco_add(spr_cave_deco_moss, 640, ARENA_TOP);
cave_deco_add(spr_cave_deco_mush_b, 70, F);
cave_deco_add(spr_cave_deco_skull, 250, F);
cave_deco_add(spr_cave_deco_crystal_big, 880, F, 1, c_white, make_color_rgb(70, 30, 90));
cave_deco_add(spr_cave_deco_mush_c, 820, F);
cave_deco_add(spr_cave_deco_stal_a, 150, 24);
cave_deco_add(spr_cave_deco_root_a, 520, 24);
cave_deco_add(spr_cave_deco_mush_b, 120, OY);
cave_deco_add(spr_cave_deco_moss, 300, OY);

// --- Макс: из прохода слева, в проёме ---
var _from_t2 = (global.side_spawn == "trial2");      // вернулась из ледяного зала — на верхнюю площадку у выхода
global.side_spawn = "";
max_side = _from_t2 ? instance_create_depth(WALL_R - SIDE_BW - 24, SUMMIT - SIDE_BH, -100, obj_max_side)
                    : instance_create_depth(8, F - SIDE_BH, -100, obj_max_side);
if (_from_t2) max_side.facing = -1;

// --- страж ---
gx = 480; gr = 44;               // центр по x, радиус (стоя — 44, шаром — 28)
g_ang = 0; g_eye = 0; g_arm = 0; g_arm_up = 0; g_mood = "angry";
g_shake = 0;

state = global.trial1_done ? "done" : "enter";
t = 0;
// фаза 1
roll_i = 0; sub = ""; dir = -1; bounced = false;
ROLL_SPD    = [4.6, 5.2, 5.8, 6.4, 7.0];        // быстрее с каждым прокатом — прыгать надо вовремя
SPIN_TIME   = [90, 80, 70, 60, 55];
STUN_TIME   = [110, 100, 90, 80, 120];
ROLL_BOUNCE = [false, false, true, false, true]; // отскок от стены и сразу обратно — второй прыжок без передышки
// фаза 2
wave_i = 0; rocks = []; wave_sched = []; wave_t = 0; wave_wait = 0;
// фаза 3
clay_y = F; clay_delay = 0;
CLAY_TOP = SUMMIT + 16; CLAY_SPD = 0.6;   // глина идёт за Макс: чем дальше та ушла вверх, тем быстрее (до +2)
clay_cp = false;                          // Макс поднялась из зала в шахту — сброс отсюда, а не с пола
cam_snapped = false;
// общие
hit_t = 0; inv_t = 0; retry_t = 0; banner_t = 0; shake = 0; parts = [];
if (!variable_global_exists("hearts_max") || global.hearts_max <= 0) { global.hearts_max = 3; }   // сироп лягушонка — 3 сердечка
global.hearts = global.hearts_max;
exit_warn_cd = 0;
unlock_wait = 3;
leaving = false;
light_surf = -1; flick = 0;
cave_backdrop_init();
cave_fx_init();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.45, 1500);
depth = 290;               // над чёрным фоновым слоем комнаты (300), под Макс

// ---------- помощники ----------
/// частицы земли/камня
add_parts = function(_x, _y, _n, _col, _spd) {
    repeat (_n) array_push(parts, { x: _x, y: _y, vx: random_range(-_spd, _spd), vy: random_range(-_spd * 1.4, -0.5), life: irandom_range(20, 40), c: _col });
};
max_cx = function() { return max_side.x + SIDE_BW * 0.5; };
/// попадание по Макс: минус сердечко и короткая неуязвимость; сердечки кончились — сброс текущей фазы.
/// _reset = true — сразу сброс (глина накрыла)
hurt = function(_reset = false) {
    if (hit_t > 0 || (inv_t > 0 && !_reset)) return;
    shake = 6;
    if (!_reset) {
        global.hearts = max(0, global.hearts - 1);
        inv_t = 80; max_side.hurt_t = 80;
        max_side.vsp = -4;                                   // лёгкий отскок
        audio_play_sound(snd_rock_land, 0, false);
    }
    if (_reset || global.hearts <= 0) {
        hit_t = 1;
        max_side.frozen = true;
        max_side.hurt_t = 60;
    }
};
place_max = function(_x) {
    max_side.x = _x; max_side.y = F - SIDE_BH; max_side.vsp = 0; max_side.hsp = 0;
};
/// --- фаза 1 ---
start_p1 = function() {
    state = "p1"; roll_i = 0; sub = "spin"; t = 0; dir = -1; bounced = false;
    gx = WALL_R - 28; gr = 28; g_eye = 0; g_arm = 0;
    audio_play_sound(snd_clay_rumble, 0, false);
};
/// --- фаза 2 ---
start_p2 = function() {
    state = "p2"; wave_i = 0; t = 0;
    gx = WALL_L + 42; gr = 40; g_eye = 1; g_arm = 1; g_mood = "angry";
    for (var i = 0; i < array_length(stay_rocks); i++) instance_destroy(stay_rocks[i]);
    stay_rocks = [];
    start_wave();
};
start_wave = function() {
    rocks = []; wave_sched = []; wave_t = -50; wave_wait = 0;   // сначала удар по земле (-50..0)
    var _w = wave_i;
    if (_w == 0) {           // отдельные камни — туда, где стоит Макс
        for (var i = 0; i < 4; i++) array_push(wave_sched, { at: i * 75, x: -1, warn: 60, stay: false });
    } else if (_w == 1) {    // друг за другом вдоль арены, слева направо
        for (var i = 0; i < 10; i++) { var _x = 120 + i * 80; array_push(wave_sched, { at: i * 14, x: _x, warn: 55, stay: false }); }
    } else {                 // почти одновременно, свободный промежуток виден заранее (486..654)
        var _xs = [150, 250, 358, 460, 680, 780, 870];
        for (var i = 0; i < array_length(_xs); i++) array_push(wave_sched, { at: i * 3, x: _xs[i], warn: 80, stay: false });
    }
};
/// камень с потолка зала: тень-предупреждение, падение; stay — остаётся глыбой-ступенью
add_rock = function(_x, _warn, _stay) {
    array_push(rocks, { x: _x, y: 0, vy: 0, st: "warn", t: 0, warn: _warn, stay: _stay, gy: side_ground_below(_x - ROCK_W / 2, _x + ROCK_W / 2, ARENA_TOP + 6, true) });
};
/// шаг всех камней; true — ещё есть живые
rocks_step = function() {
    var _m = max_side, _alive = false;
    for (var i = 0; i < array_length(rocks); i++) {
        var r = rocks[i];
        if (r.st == "gone") continue;
        _alive = true;
        r.t += 1;
        if (r.st == "warn") {
            if (r.t >= r.warn) { r.st = "fall"; r.y = ARENA_TOP - ROCK_H; r.vy = 2; }
        } else if (r.st == "fall") {
            r.vy = min(r.vy + 0.7, 15); r.y += r.vy;
            var _g = side_ground_below(r.x - ROCK_W / 2, r.x + ROCK_W / 2, ARENA_TOP + 6, true);
            if (r.x - ROCK_W / 2 + 4 < _m.x + SIDE_BW && r.x + ROCK_W / 2 - 4 > _m.x && r.y + 4 < _m.y + SIDE_BH && r.y + ROCK_H > _m.y + 6) hurt();
            if (r.y + ROCK_H >= _g) {
                r.y = _g - ROCK_H; shake = max(shake, 4);
                audio_play_sound(snd_rock_land, 0, false);
                add_parts(r.x, _g - 4, 8, make_color_rgb(120, 110, 120), 2.5);
                if (r.stay) {
                    array_push(stay_rocks, side_solid(r.x - ROCK_W / 2, r.y, r.x + ROCK_W / 2, r.y + ROCK_H, "rock"));
                    r.st = "gone";
                    if (side_box_hit(_m.x, _m.y)) _m.y = r.y - SIDE_BH;     // глыба легла на Макс — вытолкнуть наверх
                } else { r.st = "crumble"; r.t = 0; }
            }
        } else if (r.st == "crumble") {
            if (r.t >= 18) r.st = "gone";
        }
    }
    return _alive;
};
/// --- фаза 3: страж бьёт в пол — падают две глыбы-ступени, потом из трещин поднимается глина ---
start_p3 = function() {
    state = "p3"; clay_y = F; clay_delay = 150; t = 0; clay_cp = false;
    g_arm_up = 0;
    place_max(233);                 // подъём с пола — первая глыба рядом
    for (var i = 0; i < array_length(stay_rocks); i++) instance_destroy(stay_rocks[i]);
    stay_rocks = []; rocks = [];
    add_rock(B1_X, 60, true);
    add_rock(B2_X, 85, true);
};
/// сброс фазы 3: ступени сразу на месте; если Макс уже была в шахте — с потолка зала
reset_p3 = function() {
    rocks = [];
    if (array_length(stay_rocks) < 2) {
        for (var i = 0; i < array_length(stay_rocks); i++) instance_destroy(stay_rocks[i]);
        stay_rocks = [];
        array_push(stay_rocks, side_solid(B1_X - ROCK_W / 2, F - ROCK_H, B1_X + ROCK_W / 2, F, "rock"));
        array_push(stay_rocks, side_solid(B2_X - ROCK_W / 2, F - ROCK_H, B2_X + ROCK_W / 2, F, "rock"));
    }
    if (clay_cp) {
        place_max(700); max_side.y = OY - SIDE_BH;
        clay_y = OY + 90; clay_delay = 60;
    } else {
        place_max(233); clay_y = F; clay_delay = 60;
    }
};
/// --- победа: флаги, плашка, проходы открыты, арена безопасна ---
finish_win = function() {
    global.trial1_done    = true;
    global.diary_has_new  = true;
    global.diary_was_read = false;
    state = "done"; banner_t = 240; shake = 4;
    if (instance_exists(slab)) instance_destroy(slab);
    slab = noone; slab_k = 0;
    if (instance_exists(exit_block)) instance_destroy(exit_block);
    exit_block = noone;
    audio_play_sound(snd_stone_slide, 0, false);
};
