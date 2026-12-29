# b92: медовая лавка с медвежонком и всё, что её касается, — на 96 px (3 клетки) выше, над уровнем дома Мадам Бамбан.
# Запускать после b91. Сдвигается группа целиком: лавка (медвежонок и пчёлы у вывески идут за ней сами), два улья,
# стол с мёдом, две грядки лаванды, их маски и пчёлы над ульями; площадка плитки перед прилавком удлиняется вверх
# (шаг сетки 16 px, шов незаметен), контактные тени переносятся вместе с предметами. Ёлки, стоявшие над лавкой,
# встают на освободившееся место слева от площадки, две ёлки и пучки травы с новой площадки убраны.
# python3 b92_lt_apiary_up.py <project> <art_incoming/lower_town>
import sys, os, re, glob
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
DY = -96
ROOM = f'{P}/rooms/rm_lower_town/rm_lower_town.yy'

# --- экземпляры в комнате: (id, объект, было, стало | None — убрать)
MOVES = [
    ('inst_LT_030',  'obj_lt_honey_kiosk',   (960, 690), (960, 690 + DY)),
    ('inst_49949DD9', 'obj_vn_pine',         (747, 596), (747, 692)),
    ('inst_65C533B0', 'obj_vn_pine',         (799, 604), (799, 700)),
    ('inst_2BEF611F', 'obj_vn_pine',         (855, 610), (855, 706)),
    ('inst_73BD2699', 'obj_vn_flowers_orange', (855, 620), (855, 716)),
    ('inst_LT_046',  'obj_vn_lupine',        (802, 691), (770, 728)),
    ('inst_LT_044',  'obj_vn_lupine',        (864, 576), (872, 650)),
    ('inst_1E57062A', 'obj_vn_pine',         (928, 576), None),
    ('inst_4F28831', 'obj_vn_pine',          (991, 593), None),
    ('inst_50B6AF84', 'obj_vn_grass_01',     (960, 608), None),
    ('inst_F7D98D9', 'obj_vn_grass_01',      (1024, 608), None),
]
s = open(ROOM).read()
def inst_re(name): return re.compile(r'\{"\$GMRInstance":"v4","%Name":"' + name + r'",[^\n]*?"objectId":\{"name":"([^"]+)",[^\n]*?"x":(-?[\d.]+),"y":(-?[\d.]+),\},')
for iid, obj, fr, to in MOVES:
    m = inst_re(iid).search(s)
    if not m: assert to is None, iid; continue                 # уже убран
    assert m.group(1) == obj, (iid, m.group(1))
    x, y = float(m.group(2)), float(m.group(3))
    if to and (x, y) == to: continue
    assert (x, y) == fr, (iid, x, y)
    if to is None:
        s = s[:m.start()] + s[m.end():]
        s = re.sub(r'\s*\{"name":"' + iid + r'","path":"rooms/rm_lower_town/rm_lower_town.yy",\},', '', s)
    else:
        nb = re.sub(r'"x":-?[\d.]+,"y":-?[\d.]+,\},$', f'"x":{float(to[0])},"y":{float(to[1])},}},', m.group(0))
        s = s[:m.start()] + nb + s[m.end():]
s = re.sub(r'\n[ \t]*\n', '\n', s)
open(ROOM, 'w').write(s)

# --- obj_ltq_decor: украшения и маски группы
cp = f'{P}/objects/obj_ltq_decor/Create_0.gml'; c = open(cp).read()
PIECES = {'LQ068': ('spr_ltq_hive', 865, 625, -673), 'LQ069': ('spr_ltq_hive', 811, 636, -684),
          'LQ073': ('spr_ltq_honey', 985, 682, -727), 'LQ074': ('spr_ltq_lavender', 835, 689, -727),
          'LQ075': ('spr_ltq_lavender', 752, 689, -727)}
for k, (sp, x, y, d) in PIECES.items():
    old = f'[{sp}, {x}, {y}, 1, {d}], // {k}'; new = f'[{sp}, {x}, {y + DY}, 1, {d - DY}], // {k} (b92: выше на {-DY})'
    if new not in c: assert c.count(old) == 1, old; c = c.replace(old, new)
WALLS = {'LQ068': (872, 664, 34, 9), 'LQ069': (818, 675, 34, 9), 'LQ073': (990, 719, 43, 8),
         'LQ074': (841, 721, 58, 6), 'LQ075': (758, 721, 58, 6)}
for k, (x, y, w, h) in WALLS.items():
    old = f'[{x}, {y}, {w}, {h}], // {k}'; new = f'[{x}, {y + DY}, {w}, {h}], // {k} (b92)'
    if new not in c: assert c.count(old) == 1, old; c = c.replace(old, new)
for old, new in (('[spr_nature_lupine, 890, 552, 1, -552], // LQ059', '[spr_nature_lupine, 876, 676, 1, -676], // LQ059 (b92: из-под улья)'),
                 ('    [spr_nature_flowers_orange, 1011, 587, 1, -587], // LQ063\n', '')):
    if old in c: c = c.replace(old, new)
open(cp, 'w').write(c)

bp = f'{P}/objects/obj_lt_bees/Draw_0.gml'; b = open(bp).read()
ob, nb = 'var _ltq_hives = [[874,639], [822,651], [867,680]];', f'var _ltq_hives = [[874,{639 + DY}], [822,{651 + DY}], [867,{680 + DY}]];   // b92: ульи выше на {-DY}'
if nb not in b: assert b.count(ob) == 1; open(bp, 'w').write(b.replace(ob, nb))

# --- земля: площадка перед прилавком длиннее вверх (X 884..1040; сдвиг кратен шагу плитки 16)
g = Image.open(f'{A}/art/ground/spr_ltq_ground_detail.png').convert('RGBA'); gp = g.load(); src = g.copy().load()
TOP, EDGE, LOW = 664, 28, 733                                  # верх площадки, толщина бордюра, начало стыка с дорожкой
for y in range(TOP + DY, TOP + EDGE):
    r = y - DY
    if y >= TOP + DY + EDGE:
        while r >= LOW: r -= 32
    for x in range(884, 1041): gp[x, y] = src[x, r]

# --- тени: (рамка пятна, сдвиг) — None убирает тень ёлок, на месте которых теперь плитка
sh = Image.open(f'{A}/art/ground/spr_ltq_ground_shading.png').convert('RGBA'); sp_ = sh.load()
BLOBS = [((921, 679, 1007, 697), DY), ((868, 666, 916, 676), DY), ((814, 677, 862, 687), DY),   # лавка, ульи
         ((756, 718, 824, 732), DY), ((839, 718, 907, 732), DY), ((989, 720, 1041, 730), DY),   # лаванда, стол
         ((731, 589, 773, 603), 96), ((783, 597, 825, 611), 96), ((839, 603, 881, 617), 96),    # ёлки вниз
         ((912, 569, 954, 583), None), ((975, 586, 1017, 600), None)]
cut = []
for (x0, y0, x1, y1), dy in BLOBS:
    cut.append(([(x, y, sp_[x, y]) for y in range(y0, y1 + 1) for x in range(x0, x1 + 1) if sp_[x, y][3]], dy))
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1): sp_[x, y] = (0, 0, 0, 0)
for pts, dy in cut:
    if dy is None: continue
    for x, y, v in pts: sp_[x, y + dy] = v

for name, im in (('spr_ltq_ground_detail', g), ('spr_ltq_ground_shading', sh)):
    for f in glob.glob(f'{P}/sprites/{name}/*.png') + glob.glob(f'{P}/sprites/{name}/layers/*/*.png'): im.save(f)
print('b92 ok')
