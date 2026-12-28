#!/usr/bin/env python3
# Партия 71 (12-28): хижина Мазагора на большой тропе леса магии и первая способность Макс "Голос леса".
# ТЗ автора: art_incoming/mazagor/Mazagor_Claude_RU.md, графика — art_incoming/mazagor (Wizard, OldWizard).
#  - rm_magic_path: хижина над Т-развилкой справа от стрелки (608,284), подход 2 тайла (стены-блокеры вырезаны
#    в клетках x 18..19, y 9..10), кривой фонарь у поворота, пень с грибами у стены; ель и ягоды с места подвинуты.
#    Вход — obj_mzh_door по E (не в бою и не в погоне), выход — obj_mzh_exit, обратно перед дверью лицом вниз.
#  - rm_mazagor_hut: интерьер 18x13 тайлов по центру тёмного поля 960x540 (копия устройства дома лесника).
#    Колдун за котлом obj_mazagor: помешивает, пузырьки, пар, брызги, огонь; разговор, хлопок пузыря, варка.
#  - Логика (scr_mazagor): дары-данные, обмен трофеев (4 росных листа Шишей + 1 рубин Гилберта), журнал,
#    окно выбора obj_ui_choice, ежонок obj_mz_friend (ID hedgehog_hut_1) — в хижине / у фонаря / у дома Макс.
#  - Недостающая графика — временная, рисуется кодом: tools/characters/mazagor_art.py.
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b71_mazagor.py
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; ART = f'{ROOT}/art_incoming/mazagor'
NEW = 'rm_mazagor_hut'; SRC = 'rm_forester_house'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s):
    os.makedirs(os.path.dirname(os.path.join(P, p)), exist_ok=True)
    open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert not os.path.exists(f'{P}/rooms/{NEW}'), 'b71 уже применён'
