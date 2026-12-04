// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ПЛОЩАДКА С НАСТИЛОМ (CREATE) — rm_trial3_tish, вид сбоку =====
// Слева — продолжение коридора (Макс и Тиш идут вместе, разговор о героях). Дальше расширение: старый
// деревянный настил над расщелиной (короткий путь Тиша) и безопасная тропа вдоль стены — каменные уступы
// и полка над расщелиной. Справа — выход к залу хранителя.
// Сцены — сценарные анимации (фазы scene), без новой физики: кража фонаря -> настил ломается -> Тиш висит
// на корне -> выбор («помогу» / «ухожу») -> спасение (верёвка, ящик, столб, вытянуть) или уход.
// Состояние — только global.trial3 (scr_trial3). Здесь — временное: фазы сцены, положение фонаря, анимации.
side_room_begin();
T3 = global.trial3;
global.lantern_away = false;
FLOOR_Y  = 470;
CH_X1 = 1560; CH_X2 = 1760;        // расщелина
PILLAR_X = 1350;                   // каменный столб — привязать верёвку
BOX_X0 = 1420; BOX_X1 = 1530;      // ящик: начальная точка -> у края (один сдвиг)
ROPE_X = 1480;                     // верёвка лежит у настила
LAMP_X = 1500;                     // куда падает фонарь (целый пол)
HANG_X = 1594; HANG_Y = 512;       // Тиш висит на корне (низ спрайта)
SIT_X  = 1462;                     // спасённый Тиш сидит у ящика, на целом полу
WAIT_X = 1290;                     // Тиш ждёт перед настилом
EXIT_X = 2480;                     // дальше — зал хранителя

// --- поверхности ---
side_solid(0, 0, 1300, 120, "stone");
side_solid(1300, 0, 2592, 70, "stone");
side_solid(0, FLOOR_Y, CH_X1, 540, "floor");
side_solid(CH_X2, FLOOR_Y, 2592, 540, "floor");
// края расщелины — обычная граница движения: случайно не упасть, не перепрыгнуть
side_solid(CH_X1 - 6, 360, CH_X1, FLOOR_Y, "hidden");
side_solid(CH_X2, 360, CH_X2 + 6, FLOOR_Y, "hidden");
// безопасная тропа вдоль стены: уступы вверх, каменная полка над расщелиной, уступ вниз
side_solid(1380, 422, 1440, 434, "ledge", true);
side_solid(1440, 376, 1500, 388, "ledge", true);
side_solid(1500, 330, 1830, 342, "ledge", true);
side_solid(1830, 400, 1890, 412, "ledge", true);

// --- Макс: из коридора (слева) или вернулась из зала хранителя (справа) ---
var _from_right = (global.side_spawn == "right");
global.side_spawn = "";
max_side = instance_create_depth(_from_right ? 2550 : 40, FLOOR_Y - SIDE_BH, -100, obj_max_side);
if (_from_right) max_side.facing = -1;

// --- Тиш и фонарь — по сохранённому состоянию ---
tish_x = max_side.x + 60; tish_fy = FLOOR_Y; tish_face = 1; tish_run = false; tish_anim = 0;
tish_frame = 0;
if (!T3.theft_done) { scene = "follow"; }                      // кража ещё впереди: идут вместе
else if (T3.tish_outcome == "pending") { scene = "free"; tish_x = HANG_X; tish_fy = HANG_Y; }
else { scene = "free"; tish_x = SIT_X; tish_fy = FLOOR_Y; tish_face = -1; }
scene_t   = 0;
lamp_mode = "max";                 // max, tish, fly, ground — один фонарь и один источник света
lamp_x = 0; lamp_y = 0; lamp_x0 = 0; lamp_y0 = 0;
crack  = 0;                        // 0 целый настил, 1 трещит, 2 сломан
if (T3.theft_done) crack = 2;
planks = [];                       // обломки досок (падают в расщелину)
box_x  = (trial3_rescue_n() >= 2) ? BOX_X1 : BOX_X0;
rope_drop = (trial3_rescue_n() >= 3) ? 1 : 0;   // 0..1 — конец верёвки опускается к Тишу
pull_k = 0;                        // 0..1 — Тиш поднимается
choice = undefined;                // окно выбора { sel, delay, at_exit }
float_t = 0; float_txt = "";
say_cd = 0;                        // короткие подсказки по месту — не чаще раза в секунду
hint_txt = ""; hint_x = 0;
unlock_wait = 3;
leaving    = false;
light_surf = -1;
flick      = 0;

/// короткая реплика Макс (без остановки сцены)
say = function(_lines) { dialog_seq_start([forest_page("max", _lines)], ""); };
/// открыть выбор у расщелины или у выхода. Ввод — со следующего нажатия (delay), Esc закрывает без решения
open_choice = function(_at_exit) {
    choice = { sel: 0, delay: 14, at_exit: _at_exit };
    global.control_locked = true;
};
close_choice = function() { choice = undefined; global.control_locked = false; };
diary_ping = function() { global.diary_has_new = true; global.diary_was_read = false; };

cave_backdrop_init();
deco = [];
var _bg = make_color_rgb(150, 140, 160);
cave_deco_add(spr_cave_deco_moss, 160, 120);
cave_deco_add(spr_cave_deco_root_a, 420, 120);
cave_deco_add(spr_cave_deco_mush_a, 300, FLOOR_Y);
cave_deco_add(spr_cave_deco_stal_b, 700, 120);
cave_deco_add(spr_cave_deco_flower, 820, FLOOR_Y);
cave_deco_add(spr_cave_deco_moss, 980, 120, -1);
cave_deco_add(spr_cave_deco_mush_c, 1100, FLOOR_Y);
cave_deco_add(spr_cave_deco_stal_c, 1240, 120);
cave_deco_add(spr_cave_deco_pillar, PILLAR_X, FLOOR_Y);          // прочный каменный столб
cave_deco_add(spr_cave_deco_root_b, 1660, 70);
cave_deco_add(spr_cave_deco_moss, 1960, 70);
cave_deco_add(spr_cave_deco_crystal_mid, 2080, FLOOR_Y, 1, c_white, make_color_rgb(60, 25, 80));
cave_deco_add(spr_cave_deco_stal_a, 2260, 70);
cave_deco_add(spr_cave_deco_shell, 2340, FLOOR_Y);
cave_deco_add(spr_cave_deco_arch, 2540, FLOOR_Y, 1, _bg);         // проход к залу хранителя
cave_fx_init();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.5, 1500);
depth = 290;
