// ===== ВТОРОЕ ИСПЫТАНИЕ «ЛЕДЯНЫЕ ПЯТНАШКИ» (CREATE) — rm_trial_2_ice, вид сверху =====
// Вход снизу (с верхней площадки арены стража). Поле 3x3 в полу, над ним на стене табличка-образец,
// справа в дальней стене серебряная дверь. Врагов, урона и таймера нет.
// Прогресс — ТОЛЬКО global.trial2 (scr_forest_episode): board, intro_seen, key_seen, frozen_hint_seen,
// solved, key_collected, door_open. Здесь — временное (курсор, анимация, режим ввода).
// Графика пока временная (tools/village/b41_trial2_placeholders.py), имена — по списку ассетов.
forest_episode_init();
T2 = global.trial2;

// --- время стоит, как в арене; прежнее состояние вернём при выходе ---
clock_prev = global.clock_paused;
global.clock_paused = true;

// --- раскладка комнаты (960x540) ---
FLOOR_X1 = 224; FLOOR_X2 = 736; FLOOR_Y1 = 176; FLOOR_Y2 = 500;
ENT_X1 = 448; ENT_X2 = 512;                       // проход вниз (назад в арену)
BX = 296; BY = 232;                               // поле 128x128 в полу
CX = BX + 16; CY = BY + 16;                       // внутренний квадрат 96x96, ячейки 32x32
HX = 304; HY = 48;                                // табличка-образец 112x112 на стене над полем
DOOR_X = 608; DOOR_Y = FLOOR_Y1;                  // дверь 64x96, origin — середина низа

/// невидимая стена (obj_forest_blocker — 32x32 * масштаб)
wall = function(_x1, _y1, _x2, _y2) {
    var _w = instance_create_depth(_x1, _y1, 0, obj_forest_blocker);
    _w.image_xscale = (_x2 - _x1) / 32; _w.image_yscale = (_y2 - _y1) / 32;
    return _w;
};
wall(0, 0, DOOR_X - 32, FLOOR_Y1);                 // дальняя стена слева от двери
wall(DOOR_X + 32, 0, 960, FLOOR_Y1);               // и справа
wall(DOOR_X - 32, 0, DOOR_X + 32, FLOOR_Y1 - 72);  // глубина проёма
door_block = T2.door_open ? noone : wall(DOOR_X - 32, FLOOR_Y1 - 72, DOOR_X + 32, FLOOR_Y1);   // закрытая дверь
wall(0, FLOOR_Y1, FLOOR_X1, 540);
wall(FLOOR_X2, FLOOR_Y1, 960, 540);
wall(FLOOR_X1, FLOOR_Y2, ENT_X1, 540);
wall(ENT_X2, FLOOR_Y2, FLOOR_X2, 540);

// --- режим и временное состояние ---
mode       = "walk";      // "walk" — Макс ходит; "puzzle" — стрелки двигают курсор по полю
owns_lock  = false;       // блокировку управления поставили мы (режим головоломки)
cur        = 7;           // курсор: нижняя середина — там плита 8, это допустимый ход
anim       = undefined;   // { id, from, to, t } — плита скользит (ввод не принимается)
ANIM_LEN   = 10;          // ~0.17 с при 60 fps
exit_pending  = false;    // Esc во время скольжения — выйти после него
confirm_reset = false;    // R — «Сбросить узор?»
bad_t      = 0;           // недопустимый ход — короткая дрожь рамки
pending_puzzle = false;   // после вступительных реплик сразу войти в режим
intro_t    = 20;          // первая реплика при входе — чуть позже, когда комната показалась
solve_t    = T2.solved ? 999 : -1;   // анимация решения: свечение линий -> раскол корки
door_t     = T2.door_open ? 999 : -1;
banner_t   = 0;
float_t    = 0; float_txt = "";
doorway_cd = 0;
flick      = 0;
parts      = [];          // искры, снежинки
light_surf = -1;
// замёрзший мох и иней по краям (позиции постоянные)
frost = [];
random_set_seed(2207);
for (var i = 0; i < 70; i++) {
    var _x = choose(irandom_range(FLOOR_X1 + 4, FLOOR_X1 + 40), irandom_range(FLOOR_X2 - 40, FLOOR_X2 - 4), irandom_range(FLOOR_X1, FLOOR_X2));
    var _y = (_x > FLOOR_X1 + 40 && _x < FLOOR_X2 - 40) ? choose(irandom_range(FLOOR_Y1 + 2, FLOOR_Y1 + 20), irandom_range(FLOOR_Y2 - 20, FLOOR_Y2 - 2)) : irandom_range(FLOOR_Y1, FLOOR_Y2);
    array_push(frost, { x: _x, y: _y, k: irandom(2) });
}
randomize();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.35, 1500);
depth = 250;              // над чёрным фоновым слоем комнаты (300), под Макс (-y)

