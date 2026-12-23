# b66 (часть 2): чаща с пещерой rm_mystic_forest -> «Роща» по раскладке игрока (Magic_Forest_GameMaker.zip, 12-23).
#  84x48 клеток (2688x1536). Земля — 4 тайловых слоя (tls_mf_shade / meadow / path / lake, данные Grove/room/*.json).
#  Декор и деревья — Grove/room/placement.json (spr_mf_X -> obj_mf_X, сундуки -> obj_treasure_chest с рисунком spr_mf_chest).
#  Ходить можно по поляне и тропе, не по воде и не в тёмную чащу (невидимые стены obj_forest_blocker по клеткам).
#  Что перенесено из старой чащи (точки — макросы MYSTIC_* в scr_forest_episode):
#    вход с поляны лягушонка слева (тропа у края, ряды 13-15), выход в лес магии справа (добавлен кусок тропы, ряды 24-25),
#    скалы со входом в пещеру и расколотый камень — вверху средней поляны, лягушонок с сиропом, лягушонок с печеньем,
#    2 ёжика, лисичка, контроллер леса.
# Запуск один раз (GameMaker закрыт): python3 tools/village/b66_grove_room.py [папка_для_картинки_раскладки]
import os, re, sys, json, random
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gmtiles
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'
G = f'{ROOT}/art_incoming/magic_forest_grove_v1/Grove/room'
ROOM = 'rm_mystic_forest'; RP = f'{P}/rooms/{ROOM}/{ROOM}.yy'
r = open(RP).read()
assert 'inst_B66_' not in r, 'b66 уже применён'
rnd = random.Random(66)
W, H = 84, 48
L = {n: json.load(open(f'{G}/{n}.json')) for n in ('shade', 'meadow', 'path', 'lake')}

# ---------- точки (совпадают с макросами MYSTIC_* в scr_forest_episode) ----------
RX, RY = 1488, 232            # скалы со входом в пещеру (середина прохода у земли)
WEST_DOOR = (0, 416, 30, 512)       # obj_mystic_exit
EAST_DOOR = (2658, 768, 2688, 832)  # obj_mystic_to_magic
SPAWNS = [(56, 488), (RX, RY + 48), (2646, 808)]   # где стоят ноги Макс при входе: слева, из пещеры, справа
SHOP = [(1750, 400), (2300, 900), (300, 1300)]     # лавка Мау (scr_battle wshop_spots)

# ---------- тропа к правому краю (выход в лес магии): углы клеток, индекс = 16*вариант + маска ----------
def corners(grid):
    c = set()
    for y in range(H):
        for x in range(W):
            m = grid[y][x] & 15
            if grid[y][x] == 0: continue
            if m & 1: c.add((x, y))
            if m & 2: c.add((x + 1, y))
            if m & 4: c.add((x + 1, y + 1))
            if m & 8: c.add((x, y + 1))
    return c
def remask(grid, c):
    for y in range(H):
        for x in range(W):
            m = ((x, y) in c) * 1 | ((x + 1, y) in c) * 2 | ((x + 1, y + 1) in c) * 4 | ((x, y + 1) in c) * 8
            v = grid[y][x] // 16 if grid[y][x] else rnd.randint(1, 4)
            grid[y][x] = (v * 16 + m) if m else 0
pc = corners(L['path'])
for x in range(76, W + 1):
    for y in (24, 25, 26): pc.add((x, y))
remask(L['path'], pc)
mc = corners(L['meadow'])                       # поляна под новой тропой
for x in range(74, W + 1):
    for y in range(22, 29): mc.add((x, y))
remask(L['meadow'], mc)

# ---------- проходимость ----------
bits = lambda v: bin(v & 15).count('1') if v else 0
walk = set()
for y in range(H):
    for x in range(W):
        if (bits(L['meadow'][y][x]) >= 2 or bits(L['path'][y][x]) >= 2) and bits(L['lake'][y][x]) < 2: walk.add((x, y))
