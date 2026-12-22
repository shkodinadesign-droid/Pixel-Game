# b64 (часть 1): графика для леса магии (rm_magic_path), 12-21.
#  1) 8 волшебных деревьев игрока (лист 4x2, art_incoming/magic_trees_v1/magic_trees_sheet_4x2.png, увеличенный
#     пиксель-арт ~4x) -> spr_magic_tree_1..8 (сжатие по сетке: в клетке 4x4 самый частый цвет) + obj_magic_tree_1..8
#     (родитель obj_village_prop: Макс упирается только в основание ствола, проходит за кроной).
#  2) тайлсет tls_magic_stone: та же раскладка 16 тайлов, что у tls_forest_v2, но трава темнее (сумеречная),
#     а вместо земляной тропы — каменистая (булыжники, рисунок повторяется каждые 32 px — тайлы стыкуются).
# Запуск один раз (GameMaker закрыт): python3 tools/village/b64_magic_assets.py
import os, sys, re, random, math, uuid
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gm_res
from PIL import Image
from collections import Counter
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'
SHEET = f'{ROOT}/art_incoming/magic_trees_v1/magic_trees_sheet_4x2.png'
PREVIEW = sys.argv[1] if len(sys.argv) > 1 else None

# ---------- 1. деревья ----------
im = Image.open(SHEET).convert('RGBA'); px = im.load(); IW, IH = im.size
def segs(prof, gap=6):
    out = []; inside = False; s = 0; z = 0
    for i, v in enumerate(prof):
        if v > 0:
            if not inside: s = i; inside = True
            z = 0
        elif inside:
            z += 1
            if z >= gap: out.append((s, i - z + 1)); inside = False
    if inside: out.append((s, len(prof)))
    return [q for q in out if q[1] - q[0] > 60]
XS = segs([sum(px[x, y][3] > 128 for y in range(IH)) for x in range(IW)])
YS = segs([sum(px[x, y][3] > 128 for x in range(IW)) for y in range(IH)])
assert len(XS) == 4 and len(YS) == 2, (XS, YS)
S = 4
def var(x0, y0, x1, y1, ox, oy):
    t = 0
    for by in range(y0 + oy, y1 - S, S * 3):
        for bx in range(x0 + ox, x1 - S, S * 3):
            cs = [px[x, y] for y in range(by, by + S) for x in range(bx, bx + S)]
            if sum(c[3] >= 128 for c in cs) < len(cs): continue
            m = [sum(c[i] for c in cs) / len(cs) for i in range(3)]
            t += sum(abs(c[i] - m[i]) for c in cs for i in range(3))
    return t
