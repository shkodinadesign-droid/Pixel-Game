#!/usr/bin/env python3
# Партия 74 (12-28): дом Джастина и дедушки по рисунку автора (Justin_Interior_GameMaker.zip / Justin_Sprites.zip ->
# art_incoming/justin_interior). Заменяет мебель-копию дома Мэгги.
#  - Фон spr_jhh_room = room/interior.png в (192,62); вещи на полу ещё раз — obj_mz_deco с глубиной по низу.
#    Коллизии — obj_wall по основаниям, ковёр проходим, проход от двери по центру свободен.
#  - Анимации 4 кадра/с: огонь в печи, пар над чайником, мерцание света поверх сцены (Draw End).
#  - obj_justin_home: Джастин стоит у ковра и чистит подкову (spr_jh_polish); пока идёт разговор — spr_jh_justin.
#    Логика разговоров (scr_chapter2) не тронута.
#  - Вход снизу по центру: Макс ногами в (288,366) интерьера, лицом вверх; выход — шаг вниз по дорожке.
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b74_justin_interior.py
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; A = f'{ROOT}/art_incoming/justin_interior'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert 'spr_jhh_room' not in rd('max_farm_demo.yyp'), 'b74 уже применён'
FOLD = ('characters', 'folders/Sprites/characters.yy')
OX, OY = 192, 62
rows = art.rows
def strip(path, n=8):
    im = Image.open(path).convert('RGBA'); w = im.width // n
    return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(n)]

# ---------- 1. спрайты ----------
gm_anim.sprite(P, 'spr_jhh_room', [rows(Image.open(f'{A}/room/interior.png'))], (0, 0), (0, 0, 575, 415), 0, FOLD)
PROPS = ['spr_jh_bed_justin', 'spr_jh_bed_grandpa', 'spr_jh_chest', 'spr_jh_lamp', 'spr_jh_stove', 'spr_jh_cupboard', 'spr_jh_logs',
         'spr_jh_table', 'spr_jh_bread', 'spr_jh_mug', 'spr_jh_stool', 'spr_jh_rocker', 'spr_jh_drawers', 'spr_jh_book',
         'spr_jh_sewing', 'spr_jh_slippers', 'spr_jh_bench', 'spr_jh_brush', 'spr_jh_boots']
