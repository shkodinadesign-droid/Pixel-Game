# b66 (часть 3): декор с листа игрока (Unknown-319.png, obj_mp_*) на большую тропу rm_magic_path (12-23).
#  Добавляет экземпляры к тому, что поставил b64 (ничего не удаляет):
#   указатели на развилках, рунные камни и полые брёвна на опушках, светящиеся колокольчики / сиреневые грибы /
#   золотые ягоды на опушках и по краю тропы, колючие заросли по краю чащи, ветви-лианы над тропой (рисуются поверх Макс).
# Карта тропы — та же, что в b64_magic_room.py (скопирована).
# Запуск один раз (GameMaker закрыт): python3 tools/village/b66_path_decor.py
import os, re, sys, random
HERE = os.path.dirname(os.path.abspath(__file__))
P = os.path.abspath(os.path.join(HERE, '..', '..', 'max_farm_demo'))
ROOM = 'rm_magic_path'; RP = f'{P}/rooms/{ROOM}/{ROOM}.yy'
r = open(RP).read()
assert 'inst_B66P_' not in r, 'b66 (декор тропы) уже применён'
rnd = random.Random(661)
W, H = 96, 72

# ---------- карта (как в b64) ----------
dirt = set(); glade = set(); CLEAR = {}
def seg(a, b):
    (x0, y0), (x1, y1) = a, b
    for x in range(min(x0, x1), max(x0, x1) + 2):
        for y in range(min(y0, y1), max(y0, y1) + 2):
            if 0 <= x < W and 0 <= y < H: dirt.add((x, y))
def path(*pts):
    for a, b in zip(pts, pts[1:]): seg(a, b)
def clearing(name, cx, cy, rx, ry=None):
    ry = ry or rx * 0.8; CLEAR[name] = (cx, cy, rx, ry)
    for y in range(H):
        for x in range(W):
            if ((x + 0.5 - cx) / rx) ** 2 + ((y + 0.5 - cy) / ry) ** 2 <= 1: glade.add((x, y))
path((0, 12), (18, 12), (18, 27)); path((9, 12), (9, 8)); clearing('A1', 9.5, 6.5, 5, 3.6)
path((18, 18), (24, 18)); clearing('GL', 27.5, 18.5, 4, 3.4)
path((18, 27), (7, 27), (7, 38)); clearing('A2', 8, 41.5, 5.5, 4.4)
path((18, 27), (36, 27), (36, 20), (45, 20)); clearing('G', 50, 21, 6, 4.6)
path((18, 27), (18, 44), (26, 44)); clearing('B1', 31, 45.5, 6, 4.6)
path((55, 20), (62, 20), (62, 46)); path((62, 34), (78, 34), (78, 30)); clearing('B2', 80, 26, 6, 4.4)
path((36, 46), (62, 46)); path((62, 46), (62, 58), (74, 58)); clearing('C1', 79, 59.5, 6, 4.6)
path((62, 58), (50, 58), (50, 63)); clearing('C2', 47.5, 66, 5, 3.8)
path((84, 58), (92, 58), (92, 52), (94, 52))
glade -= dirt
walk = set()
for (x, y) in dirt | glade:
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            if 0 <= x + dx < W and 0 <= y + dy < H: walk.add((x + dx, y + dy))
walk |= glade
margin = walk - dirt - glade

# ---------- занятые места (всё, что уже стоит, кроме стен) ----------
taken = []
for m in re.finditer(r'"objectId":\{"name":"(\w+)"[^\n]*?"x":([-\d.]+),"y":([-\d.]+)', r):
    if m.group(1) not in ('obj_forest_blocker', 'obj_mystic_forest', 'obj_magic_to_mystic'): taken.append((float(m.group(2)), float(m.group(3))))
taken += [(60 + 16, 430 + 48), (3016, 1696), (304, 218), (882, 1506), (1590, 742), (2438, 1964)]   # вход, конец, лавка Мау
def free(x, y, d): return all((x - a) ** 2 + (y - b) ** 2 >= d * d for a, b in taken)

TPL = '{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":SX,"scaleY":1.0,"x":X,"y":Y,},'
add = {'Instances': [], 'Decor': []}; cnt = [0]; stat = {}
def put(layer, obj, x, y, sx=1.0, mark=True):
    nm = f'inst_B66P_{cnt[0]:04d}'; cnt[0] += 1; stat[obj] = stat.get(obj, 0) + 1
    add[layer].append(TPL.replace('NAME', nm).replace('OBJ', obj).replace('SX', str(float(sx)))
                      .replace('"x":X', f'"x":{float(round(x))}').replace('"y":Y', f'"y":{float(round(y))}'))
    if mark: taken.append((x, y))

