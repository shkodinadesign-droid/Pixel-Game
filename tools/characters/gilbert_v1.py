# Гилберт v1 (лист 4x4, Unknown-285.png, 12-17) -> spr_gilbert_down/left/right/up (40x40, 4 кадра, начало 20,39)
# + spr_ruby_icon (32x32, рубинчик — выпадает из Гилберта). Лист — увеличенный пиксель-арт (1 пиксель = 8),
# сжимается обратно по сетке: в каждой клетке 8x8 — самый частый цвет, сдвиг сетки подбирается по клетке.
# Ряды листа: 0 — вниз (анфас), 1 — влево, 2 — вправо, 3 — вверх (спиной).
# Запуск: python3 tools/characters/gilbert_v1.py art_incoming/gilbert_v1 max_farm_demo
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'village')); import gm_anim
from PIL import Image
from collections import Counter
A, P = sys.argv[1], sys.argv[2]
im = Image.open(f'{A}/gilbert_sheet_4x4.png').convert('RGBA'); px = im.load(); cw = im.size[0] / 4; S = 8
def block(x0, y0, x1, y1, ox, oy):
    rows = []
    for by in range(y0 + oy, y1, S):
        row = []
        for bx in range(x0 + ox, x1, S):
            cs = [px[x, y] for y in range(by, min(by + S, y1)) for x in range(bx, min(bx + S, x1))]
            op = [c[:3] for c in cs if c[3] >= 128]
            if len(op) * 2 < len(cs): row.append((0, 0, 0, 0)); continue
            row.append(Counter((r // 6 * 6, g // 6 * 6, b // 6 * 6) for r, g, b in op).most_common(1)[0][0] + (255,))
        rows.append(row)
    return rows
def var(x0, y0, x1, y1, ox, oy):
    t = 0
    for by in range(y0 + oy, y1 - S, S * 3):
        for bx in range(x0 + ox, x1 - S, S * 3):
            cs = [px[x, y] for y in range(by, by + S) for x in range(bx, bx + S)]
            if sum(c[3] >= 128 for c in cs) < len(cs): continue
            m = [sum(c[i] for c in cs) / len(cs) for i in range(3)]
            t += sum(abs(c[i] - m[i]) for c in cs for i in range(3))
    return t
CW = CH = 40
def frame(r, c):
    x0, y0, x1, y1 = int(c * cw), int(r * cw), int((c + 1) * cw), int((r + 1) * cw)
    ox, oy = min(((a, b) for a in range(S) for b in range(S)), key=lambda o: var(x0, y0, x1, y1, *o))
    f = block(x0, y0, x1, y1, ox, oy)
    ys = [y for y, row in enumerate(f) if any(p[3] for p in row)]; xs = [x for row in f for x, p in enumerate(row) if p[3]]
    xa, xb, ya, yb = min(xs), max(xs), min(ys), max(ys); cx = (xa + xb) // 2
    out = [[(0, 0, 0, 0)] * CW for _ in range(CH)]
    for y in range(ya, yb + 1):
        for x in range(xa, xb + 1):
            if f[y][x][3]: out[CH - 1 - (yb - y)][CW // 2 + x - cx] = f[y][x]
    return out
for r, d in enumerate(['down', 'left', 'right', 'up']):
    gm_anim.sprite(P, f'spr_gilbert_{d}', [frame(r, c) for c in range(4)], (20, 39), (8, 6, 31, 39), 8)
    print('spr_gilbert_' + d)
# рубинчик 32x32
O, D, M, L, H, W = (60, 10, 30, 255), (140, 20, 50, 255), (210, 40, 70, 255), (245, 90, 110, 255), (255, 170, 180, 255), (255, 255, 255, 255)
g = [[(0, 0, 0, 0)] * 32 for _ in range(32)]
for y in range(8, 26):
    for x in range(4, 28):
        top = y < 13
        half = (x - 4 + 1) if top else None
        w = (13 + (y - 8) * 2) if top else (11 - (y - 13)) * 1.15
        if abs(x - 15.5) <= (min(11.5, 6 + (y - 8) * 1.6) if top else max(0, 11.5 - (y - 13) * 0.95)):
            g[y][x] = M
for y in range(32):
    for x in range(32):
        if g[y][x][3] and any(not (0 <= y + dy < 32 and 0 <= x + dx < 32) or not g[y + dy][x + dx][3] for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
            g[y][x] = O
for y in range(9, 13):
    for x in range(4, 28):
        if g[y][x] == M: g[y][x] = L if x < 16 else M
for y in range(13, 26):
    for x in range(4, 28):
        if g[y][x] == M and x >= 17: g[y][x] = D
for x, y in ((11, 10), (12, 10), (11, 11), (13, 15), (14, 16)): g[y][x] = H
g[10][10] = W
gm_anim.sprite(P, 'spr_ruby_icon', [g], (0, 0), (0, 0, 31, 31), 0)
print('spr_ruby_icon')
