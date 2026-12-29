// ===== ВТОРОЕ ИСПЫТАНИЕ «ЛЕДЯНЫЕ ПЯТНАШКИ» (CREATE) — rm_trial_2_ice, вид сверху =====
// Вход снизу (с верхней площадки арены стража). Поле 3x3 в полу, над ним на стене табличка-образец,
// справа в дальней стене серебряная дверь. Врагов, урона и таймера нет.
// Прогресс — ТОЛЬКО global.trial2 (scr_forest_episode): board, intro_seen, key_seen, frozen_hint_seen,
// solved, key_collected, door_open. Здесь — временное (курсор, анимация, режим ввода).
// Графика: tools/village/b42_trial2_final_art.py (вся финальная, art_incoming/trial2_ice_v1).
forest_episode_init();
T2 = global.trial2;

// --- время стоит, как в арене; прежнее состояние вернём при выходе ---
clock_prev = global.clock_paused;
global.clock_paused = true;

// --- раскладка комнаты (960x540) ---
FLOOR_X1 = 224; FLOOR_X2 = 736; FLOOR_Y1 = 176; FLOOR_Y2 = 496;   // кратно сетке тайлов 32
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
// --- тайлы пещеры (spr_trial2_ice_cave, 16 кадров по атласу 4x4) ---
// Двойная сетка: маска «пол/скала» — клетки 32x32 от (0,16), так что пол ровно 224..736 x 176..496.
// Тайл рисуется в каждой вершине маски (сдвиг -16) и выбирается по четвертям СЗ,СВ,ЮВ,ЮЗ:
// 1 — скала. Кромка стены приходится ровно на границу пола (и на невидимые стены).
is_floor_px = function(_x, _y) {
    return (_x >= FLOOR_X1 && _x < FLOOR_X2 && _y >= FLOOR_Y1 && _y < FLOOR_Y2)
        || (_x >= ENT_X1 && _x < ENT_X2 && _y >= FLOOR_Y2);
};
var _rock = function(_i, _j) { return !is_floor_px(_i * 32 + 16, 16 + _j * 32 + 16); };
// индекс = СЗ*8 + СВ*4 + ЮВ*2 + ЮЗ -> кадр атласа
var _map = [-1, 15, 14, 6, 13, -1, 5, 10, 12, 7, -1, 11, 4, 8, 9, 3];
cave_tiles = [];
for (var _j = 0; _j <= 17; _j++) for (var _i = 0; _i <= 30; _i++) {
    var _k = _rock(_i - 1, _j - 1) * 8 + _rock(_i, _j - 1) * 4 + _rock(_i, _j) * 2 + _rock(_i - 1, _j);
    var _f = _map[_k];
    if (_k == 0) { var _h = (_i * 7 + _j * 13 + _i * _j) mod 11; _f = (_h < 7) ? 0 : ((_h < 9) ? 1 : 2); }   // пол: A, иногда трещина или иней
    if (_f < 0) _f = 3;                                    // диагональных случаев в этой комнате нет
    array_push(cave_tiles, [_i * 32 - 16, _j * 32, _f]);
}
// декор: сосульки и висячий мох — на кромке дальней стены (origin сверху), кристаллы и мох — у стен и в углах.
// Не трогать: табличку (304..416), дверь (576..640), поле (296..424 x 232..360), проход вниз (448..512).
var _ty = FLOOR_Y1 + 2;
decor = [
    [spr_trial2_icicles_02, 252, _ty], [spr_trial2_icicles_01, 444, _ty], [spr_trial2_icicles_03, 520, _ty],
    [spr_trial2_frozen_moss_02, 668, _ty], [spr_trial2_icicles_02, 708, _ty],
    [spr_trial2_crystal_01, 240, 214], [spr_trial2_crystal_02, 718, 230],
    [spr_trial2_frozen_moss_01, 706, 330], [spr_trial2_frozen_moss_01, 254, 412],
    [spr_trial2_crystal_02, 244, 488], [spr_trial2_crystal_01, 420, 488], [spr_trial2_crystal_01, 716, 486],
];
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
    moves_n += 1; hint_t = 0;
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
// --- помощь игроку: счётчик ходов, подсказка [H] (ход из настоящего кратчайшего решения) ---
moves_n   = 0;            // сдвигов за этот заход в комнату
help_said = false;        // Макс уже предложила подсказку (после этого подсказка мигает сама)
puzzle_t  = 0;            // кадров в режиме головоломки — через минуту тоже помощь
hint_cell = -1;           // клетка, которую подсвечиваем
hint_t    = 0;
dlg_cd    = 0;            // пара кадров после закрытия реплики — то же нажатие E не двигает плиту
GP = [4, 0, 1, 2, 3, 5, 6, 7, 8];                 // где стоит плита v в собранном узоре (0 — центр)
manh = function(_b) {
    var _s = 0;
    for (var i = 0; i < 9; i++) { var _v = _b[i]; if (_v != 0) { var _g = GP[_v]; _s += abs((i mod 3) - (_g mod 3)) + abs((i div 3) - (_g div 3)); } }
    return _s;
};
ida_first = -1;
/// IDA* с манхэттенским расстоянием; возвращает -1 если нашли решение, иначе новый порог
ida_dfs = function(_b, _e, _g, _bound, _prev, _h) {
    var _f = _g + _h;
    if (_f > _bound) return _f;
    if (_h == 0) return -1;
    var _mn = 1000, _er = _e div 3, _ec = _e mod 3;
    for (var d = 0; d < 4; d++) {
        var _r = _er + ((d == 0) ? 1 : ((d == 1) ? -1 : 0)), _c = _ec + ((d == 2) ? 1 : ((d == 3) ? -1 : 0));
        if (_r < 0 || _r > 2 || _c < 0 || _c > 2) continue;
        var _n = _r * 3 + _c;
        if (_n == _prev) continue;
        var _v = _b[_n], _gv = GP[_v];
        var _dh = (abs(_ec - (_gv mod 3)) + abs(_er - (_gv div 3))) - (abs(_c - (_gv mod 3)) + abs(_r - (_gv div 3)));
        _b[@ _e] = _v; _b[@ _n] = 0;
        if (_g == 0) ida_first = _n;
        var _t = ida_dfs(_b, _n, _g + 1, _bound, _e, _h + _dh);
        _b[@ _n] = _v; _b[@ _e] = 0;
        if (_t == -1) return -1;
        if (_t < _mn) _mn = _t;
    }
    return _mn;
};
/// какую плиту сдвинуть следующей (индекс клетки) или -1
next_hint = function() {
    var _b = array_create(9, 0); array_copy(_b, 0, T2.board, 0, 9);
    var _h = manh(_b); if (_h == 0) return -1;
    var _e = 0; for (var i = 0; i < 9; i++) if (_b[i] == 0) _e = i;
    var _bound = _h;
    repeat (40) { var _t = ida_dfs(_b, _e, 0, _bound, -1, _h); if (_t == -1) return ida_first; _bound = _t; }
    return -1;
};
on_solved = function() {
    T2.solved = true;
    T2.board  = TRIAL2_GOAL;
    leave_puzzle();
    solve_t = 0;
    max_joy();                                                   // узор собран — Макс радуется
    global.diary_has_new = true; global.diary_was_read = false;
};
