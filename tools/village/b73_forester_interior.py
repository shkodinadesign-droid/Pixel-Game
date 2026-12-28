#!/usr/bin/env python3
# Партия 73 (12-28): дом лесника по рисунку автора (Ranger_Interior_GameMaker.zip / Ranger_Sprites.zip ->
# art_incoming/ranger_interior). Заменяет мебель Джастина и временный камин b69.
#  - Фон spr_frh_room = room/interior.png (мебель и тени нарисованы) в (192,62); вещи на полу ещё раз — obj_mz_deco
#    с глубиной по низу (Макс заходит за стол, кровать, комод). Коллизии — obj_wall по основаниям, ковёр проходим.
#  - Анимации 4 кадра/с: огонь в печке, пар над чайником, спящий лисёнок, свет (lights — последним, обычная альфа).
#  - Лесник obj_forester пьёт чай (spr_fr_tea) у ковра; пока говорит — статичный spr_fr_keeper.
#  - Вход снизу по центру: Макс ногами в (288,366) интерьера, лицом вверх; выход — шаг вниз по дорожке.
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b73_forester_interior.py
import os, re, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; A = f'{ROOT}/art_incoming/ranger_interior'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert 'spr_frh_room' not in rd('max_farm_demo.yyp'), 'b73 уже применён'
FOLD = ('characters', 'folders/Sprites/characters.yy')
OX, OY = 192, 62
rows = art.rows
def strip(path, n=8):
    im = Image.open(path).convert('RGBA'); w = im.width // n
    return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(n)]

# ---------- 1. спрайты ----------
gm_anim.sprite(P, 'spr_frh_room', [rows(Image.open(f'{A}/room/interior.png'))], (0, 0), (0, 0, 575, 415), 0, FOLD)
PROPS = ['spr_fr_stove', 'spr_fr_logs', 'spr_fr_bed', 'spr_fr_drawers', 'spr_fr_lamp', 'spr_fr_boots', 'spr_fr_pack', 'spr_fr_fern',
         'spr_fr_desk', 'spr_fr_map', 'spr_fr_mug', 'spr_fr_stool', 'spr_fr_harvest', 'spr_fr_rod', 'spr_fr_keeper']