for n in PROPS:
    im = Image.open(f'{A}/props/{n}.png').convert('RGBA'); w, h = im.size
    gm_anim.sprite(P, n, [rows(im)], (w // 2, h), (max(0, w // 2 - 10), max(0, h - 10), min(w - 1, w // 2 + 9), h - 1), 0, FOLD)
# Джастин: покой 32x56 и с подковой 48x64, привязка к ногам одинакова; маска — ступни
gm_anim.sprite(P, 'spr_jh_justin', [rows(Image.open(f'{A}/props/spr_jh_justin.png'))], (16, 56), (6, 48, 25, 55), 0, FOLD)
gm_anim.sprite(P, 'spr_jh_polish', strip(f'{A}/anim/spr_jh_polish_strip8.png'), (24, 64), (14, 56, 33, 63), 4, FOLD)
gm_anim.sprite(P, 'spr_jh_fire', strip(f'{A}/anim/spr_jh_fire_strip8.png'), (16, 24), (0, 0, 31, 23), 4, FOLD)
gm_anim.sprite(P, 'spr_jh_steam', strip(f'{A}/anim/spr_jh_steam_strip8.png'), (16, 48), (0, 0, 31, 47), 4, FOLD)
gm_anim.sprite(P, 'spr_jh_light', strip(f'{A}/anim/spr_jh_light_strip8.png'), (0, 0), (0, 0, 575, 415), 4, FOLD)

# ---------- 2. мебель, анимации, коллизии (координаты интерьера; привязка — середина низа) ----------
# (спрайт, x, y, base — низ вещи, на которой стоит, для глубины, анимирован). Конь, уздечка, полка, окно,
# чайник и ковёр — на стене/полу, остаются только в фоне.
DECO = [('spr_jh_bed_justin', 67, 219, 219, 0), ('spr_jh_bed_grandpa', 207, 219, 219, 0),
        ('spr_jh_chest', 137, 158, 158, 0), ('spr_jh_lamp', 150, 119, 158, 0),
        ('spr_jh_stove', 401, 154, 154, 0), ('spr_jh_fire', 401, 135, 154, 1), ('spr_jh_steam', 390, 62, 155, 1),
        ('spr_jh_cupboard', 502, 155, 155, 0), ('spr_jh_logs', 329, 158, 158, 0),
        ('spr_jh_table', 464, 273, 273, 0), ('spr_jh_bread', 464, 225, 273, 0), ('spr_jh_mug', 428, 219, 273, 0), ('spr_jh_mug', 500, 219, 273, 0),
        ('spr_jh_stool', 427, 307, 307, 0), ('spr_jh_stool', 502, 307, 307, 0),
        ('spr_jh_rocker', 76, 339, 339, 0), ('spr_jh_drawers', 144, 328, 328, 0), ('spr_jh_book', 145, 290, 328, 0),
        ('spr_jh_sewing', 118, 361, 361, 0), ('spr_jh_slippers', 75, 361, 361, 0),
        ('spr_jh_bench', 478, 369, 369, 0), ('spr_jh_brush', 510, 346, 369, 0), ('spr_jh_boots', 417, 379, 379, 0)]
SOLID = [(37, 116, 97, 219), (177, 116, 237, 219), (106, 128, 168, 158), (361, 116, 441, 154), (462, 116, 542, 155),
         (305, 130, 355, 158), (408, 240, 520, 273), (412, 295, 442, 307), (487, 295, 517, 307), (50, 315, 102, 339),
         (118, 305, 170, 328), (99, 349, 137, 361), (427, 355, 529, 369), (407, 369, 427, 379)]
WALLS = [(0, 0, 576, 116), (0, 116, 24, 388), (552, 116, 576, 388), (0, 388, 256, 416), (320, 388, 576, 416), (256, 416, 320, 448)]

deco_gml = ',\n    '.join(f'[{s}, {OX + x}, {OY + y}, {OY + b}, {a}]' for s, x, y, b, a in DECO)
gm_res.obj(P, 'obj_jhh_room', None, None, {
    (0, 0, 'Create_0.gml'): f'''// ===== ДОМ ДЖАСТИНА — КОМНАТА (CREATE), рисунок автора (b74) =====
// Фон spr_jhh_room (room/interior.png) в (192,62), глубина 250 — над слоем Background (400). Вещи на полу —
// ещё раз obj_mz_deco с глубиной по низу; огонь и пар — анимации 4 кадра/с. Свет — Draw End, последним.
depth = 250;
t = 0;
var _d = [
    {deco_gml}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = irandom(7); }}
}}
''',
    (3, 0, 'Step_0.gml'): 't++;\n',
    (8, 0, 'Draw_0.gml'): 'draw_sprite(spr_jhh_room, 0, 192, 62);\n',
    (8, 73, 'Draw_73.gml'): '''// ===== ДОМ ДЖАСТИНА (DRAW END): мерцание света печи и лампы — слой автора, обычное смешивание =====
draw_sprite(spr_jh_light, (t div max(1, round(game_get_speed(gamespeed_fps) / 4))) mod 8, 192, 62);
'''}, solid=False)
gm_res.add_to_yyp(P, ['obj_jhh_room'])

# ---------- 3. Джастин с подковой ----------
JY = 'objects/obj_justin_home/obj_justin_home.yy'; s = rd(JY)
s, k = re.subn(r'"spriteId":\{\s*"name":"spr_coffee_table",\s*"path":"sprites/spr_coffee_table/spr_coffee_table.yy",\s*\}',
               '"spriteId":{\n    "name":"spr_jh_polish",\n    "path":"sprites/spr_jh_polish/spr_jh_polish.yy",\n  }', s); assert k == 1
wr(JY, s)
wr('objects/obj_justin_home/Create_0.gml', '''// ===== ДЖАСТИН ДОМА: ЧИСТИТ ПОДКОВУ У КОВРА (CREATE) =====
// Рисунок автора b74: spr_jh_polish (8 кадров, 4 кадра/с), x,y — ноги; пока идёт разговор — spr_jh_justin.
// «Геройские будни»: Макс заходит рассказать о приключении — Джастин заговаривает сам (justin_home_pages,
// scr_chapter2), в конце советует поливалки изобретателя и доктора -> событие ch2_justin_home.
ch2_init(); forest_episode_init();
depth = -bbox_bottom;
image_speed = 1;
talking = false;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем Джастин заговорит
''')
sub1('objects/obj_justin_home/Step_0.gml', 'near_player = false;\nif (!instance_exists(obj_max)) exit;',
     'talking = instance_exists(obj_ui_dialog_seq);   // во время разговора откладывает подкову\nnear_player = false;\nif (!instance_exists(obj_max)) exit;')
sub1('objects/obj_justin_home/Step_0.gml', 'near_player = point_distance(x + 20, y + 30, _fx, _fy) < 70;',
     'near_player = point_distance(x, y, _fx, _fy) < 70;')
wr('objects/obj_justin_home/Draw_0.gml', '''// ===== ДЖАСТИН ДОМА (DRAW) =====
if (talking) draw_sprite(spr_jh_justin, 0, x, y);
else draw_self();
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) draw_hint("[E] Поговорить", x, y - 58, true);
''')

# ---------- 4. вход и выход ----------
sub1('objects/obj_justin_house_door/Create_0.gml', 'door_init(368, 248, 408, 290, "up", rm_justin_house, 200, 423);',
     'door_init(368, 248, 408, 290, "up", rm_justin_house, 464, 381);   // ноги (480,428) = вход (288,366) интерьера')
sub1('objects/obj_justin_house_exit/Create_0.gml', 'door_init(150, 482, 300, 540, "down", rm_village, 372, 246);',
     'door_init(448, 440, 512, 478, "down", rm_village, 372, 246);   // низ дорожки (проём 256..320 интерьера)')

# ---------- 5. комната ----------
R = 'rooms/rm_justin_house/rm_justin_house.yy'; r = rd(R)
KEEP = ['inst_JNH_SPAWN', 'inst_JNH_MAGGIE', 'inst_JNH_EXIT']
out, skip = [], False
for ln in r.split('\n'):
    if '"$GMRTileLayer"' in ln: skip = True
    if skip:
        if ln.rstrip().endswith('"x":0,"y":0,},'): skip = False
        continue
    if ('"$GMRInstance"' in ln or '{"name":"inst_JNH_' in ln) and not any(f'"{k}"' in ln for k in KEEP): continue
    out.append(ln)
r = '\n'.join(out); assert 'GMRTileLayer' not in r
r, k = re.subn(r'("name":"inst_JNH_MAGGIE".*?"x":)[-\d.]+,"y":[-\d.]+', r'\g<1>547.0,"y":335.0', r); assert k == 1
r, k = re.subn(r'("name":"inst_JNH_EXIT".*?"scaleX":)[-\d.]+(,"scaleY":[-\d.]+,"x":)[-\d.]+,"y":[-\d.]+', r'\g<1>1.0\g<2>448.0,"y":448.0', r); assert k == 1
r = r.replace('"enableViews":false', '"enableViews":true', 1)
v0 = '{"hborder":32,"hport":768,"hspeed":-1,"hview":768,"inherit":false,"objectId":null,"vborder":32,"visible":false,"vspeed":-1,"wport":1366,"wview":1366,'
assert v0 in r
r = r.replace(v0, '{"hborder":32,"hport":540,"hspeed":-1,"hview":540,"inherit":false,"objectId":null,"vborder":32,"visible":true,"vspeed":-1,"wport":960,"wview":960,', 1)
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%s,"scaleY":%s,"x":%.1f,"y":%.1f,},')
add = [('inst_JNH_ROOM', TPL % ('inst_JNH_ROOM', 'inst_JNH_ROOM', 'obj_jhh_room', 'obj_jhh_room', 'obj_jhh_room', '1.0', '1.0', 0, 0))]
for i, (x1, y1, x2, y2) in enumerate(WALLS + SOLID):
    nm = f'inst_JNH_W{i:02d}'
    add.append((nm, TPL % (nm, nm, 'obj_wall', 'obj_wall', 'obj_wall', repr((x2 - x1) / 32), repr((y2 - y1) / 32), OX + x1, OY + y1)))
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + ln for _, ln in add) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{nm}","path":"{R}",}},' for nm, _ in add) + r[b:]
wr(R, r)
sub1('rooms/rm_justin_house/RoomCreationCode.gml', '// Дом Джастина — пока копия дома Мэгги (потом дорисуем свою мебель)',
     '// Дом Джастина и дедушки: интерьер автора (b74) — две кровати, печь, стол с хлебом, Джастин чистит подкову.')
print('b74: дом Джастина по рисунку автора')
