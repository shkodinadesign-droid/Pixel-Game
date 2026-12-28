#!/usr/bin/env python3
# Партия 70 (12-28): пруд в Роще (rm_mystic_forest) — камыши и трава у воды меньше, вокруг пруда больше деревьев.
#  - obj_mf_cattails / obj_mf_reeds / obj_mf_grass у пруда: масштаб 0.6 / 0.6 / 0.75 (знак scaleX сохраняется).
#  - новые obj_mf_oak_* / obj_mf_fir_* (inst_B70_): на траве у пруда, не на воде и не на тропе; ствол не ближе клетки
#    к тропе, крона не накрывает тропу; не ближе 84 px к другим деревьям; не ближе 56 px к прочим предметам.
#  Пруд, стены obj_forest_blocker, тропа и остальные предметы не меняются.
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b70_pond_trees.py [--check]
import json, os, re, sys, random
HERE = os.path.dirname(os.path.abspath(__file__)); P = os.path.abspath(os.path.join(HERE, '..', '..', 'max_farm_demo'))
RP = f'{P}/rooms/rm_mystic_forest/rm_mystic_forest.yy'; CHECK = '--check' in sys.argv
r = open(RP, encoding='utf-8', newline='').read(); src = r
assert 'inst_B70_' not in r, 'b70 уже применён'
load = lambda s: json.loads(re.sub(r',(\s*[}\]])', r'\1', s)); d = load(r)
AREA = (704, 860, 1960, 1440)                       # вокруг пруда (клетки пруда 25..57 x 30..40)
inA = lambda x, y: AREA[0] <= x <= AREA[2] and AREA[1] <= y <= AREA[3]
def dec(a, n):
    o, i = [], 0
    while len(o) < n:
        c = a[i]; i += 1
        if c < 0: o += [a[i]] * -c; i += 1
        else: o += a[i:i + c]; i += c
    return o
T = {l['name']: l['tiles'] for l in d['layers'] if l['resourceType'] == 'GMRTileLayer'}
W, H = T['GroundPath']['SerialiseWidth'], T['GroundPath']['SerialiseHeight']
full = lambda nm: [v not in (0, -2147483648) and (v & 0x7FFFF) != 0 for v in dec(T[nm]['TileCompressedData'], W * H)]
path, lake = full('GroundPath'), full('GroundLake')
cell = lambda g, cx, cy: 0 <= cx < W and 0 <= cy < H and g[cy * W + cx]
def near(g, px, py, rad):                           # есть ли клетка g в квадрате rad px вокруг точки
    for cy in range(int((py - rad) // 32), int((py + rad) // 32) + 1):
        for cx in range(int((px - rad) // 32), int((px + rad) // 32) + 1):
            if cell(g, cx, cy): return True
    return False
def rect_hits(g, x0, y0, x1, y1):
    return any(cell(g, cx, cy) for cy in range(int(y0 // 32), int(y1 // 32) + 1) for cx in range(int(x0 // 32), int(x1 // 32) + 1))

# 1. меньше камыши и трава у пруда
SCALE = {'obj_mf_cattails': 0.6, 'obj_mf_reeds': 0.6, 'obj_mf_grass': 0.75}
nsc = 0
def rescale(m):
    global nsc
    line = m.group(0); o = re.search(r'"objectId":\{"name":"(\w+)"', line).group(1)
    x = float(re.search(r'"x":(-?[\d.]+)', line).group(1)); y = float(re.search(r'"y":(-?[\d.]+)', line).group(1))
    if o not in SCALE or not inA(x, y): return line
    s = SCALE[o]; nsc += 1
    line = re.sub(r'"scaleX":(-?)[\d.]+', lambda q: f'"scaleX":{q.group(1)}{s}', line)
    return re.sub(r'"scaleY":[\d.]+', f'"scaleY":{s}', line)
r = re.sub(r'\{"\$GMRInstance":"v4".*', rescale, r)

# 2. деревья
TREES = ['obj_mf_oak_a', 'obj_mf_oak_b', 'obj_mf_oak_c', 'obj_mf_fir_a', 'obj_mf_fir_b', 'obj_mf_fir_c']
insts = [(i['objectId']['name'], i['x'], i['y']) for l in d['layers'] for i in l.get('instances', [])]
trees = [(x, y) for o, x, y in insts if re.match(r'obj_mf_(oak|fir|bare)_', o)]
props = [(x, y) for o, x, y in insts if not re.match(r'obj_(mf_(oak|fir|bare)_|forest_blocker|mf_(ripples|spark|grass|moss)|mystic_forest)', o)
         and not o.endswith(('_door', '_exit', 'to_magic'))]
rnd = random.Random(70); cand = []
for py in range(AREA[1] + 40, AREA[3], 8):
    for px in range(AREA[0] + 16, AREA[2] - 16, 8):
        if near(path, px, py - 4, 40) or near(lake, px, py - 4, 14): continue          # ствол: от тропы клетка, от воды край
        if rect_hits(path, px - 36, py - 100, px + 36, py - 20): continue                # крона не накрывает тропу
        cand.append((px + rnd.randint(-3, 3), py + rnd.randint(-3, 3)))
rnd.shuffle(cand); new = []
for px, py in cand:
    if any((px - x) ** 2 + (py - y) ** 2 < 84 ** 2 for x, y in trees + [(a, b) for _, a, b in new]): continue
    if any((px - x) ** 2 + (py - y) ** 2 < 56 ** 2 for x, y in props): continue
    new.append((rnd.choice(TREES), px, py))
new.sort(key=lambda t: t[2])
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%.1f,"scaleY":1.0,"x":%.1f,"y":%.1f,},')
names = [f'inst_B70_{k:03d}' for k in range(len(new))]
lines = [TPL % (n, n, o, o, o, rnd.choice([1.0, -1.0]), x, y) for n, (o, x, y) in zip(names, new)]
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + s for s in lines) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{n}","path":"rooms/rm_mystic_forest/rm_mystic_forest.yy",}},' for n in names) + r[b:]
nd = load(r); A = {i['name'] for l in nd['layers'] for i in l.get('instances', [])}
assert A == {i['name'] for i in nd['instanceCreationOrder']} and len(A) == len(insts) + len(new)
print(f'уменьшено {nsc}, новых деревьев {len(new)}:', [(o[7:], x, y) for o, x, y in new])
if CHECK: sys.exit()
assert open(RP, encoding='utf-8', newline='').read() == src
open(RP, 'w', encoding='utf-8', newline='').write(r); print('записано')
