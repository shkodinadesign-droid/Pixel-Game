"""Временная графика третьего испытания. spr_tish отсюда заменён артом (b44_tish_sprites.py) — сохраняется только меч:
  spr_tish             32x32 x8, origin 16,31 (середина низа), смотрит вправо:
                       0-1 ждёт (уши прижаты), 2-3 бег, 4 хитрая улыбка (уши торчком),
                       5-6 висит на корне (лапы вверх), 7 сидит после спасения (уши опущены)
  spr_item_hero_sword  30x30 — Меч героя в хотбаре

    python3 tools/village/b43_trial3_placeholders.py [preview.png]
"""
import os, sys
from PIL import Image, ImageDraw
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..', '..', 'max_farm_demo')

FUR0, FUR1, FUR2 = (74, 60, 58, 255), (128, 108, 98, 255), (164, 144, 128, 255)
EAR_IN = (196, 140, 150, 255)
LEAF0, LEAF1 = (52, 86, 44, 255), (92, 136, 62, 255)
EYE, SHINE = (24, 18, 22, 255), (250, 246, 236, 255)
T = (0, 0, 0, 0)

def new(): return Image.new('RGBA', (32, 32), T)

def body(d, cx, by, squash=0):
    """пушистое тело-клубок: низ на by"""
    d.ellipse([cx - 7, by - 13 + squash, cx + 7, by], fill=FUR1, outline=FUR0)
    d.ellipse([cx - 4, by - 9 + squash, cx + 5, by - 2], fill=FUR2)               # светлое брюшко
    for px in [(cx - 7, by - 6), (cx + 7, by - 8), (cx - 6, by - 11 + squash)]:   # пух по краю
        d.point(px, fill=FUR1)

def head(d, cx, hy, ears_up, grin=False):
    d.ellipse([cx - 5, hy - 5, cx + 6, hy + 5], fill=FUR1, outline=FUR0)
    if ears_up:   # уши торчком — уверенный
        d.polygon([(cx - 4, hy - 3), (cx - 6, hy - 14), (cx - 1, hy - 5)], fill=FUR1, outline=FUR0)
        d.polygon([(cx + 2, hy - 4), (cx + 5, hy - 15), (cx + 6, hy - 3)], fill=FUR1, outline=FUR0)
        d.line([cx - 5, hy - 11, cx - 3, hy - 5], fill=EAR_IN); d.line([cx + 4, hy - 12, cx + 4, hy - 5], fill=EAR_IN)
    else:         # уши прижаты назад — робкий
        d.polygon([(cx - 3, hy - 4), (cx - 13, hy - 7), (cx - 4, hy)], fill=FUR1, outline=FUR0)
        d.polygon([(cx - 1, hy - 5), (cx - 12, hy - 11), (cx - 2, hy - 1)], fill=FUR1, outline=FUR0)
        d.line([cx - 11, hy - 7, cx - 5, hy - 3], fill=EAR_IN)
    d.point((cx + 3, hy - 1), fill=EYE); d.point((cx + 3, hy - 2), fill=EYE); d.point((cx + 4, hy - 2), fill=SHINE)
    d.point((cx - 1, hy - 1), fill=EYE); d.point((cx - 1, hy - 2), fill=EYE)
    d.point((cx + 6, hy + 1), fill=EYE)                                            # нос
    if grin:
        d.line([cx, hy + 2, cx + 5, hy + 2], fill=EYE); d.point((cx + 5, hy + 1), fill=EYE); d.point((cx, hy + 1), fill=EYE)

def leaf(d, cx, by, flap=0):
    """листик-плащ на спине"""
    d.polygon([(cx - 3, by - 13), (cx - 11 - flap, by - 5), (cx - 4, by - 2)], fill=LEAF1, outline=LEAF0)
    d.line([cx - 4, by - 12, cx - 8 - flap, by - 5], fill=LEAF0)

