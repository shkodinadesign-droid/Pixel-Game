#!/usr/bin/env python3
# Партия 79 (12-29): дом Мэгги по образу дома лесника (просьба автора) — комната 576x416 с деревянной рамкой
# по центру экрана (192,62), вход снизу по центру; Мэгги стоит у плиты спиной к нам и помешивает, над чайником пар.
#  - Фон spr_mgh_room: стены и пол дома Джастина (обои перекрашены в пыльно-розовые, каменная плита убрана) +
#    прежняя мебель Мэгги из проекта (диван, шкаф, комод, сундук, полки, ковёр, цветы) + плита spr_oven,
#    тумба с раковиной spr_cooking_table, полка с банками, стол с табуретами. Новой графики нет — временная сборка.
#  - Вещи на полу ещё раз — obj_mz_deco с глубиной по низу; коллизии — obj_wall по основаниям, ковёр проходим.
#  - Мэгги obj_maggie_home: у плиты (spr_maggie_idle_up, покачивается — мешает), пока говорит или Макс рядом —
#    поворачивается (spr_maggie_idle_down). Реплики и квестовая логика прежние.
#  - Вход из деревни: Макс ногами в (288,366) интерьера, лицом вверх; выход — шаг вниз по дорожке.
# Одноразовый. Запуск (GameMaker закрыт; нужны Pillow и numpy): python3 tools/village/b79_maggie_house.py
import os, re, sys, colorsys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
import numpy as np
from PIL import Image, ImageDraw
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; AI = f'{ROOT}/art_incoming'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert 'spr_mgh_room' not in rd('max_farm_demo.yyp'), 'b79 уже применён'
FOLD = ('characters', 'folders/Sprites/characters.yy')
OX, OY = 192, 62
FLOOR = 116                                              # низ верхней стены
rows = art.rows

def sprite_img(n):
    d = f'{P}/sprites/{n}'; y = open(f'{d}/{n}.yy', encoding='utf-8').read()
    f = re.search(r'"\$GMSpriteFrame":"v1","%Name":"([0-9a-f-]+)"', y).group(1)
    g = lambda k: int(re.search(r'"' + k + r'":(-?\d+)', y).group(1))
    return Image.open(f'{d}/{f}.png').convert('RGBA'), g('xorigin'), g('yorigin'), (g('bbox_left'), g('bbox_top'), g('bbox_right'), g('bbox_bottom'))

# ---------- 1. стены и пол ----------
bg = Image.open(f'{AI}/justin_interior/room/floor_walls.png').convert('RGBA')
x1, y1, x2, y2 = 355, 116, 448, 170                      # каменная плита под печкой Джастина — заменить досками
bg.paste(bg.crop((x2, y1, x2 + (x2 - x1), y2)), (x1, y1))
a = np.asarray(bg).astype(np.float32) / 255; out = a.copy()
for yy in range(0, FLOOR):                               # обои (тёплый беж) -> пыльно-розовые
    for xx in range(bg.width):
        r, g, b = a[yy, xx, :3]; h, s, v = colorsys.rgb_to_hsv(r, g, b)
        if 0.06 <= h <= 0.13 and 0.38 <= s <= 0.58 and v >= 0.5:
            out[yy, xx, :3] = colorsys.hsv_to_rgb(0.985, s * 0.55, v * 0.97)
bg = Image.fromarray((out * 255).round().astype(np.uint8), 'RGBA')

# ---------- 2. мебель: (спрайт, x, y — левый верх интерьера, на полу?, коллизия: высота полосы основания или 0) ----------
# у верхней стены низ вещей ~165; ковёр, стол и диван — в середине; проход от двери (256..320) к плите свободен
F = [
    ('spr_barn_wall_shelf', 136, 26, False, 0),          # полка с банками над тумбой
    ('spr_window', 300, 34, False, 0),
    ('spr_house_shelf_cat', 384, 52, False, 0),
    ('spr_house_shelf_books', 452, 40, False, 0),
    ('spr_oven', 40, 97, True, 20),                      # плита — у неё стоит Мэгги
    ('spr_cooking_table', 104, 98, True, 14),            # тумба с раковиной
    ('spr_house_chest', 392, 120, True, 14),
    ('spr_house_wardrobe', 472, 84, True, 16),
    ('spr_carpet', 236, 252, True, 0),
    ('spr_coffee_table', 92, 262, True, 14),             # стол для чая
    ('spr_house_stool', 70, 284, True, 10),
    ('spr_house_stool', 160, 284, True, 10),
    ('spr_comode', 508, 196, True, 14),
    ('spr_house_sofa', 414, 280, True, 16),
    ('spr_flowerpot', 30, 330, True, 10),
    ('spr_house_flower_pot', 512, 346, True, 10),
]
SH = (0x1C, 0x10, 0x20, round(0.57 * 255))
deco, solid = [], []
for n, x, y, floor, hb in F:
    im, ox, oy, bb = sprite_img(n)
    L, T = x, y                                          # координаты заданы как левый верх картинки
    if floor and n != 'spr_carpet':
        w = bb[2] - bb[0] + 1; cx = L + (bb[0] + bb[2]) / 2; cy = T + bb[3] - 2
        sh = Image.new('RGBA', bg.size, (0, 0, 0, 0)); ImageDraw.Draw(sh).ellipse([cx - w * 0.45, cy - 5, cx + w * 0.45, cy + 5], fill=SH)
        bg.alpha_composite(sh)
    bg.alpha_composite(im, (L, T))
    if floor and n != 'spr_carpet':
        deco.append((n, L + ox, T + oy, T + bb[3] + 1))
    if hb:
        solid.append((L + bb[0], T + bb[3] + 1 - hb, L + bb[2] + 1, T + bb[3] + 1))