# указатели: на краю тропы у каждой развилки (стрелка — вглубь леса)
FORKS = [(9.5, 12.5), (18.5, 18.5), (19, 28), (62.5, 34.5), (62.5, 46.5), (62.5, 58.5), (92, 58.5)]
for fx, fy in FORKS:
    cand = sorted(margin, key=lambda c: (c[0] + 0.5 - fx) ** 2 + (c[1] + 0.5 - fy) ** 2)
    for (cx, cy) in cand:
        x, y = cx * 32 + 16, cy * 32 + 26
        if free(x, y, 30): put('Instances', 'obj_mp_sign', x, y); break

# опушки: рунный камень / полое бревно у края, светящаяся мелочь внутри
BIG = {'G': 'obj_mp_runestone', 'B2': 'obj_mp_runestone', 'C1': 'obj_mp_runestone',
       'A2': 'obj_mp_hollow_log', 'B1': 'obj_mp_hollow_log', 'C2': 'obj_mp_hollow_log', 'GL': 'obj_mp_hollow_log'}
for nm, (cx, cy, rx, ry) in CLEAR.items():
    if nm in BIG:
        for t in range(400):
            a = rnd.uniform(0, 6.283); k = rnd.uniform(0.6, 0.8)
            import math
            x, y = (cx + math.cos(a) * rx * k) * 32, (cy + math.sin(a) * ry * k) * 32
            if (int(x // 32), int(y // 32)) in glade and free(x, y, 44): put('Instances', BIG[nm], x, y); break
    for objs, n in ((['obj_mp_bells'], 2), (['obj_mp_mushrooms'], 2), (['obj_mp_goldberry'], 1)):
        k = 0
        for t in range(2000):
            if k >= n: break
            x = rnd.uniform((cx - rx) * 32, (cx + rx) * 32); y = rnd.uniform((cy - ry) * 32, (cy + ry) * 32)
            if (int(x // 32), int(y // 32)) in glade and free(x, y, 34): put('Decor', objs[0], x, y); k += 1

# край тропы: колокольчики и грибы
mg = sorted(margin); rnd.shuffle(mg); k = 0
for (cx, cy) in mg:
    if k >= 55: break
    x, y = cx * 32 + rnd.randint(8, 24), cy * 32 + rnd.randint(14, 30)
    if free(x, y, 70): put('Decor', rnd.choice(['obj_mp_bells', 'obj_mp_mushrooms', 'obj_mp_bells']), x, y); k += 1

# колючие заросли: на стене чащи вплотную к проходимому
edge = sorted({(x, y) for (x, y) in ((a + dx, b + dy) for (a, b) in walk for dx in (-1, 0, 1) for dy in (-1, 0, 1))
               if 0 <= x < W and 0 <= y < H and (x, y) not in walk})
rnd.shuffle(edge); k = 0
for (cx, cy) in edge:
    if k >= 130: break
    x, y = cx * 32 + 16, cy * 32 + 30
    if free(x, y, 34): put('Decor', rnd.choice(['obj_mp_thorns_a', 'obj_mp_thorns_b', 'obj_mp_bramble_berry']), x, y, rnd.choice((1, -1))); k += 1

# ветви над тропой: на стене прямо над проходом (свисают чуть-чуть, рисуются поверх всего)
top = [(x, y) for (x, y) in edge if (x, y + 1) in walk and (x, y + 2) in dirt]
rnd.shuffle(top); vt = []; k = 0
for (cx, cy) in top:
    if k >= 45: break
    x, y = cx * 32 + 16, cy * 32 + 44
    if all((x - a) ** 2 + (y - b) ** 2 >= 200 ** 2 for a, b in vt):
        put('Decor', rnd.choice(['obj_mp_vines_a', 'obj_mp_vines_b', 'obj_mp_vines_c']), x, y, rnd.choice((1, -1)), mark=False); vt.append((x, y)); k += 1

# ---------- запись ----------
for layer, items in add.items():
    i = r.index(f'"%Name":"{layer}","depth"'); b = r.index('],"layers"', r.index('"instances":[', i))
    r = r[:b] + ''.join('\n        ' + s for s in items) + '\n      ' + r[b:]
a = r.index('"instanceCreationOrder":['); b = r.index('\n  ],', a)
new = [n for n in re.findall(r'"%Name":"(inst_B66P_\w+)","colour"', r)]
r = r[:b] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{ROOM}/{ROOM}.yy",}},' for n in new) + r[b:]
open(RP, 'w').write(r)
print('добавлено', cnt[0], stat)
