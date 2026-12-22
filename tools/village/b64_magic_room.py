# b64 (часть 2): лес магии — большая комната rm_magic_path (12-21, просьба игрока).
# Было: 40x50 клеток, тропа вправо и вниз, всё. Стало: 96x72 клетки (3072x2304), каменистая тропа шириной 2
# с развилками, петлёй и тупиками-опушками. Чем дальше и ниже — тем сложнее (как шахта в Stardew):
#   A = ПЕРВЫЙ УРОВЕНЬ по ТЗ боя (от входа до поляны Гилберта): Пуф, ровно 4 Шиша (пара в тупике A2, пара на тропе
#       к Гилберту), Гилберт; пуфиков и сильных врагов нет.
#   A (вход, легко):  тропа вправо -> вниз (погоня за Пуфом), опушка Мау слева сверху, полянка с сундуком,
#                     развилка F1: запад -> опушка A2 (2 гоблина, сундук); восток -> поляна Гилберта;
#                     юг -> опушка B1.
#   B (средне):       поляна B1 (3 гоблина) — петля на восток к развилке F2; F2 -> опушка B2 (пуфики + гоблин,
#                     сундук); на петле 2 пуфика.
#   C (сложно, ниже y=1750 — враги «сильные», tier 2): поляна C1 (3 гоблина), тупик C2 (сундук, охрана),
#                     конец тропы справа — obj_magic_path_end («дальше лес магии»).
# Лес: деревья игрока obj_magic_tree_1..8 + кривые obj_mystic_tree_twisted_a/b, НЕ впритык (шаг ~80 px),
# между ними подлесок. Земля — tls_magic_stone (тёмная трава, каменистая тропа). Темнота, фиолетовое свечение
# и светлячки — obj_mystic_forest (Create/Draw_73).
# Запуск один раз (GameMaker закрыт): python3 tools/village/b64_magic_room.py [папка_для_картинки_раскладки]
import os, re, sys, random, math
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gmtiles
P = os.path.abspath(os.path.join(HERE, '..', '..', 'max_farm_demo'))
ROOM = 'rm_magic_path'; RP = f'{P}/rooms/{ROOM}/{ROOM}.yy'
r = open(RP).read()
assert 'inst_B64_' not in r, 'b64 уже применён'
rnd = random.Random(64)
W, H = 96, 72
TIER2_Y = 1750                                    # ниже — сильные враги (scr_battle magic_tier)

# ---------- карта: тропа (ширина 2 клетки), опушки ----------
dirt = set(); glade = set()
def seg(a, b):
    (x0, y0), (x1, y1) = a, b
    assert x0 == x1 or y0 == y1, (a, b)
    for x in range(min(x0, x1), max(x0, x1) + 2):
        for y in range(min(y0, y1), max(y0, y1) + 2):
            if 0 <= x < W and 0 <= y < H: dirt.add((x, y))
def path(*pts):
    for a, b in zip(pts, pts[1:]): seg(a, b)
CLEAR = {}
def clearing(name, cx, cy, rx, ry=None):
    ry = ry or rx * 0.8; CLEAR[name] = (cx, cy, rx, ry)
    for y in range(H):
        for x in range(W):
            if ((x + 0.5 - cx) / rx) ** 2 + ((y + 0.5 - cy) / ry) ** 2 <= 1: glade.add((x, y))
