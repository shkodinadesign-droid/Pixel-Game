"""Второе испытание «Ледяные пятнашки» — ВРЕМЕННАЯ пиксельная графика (до финальных рисунков).
Имена и размеры — по PixelGame_Ice_Trial_Assets_RU.md, чтобы финальные PNG встали на то же место:

  spr_trial2_board_base     128x128  каменная рамка, поле 96x96, ячейки 32x32           origin 0,0
  spr_trial2_ice_tile_base   32x32   низкая ледяная плита, чистая середина               origin 0,0
  spr_trial2_pattern_master  96x96   луна, горы, завитки ветра; центр 32x32 пустой       origin 0,0
  spr_trial2_hint_frame     112x112  каменная табличка, место 96x96 внутри (отступ 8)    origin 0,0
  spr_trial2_silver_key      16x16   серебряный ключ                                      origin 8,8
  spr_item_silver_key        30x30   он же для хотбара (как spr_item_secret_key)          origin 0,0
  spr_trial2_key_ice         32x32 x4  целая корка -> трещины -> раскол -> пусто           origin 0,0
  spr_trial2_door            64x96 x3  закрыта -> приоткрыта -> открыта                   origin 32,96

    python3 tools/village/b41_trial2_placeholders.py [превью.png]
Финальный рисунок узора: заменить spr_trial2_pattern_master тем же размером — плиты режутся из него в игре.
"""
import os, sys, math
from PIL import Image, ImageDraw
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo')
T = (0, 0, 0, 0)
# палитра: камень (серо-фиолетовый), лёд (приглушённый голубой), серебро
ST0, ST1, ST2, ST3 = (34, 28, 44, 255), (58, 50, 72, 255), (84, 76, 100, 255), (116, 108, 132, 255)
IC0, IC1, IC2, IC3 = (70, 104, 140, 255), (110, 150, 186, 255), (150, 190, 216, 255), (214, 236, 248, 255)
INK, INK2 = (28, 44, 92, 255), (52, 78, 140, 255)
SIL0, SIL1, SIL2 = (96, 104, 124, 255), (168, 176, 196, 255), (236, 240, 250, 255)

def new(w, h, c=T):
    return Image.new('RGBA', (w, h), c)

def stone_frame(im, x0, y0, x1, y1, th):
    d = ImageDraw.Draw(im)
    d.rectangle([x0, y0, x1, y1], fill=ST1)
    d.rectangle([x0, y0, x1, y0 + 1], fill=ST2); d.rectangle([x0, y0, x0 + 1, y1], fill=ST2)
    d.rectangle([x0, y1 - 1, x1, y1], fill=ST0); d.rectangle([x1 - 1, y0, x1, y1], fill=ST0)
    # швы камней
    for k in range(x0 + 14, x1, 22): d.line([k, y0 + 2, k, y0 + th - 3], fill=ST0); d.line([k + 9, y1 - th + 3, k + 9, y1 - 2], fill=ST0)
    for k in range(y0 + 18, y1, 26): d.line([x0 + 2, k, x0 + th - 3, k], fill=ST0); d.line([x1 - th + 3, k + 9, x1 - 2, k + 9], fill=ST0)
    for k in range(x0 + 5, x1 - 4, 13): im.putpixel((k, y0 + 3), ST3)

def board_base():
    im = new(128, 128); stone_frame(im, 0, 0, 127, 127, 16)
    d = ImageDraw.Draw(im)
    d.rectangle([16, 16, 111, 111], fill=(26, 22, 36, 255))
    d.line([16, 16, 111, 16], fill=ST0); d.line([16, 16, 16, 111], fill=ST0)
    for k in (48, 80):   # пазы между ячейками
        d.line([k - 1, 16, k - 1, 111], fill=(18, 14, 26, 255)); d.line([16, k - 1, 111, k - 1], fill=(18, 14, 26, 255))
    for (x, y) in [(4, 4), (122, 5), (5, 121), (121, 122), (64, 3), (3, 64)]:   # иней по углам рамки
        d.point([(x, y), (x + 1, y), (x, y + 1)], fill=IC2)
    return im

def ice_tile():
    im = new(32, 32); d = ImageDraw.Draw(im)
    d.rectangle([0, 0, 31, 31], fill=IC1)
    d.rectangle([2, 2, 29, 29], fill=(132, 172, 204, 255))      # чистая середина под рисунок
    d.line([0, 0, 31, 0], fill=IC3); d.line([0, 0, 0, 31], fill=IC3)
    d.line([1, 1, 30, 1], fill=IC2); d.line([1, 1, 1, 30], fill=IC2)
    d.line([0, 31, 31, 31], fill=IC0); d.line([31, 0, 31, 31], fill=IC0)
    d.line([1, 30, 30, 30], fill=(90, 128, 164, 255)); d.line([30, 1, 30, 30], fill=(90, 128, 164, 255))
    for p in [(3, 3), (4, 3), (3, 4), (27, 28), (28, 27), (5, 28), (27, 4)]: im.putpixel(p, IC3)  # иней у края
    return im

