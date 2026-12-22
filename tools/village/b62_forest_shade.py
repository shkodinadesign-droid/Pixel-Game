# b62: лес магии — зелёная трава вместо фиолетовой + тёмный обод-тень по краю леса (как на референсе).
# 1) слой Ground в rm_magic_path и rm_mystic_forest: tls_mystic_v2 -> tls_forest_v2 (раскладка тайлов одинаковая)
# 2) спрайты spr_shade_magic_path / spr_shade_mystic_forest: тёмная маска в 1/4 размера комнаты
#    (пиксель маски = 4x4 пикселя в игре), рваный край; рисует obj_mystic_forest в Draw End, растягивая x4.
import os, re, json, random, math, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo'); P = os.path.abspath(P)
S = 4                                    # пикселей игры на пиксель маски
COL = (38, 33, 46)                       # цвет тьмы, как на референсе
# окна, которые не затемняем (вход в пещеру со скалами)
KEEP = {'rm_mystic_forest': [(1370, 40, 1640, 250)], 'rm_magic_path': []}

def load(room):
    s = open(f'{P}/rooms/{room}/{room}.yy').read(); return s, json.loads(re.sub(r',(\s*[}\]])', r'\1', s))

for room in ('rm_magic_path', 'rm_mystic_forest'):
    raw, d = load(room)
    # ---- 1. зелёная трава ----
    n0 = raw.count('tls_mystic_v2')
    raw = raw.replace('"name":"tls_mystic_v2","path":"tilesets/tls_mystic_v2/tls_mystic_v2.yy"',
                      '"name":"tls_forest_v2","path":"tilesets/tls_forest_v2/tls_forest_v2.yy"')
    open(f'{P}/rooms/{room}/{room}.yy', 'w').write(raw)
    print(room, 'tileset refs replaced:', n0 - raw.count('tls_mystic_v2'))
    # ---- 2. маска тьмы ----
    RW, RH = d['roomSettings']['Width'], d['roomSettings']['Height']
    W, H = RW // S, RH // S
    blocked = [[False] * W for _ in range(H)]
    rects = []
    def walk(Ls):
        for L in Ls:
            for i in L.get('instances', []) or []:
                if i['objectId']['name'] == 'obj_forest_blocker':
                    rects.append((i['x'], i['y'], i['x'] + 32 * i['scaleX'], i['y'] + 32 * i['scaleY']))
            walk(L.get('layers', []))
    walk(d['layers'])
    for (x0, y0, x1, y1) in rects:
        for y in range(max(0, int(y0 // S)), min(H, int(math.ceil(y1 / S)))):
            for x in range(max(0, int(x0 // S)), min(W, int(math.ceil(x1 / S)))):
                blocked[y][x] = True
    for (x0, y0, x1, y1) in KEEP[room]:
        for y in range(y0 // S, y1 // S):
            for x in range(x0 // S, x1 // S): blocked[y][x] = False
    # расстояние (в пикселях маски) от свободной клетки — двухпроходная фаска (≈ евклид)
    INF = 10 ** 6; D = [[0 if not blocked[y][x] else INF for x in range(W)] for y in range(H)]
    for y in range(H):
        for x in range(W):
            if D[y][x]:
                for dx, dy, c in ((-1, 0, 3), (0, -1, 3), (-1, -1, 4), (1, -1, 4)):
                    xx, yy = x + dx, y + dy
                    if 0 <= xx < W and 0 <= yy < H: D[y][x] = min(D[y][x], D[yy][xx] + c)
    for y in range(H - 1, -1, -1):
        for x in range(W - 1, -1, -1):
            if D[y][x]:
                for dx, dy, c in ((1, 0, 3), (0, 1, 3), (1, 1, 4), (-1, 1, 4)):
                    xx, yy = x + dx, y + dy
                    if 0 <= xx < W and 0 <= yy < H: D[y][x] = min(D[y][x], D[yy][xx] + c)
    # шум для рваного края (крупный + мелкий)
    rnd = random.Random(62 + len(room))
    def grid(step):
        gw, gh = W // step + 2, H // step + 2
        return step, [[rnd.random() for _ in range(gw)] for _ in range(gh)]
    def val(g, x, y):
        st, a = g; fx, fy = x / st, y / st; ix, iy = int(fx), int(fy); tx, ty = fx - ix, fy - iy
        tx = tx * tx * (3 - 2 * tx); ty = ty * ty * (3 - 2 * ty)
        top = a[iy][ix] * (1 - tx) + a[iy][ix + 1] * tx; bot = a[iy + 1][ix] * (1 - tx) + a[iy + 1][ix + 1] * tx
        return top * (1 - ty) + bot * ty
    g1, g2 = grid(6), grid(2)
    img = []
    for y in range(H):
        row = []
        for x in range(W):
            dist = D[y][x] / 3.0 * S                       # пиксели игры от свободного места
            dist += (val(g1, x, y) - 0.5) * 22 + (val(g2, x, y) - 0.5) * 8
            if dist < 4:    a = 0
            elif dist < 22: a = 105
            elif dist < 50: a = 170
            else:           a = 212
            row.append((COL[0], COL[1], COL[2], a))
        img.append(row)
    name = 'spr_shade_' + room[3:]
    gm_anim.sprite(P, name, [img], (0, 0), (0, 0, W - 1, H - 1), 0, folder=('forest', 'folders/Sprites/forest.yy'))
    print(name, W, H)
