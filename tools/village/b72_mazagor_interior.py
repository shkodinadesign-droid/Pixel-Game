#!/usr/bin/env python3
# Партия 72 (12-28): интерьер хижины Мазагора по рисунку автора (Mazagor_Interior_GameMaker.zip -> art_incoming/mazagor_interior).
#  - Фон spr_mzh_room = room/interior.png (мебель и тени уже нарисованы) в (192,62).
#  - Мебель на полу ещё раз рисуется отдельными спрайтами spr_mz_* (obj_mz_deco, глубина по низу) — те же пиксели,
#    зато Макс правильно заходит за стол/шкаф. Коллизии — obj_wall по основанию каждой вещи; ковёр проходим.
#  - Мазагор с котлом — слои spr_mz_* в (224,120) интерьера (мир 416,182), общий кадр 0..7, 5 кадров/с;
#    при разговоре wizard -> talk, ложка (stir) скрыта; хлопок — pop вместо bubbles; дар — gift поверх.
#  - Свет spr_mz_lights (576x416, 8 кадров) поверх комнаты.
#  - Временная графика b71 (комната, свечи, книги, столы, котёл в разрезе) удалена.
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b72_mazagor_interior.py
import os, re, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; A = f'{ROOT}/art_incoming/mazagor_interior'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert 'obj_mz_deco' not in rd('max_farm_demo.yyp'), 'b72 уже применён'
FOLD = ('characters', 'folders/Sprites/characters.yy')
OX, OY = 192, 62                                   # левый верх интерьера в комнате

def rows(im): return art.rows(im)
def strip(path):
    im = Image.open(path).convert('RGBA'); w = im.width // 8
    return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(8)]
def drop(names):                                    # удалить ресурсы b71, которые заменены
    y = rd('max_farm_demo.yyp')
    for n in names:
        kind = 'sprites' if n.startswith('spr_') else 'objects'
        if os.path.exists(f'{P}/{kind}/{n}'): shutil.rmtree(f'{P}/{kind}/{n}')
        y, k = re.subn(r'\n\s*\{"id":\{"name":"' + n + r'","path":"' + kind + '/' + n + '/' + n + r'\.yy",\},\},', '', y)
        assert k == 1, n
    wr('max_farm_demo.yyp', y)

# ---------- 1. спрайты автора ----------
gm_anim.sprite(P, 'spr_mzh_room', [rows(Image.open(f'{A}/room/interior.png'))], (0, 0), (0, 0, 575, 415), 0, FOLD)
PROPS = ['spr_mz_book', 'spr_mz_books', 'spr_mz_books_tall', 'spr_mz_bookshelf', 'spr_mz_broom', 'spr_mz_cabinet', 'spr_mz_cat',
         'spr_mz_desk', 'spr_mz_flasks', 'spr_mz_mortar', 'spr_mz_rack', 'spr_mz_stool']
