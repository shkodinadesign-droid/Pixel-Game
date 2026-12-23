# b67: большая тропа леса магии rm_magic_path (комната боёв, где Макс уже с мечом) — в стиле Рощи (b66), 12-23.
#  Карта (тропа, опушки, проходимость, стены obj_forest_blocker) НЕ меняется — она пересчитывается из b64.
#  Земля: вместо tls_magic_stone — 3 тайловых слоя Рощи: тёмная чаща tls_mf_shade (везде), поляна tls_mf_meadow
#  (там, где можно ходить), тропа tls_mf_path (клетки тропы). Индекс тайла = 16*вариант + маска углов (TL1 TR2 BR4 BL8).
#  Деревья obj_magic_tree_* / obj_mystic_tree_twisted_* -> дубы/ели/голые деревья obj_mf_* (реже: не ближе 92 px).
#  Подлесок obj_mystic_* / obj_grass / obj_forest_* -> трава, кусты, ягоды, колокольчики, камни, грибы obj_mf_*.
#  Декор с картинки игрока (obj_mp_*), враги, сундуки, Гилберт, Пуф — на месте. Плюс огоньки obj_mf_spark на опушках.
# Запуск один раз (GameMaker закрыт): python3 tools/village/b67_magic_path_grove_style.py
import os, re, sys, random, math
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gmtiles
P = os.path.abspath(os.path.join(HERE, '..', '..', 'max_farm_demo'))
ROOM = 'rm_magic_path'; RP = f'{P}/rooms/{ROOM}/{ROOM}.yy'
r = open(RP).read()
assert 'tls_mf_shade' not in r, 'b67 уже применён'

# ---------- карта из b64 (до раздела тайлов) ----------
src = open(f'{HERE}/b64_magic_room.py').read()
src = src[:src.index('# ---------- тайлы')].replace("assert 'inst_B64_' not in r, 'b64 уже применён'", "pass")
g = {'__file__': f'{HERE}/b64_magic_room.py'}; exec(src, g)
W, H, dirt, glade, walk, CLEAR = g['W'], g['H'], g['dirt'], g['glade'], g['walk'], g['CLEAR']
rnd = random.Random(67)

# ---------- тайлы ----------
def corner_set(cells):
    c = set()
    for (x, y) in cells: c |= {(x, y), (x + 1, y), (x + 1, y + 1), (x, y + 1)}
    return c
def grid_from(c):
    out = []
    for y in range(H):
        for x in range(W):
            m = ((x, y) in c) * 1 | ((x + 1, y) in c) * 2 | ((x + 1, y + 1) in c) * 4 | ((x, y + 1) in c) * 8
            out.append(rnd.randint(1, 4) * 16 + m if m else 0)
    return out
path_g = grid_from(corner_set(dirt))
mead_g = grid_from(corner_set(walk))
shade_g = [rnd.randint(1, 4) * 16 + 15 for _ in range(W * H)]
def tile_layer(name, depth, tls, data):
    enc = gmtiles.encode(data)
    return ('{"$GMRTileLayer":"","%Name":"' + name + '","depth":' + str(depth) + ',"effectEnabled":true,"effectType":null,"gridX":32,"gridY":32,'
            '"hierarchyFrozen":false,"inheritLayerDepth":false,"inheritLayerSettings":false,"inheritSubLayers":true,"inheritVisibility":true,'
            '"layers":[],"name":"' + name + '","properties":[],"resourceType":"GMRTileLayer","resourceVersion":"2.0","tiles":{"SerialiseHeight":'
            + str(H) + ',"SerialiseWidth":' + str(W) + ',"TileCompressedData":[\n          ' + ','.join(map(str, enc)) + ',\n        ],"TileDataFormat":1,},'
            '"tilesetId":{"name":"' + tls + '","path":"tilesets/' + tls + '/' + tls + '.yy",},"userdefinedDepth":false,"visible":true,"x":0,"y":0,},')
i = r.index('{"$GMRTileLayer":"","%Name":"Ground"'); END_ = '"visible":true,"x":0,"y":0,},'; j = r.index(END_, i) + len(END_)
r = r[:i] + '\n    '.join([tile_layer('GroundPath', 480, 'tls_mf_path', path_g), tile_layer('GroundMeadow', 490, 'tls_mf_meadow', mead_g),
                           tile_layer('Ground', 500, 'tls_mf_shade', shade_g)]) + r[j:]

# ---------- деревья и подлесок ----------
TREES = re.compile(r'^obj_(magic_tree_\d|mystic_tree_twisted_[ab])$')
def tree_pick(y):
    deep = y >= g['TIER2_Y']
    k = rnd.choices(('oak', 'fir', 'bare'), (40, 40, 20) if deep else (48, 42, 10))[0]
    return f'obj_mf_{k}_' + rnd.choice('abc')