# зона A
path((0, 12), (18, 12), (18, 27))                 # вход -> вниз (погоня за Пуфом)
path((9, 12), (9, 8)); clearing('A1', 9.5, 6.5, 5, 3.6)            # опушка Мау (слева сверху)
path((18, 18), (24, 18)); clearing('GL', 27.5, 18.5, 4, 3.4)       # полянка с сундуком
path((18, 27), (7, 27), (7, 38)); clearing('A2', 8, 41.5, 5.5, 4.4)  # развилка F1 -> запад, тупик
path((18, 27), (36, 27), (36, 20), (45, 20)); clearing('G', 50, 21, 6, 4.6)   # F1 -> восток, Гилберт
# зона B
path((18, 27), (18, 44), (26, 44)); clearing('B1', 31, 45.5, 6, 4.6)          # F1 -> юг
path((55, 20), (62, 20), (62, 46))                                            # от Гилберта вниз к F2 (62,34)
path((62, 34), (78, 34), (78, 30)); clearing('B2', 80, 26, 6, 4.4)            # F2 -> восток, тупик
path((36, 46), (62, 46))                                                      # петля B1 <-> F2
# зона C
path((62, 46), (62, 58), (74, 58)); clearing('C1', 79, 59.5, 6, 4.6)
path((62, 58), (50, 58), (50, 63)); clearing('C2', 47.5, 66, 5, 3.8)          # тупик
path((84, 58), (92, 58), (92, 52), (94, 52))                                  # к концу тропы
END = (94 * 32 + 8, 53 * 32)
glade -= dirt
walk = set()
for (x, y) in dirt | glade:
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            if 0 <= x + dx < W and 0 <= y + dy < H: walk.add((x + dx, y + dy))
walk |= glade

# ---------- тайлы (автотайл как в b58, по клеткам тропы) ----------
def autotile():
    D = lambda x, y: 0 <= x < W and 0 <= y < H and (x, y) in dirt
    out = []
    for y in range(H):
        for x in range(W):
            if D(x, y): t = 4
            else:
                n, s, w, e = D(x, y - 1), D(x, y + 1), D(x - 1, y), D(x + 1, y)
                if (n or s) and (w or e): t = 13
                elif s: t = rnd.choice((7, 8))
                elif n: t = rnd.choice((5, 6))
                elif e: t = rnd.choice((11, 12))
                elif w: t = rnd.choice((9, 10))
                elif D(x - 1, y - 1) or D(x + 1, y - 1) or D(x - 1, y + 1) or D(x + 1, y + 1): t = 14
                else: t = rnd.choice((1, 1, 1, 1, 2, 2, 3))
            out.append(t)
    return out
vals = autotile()
enc = gmtiles.encode(vals)
r = re.sub(r'"TileCompressedData":\[.*?\]', '"TileCompressedData":[\n          ' + ','.join(map(str, enc)) + ',\n        ]', r, count=1, flags=re.S)
r = re.sub(r'"SerialiseHeight":\d+', f'"SerialiseHeight":{H}', r, count=1); r = re.sub(r'"SerialiseWidth":\d+', f'"SerialiseWidth":{W}', r, count=1)
r = r.replace('"name":"tls_forest_v2","path":"tilesets/tls_forest_v2/tls_forest_v2.yy"', '"name":"tls_magic_stone","path":"tilesets/tls_magic_stone/tls_magic_stone.yy"')
assert 'tls_magic_stone' in r
r = re.sub(r'"Height":\d+', f'"Height":{H * 32}', r, count=1); r = re.sub(r'"Width":\d+', f'"Width":{W * 32}', r, count=1)

# ---------- экземпляры ----------
TPL = '{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":SX,"scaleY":SY,"x":X,"y":Y,},'
layers = {'Logic': [], 'Instances': [], 'Walls': [], 'Decor': []}
cnt = [0]; taken = []
def put(layer, obj, x, y, sx=1.0, sy=1.0, mark=True):
    nm = f'inst_B64_{cnt[0]:04d}'; cnt[0] += 1
    layers[layer].append(TPL.replace('NAME', nm).replace('OBJ', obj).replace('SX', str(float(sx))).replace('SY', str(float(sy)))
                         .replace('"x":X', f'"x":{float(round(x))}').replace('"y":Y', f'"y":{float(round(y))}'))
    if mark: taken.append((x, y))