# чайник на плите (рисунок лесника, x0.75 — как его печка) и пар над ним
kt = Image.open(f'{AI}/ranger_interior/props/spr_fr_kettle.png').convert('RGBA')
kt = kt.resize((round(kt.width * 0.75), round(kt.height * 0.75)), Image.NEAREST)
KX, KY = 52, 103                                          # левый верх чайника на конфорке
bg.alpha_composite(kt, (KX, KY))
STEAM = (KX + kt.width - 3, KY + 4)

# ---------- 3. спрайт фона и объект комнаты ----------
gm_anim.sprite(P, 'spr_mgh_room', [rows(bg)], (0, 0), (0, 0, 575, 415), 0, FOLD)
deco_gml = ',\n    '.join(f'[{n}, {OX + x}, {OY + y}, {OY + b}, 0]' for n, x, y, b in deco)
deco_gml += f',\n    [spr_jh_steam, {OX + STEAM[0]}, {OY + STEAM[1]}, {OY + 166}, 1]'
gm_res.obj(P, 'obj_mgh_room', None, None, {
    (0, 0, 'Create_0.gml'): f'''// ===== ДОМ МЭГГИ — КОМНАТА (CREATE), b79: по образу дома лесника =====
// Фон spr_mgh_room в (192,62), глубина 250 — над слоем Background (400): стены и пол с рамкой, мебель Мэгги,
// плита с чайником. Вещи на полу ещё раз — obj_mz_deco с глубиной по низу; пар над чайником — анимация 4 кадра/с.
depth = 250;
var _d = [
    {deco_gml}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = irandom(7); }}
}}
''',
    (8, 0, 'Draw_0.gml'): 'draw_sprite(spr_mgh_room, 0, 192, 62);\n'}, solid=False)
gm_res.add_to_yyp(P, ['obj_mgh_room'])

# ---------- 4. Мэгги у плиты ----------
MX, MY = 54, 132                                          # левый верх Мэгги (32x56): ноги (70,187) перед плитой
Y = 'objects/obj_maggie_home/obj_maggie_home.yy'; s = rd(Y)
s, k = re.subn(r'"spriteId":\{\s*"name":"spr_coffee_table",\s*"path":"sprites/spr_coffee_table/spr_coffee_table.yy",\s*\}',
               '"spriteId":{\n    "name":"spr_maggie_idle_up",\n    "path":"sprites/spr_maggie_idle_up/spr_maggie_idle_up.yy",\n  }', s); assert k == 1
wr(Y, s)
c = rd('objects/obj_maggie_home/Create_0.gml')
i0 = c.index('chair_x = x - 14;'); i1 = c.index('near_player = false;')
c = c[:i0] + '''// b79: дом по образу дома лесника — Мэгги стоит у плиты спиной к нам (spr_maggie_idle_up, x,y — левый верх 32x56)
// и помешивает; пока говорит или Макс рядом — поворачивается к ней (spr_maggie_idle_down).
talking = false;
''' + c[i1:]
c = c.replace('// ===== МЭГГИ ДОМА: СИДИТ НА СТУЛЕ ЗА СТОЛОМ И ПЬЁТ ЧАЙ (CREATE) =====\n// Экземпляр — это стол (spr_coffee_table 65x41, x,y — левый верх; маска — низ стола, Макс в него упирается).\n'
              '// Стул, Мэгги, второй стул, чашка и пар рисуются в Draw. Сидячего спрайта у Мэгги нет: рисуем верх\n'
              '// spr_maggie_idle_right (голова и туловище) на стуле, а передний край сиденья и стол — поверх неё.\n// Временная сборка из имеющихся спрайтов — потом дорисуем.\n',
              '// ===== МЭГГИ ДОМА: СТОИТ У ПЛИТЫ И ГОТОВИТ (CREATE) =====\n', 1)
assert 'СТОИТ У ПЛИТЫ' in c
wr('objects/obj_maggie_home/Create_0.gml', c)
sub1('objects/obj_maggie_home/Step_0.gml', 'near_player = point_distance(x + 20, y + 30, _fx, _fy) < 70;',
     'near_player = point_distance(x + 16, y + 56, _fx, _fy) < 64;   // ноги Мэгги у плиты (b79)\n'
     'talking = false;\nwith (obj_ui_dialog_seq) if (array_length(pages) > 0 && page < array_length(pages) && pages[page].who == "maggie") other.talking = true;')