def shrink(x0, y0, x1, y1):
    ox, oy = min(((a, b) for a in range(S) for b in range(S)), key=lambda o: var(x0, y0, x1, y1, *o))
    rows = []
    for by in range(y0 + oy - S, y1 + S, S):
        row = []
        for bx in range(x0 + ox - S, x1 + S, S):
            cs = [px[x, y] for y in range(max(0, by), min(by + S, IH)) for x in range(max(0, bx), min(bx + S, IW))]
            op = [c[:3] for c in cs if c[3] >= 128]
            if not cs or len(op) * 2 < len(cs): row.append((0, 0, 0, 0)); continue
            row.append(Counter((r // 4 * 4, g // 4 * 4, b // 4 * 4) for r, g, b in op).most_common(1)[0][0] + (255,))
        rows.append(row)
    # обрезать пустые края, оставить 1 px поля
    ys = [y for y, r in enumerate(rows) if any(c[3] for c in r)]; xs = [x for x in range(len(rows[0])) if any(r[x][3] for r in rows)]
    rows = [r[max(0, min(xs) - 1):max(xs) + 2] for r in rows[max(0, min(ys) - 1):max(ys) + 2]]
    return rows
trees = []
for j, (ya, yb) in enumerate(YS):
    for i, (xa, xb) in enumerate(XS):
        trees.append(shrink(xa, ya, xb, yb))
new = []
for k, img in enumerate(trees, 1):
    h = len(img); w = len(img[0])
    # ствол у земли: самый тёмно-коричневый столбец нижней трети — центр масс коричневых пикселей
    br = [(x, y) for y in range(h * 2 // 3, h) for x in range(w) if img[y][x][3] and img[y][x][0] > img[y][x][1] + 10 and img[y][x][0] > 60]
    cx = round(sum(p[0] for p in br) / len(br)) if br else w // 2
    oy = h - 3
    bb = (cx - 9, oy - 9, cx + 9, oy + 1)
    name = f'spr_magic_tree_{k}'
    if not os.path.exists(f'{P}/sprites/{name}'):
        gm_res.sprite(P, name, img, (cx, oy), bb, folder=('Village room', 'folders/Sprites/Village room.yy')); new.append(name)
    o = f'obj_magic_tree_{k}'
    if not os.path.exists(f'{P}/objects/{o}'):
        gm_res.obj(P, o, name, 'obj_village_prop', solid=True); new.append(o)
    print(name, w, 'x', h, 'origin', cx, oy)
    if PREVIEW:
        Image.frombytes('RGBA', (w, h), bytes(v for r in img for c in r for v in c)).resize((w * 3, h * 3), Image.NEAREST).save(f'{PREVIEW}/{name}.png')

# ---------- 2. тайлсет с каменистой тропой ----------
src_t = Image.open(f'{P}/sprites/spr_forest_tiles_v2/' + [f for f in os.listdir(f'{P}/sprites/spr_forest_tiles_v2') if f.endswith('.png')][0]).convert('RGBA')
sp = src_t.load(); TW, TH = src_t.size
rnd = random.Random(64)
# точки Вороного на торе 32x32 — камни ~7-9 px
pts = []
for gy in range(0, 32, 8):
    for gx in range(0, 32, 8):
        pts.append((gx + rnd.uniform(1, 7), gy + rnd.uniform(1, 7), rnd.uniform(-1, 1)))
def stone(x, y):
    best = []
    for (sx, sy, v) in pts:
        for dx in (-32, 0, 32):
            for dy in (-32, 0, 32):
                best.append(((x - sx - dx) ** 2 + (y - sy - dy) ** 2, sx + dx, sy + dy, v))
    best.sort()
    d1, sx, sy, v = best[0]; d2 = best[1][0]
    edge = math.sqrt(d2) - math.sqrt(d1)
    return edge, v, x - sx, y - sy
def is_dirt(c):   # оранжевая земля тропы
    r, g, b, a = c
    return a > 0 and r > g + 25 and r > 150
out = Image.new('RGBA', (TW, TH)); op = out.load()
for y in range(TH):
    for x in range(TW):
        c = sp[x, y]
        if c[3] == 0: op[x, y] = c; continue
        if is_dirt(c):
            e, v, dx, dy = stone(x % 32, y % 32)
            if e < 1.1: col = (46, 44, 58)                                       # щель между камнями
            else:
                base = 104 + int(v * 14)
                col = (base - 6, base - 4, base + 10)                            # серо-сиреневый камень
                if dx < -1.5 and dy < -1.5: col = tuple(min(255, q + 22) for q in col)   # блик сверху слева
                elif dx > 1.5 and dy > 1.5: col = tuple(q - 18 for q in col)            # тень снизу справа
            op[x, y] = col + (255,)
        else:
            r, g, b, a = c                                                        # трава: темнее, холоднее
            op[x, y] = (int(r * 0.62), int(g * 0.74), int(b * 0.80 + 10), a)
SPR = 'spr_magic_stone_tiles'
if not os.path.exists(f'{P}/sprites/{SPR}'):
    img = [[op[x, y] for x in range(TW)] for y in range(TH)]
    gm_res.sprite(P, SPR, img, (0, 0), (0, 0, TW - 1, TH - 1), folder=('Village room', 'folders/Sprites/Village room.yy')); new.append(SPR)
if PREVIEW: out.resize((TW * 3, TH * 3), Image.NEAREST).save(f'{PREVIEW}/{SPR}.png')
TLS = 'tls_magic_stone'
if not os.path.exists(f'{P}/tilesets/{TLS}'):
    t = open(f'{P}/tilesets/tls_forest_v2/tls_forest_v2.yy').read().replace('tls_forest_v2', TLS).replace('spr_forest_tiles_v2', SPR)
    os.makedirs(f'{P}/tilesets/{TLS}'); open(f'{P}/tilesets/{TLS}/{TLS}.yy', 'w').write(t)
gm_res.add_to_yyp(P, new)
y = open(f'{P}/max_farm_demo.yyp').read()
if f'"name":"{TLS}"' not in y:
    i = y.index('  "resources":['); j = y.index('\n  ],', i)
    y = y[:j] + f'\n    {{"id":{{"name":"{TLS}","path":"tilesets/{TLS}/{TLS}.yy",}},}},' + y[j:]
    open(f'{P}/max_farm_demo.yyp', 'w').write(y)
print('новых ресурсов:', len(new))