// ---------- помощники ----------
cell_x = function(_i) { return CX + (_i mod 3) * 32; };
cell_y = function(_i) { return CY + (_i div 3) * 32; };
board_index_of = function(_v) { for (var i = 0; i < 9; i++) if (T2.board[i] == _v) return i; return -1; };
is_goal = function() { var _g = TRIAL2_GOAL; for (var i = 0; i < 9; i++) if (T2.board[i] != _g[i]) return false; return true; };
/// соседство по общей стороне (конец ряда и начало следующего — НЕ соседи)
adjacent = function(_a, _b) {
    var _ra = _a div 3, _ca = _a mod 3, _rb = _b div 3, _cb = _b mod 3;
    return (_ra == _rb && abs(_ca - _cb) == 1) || (_ca == _cb && abs(_ra - _rb) == 1);
};
max_feet = function() {
    if (!instance_exists(obj_max)) return [-999, -999];
    var _p = instance_find(obj_max, 0);
    return [(_p.bbox_left + _p.bbox_right) * 0.5, _p.bbox_bottom];
};
add_parts = function(_x, _y, _n, _col) {
    repeat (_n) array_push(parts, { x: _x, y: _y, vx: random_range(-1.2, 1.2), vy: random_range(-1.6, -0.2), life: irandom_range(20, 40), c: _col });
};
say = function(_lines) { dialog_seq_start([forest_page("max", _lines)], ""); };

/// ЕДИНЫЙ обработчик хода (клавиатура и мышь): только плита рядом с пустотой, ровно на одну ячейку
try_move = function(_cell) {
    if (!is_undefined(anim) || T2.solved) return false;
    if (_cell < 0 || _cell > 8) return false;
    var _e = board_index_of(0);
    if (T2.board[_cell] == 0 || !adjacent(_cell, _e)) {
        bad_t = 12;
        audio_play_sound(snd_ui_click, 0, false, 0.25, 0, 0.6);   // тихий «нельзя»
        return false;
    }
    var _id = T2.board[_cell];
    var _b = T2.board;                      // массив — сразу (источник правды), картинка догоняет
    _b[@ _e] = _id; _b[@ _cell] = 0;
    anim = { id: _id, from: _cell, to: _e, t: 0 };
    audio_play_sound(snd_stone_slide, 0, false, 0.35, 0, 1.6);    // скользящий лёд
    return true;
};
enter_puzzle = function() {
    mode = "puzzle"; confirm_reset = false; exit_pending = false;
    if (!global.control_locked) { owns_lock = true; global.control_locked = true; }
};
leave_puzzle = function() {
    mode = "walk"; confirm_reset = false; exit_pending = false;
    if (owns_lock) { owns_lock = false; global.control_locked = false; }
};
on_solved = function() {
    T2.solved = true;
    T2.board  = TRIAL2_GOAL;
    leave_puzzle();
    solve_t = 0;
    global.diary_has_new = true; global.diary_was_read = false;
};