for x in range((RX - 80) // 32, (RX + 84) // 32 + 1):          # проход между скалами (бока закроют стенки ниже)
    for y in range((RY - 50) // 32, RY // 32 + 1): walk.add((x, y))

# ---------- тайловые слои ----------
def tile_layer(name, depth, tls, grid):
    enc = gmtiles.encode([grid[y][x] for y in range(H) for x in range(W)])
    return ('{"$GMRTileLayer":"","%Name":"' + name + '","depth":' + str(depth) + ',"effectEnabled":true,"effectType":null,"gridX":32,"gridY":32,'
            '"hierarchyFrozen":false,"inheritLayerDepth":false,"inheritLayerSettings":false,"inheritSubLayers":true,"inheritVisibility":true,'
            '"layers":[],"name":"' + name + '","properties":[],"resourceType":"GMRTileLayer","resourceVersion":"2.0","tiles":{"SerialiseHeight":'
            + str(H) + ',"SerialiseWidth":' + str(W) + ',"TileCompressedData":[\n          ' + ','.join(map(str, enc)) + ',\n        ],"TileDataFormat":1,},'
            '"tilesetId":{"name":"' + tls + '","path":"tilesets/' + tls + '/' + tls + '.yy",},"userdefinedDepth":false,"visible":true,"x":0,"y":0,},')
i = r.index('{"$GMRTileLayer":"","%Name":"Ground"'); END_ = '"visible":true,"x":0,"y":0,},'; j = r.index(END_, i) + len(END_)
new = '\n    '.join([tile_layer('GroundLake', 470, 'tls_mf_lake', L['lake']), tile_layer('GroundPath', 480, 'tls_mf_path', L['path']),
                    tile_layer('GroundMeadow', 490, 'tls_mf_meadow', L['meadow']), tile_layer('Ground', 500, 'tls_mf_shade', L['shade'])])
r = r[:i] + new + r[j:]
r = re.sub(r'"Height":\d+', f'"Height":{H * 32}', r, count=1); r = re.sub(r'"Width":\d+', f'"Width":{W * 32}', r, count=1)

# ---------- экземпляры ----------
TPL = '{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":SX,"scaleY":SY,"x":X,"y":Y,},'
layers = {'Logic': [], 'Instances': [], 'Walls': [], 'Decor': []}
cnt = [0]
def put(layer, obj, x, y, sx=1.0, sy=1.0):
    nm = f'inst_B66_{cnt[0]:04d}'; cnt[0] += 1
    layers[layer].append(TPL.replace('NAME', nm).replace('OBJ', obj).replace('SX', str(float(sx))).replace('SY', str(float(sy)))
                         .replace('"x":X', f'"x":{float(round(x))}').replace('"y":Y', f'"y":{float(round(y))}'))

# логика и сюжет
put('Logic', 'obj_mystic_forest', 0, 0)
put('Logic', 'obj_forest_fox', 64, 64)
put('Logic', 'obj_mystic_exit', 0, 416)
put('Logic', 'obj_mystic_to_magic', 2658, 768)
put('Logic', 'obj_cave_entrance_door', RX, RY)
put('Instances', 'obj_max', SPAWNS[0][0] - 16, SPAWNS[0][1] - 48)
put('Instances', 'obj_cave_rocks', RX, RY)
put('Instances', 'obj_cave_split_stone', RX - 124, RY + 9)
put('Instances', 'obj_mystic_frog', 900, 380)              # выпрыгнет, когда Макс пройдёт x > 640 (TRIGGER_X)
put('Instances', 'obj_frog_cookie', 330, 470)              # у входа из леса, на тропе
put('Instances', 'obj_forest_hedgehog', 1150, 300)
put('Instances', 'obj_forest_hedgehog', 2500, 620)

# раскладка игрока: деревья, кусты, трава, вода, дом
CAVE_BOX = (RX - 120, RY - 160, RX + 120, RY + 60)
def keep(o):
    x, y = o['x'], o['y']
    if CAVE_BOX[0] < x < CAVE_BOX[2] and CAVE_BOX[1] < y < CAVE_BOX[3]: return False
    if any((x - a) ** 2 + (y - b) ** 2 < 56 ** 2 for a, b in SPAWNS + SHOP): return False
    if x < 120 and 390 < y < 540: return False                    # проход у левого края
    if x > 2420 and 740 < y < 860: return False                   # новая тропа к правому краю
    return True
pl = [o for o in json.load(open(f'{G}/placement.json')) if keep(o)]
nd = 0
for o in pl:
    s = o['sprite']
    if s == 'spr_mf_chest': put('Instances', 'obj_treasure_chest', o['x'], o['y']); continue
    obj = 'obj_mf_' + s[len('spr_mf_'):]
    big = any(k in s for k in ('oak', 'fir', 'bare', 'cabin', 'log', 'rune', 'smoke'))
    put('Instances' if big else 'Decor', obj, o['x'], o['y']); nd += 1

# стены: всё непроходимое (полосы по строкам, склеены по вертикали) + за краями + бока скал и камень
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
        walls.append((x0 * 32, s * 32, (x1 - x0), (p - s + 1)))
        if yy is not None: s = p = yy
walls += [(-32, 0, 1, H), (W * 32, 0, 1, H), (0, H * 32, W, 1), (0, -32, W, 1)]
for (x, y, sx, sy) in walls: put('Walls', 'obj_forest_blocker', x, y, sx, sy)
# скалы (как в старой чаще, b38): верх, бока прохода; под расколотым камнем
for (x0, y0, x1, y1) in [(RX - 82, RY - 100, RX + 84, RY - 46), (RX + 14, RY - 30, RX + 84, RY), (RX - 82, RY - 30, RX - 13, RY),
                         (RX - 124, RY + 26, RX - 80, RY + 40)]:
    put('Walls', 'obj_forest_blocker', x0, y0, (x1 - x0) / 32, (y1 - y0) / 32)

# ---------- запись: слои целиком заменяются ----------
for layer, items in layers.items():
    i = r.index(f'"%Name":"{layer}","depth"'); a = r.index('"instances":[', i) + len('"instances":[')
    b = r.index('],"layers"', a)
    r = r[:a] + ''.join('\n        ' + s for s in items) + '\n      ' + r[b:]
names = re.findall(r'"%Name":"(inst_\w+)","colour"', r)
a = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":['); b = r.index('\n  ],', a)
r = r[:a] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{ROOM}/{ROOM}.yy",}},' for n in names) + r[b:]
open(RP, 'w').write(r)
print(f'комната {W}x{H}: проходимо {len(walk)} клеток, декора {nd}, стен {len(walls) + 4}, всего экземпляров {cnt[0]}')

if len(sys.argv) > 1:
    from PIL import Image
    im = Image.new('RGB', (W, H)); p = im.load()
    for y in range(H):
        for x in range(W):
            p[x, y] = ((40, 70, 140) if bits(L['lake'][y][x]) >= 2 else (150, 130, 160) if bits(L['path'][y][x]) >= 2
                       else (80, 140, 90) if (x, y) in walk else (30, 20, 40))
    for (sx, sy) in SPAWNS: p[sx // 32, sy // 32] = (255, 220, 0)
    for (sx, sy) in SHOP: p[sx // 32, sy // 32] = (255, 90, 90)
    p[RX // 32, RY // 32] = (255, 255, 255)
    im.resize((W * 8, H * 8), Image.NEAREST).save(os.path.join(sys.argv[1], 'b66_layout.png'))