for n in PROPS:
    im = Image.open(f'{A}/props/{n}.png').convert('RGBA'); w, h = im.size
    gm_anim.sprite(P, n, [rows(im)], (w // 2, h), (0, max(0, h - 12), w - 1, h - 1), 0, FOLD)
for n in ['spr_mz_back', 'spr_mz_front', 'spr_mz_talk']:
    gm_anim.sprite(P, n, [rows(Image.open(f'{A}/anim/{n}.png'))], (0, 0), (0, 0, 127, 127), 0, FOLD)
for n in ['wizard', 'liquid', 'stir', 'fire', 'bubbles', 'steam', 'pop', 'gift', 'brew']:
    gm_anim.sprite(P, f'spr_mz_{n}', strip(f'{A}/anim/spr_mz_{n}_strip8.png'), (0, 0), (0, 0, 127, 127), 0, FOLD)
gm_anim.sprite(P, 'spr_mz_lights', strip(f'{A}/anim/spr_mz_lights_strip8.png'), (0, 0), (0, 0, 575, 415), 0, FOLD)
# маска колдуна с котлом: спрайт 128x128 с привязкой (0,0), корпус котла и место колдуна
gm_anim.sprite(P, 'spr_mzh_wiz_mask', art.mask_box(128, 128), (0, 0), (36, 54, 96, 116), 0, FOLD)

# ---------- 2. мебель: глубина и коллизии ----------
# (спрайт, x, y — привязка низ-центр в координатах интерьера, base — по чему сортировать (низ мебели, на которой стоит))
DECO = [('spr_mz_bookshelf', 68, 125, 125), ('spr_mz_bookshelf', 508, 125, 125),
        ('spr_mz_books_tall', 80, 146, 146), ('spr_mz_books', 126, 148, 148), ('spr_mz_rack', 473, 180, 180),
        ('spr_mz_cabinet', 65, 333, 333), ('spr_mz_books', 54, 278, 333), ('spr_mz_flasks', 84, 281, 333),
        ('spr_mz_desk', 122, 227, 227), ('spr_mz_book', 135, 189, 227), ('spr_mz_books_tall', 92, 188, 227),
        ('spr_mz_stool', 120, 258, 258), ('spr_mz_books', 168, 241, 241),
        ('spr_mz_desk', 458, 255, 255), ('spr_mz_mortar', 435, 212, 255), ('spr_mz_flasks', 478, 214, 255),
        ('spr_mz_books_tall', 402, 265, 265), ('spr_mz_books', 431, 273, 273),
        ('spr_mz_broom', 515, 343, 343), ('spr_mz_cat', 147, 342, 342)]
# коллизии мебели (x1,y1,x2,y2 интерьера) — основания; проход по центру и ковёр свободны
SOLID = [(32, 104, 104, 125), (472, 104, 544, 125), (63, 134, 97, 146), (110, 138, 142, 148), (427, 168, 519, 180),
         (29, 305, 101, 333), (75, 200, 169, 227), (105, 246, 135, 258), (152, 231, 184, 241),
         (411, 228, 505, 255), (385, 253, 419, 265), (415, 263, 447, 273), (503, 331, 527, 343), (129, 330, 165, 342)]
# стены: верх до пола (104), бока по 24, низ с проёмом двери 256..320 (дорожка), за проёмом — стенка
WALLS = [(0, 0, 576, 104), (0, 104, 24, 386), (552, 104, 576, 386), (0, 386, 256, 416), (320, 386, 576, 416), (256, 416, 320, 448)]

gm_res.obj(P, 'obj_mz_deco', None, None, {
    (0, 0, 'Create_0.gml'): '// ===== МЕБЕЛЬ ХИЖИНЫ МАЗАГОРА (b72) — спрайт и глубину ставит obj_mzh_room =====\nimage_speed = 0;\n'}, solid=False)
gm_res.add_to_yyp(P, ['obj_mz_deco'])
deco_gml = ',\n    '.join(f'[{s}, {OX + x}, {OY + y}, {OY + b}]' for s, x, y, b in DECO)
wr('objects/obj_mzh_room/Create_0.gml', f'''// ===== ХИЖИНА МАЗАГОРА — КОМНАТА (CREATE) =====
// Фон spr_mzh_room — рисунок автора room/interior.png (мебель и тени уже на нём) в (192,62), глубина 250 —
// над слоем Background (400). Мебель на полу ещё раз — отдельными obj_mz_deco с глубиной по низу (Макс
// заходит за стол и шкаф). Свет spr_mz_lights (8 кадров, 5 кадров/с) — Draw End, поверх комнаты.
depth = 250;
t = 0;
var _d = [
    {deco_gml}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
}}
''')
wr('objects/obj_mzh_room/Draw_0.gml', 'draw_sprite(spr_mzh_room, 0, 192, 62);\n')
wr('objects/obj_mzh_room/Draw_73.gml', '''// ===== ХИЖИНА (DRAW END): пульсация света свечей и котла — слой автора spr_mz_lights =====
draw_sprite(spr_mz_lights, (t div max(1, round(game_get_speed(gamespeed_fps) / 5))) mod 8, 192, 62);
''')

# ---------- 3. Мазагор слоями ----------
wr('objects/obj_mazagor/Create_0.gml', r'''// ===== МАЗАГОР У КОТЛА (CREATE) — rm_mazagor_hut =====
// x,y — левый верх слоёв автора spr_mz_* (интерьер 224,120 = мир 416,182). Общий кадр 0..7, 5 кадров/с, таймер
// не останавливается. Слои: wizard (при разговоре — talk), back, liquid, stir (при разговоре скрыт), front, fire,
// bubbles (во время хлопка — pop), steam; при выдаче дара поверх — gift (8 кадров, ~9 кадров/с, один раз).
// Маска spr_mzh_wiz_mask — корпус котла и место колдуна.
mz_init();
mask_index = spr_mzh_wiz_mask;
depth = -(y + 118);                          // низ котла
t = 0; talking = false; near_player = false;
cx = x + 68; liq_y = y + 76;                 // середина варева
fps_n  = max(1, round(game_get_speed(gamespeed_fps) / 5));   // 5 кадров/с
fx_n   = max(1, round(game_get_speed(gamespeed_fps) / 9));   // вставки pop/gift ~9 кадров/с
sparks = [];
pop_t = -1; brew_t = -1; fly_x = 0; fly_y = 0;
POP_HIT = fx_n * 5 + 18;                     // кадр 5 держится до хлопка
pop_start  = function() { pop_t = 0;  global.control_locked = true; };
brew_start = function() { brew_t = 0; global.control_locked = true; };
''')
wr('objects/obj_mazagor/Step_0.gml', r'''// ===== МАЗАГОР (STEP) =====
t++;
var _dlg = instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice);
talking = _dlg;                                                  // в хижине любой разговор — с ним

for (var i = array_length(sparks) - 1; i >= 0; i--) {
    var _s = sparks[i]; _s.x += _s.vx; _s.y += _s.vy; _s.vy += 0.04; _s.t++;
    if (_s.t > 34) array_delete(sparks, i, 1);
}
// знакомство: после "Подслушивает" — большой пузырь (pop), кадр 5 держится, хлопок, кадры 6-7, разговор дальше
if (pop_t >= 0) {
    pop_t++;
    if (pop_t == POP_HIT) audio_play_sound(snd_ui_click, 0, false, 1, 0, 0.45);
    if (pop_t >= POP_HIT + fx_n * 2 + 20) { pop_t = -1; global.control_locked = false; dialog_seq_start(mz_intro_pages2(), "mz_intro_done"); }
}
// варка дара: вспышка gift над котлом, пузырёк летит к Макс и рассыпается искрами
if (brew_t >= 0) {
    brew_t++;
    var _g_end = fx_n * 8;
    if (brew_t == 1) audio_play_sound(snd_ui_click, 0, false, 0.9, 0, 0.7);
    if (brew_t >= _g_end && brew_t < _g_end + 44 && instance_exists(obj_max)) {
        var _k = (brew_t - _g_end) / 44;
        fly_x = lerp(cx, max_fx(), _k); fly_y = lerp(liq_y - 6, max_fy() - 34, _k) - sin(_k * pi) * 46;
    }
    if (brew_t == _g_end + 44 && instance_exists(obj_max)) {
        audio_play_sound(snd_ui_click, 0, false, 1, 0, 1.6);
        repeat (16) array_push(sparks, { x: max_fx(), y: max_fy() - 34, vx: random_range(-1.6, 1.6), vy: random_range(-1.8, 0.6), t: 0, c: choose(0, 1, 2) });
        max_joy();
    }
    if (brew_t >= _g_end + 84) { brew_t = -1; global.control_locked = false; forest_on_dialog_finished("mz_after_brew"); }
}

near_player = false;
if (!instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
near_player = point_distance(x + 68, y + 140, _fx, _fy) < 72 || point_distance(x + 52, y + 78, _fx, _fy) < 60;   // спереди котла ~ (292,265) интерьера
if (global.control_locked || _dlg || pop_t >= 0 || brew_t >= 0) exit;
if (near_player && keyboard_check_pressed(ord("E"))) mz_talk();
''')
wr('objects/obj_mazagor/Draw_0.gml', r'''// ===== МАЗАГОР (DRAW): слои автора в общем кадре =====
var _f = (t div fps_n) mod 8;
if (talking) draw_sprite(spr_mz_talk, 0, x, y); else draw_sprite(spr_mz_wizard, _f, x, y);
draw_sprite(spr_mz_back, 0, x, y);
draw_sprite(spr_mz_liquid, _f, x, y);
if (!talking) draw_sprite(spr_mz_stir, _f, x, y);
draw_sprite(spr_mz_front, 0, x, y);
draw_sprite(spr_mz_fire, _f, x, y);
if (pop_t >= 0) {
    var _pf = (pop_t < POP_HIT) ? min(5, pop_t div fx_n) : 6 + min(1, (pop_t - POP_HIT) div fx_n);
    if (pop_t < POP_HIT + fx_n * 2) draw_sprite(spr_mz_pop, _pf, x, y);
} else draw_sprite(spr_mz_bubbles, _f, x, y);
draw_sprite(spr_mz_steam, _f, x, y);
if (brew_t >= 0 && brew_t < fx_n * 8) draw_sprite(spr_mz_gift, min(7, brew_t div fx_n), x, y);
// пузырёк к Макс и искры (движение — в проекте)
if (brew_t >= fx_n * 8 && brew_t < fx_n * 8 + 44) {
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
    draw_hint("[E] Заговорить с Мазагором", x + 52, y + 30, true);
''')

# ---------- 4. выход, вход, место ежонка ----------
sub1('objects/obj_mzh_exit/Step_0.gml', 'near = (_fx >= 456 && _fx <= 536 && _fy >= 418);', 'near = (_fx >= 448 && _fx <= 512 && _fy >= 430);   // низ дорожки (проём 256..320 интерьера)')
sub1('objects/obj_mzh_exit/Draw_0.gml', 'draw_hint("[E] Выйти в лес", 496, 412, true);', 'draw_hint("[E] Выйти в лес", 480, 424, true);')
SM = 'scripts/scr_mazagor/scr_mazagor.gml'
sub1(SM, '#macro MZ_HUT_SPAWN_X    480 ', '#macro MZ_HUT_SPAWN_X    464 ')
sub1(SM, '#macro MZ_HUT_SPAWN_Y    399', '#macro MZ_HUT_SPAWN_Y    365')   # ноги (480,412) = вход (288,350) интерьера
s = rd(SM); assert s.count('instance_create_depth(592, 432, -432, obj_mz_friend)') == 2
wr(SM, s.replace('instance_create_depth(592, 432, -432, obj_mz_friend)', 'instance_create_depth(588, 428, -428, obj_mz_friend)'))   # справа от дорожки, не у двери

# ---------- 5. комната: убрать временную мебель b71, новые стены и коллизии ----------
R = 'rooms/rm_mazagor_hut/rm_mazagor_hut.yy'; r = rd(R)
OLD = ['inst_MZH_WALL_T', 'inst_MZH_WALL_L', 'inst_MZH_WALL_R', 'inst_MZH_WALL_BL', 'inst_MZH_WALL_BR', 'inst_MZH_WALL_BD',
       'inst_MZH_CANDLE1', 'inst_MZH_CANDLE2', 'inst_MZH_CANDLE3', 'inst_MZH_CANDLE4', 'inst_MZH_BOOKS1', 'inst_MZH_BOOKS2',
       'inst_MZH_BOOKS3', 'inst_MZH_BOOKS4', 'inst_MZH_HERBAL', 'inst_MZH_WORK', 'inst_MZH_RACK']
r = '\n'.join(ln for ln in r.split('\n') if not any(f'"{n}"' in ln for n in OLD))
r, k = re.subn(r'("name":"inst_MZH_WIZARD".*?"x":)500\.0,"y":304\.0', r'\g<1>416.0,"y":182.0', r); assert k == 1
r, k = re.subn(r'("name":"inst_MZH_EXIT".*?"x":)464\.0,"y":446\.0', r'\g<1>448.0,"y":448.0', r); assert k == 1
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"obj_wall","path":"objects/obj_wall/obj_wall.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%s,"scaleY":%s,"x":%.1f,"y":%.1f,},')
add = []
for i, (x1, y1, x2, y2) in enumerate(WALLS + SOLID):
    nm = f'inst_MZH_W{i:02d}'
    add.append((nm, TPL % (nm, nm, repr((x2 - x1) / 32), repr((y2 - y1) / 32), OX + x1, OY + y1)))
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + ln for _, ln in add) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{nm}","path":"{R}",}},' for nm, _ in add) + r[b:]
wr(R, r)
drop(['obj_mzh_candle', 'obj_mzh_books', 'obj_mzh_table', 'obj_mzh_rack', 'spr_mzh_candle', 'spr_mzh_books', 'spr_mzh_table', 'spr_mzh_cauldron'])
print('b72: интерьер Мазагора по рисунку автора')