def pattern_master():
    S = 4                                   # рисуем крупно и уменьшаем «по пикселям» — ровные линии
    big = new(96 * S, 96 * S); d = ImageDraw.Draw(big)
    w = 3 * S // 2 + 1
    # горы: левая высокая, правая пониже, хребет по низу
    ridge = [(0, 84), (10, 70), (20, 50), (27, 60), (33, 66), (44, 80), (56, 72), (66, 60), (76, 56), (86, 68), (96, 76)]
    d.line([(x * S, y * S) for x, y in ridge], fill=INK, width=w, joint='curve')
    d.line([(14 * S, 62 * S), (20 * S, 50 * S), (23 * S, 55 * S)], fill=(240, 248, 255, 255), width=w)   # снег на вершине
    d.line([(71 * S, 58 * S), (76 * S, 56 * S), (80 * S, 61 * S)], fill=(240, 248, 255, 255), width=w)
    d.line([(4 * S, 92 * S), (30 * S, 88 * S), (52 * S, 92 * S), (74 * S, 86 * S), (94 * S, 90 * S)], fill=INK2, width=w)
    # луна (серп) — справа вверху
    d.ellipse([66 * S, 6 * S, 88 * S, 28 * S], fill=(236, 240, 252, 255))
    d.ellipse([72 * S, 3 * S, 94 * S, 25 * S], fill=T)
    # завитки ветра: большой слева вверху, лента через верх, маленький внизу справа
    def spiral(cx, cy, r0, turns, a0):
        pts = []
        for i in range(int(turns * 40)):
            a = a0 + i / 40 * 2 * math.pi; r = r0 * (1 - i / (turns * 40) * 0.8)
            pts.append(((cx + math.cos(a) * r) * S, (cy + math.sin(a) * r) * S))
        d.line(pts, fill=INK2, width=w)
    spiral(14, 16, 10, 1.6, 0.3)
    d.line([(24 * S, 22 * S), (36 * S, 18 * S), (48 * S, 22 * S), (58 * S, 18 * S), (64 * S, 12 * S)], fill=INK2, width=w, joint='curve')
    spiral(84, 42, 7, 1.3, 2.0)
    d.line([(4 * S, 40 * S), (14 * S, 36 * S), (24 * S, 40 * S)], fill=INK2, width=w)
    # звёзды
    for (x, y) in [(40, 6), (54, 8), (6, 30), (88, 50)]:
        d.rectangle([x * S, y * S, x * S + S * 2 - 1, y * S + S * 2 - 1], fill=(240, 248, 255, 255))
    im = big.resize((96, 96), Image.NEAREST)
    im.paste(T, (32, 32, 64, 64))           # центр — пустой (там ключ)
    return im

def hint_frame():
    im = new(112, 112); stone_frame(im, 0, 0, 111, 111, 8)
    ImageDraw.Draw(im).rectangle([8, 8, 103, 103], fill=(22, 18, 32, 255))
    return im

def silver_key():
    im = new(16, 16); d = ImageDraw.Draw(im)
    d.ellipse([1, 1, 8, 8], fill=SIL1); d.ellipse([3, 3, 6, 6], fill=T)     # кольцо
    d.point([(2, 2), (3, 1)], fill=SIL2)
    d.line([7, 7, 13, 13], fill=SIL1, width=2); d.line([7, 6, 13, 12], fill=SIL2)   # стержень
    d.line([10, 12, 9, 14], fill=SIL1); d.line([12, 14, 11, 15], fill=SIL1)        # два зубца
    d.point([(5, 9), (14, 14)], fill=SIL0)
    return im

def key_icon(k):
    big = k.resize((32, 32), Image.NEAREST).crop((1, 1, 31, 31))
    out = new(30, 30); out.alpha_composite(big); return out

