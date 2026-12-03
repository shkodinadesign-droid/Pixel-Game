"""Лист GPT (art_incoming/forest/treasure_cave_gpt_v1.png) -> спрайты:
  spr_treasure_chest  3 кадра (закрыт, приоткрыт, открыт с золотом), origin — середина низа
  spr_forest_scroll   3 кадра (свёрнут, разворачивается, развёрнут с деревом) — для окна находки
  spr_cave_entrance   1 кадр, origin — середина низа (порог прохода)

    python3 tools/village/b40_treasure_cave.py
"""
import os, sys
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..', '..', 'max_farm_demo')
SHEET = os.path.join(HERE, '..', '..', 'art_incoming', 'forest', 'treasure_cave_gpt_v1.png')

A = np.array(Image.open(SHEET).convert('RGBA'))
A[A[..., 3] < 40] = 0                      # почти прозрачная цветная кайма от фона GPT

ALL = [(20, 241), (256, 454), (468, 663), (693, 808), (853, 1011), (1038, 1252), (1272, 1654)]
# граница кадра — середина промежутка до соседа (блики и искры своего предмета остаются, чужие — нет)
LIMIT = {}
for i, (a, b) in enumerate(ALL):
    lo = (ALL[i - 1][1] + a) // 2 if i else 0
    hi = (b + ALL[i + 1][0]) // 2 if i + 1 < len(ALL) else A.shape[1]
    LIMIT[a] = (lo, hi)

def cut(ranges, top, bottom, scale, pad=6):
    """Кадры одинакового размера: ширина — самая широкая вещь, выравнивание по центру и низу."""
    w = max(b - a + 1 for a, b in ranges) + pad * 2
    h = bottom - top + 1 + pad
    out = []
    for a, b in ranges:
        cx = (a + b) // 2
        x0 = cx - w // 2
        sub = np.zeros((h, w, 4), np.uint8)
        xs0, xs1 = max(0, x0), min(A.shape[1], x0 + w)
        piece = A[top:bottom + 1 + pad, xs0:xs1].copy()
        # соседние предметы не захватывать: только колонки своего диапазона (+ отступ на блики)
        cols = np.arange(xs0, xs1)
        piece[:, (cols < LIMIT[a][0]) | (cols > LIMIT[a][1])] = 0
        sub[:piece.shape[0], xs0 - x0:xs0 - x0 + piece.shape[1]] = piece
        im = Image.fromarray(sub).convert('RGBa')
        W, H = max(1, round(w * scale)), max(1, round(h * scale))
        s = np.array(im.resize((W, H), Image.LANCZOS).convert('RGBA'))
        s[s[..., 3] < 10] = 0
        out.append(s)
    return out

def save(name, frames, origin_bottom=True):
    H, W = frames[0].shape[:2]
    px = [[[tuple(int(v) for v in c) for c in r] for r in f] for f in frames]
    org = (W // 2, H - 3) if origin_bottom else (W // 2, H // 2)
    gm_anim.sprite(ROOT, name, px, org, (0, 0, W - 1, H - 1), 1, folder=('Sprites', 'folders/Sprites.yy'))
    print(name, f'{W}x{H}', len(frames), 'кадр(ов)')
    return frames

prev = []
prev += save('spr_treasure_chest', cut([(20, 241), (256, 454), (468, 663)], 296, 612, 0.19))
prev += save('spr_forest_scroll', cut([(693, 808), (853, 1011), (1038, 1252)], 300, 613, 0.42), origin_bottom=False)
prev += save('spr_cave_entrance', cut([(1272, 1654)], 286, 625, 0.40))

if len(sys.argv) > 1:                      # превью: python3 b40_treasure_cave.py out.png
    g = 8; W = sum(f.shape[1] + g for f in prev) + g; H = max(f.shape[0] for f in prev) + 2 * g
    o = Image.new('RGBA', (W, H), (92, 130, 70, 255)); x = g
    for f in prev:
        o.alpha_composite(Image.fromarray(f), (x, H - g - f.shape[0])); x += f.shape[1] + g
    o.save(sys.argv[1])