for n in PROPS:
    im = Image.open(f'{A}/props/{n}.png').convert('RGBA'); w, h = im.size
    gm_anim.sprite(P, n, [rows(im)], (w // 2, h), (max(0, w // 2 - 10), max(0, h - 10), min(w - 1, w // 2 + 9), h - 1), 0, FOLD)
for n, (w, h) in {'spr_fr_tea': (48, 64), 'spr_fr_fire': (32, 24), 'spr_fr_steam': (32, 48), 'spr_fr_fox_sleep': (48, 40)}.items():
    bb = (14, 54, 33, 63) if n == 'spr_fr_tea' else (0, 0, w - 1, h - 1)
    gm_anim.sprite(P, n, strip(f'{A}/anim/{n}_strip8.png'), (w // 2, h), bb, 4, FOLD)
gm_anim.sprite(P, 'spr_fr_lights', strip(f'{A}/anim/spr_fr_lights_strip8.png'), (0, 0), (0, 0, 575, 415), 4, FOLD)

# ---------- 2. мебель, анимации, коллизии (координаты интерьера; привязка — середина низа) ----------
# (спрайт, x, y, base — низ вещи, на которой стоит, для глубины, анимирован)
DECO = [('spr_fr_stove', 92, 155, 155, 0), ('spr_fr_fire', 92, 134, 155, 1), ('spr_fr_steam', 127, 67, 156, 1),
        ('spr_fr_logs', 161, 155, 155, 0), ('spr_fr_fox_sleep', 211, 156, 156, 1),
        ('spr_fr_bed', 486, 238, 238, 0), ('spr_fr_drawers', 408, 153, 153, 0), ('spr_fr_lamp', 400, 109, 153, 0),
        ('spr_fr_boots', 369, 366, 366, 0), ('spr_fr_pack', 397, 364, 364, 0), ('spr_fr_fern', 51, 240, 240, 0),
        ('spr_fr_desk', 151, 269, 269, 0), ('spr_fr_map', 149, 229, 269, 0), ('spr_fr_lamp', 112, 221, 269, 0), ('spr_fr_mug', 188, 219, 269, 0),
        ('spr_fr_stool', 167, 304, 304, 0), ('spr_fr_harvest', 91, 292, 292, 0), ('spr_fr_rod', 57, 359, 359, 0),
        ('spr_fr_logs', 105, 361, 361, 0), ('spr_fr_drawers', 488, 347, 347, 0), ('spr_fr_harvest', 475, 305, 347, 0),
        ('spr_fr_lamp', 508, 303, 347, 0), ('spr_fr_fern', 431, 346, 346, 0)]
SOLID = [(52, 112, 132, 155), (135, 135, 187, 155), (193, 144, 229, 156), (380, 125, 436, 153), (448, 132, 524, 238),
         (357, 356, 381, 366), (379, 350, 415, 364), (33, 224, 69, 240), (96, 232, 206, 269), (150, 292, 184, 304),
         (71, 280, 111, 292), (47, 347, 67, 359), (79, 343, 131, 361), (460, 317, 516, 347), (413, 330, 449, 346)]
WALLS = [(0, 0, 576, 112), (0, 112, 24, 388), (552, 112, 576, 388), (0, 388, 256, 416), (320, 388, 576, 416), (256, 416, 320, 448)]

deco_gml = ',\n    '.join(f'[{s}, {OX + x}, {OY + y}, {OY + b}, {a}]' for s, x, y, b, a in DECO)
gm_res.obj(P, 'obj_frh_room', None, None, {
    (0, 0, 'Create_0.gml'): f'''// ===== ДОМ ЛЕСНИКА — КОМНАТА (CREATE), рисунок автора (b73) =====
// Фон spr_frh_room (room/interior.png) в (192,62), глубина 250 — над слоем Background (400). Вещи на полу —
// ещё раз obj_mz_deco с глубиной по низу; огонь, пар и лисёнок — анимации 4 кадра/с. Свет — Draw End, последним.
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
    (8, 0, 'Draw_0.gml'): 'draw_sprite(spr_frh_room, 0, 192, 62);\n',
    (8, 73, 'Draw_73.gml'): '''// ===== ДОМ ЛЕСНИКА (DRAW END): свет лампы и печки — слой автора, обычное смешивание =====
draw_sprite(spr_fr_lights, (t div max(1, round(game_get_speed(gamespeed_fps) / 4))) mod 8, 192, 62);
'''}, solid=False)
gm_res.add_to_yyp(P, ['obj_frh_room'])

# ---------- 3. лесник с чаем ----------
FY = 'objects/obj_forester/obj_forester.yy'; s = rd(FY)
s, k = re.subn(r'"spriteId":\{\s*"name":"spr_forester_idle",\s*"path":"sprites/spr_forester_idle/spr_forester_idle.yy",\s*\}',
               '"spriteId":{\n    "name":"spr_fr_tea",\n    "path":"sprites/spr_fr_tea/spr_fr_tea.yy",\n  }', s); assert k == 1
wr(FY, s)
wr('objects/obj_forester/Create_0.gml', '''// ===== ЛЕСНИК (CREATE) — дом лесника rm_forester_house =====
// При первом заходе заговаривает сам (forester_pages, scr_forest_episode): лес дальше опасен, будь готова к бою,
// дарит снадобье подорожника -> событие forester_gift. Рисунок автора b73: пьёт чай у ковра (spr_fr_tea, 4 кадра/с),
// пока говорит — статичный spr_fr_keeper; портрет в диалоге — spr_forester_face.
forest_episode_init();
depth = -bbox_bottom;
image_speed = 1;
talking = false;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем лесник заговорит
''')
sub1('objects/obj_forester/Step_0.gml', '''// моргание: кадр 1 примерно на 0,12 с
blink_t -= 1;
if (blink_t <= 0) { image_index = 1; if (blink_t <= -7) { image_index = 0; blink_t = irandom_range(120, 260); } }

// жест, пока на экране его реплика
talking = false;
with (obj_ui_dialog_seq) {
    if (array_length(pages) > 0 && page < array_length(pages) && pages[page].who == "forester") {
        other.talking = true;
        other.gesture = variable_struct_exists(pages[page], "gesture") ? pages[page].gesture : 0;
    }
}''', '''// пока идёт разговор — ставит кружку и смотрит на Макс (spr_fr_keeper)
talking = instance_exists(obj_ui_dialog_seq);''')
wr('objects/obj_forester/Draw_0.gml', '''// ===== ЛЕСНИК (DRAW) =====
if (talking) draw_sprite(spr_fr_keeper, 0, x, y);
else draw_self();
if (near_player && global.forester_talk_done && !global.control_locked && !instance_exists(obj_ui_dialog_seq))
    draw_hint("[E] Поговорить", x, y - 54, true);
''')

# ---------- 4. вход и выход ----------
sub1('objects/obj_forester_house_door/Create_0.gml', 'door_init(774, 404, 820, 448, "up", rm_forester_house, 200, 423);',
     'door_init(774, 404, 820, 448, "up", rm_forester_house, 464, 381);   // ноги (480,428) = вход (288,366) интерьера')
wr('objects/obj_forester_house_exit/Create_0.gml', '''// ===== ВЫХОД ИЗ ДОМА ЛЕСНИКА — шагом вниз по дорожке, в Рощу перед дверью избушки =====
door_init(448, 440, 512, 478, "down", rm_mystic_forest, 781, 404);
''')

# ---------- 5. комната ----------
R = 'rooms/rm_forester_house/rm_forester_house.yy'; r = rd(R)
KEEP = ['inst_FRH_SPAWN', 'inst_FRH_FORESTER', 'inst_FRH_EXIT']
out, skip = [], False
for ln in r.split('\n'):
    if '"$GMRTileLayer"' in ln: skip = True
    if skip:
        if ln.rstrip().endswith('"x":0,"y":0,},'): skip = False
        continue
    if ('"$GMRInstance"' in ln or '{"name":"inst_FRH_' in ln) and not any(f'"{k}"' in ln for k in KEEP): continue
    out.append(ln)
r = '\n'.join(out); assert 'GMRTileLayer' not in r
r, k = re.subn(r'("name":"inst_FRH_FORESTER".*?"x":)[-\d.]+,"y":[-\d.]+', r'\g<1>440.0,"y":272.0', r); assert k == 1
r, k = re.subn(r'("name":"inst_FRH_EXIT".*?"scaleX":)[-\d.]+(,"scaleY":[-\d.]+,"x":)[-\d.]+,"y":[-\d.]+', r'\g<1>1.0\g<2>448.0,"y":448.0', r); assert k == 1
r = r.replace('"enableViews":false', '"enableViews":true', 1)
v0 = '{"hborder":32,"hport":768,"hspeed":-1,"hview":768,"inherit":false,"objectId":null,"vborder":32,"visible":false,"vspeed":-1,"wport":1366,"wview":1366,'
assert v0 in r
r = r.replace(v0, '{"hborder":32,"hport":540,"hspeed":-1,"hview":540,"inherit":false,"objectId":null,"vborder":32,"visible":true,"vspeed":-1,"wport":960,"wview":960,', 1)
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%s,"scaleY":%s,"x":%.1f,"y":%.1f,},')
add = [('inst_FRH_ROOM', TPL % ('inst_FRH_ROOM', 'inst_FRH_ROOM', 'obj_frh_room', 'obj_frh_room', 'obj_frh_room', '1.0', '1.0', 0, 0))]
for i, (x1, y1, x2, y2) in enumerate(WALLS + SOLID):
    nm = f'inst_FRH_W{i:02d}'
    add.append((nm, TPL % (nm, nm, 'obj_wall', 'obj_wall', 'obj_wall', repr((x2 - x1) / 32), repr((y2 - y1) / 32), OX + x1, OY + y1)))
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + ln for _, ln in add) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{nm}","path":"{R}",}},' for nm, _ in add) + r[b:]
wr(R, r)
sub1('rooms/rm_forester_house/RoomCreationCode.gml', '// Дом лесника в Роще (b69): мебель как у Джастина, камин, лесник.',
     '// Дом лесника в Роще: интерьер автора (b73) — печка, кровать, стол с картой, лесник с чаем у ковра.')

# ---------- 6. убрать временный камин b69 ----------
y = rd('max_farm_demo.yyp')
for n, kind in [('obj_forester_fireplace', 'objects'), ('spr_forester_fireplace', 'sprites')]:
    if os.path.exists(f'{P}/{kind}/{n}'): shutil.rmtree(f'{P}/{kind}/{n}')
    y, k = re.subn(r'\n\s*\{"id":\{"name":"' + n + r'","path":"' + kind + '/' + n + '/' + n + r'\.yy",\},\},', '', y); assert k == 1, n
wr('max_farm_demo.yyp', y)
print('b73: дом лесника по рисунку автора')