wr('objects/obj_maggie_home/Draw_0.gml', '''// ===== МЭГГИ ДОМА (DRAW), b79: у плиты спиной к нам — помешивает (покачивается на 1 px); говорит или Макс рядом — лицом =====
var _turn = talking || (near_player && !global.control_locked) || instance_exists(obj_ui_dialog_seq);
draw_set_alpha(0.35); draw_set_color(c_black); draw_ellipse(x + 5, y + 52, x + 27, y + 58, false); draw_set_alpha(1);
if (_turn) draw_sprite(spr_maggie_idle_down, 0, x, y);
else draw_sprite(spr_maggie_idle_up, 0, x + ((current_time div 260) mod 2), y);
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) draw_hint("[E] Поговорить", x + 16, y - 4, true);
''')

# ---------- 5. вход и выход ----------
sub1('objects/obj_maggie_house_door/Create_0.gml', 'rm_maggie_house, 200, 423);',
     'rm_maggie_house, 464, 381);   // ноги (480,428) = вход (288,366) интерьера (b79)')
wr('objects/obj_maggie_house_exit/Create_0.gml', '''// ===== ВЫХОД ИЗ ДОМА МЭГГИ — шагом вниз по дорожке (b79), в деревню перед дверью дома Мэгги =====
door_init(448, 440, 512, 478, "down", rm_village, 423, 626);
''')

# ---------- 6. комната ----------
R = 'rooms/rm_maggie_house/rm_maggie_house.yy'; r = rd(R)
KEEP = ['inst_MGH_SPAWN', 'inst_MGH_MAGGIE', 'inst_MGH_EXIT']
out, skip = [], False
for ln in r.split('\n'):
    if '"$GMRTileLayer"' in ln: skip = True
    if skip and '"$GMRBackgroundLayer"' in ln: skip = False
    if skip: continue
    if ('"$GMRInstance"' in ln or '{"name":"inst_MGH_' in ln) and not any(f'"{k}"' in ln for k in KEEP): continue
    out.append(ln)
r = '\n'.join(out); assert 'GMRTileLayer' not in r
r, k = re.subn(r'("name":"inst_MGH_MAGGIE".*?"x":)[-\d.]+,"y":[-\d.]+', rf'\g<1>{OX + MX}.0,"y":{OY + MY}.0', r); assert k == 1
r, k = re.subn(r'("name":"inst_MGH_EXIT".*?"scaleX":)[-\d.]+(,"scaleY":[-\d.]+,"x":)[-\d.]+,"y":[-\d.]+', r'\g<1>1.0\g<2>448.0,"y":448.0', r); assert k == 1
r = r.replace('"enableViews":false', '"enableViews":true', 1)
v0 = '{"hborder":32,"hport":768,"hspeed":-1,"hview":768,"inherit":false,"objectId":null,"vborder":32,"visible":false,"vspeed":-1,"wport":1366,"wview":1366,'
assert v0 in r
r = r.replace(v0, '{"hborder":32,"hport":540,"hspeed":-1,"hview":540,"inherit":false,"objectId":null,"vborder":32,"visible":true,"vspeed":-1,"wport":960,"wview":960,', 1)
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%s,"scaleY":%s,"x":%.1f,"y":%.1f,},')
WALLS = [(0, 0, 576, FLOOR), (0, FLOOR, 24, 388), (552, FLOOR, 576, 388), (0, 388, 256, 416), (320, 388, 576, 416), (256, 416, 320, 448)]
add = [('inst_MGH_ROOM', TPL % ('inst_MGH_ROOM', 'inst_MGH_ROOM', 'obj_mgh_room', 'obj_mgh_room', 'obj_mgh_room', '1.0', '1.0', 0, 0))]
for i, (a1, b1, a2, b2) in enumerate(WALLS + solid):
    nm = f'inst_MGH_W{i:02d}'
    add.append((nm, TPL % (nm, nm, 'obj_wall', 'obj_wall', 'obj_wall', repr((a2 - a1) / 32), repr((b2 - b1) / 32), OX + a1, OY + b1)))
a0 = r.index('"%Name":"Instances"'); b0 = r.index('"instances":[', a0) + len('"instances":[')
r = r[:b0] + ''.join('\n        ' + ln for _, ln in add) + r[b0:]
b0 = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b0] + ''.join(f'\n    {{"name":"{nm}","path":"{R}",}},' for nm, _ in add) + r[b0:]
wr(R, r)
sub1('rooms/rm_maggie_house/RoomCreationCode.gml', '// Дом Мэгги (собран на основе дома Макс, мебель расставлена иначе — потом дорисуем)',
     '// Дом Мэгги (b79): по образу дома лесника — комната с рамкой по центру, Мэгги у плиты.')
print('b79: дом Мэгги по образу дома лесника,', len(deco), 'вещей на полу,', len(solid), 'коллизий')
