"""Гладкие (рисованные) портреты для диалогов из листа GPT -> spr_<имя>_face, кадры SIZE x SIZE.

    python3 tools/characters/portrait_hd.py <лист.png> <spr_имя_face> [--size 112] [--preview out.png]

Лист: 5 кадров в строку на прозрачном фоне (спокойно, говорит, думает, удивлена, подмигивает).
Кадры находятся по плечам (нижняя полоса), выравниваются по центру плеч и низу, режутся одинаковым
квадратом и уменьшаются сглаженно (Lanczos, с учётом прозрачности). В игре рисуются 1:1, без масштаба.
"""
import sys, os, argparse
import numpy as np
from scipy import ndimage
from PIL import Image
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'village'))
import gm_anim

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo')

def runs(mask, gap=5):
    cols = np.where(mask)[0]; out = []; s = p = cols[0]
    for c in cols[1:]:
        if c > p + gap: out.append((s, p)); s = c
        p = c
    out.append((s, p)); return out

def key_background(A, tol=40):
    """Фон одного цвета (белый/шахматка/чёрный) -> прозрачный: заливка от краёв листа по близким к фону цветам."""
    rgb = A[..., :3].astype(int)
    edge = np.concatenate([rgb[:4].reshape(-1, 3), rgb[-4:].reshape(-1, 3), rgb[:, :4].reshape(-1, 3), rgb[:, -4:].reshape(-1, 3)])
    bg = np.median(edge, 0)
    d = np.abs(rgb - bg).max(-1)
    lab, _ = ndimage.label(d < tol)
    border = np.unique(np.concatenate([lab[0], lab[-1], lab[:, 0], lab[:, -1]]))
    out = A.copy()
    hole = np.isin(lab, border[border > 0])
    # замкнутые «окна» фона (между рогами и капюшоном): почти точно цвет фона и не крошечные
    lab2, n2 = ndimage.label(d < 16)
    if n2:
        sizes = ndimage.sum(np.ones_like(lab2), lab2, range(1, n2 + 1))
        big = np.where(sizes > 150)[0] + 1
        hole |= np.isin(lab2, big)
    out[hole, 3] = 0
    # мягкий край: пиксели у фона, похожие на фон, частично прозрачны
    ring = ndimage.binary_dilation(hole, iterations=2) & ~hole
    out[ring, 3] = np.clip(d[ring] * 255 // (tol * 3), 0, 255)
    print('фон убран, цвет', bg.astype(int))
    return out

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('sheet'); ap.add_argument('sprite')
    ap.add_argument('--size', type=int, default=112)
    ap.add_argument('--preview')
    a = ap.parse_args()
    im = Image.open(a.sheet).convert('RGBA'); A = np.array(im)
    if A[..., 3].min() == 255:                                         # лист без прозрачности: убрать сплошной фон
        A = key_background(A)
    A[A[..., 3] < 40] = 0                                              # GPT оставляет почти прозрачную «кайму» от фона
    m = A[..., 3] > 128
    rows = np.where(m.any(1))[0]; top, bottom = rows.min(), rows.max()
    band = runs(m[bottom - 60: bottom - 4].any(0))                  # плечи каждого кадра
    centers = [(x0 + x1) / 2 for x0, x1 in band]
    print('кадров:', len(centers))
    side = int((bottom - top + 1) * 1.04)
    # каждый связный кусок рисунка (волосы, «!», сердечко) — кадру с ближайшим центром плеч
    lab, n = ndimage.label(A[..., 3] > 0)
    cms = ndimage.center_of_mass(np.ones_like(lab), lab, range(1, n + 1))
    near = np.array([0] + [int(np.argmin([abs(cm[1] - c) for c in centers])) for cm in cms])
    owner = np.where(lab > 0, near[lab], -1)
    frames = []
    for i, cx in enumerate(centers):
        sub = A.copy(); sub[owner != i] = 0                              # только куски этого кадра
        x0 = int(round(cx - side / 2)); y0 = bottom + 1 - side
        crop = Image.fromarray(sub).crop((x0, y0, x0 + side, y0 + side))
        small = crop.convert('RGBa').resize((a.size, a.size), Image.LANCZOS).convert('RGBA')
        s = np.array(small); s[s[..., 3] < 8] = 0                       # без полупрозрачного мусора по краю
        frames.append(s)
    px = [[[tuple(int(v) for v in c) for c in r] for r in f] for f in frames]
    gm_anim.sprite(ROOT, a.sprite, px, (0, 0), (0, 0, a.size - 1, a.size - 1), 1,
                   folder=('Sprites', 'folders/Sprites.yy'))
    print('спрайт', a.sprite, f'{a.size}x{a.size}', len(frames), 'кадров')
    if a.preview:
        g = 12; out = Image.new('RGBA', (g + len(frames) * (a.size + g), a.size + 2 * g), (248, 231, 213, 255))
        for i, f in enumerate(frames):
            out.alpha_composite(Image.fromarray(f), (g + i * (a.size + g), g))
        out.save(a.preview)

if __name__ == '__main__':
    main()