DECOR = {
    'obj_mystic_moss_cap':     [('obj_mf_grass', 3), ('obj_mf_moss', 1)],
    'obj_mystic_fern_a':       [('obj_mf_grass_high', 1)],
    'obj_mystic_fern_b':       [('obj_mf_shrub', 2), ('obj_mf_grass_high', 1)],
    'obj_grass':               [('obj_mf_grass', 1)],
    'obj_mystic_berry_teal':   [('obj_mf_bush', 1)],
    'obj_mystic_berry_purple': [('obj_mf_berries', 1)],
    'obj_mystic_bellflower':   [('obj_mf_bells', 1)],
    'obj_mystic_stone_blue':   [('obj_mf_stones', 1)], 'obj_mystic_stone_moss': [('obj_mf_stones', 1)],
    'obj_mystic_stone_purple': [('obj_mf_rock', 1)],   'obj_mystic_stone_brown': [('obj_mf_rock', 1)],
    'obj_forest_moss':         [('obj_mf_moss', 1)],
    'obj_forest_mushroom_brown': [('obj_mf_mushrooms', 1)], 'obj_forest_mushroom_white': [('obj_mf_mushrooms', 1)],
    'obj_forest_chanterelle':  [('obj_mf_mushrooms', 1)], 'obj_forest_stump_mushrooms': [('obj_mf_mushrooms', 1)],
}
INST = re.compile(r'"%Name":"(inst_[^"]+)".*"objectId":\{"name":"(obj_[a-z0-9_]+)","path":"objects/\2/\2\.yy",\}.*"x":([-\d.]+),"y":([-\d.]+),\},')
out, drop, kept_trees, kept_small = [], set(), [], []
stat = {'trees_in': 0, 'trees': 0, 'decor_in': 0, 'decor': 0}
for line in r.split('\n'):
    m = INST.search(line)
    if m:
        nm, obj, x, y = m.group(1), m.group(2), float(m.group(3)), float(m.group(4))
        new = None
        if TREES.match(obj):
            stat['trees_in'] += 1
            if any((x - a) ** 2 + (y - b) ** 2 < 92 ** 2 for a, b in kept_trees): drop.add(nm); continue
            kept_trees.append((x, y)); new = tree_pick(y); stat['trees'] += 1
        elif obj in DECOR:
            stat['decor_in'] += 1
            if any((x - a) ** 2 + (y - b) ** 2 < 30 ** 2 for a, b in kept_small): drop.add(nm); continue
            kept_small.append((x, y)); opts = DECOR[obj]
            new = rnd.choices([o for o, _ in opts], [w for _, w in opts])[0]; stat['decor'] += 1
        if new:
            line = line.replace(f'"objectId":{{"name":"{obj}","path":"objects/{obj}/{obj}.yy",}}',
                                f'"objectId":{{"name":"{new}","path":"objects/{new}/{new}.yy",}}')
            if rnd.random() < 0.5: line = line.replace('"scaleX":1.0', '"scaleX":-1.0')   # зеркально — меньше повторов
    out.append(line)
r = '\n'.join(out)
for nm in drop:
    r, n = re.subn(r'\{"name":"' + nm + r'","path":"rooms/rm_magic_path/rm_magic_path\.yy",\},\s*', '', r); assert n == 1, nm

# ---------- огоньки на опушках ----------
TPL = '{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":X,"y":Y,},'
add, names = [], []
for k, (cn, (cx, cy, rx, ry)) in enumerate(sorted(CLEAR.items())):
    for q in range(2):
        a = rnd.uniform(0, 2 * math.pi); d = rnd.uniform(0.3, 0.7)
        x, y = (cx + math.cos(a) * rx * d) * 32, (cy + math.sin(a) * ry * d) * 32
        nm = f'inst_B67_{len(names):04d}'; names.append(nm)
        obj = 'obj_mf_star_blue' if q and k % 3 == 0 else 'obj_mf_spark'
        add.append(TPL.replace('NAME', nm).replace('OBJ', obj).replace('"x":X', f'"x":{float(round(x))}').replace('"y":Y', f'"y":{float(round(y))}'))
di = r.index('"%Name":"Decor"'); li = r.index('"instances":[', di) + len('"instances":[')
r = r[:li] + '\n        ' + '\n        '.join(add) + r[li:]
co = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:co] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{ROOM}/{ROOM}.yy",}},' for n in names) + r[co:]
open(RP, 'w').write(r)
print(stat, 'dropped', len(drop), 'sparks', len(names))