FOLD = ('Mazagor', 'folders/Sprites/characters.yy')
FOLD = ('characters', 'folders/Sprites/characters.yy')
def png_rows(path): return art.rows(Image.open(path))
def strip(path, w):
    im = Image.open(path).convert('RGBA'); return [art.rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(im.width // w)]

# ---------- 1. спрайты ----------
W = f'{ART}/Wizard/sprites'; O = f'{ART}/OldWizard'
gm_anim.sprite(P, 'spr_mf_wizard_hut',     [png_rows(f'{W}/spr_mf_wizard_hut.png')],     (104, 191), (24, 160, 184, 191), 0, FOLD)
gm_anim.sprite(P, 'spr_mf_wizard_lantern', [png_rows(f'{W}/spr_mf_wizard_lantern.png')], (48, 95),   (36, 88, 58, 95), 0, FOLD)
gm_anim.sprite(P, 'spr_mf_wizard_stump',   [png_rows(f'{W}/spr_mf_wizard_stump.png')],   (32, 63),   (12, 50, 52, 63), 0, FOLD)
gm_anim.sprite(P, 'spr_mf_wizard_drying_rack', [png_rows(f'{W}/spr_mf_wizard_drying_rack.png')], (48, 95), (6, 86, 90, 95), 0, FOLD)
gm_anim.sprite(P, 'spr_mzh_cauldron', art.cauldron_split(f'{W}/spr_mf_wizard_cauldron.png'), (32, 63), (6, 40, 58, 63), 0, FOLD)
gm_anim.sprite(P, 'spr_wizard_face', [png_rows(f'{O}/spr_wizard_portrait.png')], (0, 0), (0, 0, 111, 111), 0, FOLD)
for d in ('down', 'up', 'left', 'right'):
    gm_anim.sprite(P, f'spr_wizard_idle_{d}', [png_rows(f'{O}/idle/spr_wizard_idle_{d}.png')], (24, 47), (17, 43, 30, 47), 0, FOLD)
    gm_anim.sprite(P, f'spr_wizard_walk_{d}', strip(f'{O}/walk/spr_wizard_walk_{d}_strip4.png', 48), (24, 47), (17, 43, 30, 47), 6.5, FOLD)
gm_anim.sprite(P, 'spr_mzh_room',   [art.room_bg()],   (0, 0),   (0, 0, 575, 415), 0, FOLD)
gm_anim.sprite(P, 'spr_mzh_candle', art.candle_frames(), (6, 23), (0, 0, 11, 23), 8, FOLD)
gm_anim.sprite(P, 'spr_mzh_books',  art.books_frames(),  (18, 43), (6, 36, 29, 43), 0, FOLD)
gm_anim.sprite(P, 'spr_mzh_table',  [art.table(0), art.table(1)], (36, 51), (4, 34, 67, 51), 0, FOLD)
gm_anim.sprite(P, 'spr_mzh_wiz_mask', art.mask_box(96, 80), (48, 79), (8, 0, 88, 79), 0, FOLD)

# ---------- 2. объекты: снаружи ----------
PROP = lambda name, spr, extra='': gm_res.obj(P, name, spr, 'obj_village_prop', {
    (0, 0, 'Create_0.gml'): f'// ===== {name} (b71, хижина Мазагора) =====\nevent_inherited();\nimage_speed = 0;\n{extra}'})
PROP('obj_mzh_hut', 'spr_mf_wizard_hut')
with open(f'{P}/objects/obj_mzh_hut/Draw_0.gml', 'w') as f: f.write(r'''// ===== ХИЖИНА МАЗАГОРА (DRAW): утоптанная дорожка из плоских камней к двери (2 тайла) и сам дом =====
draw_set_alpha(0.45); draw_set_color(make_color_rgb(64, 50, 68));
draw_ellipse(x - 27, y - 6, x + 31, y + 64, false); draw_set_alpha(1);
var _st = [[-9, 8], [10, 19], [-6, 32], [11, 45], [-1, 58]];
for (var i = 0; i < array_length(_st); i++) {
    var _sx = x + 1 + _st[i][0], _sy = y + _st[i][1];
    draw_set_color(make_color_rgb(40, 30, 44)); draw_ellipse(_sx - 8, _sy - 4, _sx + 8, _sy + 4, false);
    draw_set_color(make_color_rgb(108, 96, 112)); draw_ellipse(_sx - 7, _sy - 4, _sx + 7, _sy + 2, false);
    draw_set_color(make_color_rgb(140, 128, 146)); draw_rectangle(_sx - 3, _sy - 3, _sx + 1, _sy - 3, false);
}
draw_set_color(c_white);
draw_self();
''')
PROP('obj_mzh_lantern', 'spr_mf_wizard_lantern')
with open(f'{P}/objects/obj_mzh_lantern/Draw_0.gml', 'w') as f: f.write(r'''// ===== КРИВОЙ ФОНАРЬ У ХИЖИНЫ (DRAW): зелёный огонёк =====
draw_self();
var _fl = 0.8 + 0.2 * sin(current_time / 230);
gpu_set_blendmode(bm_add); draw_set_alpha(0.28 * _fl);
draw_circle_color(x + 11, y - 46, 30, make_color_rgb(80, 220, 120), c_black, false);
gpu_set_blendmode(bm_normal); draw_set_alpha(1);
''')
PROP('obj_mzh_stump', 'spr_mf_wizard_stump')
gm_res.obj(P, 'obj_mzh_door', None, None, {
    (0, 0, 'Create_0.gml'): r'''// ===== ДВЕРЬ ХИЖИНЫ МАЗАГОРА (CREATE) — rm_magic_path, дверь хижины ~ (609,284) =====
// Вход по E (одно нажатие; новое — только после отпускания). В бою и в погоне не пускает (mz_chase_active).
mz_init();
near = false;
e_armed = !keyboard_check(ord("E"));
depth = -20000;                       // подсказка поверх всего
''',
    (3, 0, 'Step_0.gml'): r'''// ===== ДВЕРЬ ХИЖИНЫ (STEP) =====
near = false;
if (!keyboard_check(ord("E"))) e_armed = true;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near = (_fx >= 584 && _fx <= 636 && _fy >= 284 && _fy <= 328);
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (!keyboard_check_pressed(ord("E")) || !e_armed) exit;
e_armed = false;
if (mz_chase_active()) { dialog_seq_start([forest_page("max", ["Сначала нужно оторваться от преследователей."], 2)], ""); exit; }
global.next_spawn_tag = undefined;
global.next_spawn_x   = MZ_HUT_SPAWN_X;
global.next_spawn_y   = MZ_HUT_SPAWN_Y;
global.spawn_facing   = "up";
global.control_locked = true;           // снимет obj_spawn_controller в хижине
with (obj_max) { direction_facing = "up"; sprite_index = spr_max_idle_up; image_index = 0; }
audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.6);
room_goto(rm_mazagor_hut);
''',
    (8, 0, 'Draw_0.gml'): r'''// ===== ДВЕРЬ ХИЖИНЫ (DRAW): подсказка =====
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
draw_hint(mz_chase_active() ? "Сначала нужно оторваться от преследователей" : "[E] Войти в хижину", 609, 240, true);
'''}, solid=False)

# ---------- 3. объекты: внутри ----------
gm_res.obj(P, 'obj_mzh_room', None, None, {
    (0, 0, 'Create_0.gml'): r'''// ===== ХИЖИНА МАЗАГОРА — КОМНАТА (CREATE) =====
// Пол, стены, полки со снадобьями и травы — один спрайт spr_mzh_room (временный, mazagor_art.py) в (192,62).
// Глубина 250 — над слоем Background (400), под всеми предметами. Draw End — тёплый свет свечей и отсвет котла.
depth = 250;
t = 0;
candles = [[205, 202], [205, 342], [757, 202], [757, 342]];
''',
    (3, 0, 'Step_0.gml'): 't++;\n',
    (8, 0, 'Draw_0.gml'): 'draw_sprite(spr_mzh_room, 0, 192, 62);\n',
    (8, 73, 'Draw_73.gml'): r'''// ===== ХИЖИНА (DRAW END): свет — свечи тёплые, котёл ядовито-зелёный =====
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(candles); i++) {
    var _c = candles[i], _fl = 0.85 + 0.15 * sin(t * 0.21 + i * 1.7);
    draw_set_alpha(0.20 * _fl);
    draw_circle_color(_c[0], _c[1] - 16, 54, make_color_rgb(255, 170, 70), c_black, false);
}
draw_set_alpha(0.26 + 0.05 * sin(t * 0.13));
draw_circle_color(500, 262, 78, make_color_rgb(100, 230, 70), c_black, false);
gpu_set_blendmode(bm_normal); draw_set_alpha(1);
'''}, solid=False)
gm_res.obj(P, 'obj_mzh_candle', 'spr_mzh_candle', None, {
    (0, 0, 'Create_0.gml'): '// ===== ПОДСВЕЧНИК НА СТЕНЕ ХИЖИНЫ (b71) =====\nimage_speed = random_range(0.8, 1.2);\nimage_index = irandom(2);\ndepth = -1000;\n'}, solid=False)
PROP('obj_mzh_books', 'spr_mzh_books')
PROP('obj_mzh_table', 'spr_mzh_table')
PROP('obj_mzh_rack', 'spr_mf_wizard_drying_rack')

gm_res.obj(P, 'obj_mazagor', None, 'obj_solid', {
    (0, 0, 'Create_0.gml'): r'''// ===== МАЗАГОР У КОТЛА (CREATE) — rm_mazagor_hut =====
// x,y — низ котла. Колдун стоит за котлом чуть левее (ноги wx,wy). Маска — котёл и место колдуна (spr_mzh_wiz_mask).
// Порядок рисования: колдун, задняя стенка с варевом, поверхность (разводы, круги, пузырьки), рука с ложкой,
// передний край, огонь, пар, брызги, искры. Частиц — не больше 4 пузырьков, 14 брызг, 16 искр.
mz_init();
mask_index = spr_mzh_wiz_mask;
depth = -y;
t = 0; talking = false; near_player = false;
cx = x; liq_y = y - 41;                     // поверхность варева
wx = x - 10; wy = y - 37;                   // ноги колдуна
bubbles = []; splashes = []; sparks = [];
pop_t = -1; brew_t = -1; fly_x = 0; fly_y = 0;
stir_n = max(1, round(game_get_speed(gamespeed_fps) * 1.7 / 8));   // 8 фаз помешивания за ~1,7 с
ang = 0;
pop_start  = function() { pop_t = 0;  global.control_locked = true; };
brew_start = function() { brew_t = 0; global.control_locked = true; };
splash = function(_x, _y, _n, _pow) {
    repeat (_n) if (array_length(splashes) < 14)
        array_push(splashes, { x: _x, y: _y, vx: random_range(-0.7, 0.7) * _pow, vy: random_range(-1.8, -1.0) * _pow, t: 0 });
};
''',
    (3, 0, 'Step_0.gml'): r'''// ===== МАЗАГОР (STEP) =====
t++;
var _dlg = instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice);
talking = _dlg;                                                  // в хижине любой разговор — с ним: не мешает
if (!talking && pop_t < 0 && brew_t < 0 && (t mod stir_n) == 0) ang = (ang + 45) mod 360;

// пузырьки на поверхности: надуваются, лопаются, 1-2 брызги
if (array_length(bubbles) < 4 && irandom(16) == 0)
    array_push(bubbles, { x: cx + irandom_range(-14, 14), y: liq_y + irandom_range(-2, 2), r: 0, life: irandom_range(40, 80), t: 0 });
for (var i = array_length(bubbles) - 1; i >= 0; i--) {
    var _b = bubbles[i]; _b.t++; _b.r = min(3, _b.t / _b.life * 3.4);
    if (_b.t >= _b.life) { splash(_b.x, _b.y - 1, irandom_range(1, 2), 1); array_delete(bubbles, i, 1); }
}
for (var i = array_length(splashes) - 1; i >= 0; i--) {
    var _s = splashes[i]; _s.x += _s.vx; _s.y += _s.vy; _s.vy += 0.12; _s.t++;
    if (_s.t > 26) array_delete(splashes, i, 1);
}
for (var i = array_length(sparks) - 1; i >= 0; i--) {
    var _s = sparks[i]; _s.x += _s.vx; _s.y += _s.vy; _s.vy += 0.04; _s.t++;
    if (_s.t > 34) array_delete(sparks, i, 1);
}

// первое знакомство: большой пузырь — Мазагор тычет ложкой — хлопок — продолжение разговора
if (pop_t >= 0) {
    pop_t++;
    if (pop_t == 52) { audio_play_sound(snd_ui_click, 0, false, 1, 0, 0.45); splash(cx + 2, liq_y - 8, 10, 1.6); }
    if (pop_t >= 80) { pop_t = -1; global.control_locked = false; dialog_seq_start(mz_intro_pages2(), "mz_intro_done"); }
}
// варка дара: котёл вспыхивает, пузырёк летит к Макс и рассыпается искрами
if (brew_t >= 0) {
    brew_t++;
    if (brew_t == 1) audio_play_sound(snd_ui_click, 0, false, 0.9, 0, 0.7);
    if (brew_t < 30 && (brew_t mod 6) == 0) splash(cx + irandom_range(-10, 10), liq_y, 2, 1.3);
    if (brew_t >= 40 && brew_t < 84 && instance_exists(obj_max)) {
        var _k = (brew_t - 40) / 44;
        fly_x = lerp(cx, max_fx(), _k); fly_y = lerp(liq_y - 6, max_fy() - 34, _k) - sin(_k * pi) * 46;
    }
    if (brew_t == 84 && instance_exists(obj_max)) {
        audio_play_sound(snd_ui_click, 0, false, 1, 0, 1.6);
        repeat (16) array_push(sparks, { x: max_fx(), y: max_fy() - 34, vx: random_range(-1.6, 1.6), vy: random_range(-1.8, 0.6), t: 0, c: choose(0, 1, 2) });
        max_joy();
    }
    if (brew_t >= 124) { brew_t = -1; global.control_locked = false; forest_on_dialog_finished("mz_after_brew"); }
}

near_player = false;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near_player = point_distance(cx, y + 14, _fx, _fy) < 76 || point_distance(wx, wy, _fx, _fy) < 64;   // спереди котла — до двух тайлов
if (global.control_locked || _dlg || pop_t >= 0 || brew_t >= 0) exit;
if (near_player && keyboard_check_pressed(ord("E"))) mz_talk();
''',
    (8, 0, 'Draw_0.gml'): r'''// ===== МАЗАГОР (DRAW) =====
// 1. колдун (за котлом); говорит — помешивание замирает, ложка в котле
draw_sprite(spr_wizard_idle_down, 0, wx, wy);
// 2. задняя стенка котла с варевом
draw_sprite(spr_mzh_cauldron, 0, x, y);
// 3. поверхность: лимонные разводы, круги, пузырьки
var _ca = talking ? 0.5 : 1;
for (var k = 0; k < 5; k++) {
    var _a = t * 3 + k * 72, _rr = 8 + (k mod 2) * 6;
    draw_set_alpha(0.85); draw_set_color(make_color_rgb(250, 250, 120));
    draw_rectangle(round(cx + lengthdir_x(_rr, _a)), round(liq_y + lengthdir_y(2.5, _a)), round(cx + lengthdir_x(_rr, _a)) + 1, round(liq_y + lengthdir_y(2.5, _a)), false);
}
var _rp = (t mod 50) / 50;
draw_set_alpha(0.6 * (1 - _rp)); draw_set_color(make_color_rgb(205, 245, 120));
draw_ellipse(cx - 3 - _rp * 15, liq_y - 1 - _rp * 3, cx + 3 + _rp * 15, liq_y + 1 + _rp * 3, true);
draw_set_alpha(1);
for (var i = 0; i < array_length(bubbles); i++) {
    var _b = bubbles[i]; if (_b.r < 0.6) continue;
    draw_set_color(make_color_rgb(120, 190, 60)); draw_circle(_b.x, _b.y - _b.r * 0.6, _b.r + 0.5, false);
    draw_set_color(make_color_rgb(185, 240, 95)); draw_circle(_b.x, _b.y - _b.r * 0.6, _b.r - 0.3, false);
    draw_set_color(make_color_rgb(245, 255, 205)); draw_point(_b.x - _b.r * 0.4, _b.y - _b.r * 1.1);
}
if (pop_t >= 0 && pop_t < 52) {                                    // большой пузырь подслушивает
    var _br = min(11, pop_t * 0.32);
    draw_set_color(make_color_rgb(110, 180, 55)); draw_circle(cx + 2, liq_y - _br * 0.8, _br + 1, false);
    draw_set_color(make_color_rgb(180, 238, 95)); draw_circle(cx + 2, liq_y - _br * 0.8, _br, false);
    draw_set_color(make_color_rgb(245, 255, 210)); draw_rectangle(cx - 2, liq_y - _br * 1.4, cx - 1, liq_y - _br * 1.4 + 1, false);
}
// 4. рука с длинной ложкой (кончик уходит в варево)
var _a  = talking ? 300 : ang;
var _hx = round(wx + 13 + lengthdir_x(3, _a)), _hy = round(wy - 9 + lengthdir_y(1.5, _a));
var _tx = round(cx + 1 + lengthdir_x(6, _a)),  _ty = round(liq_y + 1 + lengthdir_y(1.5, _a));
if (pop_t >= 34 && pop_t < 52) { _tx = cx + 2; _ty = liq_y - 6 - (pop_t - 34) * 0.4; _hy -= 3; }   // тычет в пузырь
draw_set_color(make_color_rgb(54, 32, 22));   draw_line_width(_hx - 3, _hy - 11, _tx, _ty, 3);
draw_set_color(make_color_rgb(170, 116, 66)); draw_line_width(_hx - 3, _hy - 11, _tx, _ty, 1);
draw_set_color(make_color_rgb(205, 245, 120)); draw_ellipse(_tx - 3, _ty - 1, _tx + 3, _ty + 1, true);
draw_set_color(make_color_rgb(40, 20, 50));  draw_rectangle(_hx - 3, _hy - 3, _hx + 3, _hy + 2, false);   // рукав
draw_set_color(make_color_rgb(104, 50, 128)); draw_rectangle(_hx - 2, _hy - 2, _hx + 2, _hy + 1, false);
draw_set_color(make_color_rgb(236, 192, 170)); draw_rectangle(_hx - 1, _hy - 4, _hx + 1, _hy - 2, false);  // кисть на ложке
// 5. передний край котла
draw_sprite(spr_mzh_cauldron, 1, x, y);
// огонь под котлом
for (var k = 0; k < 5; k++) {
    var _fx = x - 10 + k * 5, _fh = 3 + ((t div 5 + k * 3) mod 4);
    draw_set_color(make_color_rgb(230, 110, 40));  draw_rectangle(_fx - 1, y - 1 - _fh, _fx + 1, y, false);
    draw_set_color(make_color_rgb(255, 220, 110)); draw_rectangle(_fx, y - _fh + 1, _fx, y - 1, false);
}
// 6. пар — две тонкие струйки правее лица, тают выше головы
for (var s = 0; s < 2; s++) {
    var _bx = cx + 5 + s * 9;
    for (var k = 0; k < 12; k++) {
        var _yy = liq_y - 5 - k * 6 - ((t * 0.5 + s * 3) mod 6);
        var _xx = round(_bx + sin((_yy + t * 1.1 + s * 40) / 9) * 3);
        draw_set_alpha(0.22 * (1 - k / 12)); draw_set_color(make_color_rgb(215, 240, 215));
        draw_rectangle(_xx, round(_yy), _xx + 1, round(_yy) + 2, false);
    }
}
draw_set_alpha(1);
for (var i = 0; i < array_length(splashes); i++) {
    var _s = splashes[i]; draw_set_color(make_color_rgb(225, 250, 120));
    draw_rectangle(round(_s.x), round(_s.y), round(_s.x) + 1, round(_s.y) + 1, false);
}
// варка: вспышка, летящий пузырёк, искры у Макс
if (brew_t >= 0 && brew_t < 50) {
    gpu_set_blendmode(bm_add); draw_set_alpha(sin(brew_t / 50 * pi) * 0.7);
    draw_circle_color(cx, liq_y, 18 + brew_t * 1.2, make_color_rgb(170, 255, 120), c_black, false);
    gpu_set_blendmode(bm_normal); draw_set_alpha(1);
}
if (brew_t >= 40 && brew_t < 84) {
    draw_set_color(make_color_rgb(110, 180, 55));  draw_circle(fly_x, fly_y, 5, false);
    draw_set_color(make_color_rgb(200, 250, 120)); draw_circle(fly_x, fly_y, 4, false);
    draw_set_color(c_white); draw_point(fly_x - 2, fly_y - 2);
}
for (var i = 0; i < array_length(sparks); i++) {
    var _s = sparks[i], _w = 1 + (i mod 2);
    draw_set_alpha(max(0, 1 - _s.t / 34));
    draw_set_color(_s.c == 0 ? make_color_rgb(255, 235, 120) : (_s.c == 1 ? make_color_rgb(160, 250, 140) : c_white));
    draw_rectangle(_s.x - _w, _s.y, _s.x + _w, _s.y, false); draw_rectangle(_s.x, _s.y - _w, _s.x, _s.y + _w, false);
}
draw_set_alpha(1); draw_set_color(c_white);
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice) && pop_t < 0 && brew_t < 0)
    draw_hint("[E] Заговорить с Мазагором", wx, wy - 52, true);
'''}, solid=True)

gm_res.obj(P, 'obj_mzh_exit', None, None, {
    (0, 0, 'Create_0.gml'): r'''// ===== ВЫХОД ИЗ ХИЖИНЫ МАЗАГОРА (CREATE) — нижняя дверь, по E =====
// Макс появляется в проёме — E, которым вошла, сначала нужно отпустить (e_armed).
e_armed = false;
near = false;
depth = -20000;
''',
    (3, 0, 'Step_0.gml'): r'''// ===== ВЫХОД ИЗ ХИЖИНЫ (STEP) =====
near = false;
if (!keyboard_check(ord("E"))) e_armed = true;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near = (_fx >= 456 && _fx <= 536 && _fy >= 418);
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (!keyboard_check_pressed(ord("E")) || !e_armed) exit;
e_armed = false;
global.next_spawn_tag = undefined;
global.next_spawn_x   = MZ_OUT_SPAWN_X;
global.next_spawn_y   = MZ_OUT_SPAWN_Y;
global.spawn_facing   = "down";
global.control_locked = true;
with (obj_max) { direction_facing = "down"; sprite_index = spr_max_idle_down; image_index = 0; }
audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.6);
room_goto(rm_magic_path);
''',
    (8, 0, 'Draw_0.gml'): r'''if (near && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint("[E] Выйти в лес", 496, 412, true);
'''}, solid=False)

# ---------- 4. окно выбора и ежонок ----------
gm_res.obj(P, 'obj_ui_choice', None, None, {
    (0, 0, 'Create_0.gml'): r'''// ===== ОКНО ВЫБОРА (CREATE) — mz_choice(speaker, question, opts, events) =====
// Стрелки/W/S — выбор, E/Enter/Space/клик — ответ, Esc — последний вариант (отказ).
// Выбранный вариант -> forest_on_dialog_finished(events[i]) на следующем кадре (то же нажатие не сработает в мире).
speaker = ""; question = ""; opts = []; events = [];
sel = 0; delay = 10; closing = -1;
owns_lock = !global.control_locked;
global.control_locked = true;
_click_prev = mouse_check_button(mb_left);
mx_prev = device_mouse_x_to_gui(0); my_prev = device_mouse_y_to_gui(0);
row_y = []; box_x1 = 0; box_x2 = 0;
''',
    (3, 0, 'Step_0.gml'): r'''// ===== ОКНО ВЫБОРА (STEP) =====
if (closing >= 0) {
    if (owns_lock) global.control_locked = false;
    var _ev = (closing < array_length(events)) ? events[closing] : "";
    instance_destroy();
    if (_ev != "") forest_on_dialog_finished(_ev);
    exit;
}
var _n = max(1, array_length(opts));
if (delay > 0) { delay--; _click_prev = mouse_check_button(mb_left); exit; }
if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) sel = (sel + _n - 1) mod _n;
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) sel = (sel + 1) mod _n;
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0), _hover = -1;
for (var i = 0; i < array_length(row_y); i++) if (_mx >= box_x1 && _mx <= box_x2 && abs(_my - row_y[i]) <= 13) _hover = i;
if (_hover >= 0 && (_mx != mx_prev || _my != my_prev)) sel = _hover;
mx_prev = _mx; my_prev = _my;
var _click = mouse_check_button(mb_left) && !_click_prev; _click_prev = mouse_check_button(mb_left);
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E")) || (_click && _hover >= 0)) { closing = sel; visible = false; }
else if (keyboard_check_pressed(vk_escape)) { closing = _n - 1; visible = false; }
''',
    (8, 64, 'Draw_64.gml'): r'''// ===== ОКНО ВЫБОРА (DRAW GUI) — плашка как у выбора Тиша =====
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
draw_set_font(fnt_ui);
var _n = array_length(opts), _w = 460;
for (var i = 0; i < _n; i++) _w = max(_w, string_width(opts[i]) + 90);
if (question != "") _w = max(_w, string_width(question) + 48);
var _h = 18 + (speaker != "" ? 28 : 0) + (question != "" ? 30 : 0) + _n * 30 + 30;
var _x1 = round(_gw / 2 - _w / 2), _y1 = round(_gh - _h - 84);
ui_plate(_x1, _y1, _x1 + _w, _y1 + _h);
draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_middle);
var _y = _y1 + 22;
if (speaker != "")  { draw_set_color(UI_PLATE_SOFT); text_draw(_x1 + 20, _y, speaker);  _y += 28; }
if (question != "") { draw_set_color(UI_PLATE_INK);  text_draw(_x1 + 20, _y, question); _y += 30; }
row_y = []; box_x1 = _x1 + 14; box_x2 = _x1 + _w - 14;
for (var i = 0; i < _n; i++) {
    array_push(row_y, _y);
    if (sel == i) {
        draw_set_alpha(0.22); draw_set_color(make_color_rgb(120, 85, 50));
        draw_roundrect_ext(_x1 + 14, _y - 13, _x1 + _w - 14, _y + 13, 8, 8, false); draw_set_alpha(1);
    }
    draw_set_color(UI_PLATE_INK); text_draw(_x1 + 24, _y, ((sel == i) ? "> " : "   ") + opts[i]);
    _y += 30;
}
draw_set_halign(fa_center); draw_set_color(UI_PLATE_SOFT);
text_draw(_gw / 2, _y1 + _h - 15, "Стрелки - выбрать    E - ответить");
draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white);
'''}, solid=False)

gm_res.obj(P, 'obj_mz_friend', 'spr_hedgehog', None, {
    (0, 0, 'Create_0.gml'): r'''// ===== ЕЖОНОК — ЛЕСНОЙ ДРУГ (CREATE), ID MZ_FRIEND_ID (scr_mazagor) =====
// Один экземпляр по состоянию global.mz.friend: "peek" — у двери хижины, "waiting" — ждёт у фонаря на тропе,
// "tamed" — живёт у дома Макс на ферме (ставит mz_room_start). Мирное существо: понимать его — дар "Голос леса".
mz_init();
image_speed = 0; image_index = 2;
near = false; leave_t = -1; t = 0;
fade_in = (room == rm_mazagor_hut) ? 0 : 1;     // в хижине — выглядывает у двери
depth = -y;
''',
    (3, 0, 'Step_0.gml'): r'''// ===== ЕЖОНОК (STEP) =====
t++; depth = -y;
if (fade_in < 1) fade_in = min(1, fade_in + 0.03);
image_index = ((t div 40) mod 4 == 0) ? 3 : 2;                  // принюхивается
if (leave_t >= 0) {                                              // подружились — убегает (дальше живёт у дома Макс)
    leave_t++; image_index = 0; x += 1.5; image_alpha = max(0, 1 - leave_t / 40);
    if (leave_t >= 40) instance_destroy();
    exit;
}
near = false;
if (!instance_exists(obj_max)) exit;
near = point_distance(x, y, max_fx(), max_fy()) < 44;
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (!keyboard_check_pressed(ord("E"))) exit;
if (!forest_voice_on()) { dialog_seq_start([mz_note("", ["Ежонок пищит и шуршит: фыр-фыр-пи!"])], ""); exit; }
if (global.mz.friend == "tamed") { dialog_seq_start([forest_page("hedgehog", ["Макс! Ты пришла! Тут у крыльца тепло-тепло. Фыр!"], 3)], ""); exit; }
dialog_seq_start([forest_page("hedgehog", ["Ты меня понимаешь? Тогда скажи... у тебя дома есть тёплый уголок?"], 3)], "mz_friend_ask");
''',
    (8, 0, 'Draw_0.gml'): r'''draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_white, image_alpha * fade_in);
if (near && leave_t < 0 && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint(forest_voice_on() ? "[E] Поговорить" : "[E] Послушать", x, y - 20, true);
'''}, solid=False)

gm_res.add_to_yyp(P, ['obj_mzh_hut', 'obj_mzh_lantern', 'obj_mzh_stump', 'obj_mzh_door', 'obj_mzh_room', 'obj_mzh_candle',
                      'obj_mzh_books', 'obj_mzh_table', 'obj_mzh_rack', 'obj_mazagor', 'obj_mzh_exit', 'obj_ui_choice', 'obj_mz_friend'])

# ---------- 5. скрипт scr_mazagor (написан отдельно) — регистрация ----------
y = rd('max_farm_demo.yyp')
a = '    {"id":{"name":"scr_text_smooth","path":"scripts/scr_text_smooth/scr_text_smooth.yy",},},\n'; assert a in y
if 'scr_mazagor' not in y: y = y.replace(a, a + a.replace('scr_text_smooth', 'scr_mazagor'))
wr('max_farm_demo.yyp', y)
if not os.path.exists(f'{P}/scripts/scr_mazagor/scr_mazagor.yy'):
    wr('scripts/scr_mazagor/scr_mazagor.yy', rd('scripts/scr_text_smooth/scr_text_smooth.yy').replace('scr_text_smooth', 'scr_mazagor'))
assert os.path.exists(f'{P}/scripts/scr_mazagor/scr_mazagor.gml')

# ---------- 6. комната хижины ----------
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":%d,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%s,"scaleY":%s,"x":%.1f,"y":%.1f,},')
def inst(nm, o, x, y, sx=1.0, sy=1.0, img=0): return TPL % (nm, img, nm, o, o, o, repr(float(sx)), repr(float(sy)), x, y)

r = rd(f'rooms/{SRC}/{SRC}.yy').replace(SRC, NEW)
lines = r.split('\n'); out = []; skip_tiles = False
for ln in lines:
    if '"$GMRTileLayer"' in ln: skip_tiles = True
    if skip_tiles:
        if ln.rstrip().endswith('"x":0,"y":0,},'): skip_tiles = False
        continue
    if '"$GMRInstance"' in ln and 'inst_FRH_SPAWN' not in ln: continue
    if '{"name":"inst_FRH_' in ln and 'inst_FRH_SPAWN' not in ln: continue
    out.append(ln)
r = '\n'.join(out).replace('inst_FRH_SPAWN', 'inst_MZH_SPAWN')
assert 'GMRTileLayer' not in r and 'inst_FRH_' not in r
# вид 0: 960x540, включён (камера всё равно ставит 960x540, scr_pixel_output)
r = r.replace('"enableViews":false', '"enableViews":true', 1)
v0 = '{"hborder":32,"hport":768,"hspeed":-1,"hview":768,"inherit":false,"objectId":null,"vborder":32,"visible":false,"vspeed":-1,"wport":1366,"wview":1366,'
assert v0 in r
r = r.replace(v0, '{"hborder":32,"hport":540,"hspeed":-1,"hview":540,"inherit":false,"objectId":null,"vborder":32,"visible":true,"vspeed":-1,"wport":960,"wview":960,', 1)
ADD = [('inst_MZH_ROOM', 'obj_mzh_room', 0, 0),
       ('inst_MZH_WALL_T', 'obj_wall', 192, 62, 18, 3), ('inst_MZH_WALL_L', 'obj_wall', 192, 158, 0.5, 9),
       ('inst_MZH_WALL_R', 'obj_wall', 752, 158, 0.5, 9), ('inst_MZH_WALL_BL', 'obj_wall', 192, 446, 8.5, 1),
       ('inst_MZH_WALL_BR', 'obj_wall', 528, 446, 7.5, 1), ('inst_MZH_WALL_BD', 'obj_wall', 464, 478, 2, 1),
       ('inst_MZH_CANDLE1', 'obj_mzh_candle', 205, 202), ('inst_MZH_CANDLE2', 'obj_mzh_candle', 205, 342),
       ('inst_MZH_CANDLE3', 'obj_mzh_candle', 757, 202), ('inst_MZH_CANDLE4', 'obj_mzh_candle', 757, 342),
       ('inst_MZH_BOOKS1', 'obj_mzh_books', 230, 206, 1, 1, 0), ('inst_MZH_BOOKS2', 'obj_mzh_books', 234, 380, 1, 1, 2),
       ('inst_MZH_BOOKS3', 'obj_mzh_books', 268, 400, 1, 1, 1), ('inst_MZH_BOOKS4', 'obj_mzh_books', 732, 412, 1, 1, 1),
       ('inst_MZH_HERBAL', 'obj_mzh_table', 300, 272, 1, 1, 0), ('inst_MZH_WORK', 'obj_mzh_table', 664, 362, 1, 1, 1),
       ('inst_MZH_RACK', 'obj_mzh_rack', 694, 258),
       ('inst_MZH_WIZARD', 'obj_mazagor', 500, 304), ('inst_MZH_EXIT', 'obj_mzh_exit', 464, 446)]
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + inst(*t) for t in ADD) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{t[0]}","path":"rooms/{NEW}/{NEW}.yy",}},' for t in ADD) + r[b:]
wr(f'rooms/{NEW}/{NEW}.yy', r)
wr(f'rooms/{NEW}/RoomCreationCode.gml', '''// rm_mazagor_hut — Creation Code
// Хижина Мазагора на тропе леса магии (b71): колдун у котла, книги, травы, снадобья.
if (instance_exists(obj_max) && variable_global_exists("spawn_x")) {
    obj_max.x = global.spawn_x;
    obj_max.y = global.spawn_y;
}
with (obj_soil) visible = false;
with (obj_crop) visible = false;
''')
y = rd('max_farm_demo.yyp')
for k in ['id', 'roomId']:
    s = f'    {{"{k}":{{"name":"{SRC}","path":"rooms/{SRC}/{SRC}.yy",}},}},'; assert s in y
    y = y.replace(s, s + '\n' + s.replace(SRC, NEW), 1)
wr('max_farm_demo.yyp', y)

# ---------- 7. тропа rm_magic_path: хижина, подход, фонарь, пень, дверь ----------
MR = 'rooms/rm_magic_path/rm_magic_path.yy'; r = rd(MR); assert 'inst_B71_' not in r
def set_inst(r, name, **kv):
    m = re.search(r'\{"\$GMRInstance":"v4","%Name":"' + name + r'".*?\},\n', r); assert m, name
    ln = m.group(0)
    for k, v in kv.items():
        ln, n = re.subn(r'"' + k + r'":[-\d.]+', f'"{k}":{float(v)}', ln); assert n == 1, (name, k)
    return r[:m.start()] + ln + r[m.end():], ln
# блокеры: вырезать клетки x 18..19 в рядах 9 и 10 (y 288..352) — короткий подход к двери
r, row10 = set_inst(r, 'inst_B64_1425', scaleX=5)           # (416,320): клетки 13..17
r, row89 = set_inst(r, 'inst_B64_1429', scaleY=1)           # (480,256): только ряд 8
def clone(ln, name, **kv):
    ln = re.sub(r'"(%Name|name)":"inst_B64_\d+"', lambda m: f'"{m.group(1)}":"{name}"', ln)
    for k, v in kv.items(): ln = re.sub(r'"' + k + r'":[-\d.]+', f'"{k}":{float(v)}', ln)
    return ln
BL = [clone(row10, 'inst_B71_BL1', x=640, y=320, scaleX=76, scaleY=1),
      clone(row89, 'inst_B71_BL2', x=480, y=288, scaleX=3, scaleY=1),
      clone(row89, 'inst_B71_BL3', x=640, y=288, scaleX=76, scaleY=1)]
a = r.index('"%Name":"Walls"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + ln.rstrip('\n') for ln in BL) + r[b:]
# мешающий декор: ель перед стеной хижины и ягоды на подходе — подвинуть в сторону
r, _ = set_inst(r, 'inst_B64_0427', x=452, y=238)           # obj_mf_fir_c 586,296 -> край поляны слева
r, _ = set_inst(r, 'inst_B64_1061', x=724, y=318)           # obj_mf_berries 620,318 -> за фонарём
ADDP = [('inst_B71_HUT', 'obj_mzh_hut', 608, 284), ('inst_B71_LANTERN', 'obj_mzh_lantern', 668, 348),
        ('inst_B71_STUMP', 'obj_mzh_stump', 552, 306)]
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + inst(*t) for t in ADDP) + r[b:]
a = r.index('"%Name":"Logic"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + '\n        ' + inst('inst_B71_DOOR', 'obj_mzh_door', 584, 284) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
names = ['inst_B71_BL1', 'inst_B71_BL2', 'inst_B71_BL3'] + [t[0] for t in ADDP] + ['inst_B71_DOOR']
r = r[:b] + ''.join(f'\n    {{"name":"{n}","path":"{MR}",}},' for n in names) + r[b:]
wr(MR, r)

# ---------- 8. код проекта: имена, портреты, события, журнал, списки комнат, вход в комнату ----------
FE = 'scripts/scr_forest_episode/scr_forest_episode.gml'
sub1(FE, '''        case "forester": _name = "Лесник:";       break;   // лесник в избушке в Роще (obj_forester, b69)''',
'''        case "forester": _name = "Лесник:";       break;   // лесник в избушке в Роще (obj_forester, b69)
        case "wizard_x": _name = "Колдун:";       break;   // Мазагор до того, как представился (b71)
        case "wizard":   _name = "Мазагор:";      break;   // колдун в хижине на тропе леса магии (obj_mazagor)
        case "voice":    _name = "Неизвестный голос:"; break;   // ежонок, которого Макс впервые поняла
        case "hedgehog": _name = "Ежонок:";       break;   // лесной друг (obj_mz_friend) и ёжики Рощи''')
sub1(FE, '''    if (room == rm_mystic_forest || room == rm_magic_path || room == rm_forester_house) return "mystic";''',
'''    if (room == rm_mystic_forest || room == rm_magic_path || room == rm_forester_house || room == rm_mazagor_hut) return "mystic";''')
sub1(FE, '''        default:
            ch2_on_event(_event);''', '''        default:
            if (mz_on_event(_event)) break;   // Мазагор, дары, ежонок (scr_mazagor, b71)
            ch2_on_event(_event);''')
sub1('objects/obj_ui_dialog_seq/Draw_64.gml', '''    case "forester": _spr = spr_forester_face;      break;''',
'''    case "forester": _spr = spr_forester_face;      break;
    case "wizard":   _spr = spr_wizard_face;        break;   // Мазагор — портрет автора 112x112 (b71)
    case "wizard_x": _spr = spr_wizard_face;        break;
    case "voice":    _spr = -1;                     break;   // голос неизвестно чей — без портрета
    case "hedgehog": _spr = spr_hedgehog;           break;   // ежонок (кадр 3 — принюхивается)''')
sub1('scripts/scr_diary_quests/scr_diary_quests.gml', '''    ch2_quests(_list);                       // «Геройские будни» — после Меча героя (scr_chapter2)''',
'''    mz_quests(_list);                        // дары Мазагора: "Голос леса" (scr_mazagor, b71)
    ch2_quests(_list);                       // «Геройские будни» — после Меча героя (scr_chapter2)''')
sub1('objects/obj_ui_hp/Draw_64.gml', '|| room == rm_secret_room || room == rm_forester_house\n', '|| room == rm_secret_room || room == rm_forester_house || room == rm_mazagor_hut\n')
sub1('objects/obj_ambience/Step_0.gml', '|| room == rm_secret_room || room == rm_forester_house);', '|| room == rm_secret_room || room == rm_forester_house || room == rm_mazagor_hut);')
sub1('objects/obj_camera/Other_4.gml', 'pixel_output_setup();   // поверхность 960x540 (комнаты в редакторе заданы 1280x720 / 1366x768)\n',
'pixel_output_setup();   // поверхность 960x540 (комнаты в редакторе заданы 1280x720 / 1366x768)\nmz_room_start();        // ежонок Мазагора: в хижине / у фонаря / у дома Макс (scr_mazagor)\n')
BT = 'scripts/scr_battle/scr_battle.gml'
sub1(BT, '''    with (obj_wander_shop) if (point_distance(x, y, obj_max.x, obj_max.y) < talk_radius) _near = true;''',
'''    with (obj_wander_shop) if (point_distance(x, y, obj_max.x, obj_max.y) < talk_radius) _near = true;
    with (obj_mzh_door) if (near) _near = true;                          // дверь хижины Мазагора (b71)
    with (obj_mz_friend) if (near) _near = true;                         // ежонок у фонаря''')
# ёжики Рощи — мирные лесные существа: до дара фырчат, после — говорят
HS = 'objects/obj_forest_hedgehog/Step_0.gml'
s = rd(HS); assert 'forest_voice_on' not in s
s += '''
// мирное лесное существо (b71): до дара Мазагора "Голос леса" только фырчит, после — с Макс можно поговорить
near_talk = (_d < 44);
if (near_talk && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice) && keyboard_check_pressed(ord("E"))) {
    if (forest_voice_on()) dialog_seq_start([forest_page("hedgehog", ["Фыр! Ты Макс? Про тебя тут все шепчутся. Только не наступи на меня!"], 3)], "");
    else dialog_seq_start([mz_note("", ["Ёжик сердито фырчит: фыр-фыр!"])], "");
}
'''
wr(HS, s)
sub1('objects/obj_forest_hedgehog/Create_0.gml', 'calm_timer   = 0;', 'calm_timer   = 0;\nnear_talk    = false;   // Макс рядом — можно послушать/поговорить (b71)')
wr('objects/obj_forest_hedgehog/Draw_0.gml', '''// ===== ЁЖИК (DRAW) =====
draw_self();
if (near_talk && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint(forest_voice_on() ? "[E] Поговорить" : "[E] Послушать", x, y - 20, true);
''')
HY = 'objects/obj_forest_hedgehog/obj_forest_hedgehog.yy'
s = rd(HY); ev = '{"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":0,"eventType":3,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},'
assert s.count(ev) == 1
wr(HY, s.replace(ev, ev + '\n    ' + ev.replace('"eventType":3', '"eventType":8')))
print('b71: хижина Мазагора, интерьер, логика даров')
