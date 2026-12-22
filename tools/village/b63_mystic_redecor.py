# b63: чаща с пещерой (rm_mystic_forest) — новый вид леса (12-21, просьба игрока):
#  1) все ёлки obj_tree_pine -> волшебные кривые деревья obj_mystic_tree_twisted_a/b (разный масштаб, зеркально)
#  2) все кусты obj_forest_bush убраны
#  3) немного деревьев и кустов с фермы (obj_vn_tree_*, obj_vn_bush_*), мелкие камушки obj_vn_rocks_grass
#  4) четыре опушки, как в предлесье: прорезаны в стене леса (блокеры пересобраны по сетке 32),
#     на каждой грибы, пень с опятами, мох и сундук obj_treasure_chest
#  5) ёжики obj_forest_hedgehog на двух опушках, лисичка obj_forest_fox (пробегает мимо)
# Запуск один раз: python3 tools/village/b63_mystic_redecor.py  (GameMaker перед этим закрыть)
import os, re, sys, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gmtiles
random.seed(63)
P = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo'))
RP = f'{P}/rooms/rm_mystic_forest/rm_mystic_forest.yy'
t = open(RP).read()
assert 'inst_B63_' not in t, 'b63 уже применён'
lines = t.split('\n')
W, H = 56, 34
ROOM = 'rooms/rm_mystic_forest/rm_mystic_forest.yy'

# ---------- разбор экземпляров ----------
IRE = re.compile(r'\{"\$GMRInstance":"v4","%Name":"(\w+)".*?"objectId":\{"name":"(\w+)".*?"scaleX":(-?[\d.]+),"scaleY":(-?[\d.]+),"x":(-?[\d.]+),"y":(-?[\d.]+)')
insts = []
for i, l in enumerate(lines):
    m = IRE.search(l)
    if m: insts.append(dict(line=i, name=m.group(1), obj=m.group(2), sx=float(m.group(3)), sy=float(m.group(4)), x=float(m.group(5)), y=float(m.group(6))))

# ---------- тайлы: где трава (не дорожка) ----------
m = re.search(r'"tiles":\{"SerialiseHeight":(\d+),"SerialiseWidth":(\d+),"TileCompressedData":\[([^\]]*)\]', t, re.S)
tv = gmtiles.decode([int(x) for x in m.group(3).replace('\n', '').split(',') if x.strip()], W * H)
def grass(cx, cy): return 0 <= cx < W and 0 <= cy < H and (tv[cy * W + cx] & 0x7FFFF) in (1, 2, 3, 14)