def free(x, y, d): return all((x - a) ** 2 + (y - b) ** 2 >= d * d for a, b in taken)
def cell(x, y): return (int(x // 32), int(y // 32))
def cpx(name, dx=0, dy=0):                       # точка опушки в пикселях
    cx, cy, rx, ry = CLEAR[name]; return cx * 32 + dx, cy * 32 + dy

# логика: контроллер леса, переход назад, конец тропы
put('Logic', 'obj_mystic_forest', 0, 0, mark=False)
put('Logic', 'obj_magic_to_mystic', 0, 384, mark=False)
put('Logic', 'obj_magic_path_end', *END, mark=False)
taken += [(60, 430), END]                         # точка появления

# Пуф — у входа на тропе; маршрут бегства — obj_puf Create (вниз по тропе к F1 и дальше на юг)
put('Instances', 'obj_puf', 448, 416)
# Гилберт — на своей поляне
put('Instances', 'obj_gilbert', *cpx('G', 20, 6))
# сундуки (в глубине опушек)
for nm, dx, dy in (('GL', 30, 0), ('A2', -40, 30), ('B2', 60, -10), ('C2', -30, 30), ('C1', 70, 40), ('G', -70, -30)):
    put('Decor', 'obj_treasure_chest', *cpx(nm, dx, dy))
# враги: (опушка, объект, смещения)
SH, PU = 'obj_enemy_shish', 'obj_enemy_pufik'
FOES = [('A2', SH, [(-30, -10), (40, 10)]),
        ('B1', SH, [(-60, 0), (10, -30), (60, 20)]),
        ('B2', PU, [(-50, 10), (0, 30)]), ('B2', SH, [(40, -30)]),
        ('C1', SH, [(-70, -10), (0, 30), (50, -30)]),
        ('C2', SH, [(-60, -10), (40, 0)]), ('C2', PU, [(0, 40)])]
for nm, o, offs in FOES:
    for dx, dy in offs: put('Instances', o, *cpx(nm, dx, dy))
for x, y in ((848, 904), (976, 888)): put('Instances', SH, x, y)   # 1-й уровень: вторая пара Шишей на тропе к Гилберту (ТЗ п. 4.1)
for x, y in ((44 * 32, 47 * 32), (52 * 32, 47 * 32)): put('Instances', PU, x, y)          # на петле
for x, y in ((88 * 32, 59 * 32), (93 * 32, 55 * 32)): put('Instances', SH, x, y)          # у конца тропы
# место лавки Мау (scr_battle wshop_spots) — держим свободным
SHOP = [cpx('A1', 0, 10), cpx('B1', -110, 50), cpx('G', -10, 70), cpx('C1', -90, 60)]
taken += SHOP

# опушки: грибы, пень, мох, камушки
MUSH = ['obj_forest_mushroom_brown', 'obj_forest_mushroom_white', 'obj_forest_chanterelle', 'obj_mystic_moss_cap']
for nm, (cx, cy, rx, ry) in CLEAR.items():
    inside = lambda x, y: ((x / 32 - cx) / (rx - 0.8)) ** 2 + ((y / 32 - cy) / (ry - 0.8)) ** 2 <= 1 and cell(x, y) not in dirt
    for objs, n, d in ((MUSH, 6, 22), (['obj_forest_stump_mushrooms'], 1, 40), (['obj_forest_moss'], 2, 30),
                       (['obj_mystic_stone_moss', 'obj_mystic_stone_purple', 'obj_mystic_stone_blue'], 2, 30),
                       (['obj_mystic_bellflower', 'obj_mystic_fern_a', 'obj_mystic_berry_teal'], 3, 30)):
        k = tries = 0
        while k < n and tries < 4000:
            tries += 1; x = rnd.uniform((cx - rx) * 32, (cx + rx) * 32); y = rnd.uniform((cy - ry) * 32, (cy + ry) * 32)
            if inside(x, y) and free(x, y, d): put('Decor', rnd.choice(objs), x, y); k += 1

# край тропы: камни и волшебная мелочь (сквозь неё можно ходить)
edge = sorted(walk - dirt - glade)
rnd.shuffle(edge)
EDGE = ['obj_mystic_stone_purple', 'obj_mystic_stone_blue', 'obj_mystic_stone_moss', 'obj_mystic_stone_brown',
        'obj_mystic_fern_a', 'obj_mystic_fern_b', 'obj_mystic_bellflower', 'obj_mystic_moss_cap', 'obj_grass']
for (x, y) in edge[:260]:
    px, py = x * 32 + rnd.randint(6, 26), y * 32 + rnd.randint(10, 28)
    if free(px, py, 44): put('Decor', rnd.choice(EDGE), px, py)

# лес: деревья не впритык, у тропы — ближе к краю, между ними подлесок
TREES = [f'obj_magic_tree_{k}' for k in range(1, 9)] * 3 + ['obj_mystic_tree_twisted_a', 'obj_mystic_tree_twisted_b'] * 3
# ровная сетка с разбросом: шаг ~80 px — деревья не слипаются и не оставляют пустых дыр
spots = [(x, y) for y in range(H) for x in range(W) if (x, y) not in walk]
ntree = 0; row = 0
gy = 40
while gy < H * 32 + 40:
    gx = 20 + (40 if row % 2 else 0)
    while gx < W * 32 + 40:
        px, py = gx + rnd.randint(-10, 10), gy + rnd.randint(-8, 8)
        c = cell(px, py - 4)
        if c not in walk and (c[0], c[1] - 1) not in walk and free(px, py, 68):
            s = round(rnd.uniform(0.95, 1.15), 2)
            put('Instances', rnd.choice(TREES), px, py, s * rnd.choice((1, -1)), s); ntree += 1
        gx += 80
    gy += 64; row += 1
UNDER = ['obj_mystic_fern_a', 'obj_mystic_fern_b', 'obj_mystic_berry_purple', 'obj_mystic_berry_teal', 'obj_mystic_moss_cap', 'obj_grass']
nu = 0
for (x, y) in spots:
    px, py = x * 32 + rnd.randint(4, 28), y * 32 + rnd.randint(10, 30)
    if free(px, py, 40) and rnd.random() < 0.3: put('Decor', rnd.choice(UNDER), px, py); nu += 1

# стены: всё вне проходимых клеток (полосы по строкам, склеены по вертикали) + за краями комнаты
runs = {}
for y in range(H):
    x = 0
    while x < W:
        if (x, y) in walk: x += 1; continue
        x0 = x
        while x < W and (x, y) not in walk: x += 1
        runs.setdefault((x0, x), []).append(y)
walls = []
for (x0, x1), ys in runs.items():
    s = p = ys[0]
    for yy in ys[1:] + [None]:
        if yy is not None and yy == p + 1: p = yy; continue
        walls.append((x0 * 32, s * 32, x1 - x0, p - s + 1))
        if yy is not None: s = p = yy
walls += [(-32, 0, 1, H), (W * 32, 0, 1, H), (0, H * 32, W, 1), (0, -32, W, 1)]
for (x, y, sx, sy) in walls: put('Walls', 'obj_forest_blocker', x, y, sx, sy, mark=False)

# ---------- запись: слои целиком заменяются ----------
for layer, items in layers.items():
    i = r.index(f'"%Name":"{layer}","depth"'); a = r.index('"instances":[', i) + len('"instances":[')
    b = r.index('],"layers"', a)
    r = r[:a] + ''.join('\n        ' + s for s in items) + '\n      ' + r[b:]
names = re.findall(r'"%Name":"(inst_\w+)","colour"', r)
a = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":['); b = r.index('\n  ],', a)
r = r[:a] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{ROOM}/{ROOM}.yy",}},' for n in names) + r[b:]
open(RP, 'w').write(r)
print(f'комната {W}x{H}: тропа {len(dirt)} клеток, опушек {len(CLEAR)}, проходимо {len(walk)}; деревьев {ntree}, подлеска {nu}, стен {len(walls)}, всего экземпляров {cnt[0]}')
print('лавка Мау (wshop_spots):', [(round(x), round(y)) for x, y in SHOP])
print('конец тропы:', END)

if len(sys.argv) > 1:                             # картинка раскладки для проверки
    from PIL import Image
    im = Image.new('RGB', (W, H)); p = im.load()
    for y in range(H):
        for x in range(W):
            p[x, y] = (150, 150, 165) if (x, y) in dirt else (90, 150, 90) if (x, y) in glade else (60, 100, 60) if (x, y) in walk else (20, 40, 25)
    im.resize((W * 6, H * 6), Image.NEAREST).save(os.path.join(sys.argv[1], 'b64_layout.png'))