def key_ice():
    frames = []
    for n in range(4):
        im = new(32, 32); d = ImageDraw.Draw(im)
        if n < 3:
            a = [150, 140, 110][n]
            d.rectangle([2, 2, 29, 29], fill=(186, 220, 240, a))
            d.line([2, 2, 29, 2], fill=(236, 248, 255, 220)); d.line([2, 2, 2, 29], fill=(236, 248, 255, 220))
            d.point([(6, 5), (7, 5), (24, 25), (25, 24), (8, 24)], fill=(255, 255, 255, 230))
            if n >= 1:
                for seg in [[(16, 16), (9, 7)], [(16, 16), (26, 11)], [(16, 16), (12, 27)], [(16, 16), (24, 24)]]:
                    d.line(seg, fill=(255, 255, 255, 255))
            if n == 2:   # раскол — куски разъехались
                im2 = new(32, 32)
                for (bx, by, dx, dy) in [(0, 0, -2, -2), (16, 0, 2, -2), (0, 16, -2, 2), (16, 16, 2, 2)]:
                    im2.alpha_composite(im.crop((bx, by, bx + 16, by + 16)), (bx + dx if bx + dx >= 0 else 0, by + dy if by + dy >= 0 else 0))
                im = im2
        frames.append(im)
    return frames

def door():
    frames = []
    for n in range(3):
        im = new(64, 96); d = ImageDraw.Draw(im)
        # каменная арка
        d.rectangle([0, 8, 63, 95], fill=ST1); d.ellipse([0, 0, 63, 30], fill=ST1)
        d.rectangle([0, 8, 1, 95], fill=ST2); d.rectangle([62, 8, 63, 95], fill=ST0)
        d.rectangle([8, 16, 55, 95], fill=(10, 8, 16, 255)); d.ellipse([8, 8, 55, 36], fill=(10, 8, 16, 255))
        if n < 2:   # створка
            off = 0 if n == 0 else 10
            x0, x1 = 10 + off, 53
            d.rectangle([x0, 20, x1, 95], fill=(122, 130, 152, 255))
            d.rectangle([x0, 20, x1, 21], fill=SIL2); d.rectangle([x0, 20, x0 + 1, 95], fill=SIL1)
            for yy in (40, 64, 86): d.line([x0 + 3, yy, x1 - 3, yy], fill=(92, 100, 122, 255))
            lx = 22 + off if n == 0 else 40
            d.rectangle([lx, 52, lx + 7, 61], fill=SIL2); d.rectangle([lx + 3, 55, lx + 4, 59], fill=(30, 30, 44, 255))   # замок
        # иней по арке
        for p in [(4, 12), (10, 4), (54, 5), (60, 13), (2, 40), (61, 60)]: d.point([p, (p[0] + 1, p[1])], fill=IC2)
        frames.append(im)
    return frames

def px(im):
    return [[tuple(im.getpixel((x, y))) for x in range(im.width)] for y in range(im.height)]

def save(name, ims, origin=(0, 0)):
    W, H = ims[0].size
    gm_anim.sprite(ROOT, name, [px(i) for i in ims], origin, (0, 0, W - 1, H - 1), 1, folder=('Sprites', 'folders/Sprites.yy'))
    print(name, f'{W}x{H}', len(ims))

out = {}
out['board'] = board_base();       save('spr_trial2_board_base', [out['board']])
out['tile'] = ice_tile();          save('spr_trial2_ice_tile_base', [out['tile']])
out['pat'] = pattern_master();     save('spr_trial2_pattern_master', [out['pat']])
out['hint'] = hint_frame();        save('spr_trial2_hint_frame', [out['hint']])
k = silver_key();                  save('spr_trial2_silver_key', [k], (8, 8))
save('spr_item_silver_key', [key_icon(k)])
ice = key_ice();                   save('spr_trial2_key_ice', ice)
dr = door();                       save('spr_trial2_door', dr, (32, 96))

if len(sys.argv) > 1:   # превью ×4: собранное поле, табличка, ключ, лёд, дверь
    sheet = new(128 + 112 + 32 * 4 + 64 * 3 + 50, 128, (40, 34, 52, 255))
    b = out['board'].copy()
    for gi in range(9):
        if gi == 4: continue
        cx, cy = 16 + gi % 3 * 32, 16 + gi // 3 * 32
        t = out['tile'].copy(); t.alpha_composite(out['pat'].crop((gi % 3 * 32, gi // 3 * 32, gi % 3 * 32 + 32, gi // 3 * 32 + 32)))
        b.alpha_composite(t, (cx, cy))
    b.alpha_composite(k, (16 + 32 + 8, 16 + 32 + 8))
    sheet.alpha_composite(b, (0, 0))
    h = out['hint'].copy(); h.alpha_composite(out['pat'], (8, 8)); sheet.alpha_composite(h, (138, 8))
    x = 260
    for f in ice: sheet.alpha_composite(f, (x, 40)); x += 34
    x += 6
    for f in dr: sheet.alpha_composite(f, (x, 30)); x += 66
    sheet.resize((sheet.width * 3, sheet.height * 3), Image.NEAREST).save(sys.argv[1])