# ---------- сетка блокеров ----------
SPECIAL = {'inst_MF_STB', 'inst_MF_RTOP', 'inst_MF_RWR', 'inst_MF_RWL', 'inst_MF_50BEDFB0'}   # пещера и левый край — не трогаем
blocked = [[False] * W for _ in range(H)]
grid_blockers = []
for b in insts:
    if b['obj'] != 'obj_forest_blocker' or b['name'] in SPECIAL: continue
    assert b['x'] % 32 == 0 and b['y'] % 32 == 0, b
    grid_blockers.append(b)
    for cy in range(int(b['y'] // 32), int(b['y'] // 32 + b['sy'])):
        for cx in range(int(b['x'] // 32), int(b['x'] // 32 + b['sx'])):
            if 0 <= cx < W and 0 <= cy < H: blocked[cy][cx] = True
open_before = [[not blocked[y][x] for x in range(W)] for y in range(H)]

# ---------- опушки: эллипс в прямоугольнике клеток + проход к открытой стороне ----------
CLEARINGS = [   # (x0, y0, x1, y1) клетки включительно; сторона, откуда вход
    ('north', 6, 2, 13, 5),
    ('south', 21, 21, 27, 25),
    ('east', 44, 16, 50, 20),
    ('sw', 4, 28, 11, 31),
]
carved = set()
for nm, x0, y0, x1, y1 in CLEARINGS:
    cx, cy, rx, ry = (x0 + x1) / 2, (y0 + y1) / 2, (x1 - x0) / 2 + 0.6, (y1 - y0) / 2 + 0.6
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            if ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 <= 1.0 and grass(x, y):
                carved.add((x, y)); blocked[y][x] = False
# проход: от клеток опушки, соседних с бывшей проходимой зоной, — всё уже связано (опушки прилегают к тропе)
for nm, x0, y0, x1, y1 in CLEARINGS:
    ok = any(open_before[y + dy][x + dx] for (x, y) in carved if x0 <= x <= x1 and y0 <= y <= y1
             for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)) if 0 <= x + dx < W and 0 <= y + dy < H)
    assert ok, f'опушка {nm} не примыкает к проходимой зоне'

# ---------- новые блокеры: полосы по строкам, одинаковые полосы соседних строк склеены ----------
runs = {}
for y in range(H):
    x = 0
    while x < W:
        if blocked[y][x]:
            x2 = x
            while x2 + 1 < W and blocked[y][x2 + 1]: x2 += 1
            runs.setdefault((x, x2), []).append(y); x = x2 + 1
        else: x += 1
rects = []
for (xa, xb), ys in runs.items():
    s = ys[0]; p = ys[0]
    for y in ys[1:] + [None]:
        if y is not None and y == p + 1: p = y; continue
        rects.append((xa, s, xb - xa + 1, p - s + 1))
        if y is not None: s = p = y

# ---------- что удаляем / меняем ----------
drop = set()
for b in grid_blockers: drop.add(b['line'])
for b in insts:
    if b['obj'] == 'obj_forest_bush': drop.add(b['line'])
# деревья на опушке и сразу под ней (крона закрыла бы поляну) — убрать
def near_carved(x, y):
    cx, cy = int(x // 32), int((y - 4) // 32)
    return (cx, cy) in carved or (cx, cy - 1) in carved or (cx, cy - 2) in carved
for b in insts:
    if b['obj'] == 'obj_tree_pine' and near_carved(b['x'], b['y']): drop.add(b['line'])
# прочий старый декор, оказавшийся прямо в опушке (сам по себе он не мешает, но на опушке — свой набор)

# ёлки -> волшебные деревья
for b in insts:
    if b['obj'] != 'obj_tree_pine' or b['line'] in drop: continue
    o = random.choice(['obj_mystic_tree_twisted_a', 'obj_mystic_tree_twisted_b'])
    s = round(random.uniform(1.0, 1.25), 2); sx = s * random.choice([1, -1])
    l = lines[b['line']]
    l = l.replace('"objectId":{"name":"obj_tree_pine","path":"objects/obj_tree_pine/obj_tree_pine.yy",}',
                  f'"objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}}')
    l = re.sub(r'"scaleX":[-\d.]+,"scaleY":[-\d.]+', f'"scaleX":{float(sx)},"scaleY":{float(s)}', l)
    lines[b['line']] = l

# ---------- расстановка нового ----------
TPL = '{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":SX,"scaleY":SY,"x":X,"y":Y,},'
add = {'Instances': [], 'Walls': [], 'Decor': [], 'Logic': []}
n = [0]
pts = [(b['x'], b['y']) for b in insts if b['line'] not in drop and b['obj'] not in ('obj_forest_blocker', 'obj_mystic_forest', 'obj_cave_entrance_door')]
pts += [(96, 800), (330, 815), (900, 520), (24, 848), (1762, 384)]          # вход, печенье, лягушонок, выходы
def put(layer, obj, x, y, sx=1.0, sy=1.0):
    nm = f'inst_B63_{n[0]:03d}'; n[0] += 1
    add[layer].append(TPL.replace('NAME', nm).replace('OBJ', obj).replace('SX', str(float(sx))).replace('SY', str(float(sy)))
                      .replace('"x":X', f'"x":{float(x)}').replace('"y":Y', f'"y":{float(y)}'))
    pts.append((x, y)); return nm
def walk_ok(x, y):    # ноги на проходимой траве (не дорожка, не блок, не у края комнаты)
    cx, cy = int(x // 32), int(y // 32)
    return 40 < x < 1792 - 40 and 40 < y < 1088 - 8 and grass(cx, cy) and not blocked[cy][cx]
def free(x, y, r): return all((x - a) ** 2 + (y - b) ** 2 > r * r for a, b in pts)
def edge(x, y):       # рядом со стеной леса (в 1 клетке есть блок)
    cx, cy = int(x // 32), int(y // 32)
    return any(0 <= cx + dx < W and 0 <= cy + dy < H and blocked[cy + dy][cx + dx] for dx in (-1, 0, 1) for dy in (-1, 0, 1))
def scatter(layer, objs, cnt, r, cond, sxs=(1.0,)):
    k = tries = 0
    while k < cnt and tries < 20000:
        tries += 1; x = random.randrange(48, 1792 - 48); y = random.randrange(60, 1088 - 12)
        if cond(x, y) and free(x, y, r):
            s = random.choice(sxs); put(layer, random.choice(objs), x, y, s, abs(s)); k += 1
    return k

# --- опушки ---
for nm, x0, y0, x1, y1 in CLEARINGS:
    cells = [(x, y) for (x, y) in carved if x0 <= x <= x1 and y0 <= y <= y1]
    mx = sum(c[0] for c in cells) / len(cells) * 32 + 16; my = sum(c[1] for c in cells) / len(cells) * 32 + 16
    in_cl = lambda x, y: (int(x // 32), int(y // 32)) in carved and x0 <= x // 32 <= x1 and y0 <= y // 32 <= y1
    # сундук — посреди опушки
    cx, cy = mx, my
    put('Decor', 'obj_treasure_chest', round(cx), round(cy) + 8)
    # пень с опятами и мох
    k = 0
    while k < 1:
        x, y = cx + random.randint(-70, 70), cy + random.randint(-40, 40)
        if in_cl(x, y) and free(x, y, 40): put('Decor', 'obj_forest_stump_mushrooms', x, y); k += 1
    for objs, cnt, r in ((['obj_forest_mushroom_brown', 'obj_forest_mushroom_white', 'obj_forest_chanterelle'], 6, 22),
                         (['obj_forest_moss'], 2, 30), (['obj_vn_rocks_grass'], 1, 30)):
        k = tries = 0
        while k < cnt and tries < 3000:
            tries += 1; x, y = random.randrange(x0 * 32, x1 * 32 + 32), random.randrange(y0 * 32 + 12, y1 * 32 + 32)
            if in_cl(x, y) and free(x, y, r): put('Decor', random.choice(objs), x, y); k += 1
    # кустики с фермы по краю опушки (на проходимой клетке, вплотную к лесу)
    k = tries = 0
    while k < 2 and tries < 3000:
        tries += 1; x, y = random.randrange(x0 * 32, x1 * 32 + 32), random.randrange(y0 * 32 + 20, y1 * 32 + 32)
        if in_cl(x, y) and edge(x, y) and free(x, y, 44): put('Decor', random.choice(['obj_vn_bush_berries', 'obj_vn_bush_flowers', 'obj_vn_bush_round']), x, y); k += 1
    if nm in ('north', 'sw'):                                              # ёжик
        k = tries = 0
        while k < 1 and tries < 3000:
            tries += 1; x, y = random.randrange(x0 * 32, x1 * 32 + 32), random.randrange(y0 * 32 + 12, y1 * 32 + 32)
            if in_cl(x, y) and free(x, y, 34): put('Instances', 'obj_forest_hedgehog', x, y); k += 1

# --- деревья с фермы: несколько у края леса и пара на открытом месте ---
nt = scatter('Instances', ['obj_vn_tree_big', 'obj_vn_tree_mid', 'obj_vn_tree_mid', 'obj_vn_tree_small'], 8, 56, lambda x, y: walk_ok(x, y) and edge(x, y), (1.0, -1.0))
nt += scatter('Instances', ['obj_vn_tree_mid', 'obj_vn_tree_small'], 3, 90, lambda x, y: walk_ok(x, y) and not edge(x, y), (1.0, -1.0))
# --- стена леса: волшебные деревья во все пустые места блоков (сверху комнаты ёлок не было вовсе) ---
below = {(x, y + d) for (x, y) in carved for d in (1, 2)}
def cave(px, py): return 1340 <= px <= 1680 and py <= 270          # вход в пещеру со скалами — не застраивать
cells = [(x, y) for y in range(H) for x in range(W) if blocked[y][x] and (x, y) not in below]
random.shuffle(cells)
for (x, y) in cells:
    px, py = x * 32 + 16 + random.randint(-8, 8), y * 32 + 30
    if not cave(px, py) and free(px, py, 50):
        s = round(random.uniform(1.0, 1.25), 2)
        put('Instances', random.choice(['obj_mystic_tree_twisted_a', 'obj_mystic_tree_twisted_b']), px, py, s * random.choice([1, -1]), s)
# --- кусты с фермы вдоль края леса ---
nb = scatter('Instances', ['obj_vn_bush_round', 'obj_vn_bush_berries', 'obj_vn_bush_flowers', 'obj_vn_bush_wide'], 14, 50, lambda x, y: walk_ok(x, y) and edge(x, y), (1.0, -1.0))
# --- мелкие камушки ---
nr = scatter('Decor', ['obj_vn_rocks_grass'], 12, 40, walk_ok, (1.0, -1.0))
# --- лисичка (невидимый режиссёр, сама выбегает из-за края экрана) ---
put('Logic', 'obj_forest_fox', 64, 64)

# ---------- блокеры ----------
for (x, y, w, h) in rects:
    put('Walls', 'obj_forest_blocker', x * 32, y * 32, w, h)

# ---------- запись ----------
dropped_names = {b['name'] for b in insts if b['line'] in drop}
out = [l for i, l in enumerate(lines) if i not in drop]
out = [l for l in out if not any(f'{{"name":"{nm}","path"' in l for nm in dropped_names if l.strip().startswith('{"name":"inst_'))]
r = '\n'.join(out)
for layer, items in add.items():
    if not items: continue
    mm = re.search(r'\{"\$GMRInstanceLayer":"","%Name":"' + layer + r'",[^\n]*"instances":\[', r); assert mm, layer
    r = r[:mm.end()] + ''.join('\n        ' + s for s in items) + r[mm.end():]
order = ''.join(f'\n    {{"name":"inst_B63_{i:03d}","path":"{ROOM}",}},' for i in range(n[0]))
r = r.replace('"instanceCreationOrder":[', '"instanceCreationOrder":[' + order, 1)
open(RP, 'w').write(r)
print('удалено строк:', len(drop), '| опушек:', len(CLEARINGS), 'клеток', len(carved), '| блокеров:', len(rects),
      '| деревьев фермы:', nt, 'кустов:', nb, 'камушков:', nr, '| всего новых:', n[0])
