"""Тиш (утконос, лист GPT art_incoming/trial3/tish_gpt_v1.png, 4 позы) -> спрайты:
  spr_tish       40x38 x8, origin 20,37 (середина низа), смотрит вправо. Кадры — как ждёт код (scr_trial3):
                 0-1 ждёт (машет; 1 — «вдох»), 2-3 идёт (вид сбоку; 3 — шаг вверх), 4 хитрый,
                 5-6 висит (испуган, лапа вверх — поза «!!!»), 7 сидит (пока — поза сбоку, ниже на 3 px)
  spr_tish_face  112x112 x3 — портрет для диалога (гладкий): 0 дружелюбный, 1 хитрый, 2 испуган
Знаки «!!!» с листа убираются. Отдельных поз «висит», «сидит грустный» и второго шага на листе нет.

    python3 tools/village/b44_tish_sprites.py [preview.png]
"""
import os, sys
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..', '..', 'max_farm_demo')
A = np.array(Image.open(os.path.join(HERE, '..', '..', 'art_incoming', 'trial3', 'tish_gpt_v1.png')).convert('RGBA'))
A[160:232, 528:612] = 0          # «!!!» у позы 1
A[640:752, 1092:1190] = 0        # «!!!» у позы 4
A[A[..., 3] < 40] = 0

POSES = {'wave': (132, 601, 74, 535), 'sly': (748, 1147, 75, 541), 'side': (113, 609, 667, 1094), 'scared': (724, 1178, 642, 1101)}
def crop(n):
    x0, x1, y0, y1 = POSES[n]
    return Image.fromarray(A[y0:y1 + 1, x0:x1 + 1].copy())

K = 34 / 466                      # высота фигуры ~34 px (Макс — 48): заметно ниже
CW, CH = 40, 38
def small(n, dy=0, dx=0, sy=1.0):
    im = crop(n)
    w, h = max(1, round(im.width * K)), max(1, round(im.height * K * sy))
    s = np.array(im.convert('RGBa').resize((w, h), Image.BOX).convert('RGBA'))
    s[..., 3] = np.where(s[..., 3] >= 100, 255, 0)
    out = Image.new('RGBA', (CW, CH), (0, 0, 0, 0))
    out.alpha_composite(Image.fromarray(s), (max(0, (CW - w) // 2 + dx), CH - 1 - h + dy))
    return out

def face(n):
    im = crop(n)
    k = 104 / max(im.size)
    w, h = round(im.width * k), round(im.height * k)
    s = im.convert('RGBa').resize((w, h), Image.LANCZOS).convert('RGBA')
    out = Image.new('RGBA', (112, 112), (0, 0, 0, 0))
    out.alpha_composite(s, ((112 - w) // 2, 112 - 4 - h))
    return out

def px(im): return [[tuple(int(v) for v in im.getpixel((x, y))) for x in range(im.width)] for y in range(im.height)]
def save(name, ims, origin):
    W, H = ims[0].size
    gm_anim.sprite(ROOT, name, [px(i) for i in ims], origin, (0, 0, W - 1, H - 1), 1, folder=('Sprites', 'folders/Sprites.yy'))
    print(name, f'{W}x{H}', len(ims))

frames = [small('wave'), small('wave', sy=0.97), small('side'), small('side', dy=-1),
          small('sly'), small('scared'), small('scared', dx=1), small('side', dy=3)]
save('spr_tish', frames, (CW // 2, CH - 1))
faces = [face('wave'), face('sly'), face('scared')]
save('spr_tish_face', faces, (0, 0))

if len(sys.argv) > 1:
    o = Image.new('RGBA', (8 * 44 + 4, 44), (60, 52, 70, 255))
    for i, f in enumerate(frames): o.alpha_composite(f, (4 + i * 44, 3))
    o = o.resize((o.width * 4, o.height * 4), Image.NEAREST)
    o2 = Image.new('RGBA', (o.width, o.height + 120), (60, 52, 70, 255)); o2.alpha_composite(o, (0, 0))
    for i, f in enumerate(faces): o2.alpha_composite(f, (8 + i * 120, o.height + 4))
    o2.save(sys.argv[1])