def legs(d, cx, by, phase):
    o = [(0, 0), (2, -1), (-2, 1), (1, 0)][phase]
    d.line([cx - 3 + o[0], by - 1, cx - 3 + o[0], by + 0], fill=FUR0)
    d.line([cx + 3 + o[1], by - 1, cx + 3 + o[1], by + 0], fill=FUR0)

def frame_idle(k):
    im = new(); d = ImageDraw.Draw(im); cx, by = 16, 30
    leaf(d, cx, by - 1); body(d, cx, by - 1, k); legs(d, cx, by + 1, 0); head(d, cx + 1, by - 15 + k, False)
    return im

def frame_run(k):
    im = new(); d = ImageDraw.Draw(im); cx, by = 16, 30 - k
    leaf(d, cx, by - 1, 2 + k); body(d, cx, by - 1); legs(d, cx, by + 1, 1 + k); head(d, cx + 2, by - 15, k == 1)
    return im

def frame_sly():
    im = new(); d = ImageDraw.Draw(im); cx, by = 16, 30
    leaf(d, cx, by - 1, 1); body(d, cx, by - 1); legs(d, cx, by + 1, 0); head(d, cx + 1, by - 16, True, grin=True)
    return im

def frame_hang(k):
    """висит: лапы вверх к корню (у верхней кромки кадра), тело внизу"""
    im = new(); d = ImageDraw.Draw(im); cx = 16 + k
    d.line([cx - 2, 3, cx - 1, 12], fill=FUR0, width=2); d.line([cx + 3, 3, cx + 2, 12], fill=FUR0, width=2)   # лапы
    body(d, cx, 28); head(d, cx, 13, False)
    d.polygon([(cx - 2, 18), (cx - 7 - k, 26), (cx - 2, 27)], fill=LEAF1, outline=LEAF0)
    d.line([cx - 3, 30, cx - 4, 31], fill=FUR0); d.line([cx + 3, 30, cx + 4, 31], fill=FUR0)
    return im

def frame_sit():
    im = new(); d = ImageDraw.Draw(im); cx, by = 16, 31
    leaf(d, cx, by); body(d, cx, by, 2); head(d, cx + 1, by - 12, False)
    return im

def sword_icon():
    im = Image.new('RGBA', (30, 30), T); d = ImageDraw.Draw(im)
    d.line([6, 23, 23, 6], fill=(150, 156, 176, 255), width=4)                   # клинок
    d.line([7, 22, 23, 6], fill=(226, 232, 244, 255), width=1)
    d.polygon([(22, 4), (26, 4), (26, 8)], fill=(226, 232, 244, 255))            # остриё
    d.line([3, 19, 11, 27], fill=(196, 150, 60, 255), width=3)                   # гарда
    d.ellipse([5, 21, 9, 25], fill=(120, 80, 160, 255))                          # знак-спираль на гарде
    d.point((7, 23), fill=(230, 210, 255, 255))
    d.line([2, 28, 6, 24], fill=(96, 64, 40, 255), width=3)                      # рукоять
    return im

def px(im): return [[tuple(im.getpixel((x, y))) for x in range(im.width)] for y in range(im.height)]
def save(name, ims, origin):
    W, H = ims[0].size
    gm_anim.sprite(ROOT, name, [px(i) for i in ims], origin, (0, 0, W - 1, H - 1), 1, folder=('Sprites', 'folders/Sprites.yy'))
    print(name, f'{W}x{H}', len(ims))

tish = [frame_idle(0), frame_idle(1), frame_run(0), frame_run(1), frame_sly(), frame_hang(0), frame_hang(1), frame_sit()]
# spr_tish теперь из арта автора: tools/village/b44_tish_sprites.py (эту заглушку больше не сохранять)
sw = sword_icon(); save('spr_item_hero_sword', [sw], (0, 0))

if len(sys.argv) > 1:
    o = Image.new('RGBA', (9 * 36 + 4, 40), (60, 52, 70, 255))
    for i, f in enumerate(tish + [sw]): o.alpha_composite(f, (4 + i * 36, 4))
    o.resize((o.width * 4, o.height * 4), Image.NEAREST).save(sys.argv[1])
