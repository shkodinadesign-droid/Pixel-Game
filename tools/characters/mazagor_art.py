#!/usr/bin/env python3
# Хижина Мазагора (b71, 12-28): временная пиксельная графика интерьера, которой нет в наборе автора.
# Всё — отдельные заменяемые спрайты: комната (пол, стены, полки со снадобьями, пучки трав), подсвечник,
# стопки книг, стол с раскрытым травником, рабочий стол со ступкой и колбами, маска колдуна у котла.
# Котёл автора (spr_mf_wizard_cauldron) делится на 2 кадра: 0 — задняя стенка с варевом, 1 — передний край;
# нарисованные в воздухе пузырьки убраны (их рисует obj_mazagor).
import random
from PIL import Image, ImageDraw

OUT = (30, 18, 32, 255)          # контур
WOOD = [(44, 28, 38), (56, 36, 46), (68, 45, 54), (84, 56, 62), (100, 70, 72)]
FLOOR = [(50, 36, 52), (58, 42, 60), (66, 48, 66), (46, 32, 48)]
SEAM = (28, 18, 30)
PURPLE_SH = (36, 24, 52)
GOLD = (255, 214, 110); GOLD_L = (255, 244, 190); GOLD_D = (196, 130, 50)
POT_COLS = [((90, 200, 80), (170, 245, 140), (40, 110, 50)),
            ((230, 160, 50), (255, 220, 130), (140, 80, 30)),
            ((160, 90, 220), (215, 170, 255), (80, 40, 120)),
            ((70, 190, 170), (160, 240, 220), (30, 100, 100))]
HERB = [((80, 130, 60), (120, 170, 80)), ((140, 100, 170), (190, 150, 210)), ((150, 120, 60), (200, 170, 90)), ((90, 150, 90), (140, 200, 120))]


def rows(im):
    im = im.convert('RGBA'); px = im.load()
    return [[px[x, y] for x in range(im.width)] for y in range(im.height)]


def rect(d, x1, y1, x2, y2, c):
    d.rectangle([x1, y1, x2, y2], fill=c)


def bottle(d, x, y, kind, col):
    """бутылочка: x,y — левый низ"""
    c, hi, dk = col
    if kind == 0:      # круглая колба
        d.ellipse([x, y - 9, x + 8, y], fill=OUT); d.ellipse([x + 1, y - 8, x + 7, y - 1], fill=c)
        rect(d, x + 3, y - 13, x + 5, y - 8, OUT); rect(d, x + 3, y - 12, x + 4, y - 9, (120, 110, 130))
        d.point((x + 2, y - 6), fill=hi); d.point((x + 3, y - 6), fill=hi); rect(d, x + 2, y - 3, x + 6, y - 2, dk)
    elif kind == 1:    # высокая бутыль
        rect(d, x, y - 12, x + 6, y, OUT); rect(d, x + 1, y - 11, x + 5, y - 1, c)
        rect(d, x + 2, y - 16, x + 4, y - 12, OUT); rect(d, x + 2, y - 17, x + 4, y - 16, (120, 70, 50))
        rect(d, x + 1, y - 10, x + 1, y - 6, hi); rect(d, x + 1, y - 3, x + 5, y - 1, dk)
    else:              # пузатая баночка с пробкой
        rect(d, x, y - 8, x + 9, y, OUT); rect(d, x + 1, y - 7, x + 8, y - 1, c)
        rect(d, x + 2, y - 11, x + 7, y - 8, OUT); rect(d, x + 3, y - 10, x + 6, y - 9, (150, 100, 60))
        rect(d, x + 2, y - 6, x + 3, y - 5, hi); rect(d, x + 1, y - 2, x + 8, y - 1, dk)


def herb_bundle(d, x, y, col, rnd):
    c, hi = col
    d.line([(x, y - 10), (x, y)], fill=(150, 130, 100))                  # бечёвка
    rect(d, x - 2, y, x + 2, y + 2, (150, 110, 70))                       # перевязка
    for k in range(7):
        dx = rnd.randint(-4, 4); ln = rnd.randint(7, 12)
        d.line([(x, y + 2), (x + dx, y + 2 + ln)], fill=OUT)
    for k in range(9):
        dx = rnd.randint(-3, 3); ln = rnd.randint(5, 11)
        d.line([(x, y + 3), (x + dx, y + 2 + ln)], fill=c if k % 3 else hi)


def room_bg():
    """576x416: верхняя стена (0..96) с полками, боковые стены по 16, пол, нижняя стена с проёмом 272..336"""
    rnd = random.Random(71)
    W, H = 576, 416
    im = Image.new('RGBA', (W, H), (12, 8, 16, 255)); d = ImageDraw.Draw(im)
    # пол — горизонтальные доски по 16
    for y in range(96, 384, 16):
        x = -rnd.randint(0, 60)
        while x < W:
            ln = rnd.randint(56, 120); c = rnd.choice(FLOOR)
            rect(d, x, y, x + ln - 1, y + 15, c)
            rect(d, x, y, x + ln - 1, y, tuple(min(255, v + 10) for v in c))    # светлая кромка
            rect(d, x + ln - 1, y, x + ln - 1, y + 15, SEAM)
            for _ in range(2):                                                   # волокна
                gx = x + rnd.randint(4, max(5, ln - 8)); gy = y + rnd.randint(4, 12)
                rect(d, gx, gy, gx + rnd.randint(4, 10), gy, tuple(max(0, v - 8) for v in c))
            if rnd.random() < 0.25:                                              # сучок
                kx = x + rnd.randint(8, max(9, ln - 10)); d.point((kx, y + 8), fill=SEAM); d.point((kx + 1, y + 8), fill=SEAM)
            x += ln
        rect(d, 0, y + 15, W, y + 15, SEAM)
    # верхняя стена — вертикальные доски
    for x in range(0, W, 16):
        c = WOOD[rnd.randint(1, 3)]
        rect(d, x, 0, x + 15, 95, c); rect(d, x, 0, x, 95, SEAM); rect(d, x + 1, 0, x + 1, 95, tuple(min(255, v + 12) for v in c))
        for _ in range(3):
            gy = rnd.randint(6, 88); rect(d, x + rnd.randint(3, 8), gy, x + rnd.randint(9, 13), gy, tuple(max(0, v - 10) for v in c))
    rect(d, 0, 0, W, 7, WOOD[0]); rect(d, 0, 7, W, 7, SEAM)                   # потолочная балка
    rect(d, 0, 88, W, 95, WOOD[0]); rect(d, 0, 88, W, 88, WOOD[3]); rect(d, 0, 95, W, 95, SEAM)   # плинтус
    # полки со снадобьями (две полосы), под ними пучки трав
    for sx1, sx2 in [(28, 250), (326, 548)]:
        for sy in (34, 64):
            # бутылки на полке
            x = sx1 + 4
            while x < sx2 - 12:
                kind = rnd.randint(0, 2); col = rnd.choice(POT_COLS)
                if rnd.random() < 0.18:   # стопочка книг на полке
                    for b in range(rnd.randint(2, 3)):
                        bc = rnd.choice([(110, 50, 60), (60, 80, 120), (70, 100, 60), (120, 90, 50)])
                        rect(d, x, sy - 4 - b * 4, x + 13, sy - 1 - b * 4, OUT); rect(d, x + 1, sy - 3 - b * 4, x + 12, sy - 2 - b * 4, bc)
                    x += 17; continue
                bottle(d, x, sy - 1, kind, col); x += 10 + rnd.randint(1, 5)
            rect(d, sx1, sy, sx2, sy + 3, WOOD[4]); rect(d, sx1, sy + 3, sx2, sy + 4, OUT)   # доска полки
            for bx in (sx1 + 6, sx2 - 8):                                                     # кронштейны
                rect(d, bx, sy + 4, bx + 2, sy + 9, WOOD[1]); d.point((bx + 1, sy + 9), fill=OUT)
        # пучки трав под нижней полкой
        x = sx1 + 14
        while x < sx2 - 10:
            herb_bundle(d, x, 78, rnd.choice(HERB), rnd); x += rnd.randint(18, 26)
    # боковые стены (тёмные балки), лёгкий фиолетовый отсвет
    for x1 in (0, W - 16):
        rect(d, x1, 0, x1 + 15, H - 1, WOOD[0])
        rect(d, x1 + (15 if x1 == 0 else 0), 0, x1 + (15 if x1 == 0 else 0), H - 1, OUT)
        rect(d, x1 + (13 if x1 == 0 else 2), 0, x1 + (13 if x1 == 0 else 2), H - 1, WOOD[2])
        for y in range(24, H, 48): rect(d, x1 + 4, y, x1 + 11, y + 1, SEAM)
    # нижняя стена с проёмом двери
    rect(d, 0, 384, W, H - 1, WOOD[0]); rect(d, 0, 384, W, 385, WOOD[3]); rect(d, 0, 386, W, 386, OUT)
    rect(d, 272, 384, 335, H - 1, (16, 22, 20))                                  # проём — ночной лес снаружи
    for k in range(10):
        gx = 274 + rnd.randint(0, 58); gy = 392 + rnd.randint(0, 20); d.point((gx, gy), fill=(40, 70, 50))
    rect(d, 270, 384, 271, H - 1, WOOD[4]); rect(d, 336, 384, 337, H - 1, WOOD[4])   # косяки
    rect(d, 272, 380, 335, 384, WOOD[3]); rect(d, 272, 384, 335, 384, OUT)            # порог
    # коврик у двери
    rect(d, 278, 360, 329, 378, (60, 30, 40)); rect(d, 280, 362, 327, 376, (110, 50, 60))
    for k in range(282, 326, 6): rect(d, k, 364, k + 2, 374, (140, 80, 70))
    # тени у стен (фиолетовые) — мрачнее по краям
    sh = Image.new('RGBA', (W, H), (0, 0, 0, 0)); sd = ImageDraw.Draw(sh)
    for i in range(18):
        a = int(110 * (1 - i / 18))
        sd.rectangle([16 + i, 96, 16 + i, 383], fill=PURPLE_SH + (a,))
        sd.rectangle([W - 17 - i, 96, W - 17 - i, 383], fill=PURPLE_SH + (a,))
        sd.rectangle([16, 96 + i, W - 17, 96 + i], fill=PURPLE_SH + (int(a * 0.9),))
    im = Image.alpha_composite(im, sh)
    return rows(im)


def candle_frames():
    """подсвечник на стене 12x24, 3 кадра пламени; origin низ"""
    out = []
    for f in range(3):
        im = Image.new('RGBA', (12, 24), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
        rect(d, 1, 19, 10, 21, OUT); rect(d, 2, 19, 9, 20, (150, 110, 60))      # чашечка
        rect(d, 5, 21, 6, 23, OUT)                                               # крепление
        rect(d, 3, 11, 8, 19, OUT); rect(d, 4, 12, 7, 18, (235, 225, 200)); rect(d, 4, 12, 4, 18, (255, 250, 235))   # свеча
        rect(d, 7, 14, 7, 18, (200, 185, 160)); d.point((4, 13), fill=(215, 200, 170))   # потёк
        fx = [5, 6, 5][f]; top = [4, 3, 5][f]
        rect(d, fx - 1, top + 2, fx + 1, 10, GOLD_D); rect(d, fx, top, fx, 10, GOLD); rect(d, fx, top + 3, fx, 9, GOLD_L)
        d.point((fx - 1 if f == 1 else fx + 1, top + 4), fill=GOLD)
        out.append(rows(im))
    return out


def books_frames():
    """стопки книг 36x44, 3 вида; origin (18,43)"""
    rnd = random.Random(5); out = []
    cols = [(110, 50, 60), (60, 80, 120), (70, 100, 60), (120, 90, 50), (90, 60, 110), (130, 110, 70)]
    for n in (5, 3, 7):
        im = Image.new('RGBA', (36, 44), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
        y = 43
        for k in range(n):
            w = rnd.randint(20, 30); h = rnd.randint(4, 6); x = 18 - w // 2 + rnd.randint(-3, 3)
            x = max(0, min(35 - w, x))
            c = rnd.choice(cols)
            rect(d, x, y - h, x + w, y, OUT); rect(d, x + 1, y - h + 1, x + w - 1, y - 1, c)
            rect(d, x + w - 3, y - h + 1, x + w - 1, y - 1, (225, 215, 190))      # страницы
            rect(d, x + 1, y - h + 1, x + w - 4, y - h + 1, tuple(min(255, v + 30) for v in c))
            if rnd.random() < 0.5: rect(d, x + 4, y - h + 2, x + 5, y - 2, GOLD_D)   # тиснение
            y -= h
            if y < 4: break
        out.append(rows(im))
    return out


def table(kind):
    """стол 72x52, origin (36,51). kind 0 — раскрытый травник с закладкой и свечкой, 1 — ступка, пустые колбы"""
    im = Image.new('RGBA', (72, 52), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    rect(d, 4, 22, 67, 37, OUT); rect(d, 5, 23, 66, 33, WOOD[3]); rect(d, 5, 23, 66, 24, WOOD[4]); rect(d, 5, 34, 66, 36, WOOD[1])   # столешница
    for lx in (8, 60):
        rect(d, lx, 37, lx + 4, 51, OUT); rect(d, lx + 1, 37, lx + 3, 50, WOOD[1])
    if kind == 0:
        # раскрытая книга
        rect(d, 16, 14, 51, 28, OUT); rect(d, 17, 15, 33, 27, (232, 222, 196)); rect(d, 35, 15, 50, 27, (226, 214, 186))
        rect(d, 34, 15, 34, 27, (150, 120, 90))
        for yy in range(17, 26, 2):
            rect(d, 19, yy, 31, yy, (150, 135, 110)); rect(d, 37, yy, 48, yy, (150, 135, 110))
        rect(d, 39, 18, 43, 22, (90, 150, 80)); d.point((41, 17), fill=(60, 110, 50))   # рисунок листка
        rect(d, 33, 26, 35, 33, (170, 40, 50))                                          # закладка
        # маленькая свеча на столе
        rect(d, 56, 12, 60, 23, OUT); rect(d, 57, 13, 59, 22, (235, 225, 200)); rect(d, 58, 8, 58, 12, GOLD); d.point((58, 10), fill=GOLD_L)
        rect(d, 6, 18, 13, 23, OUT); rect(d, 7, 19, 12, 22, (110, 50, 60))              # книжка рядом
    else:
        # ступка с пестиком
        rect(d, 14, 14, 29, 26, OUT); rect(d, 15, 15, 28, 25, (120, 115, 125)); rect(d, 15, 15, 28, 16, (160, 155, 165))
        rect(d, 17, 16, 26, 18, (60, 90, 50))                                           # толчёные травы
        d.line([(24, 15), (31, 6)], fill=OUT, width=3); d.line([(24, 15), (31, 6)], fill=(170, 150, 120))
        # пустые колбы
        for bx in (36, 47, 57):
            d.ellipse([bx, 15, bx + 8, 25], fill=OUT); d.ellipse([bx + 1, 16, bx + 7, 24], fill=(170, 190, 200))
            rect(d, bx + 3, 10, bx + 5, 16, OUT); rect(d, bx + 3, 11, bx + 4, 15, (190, 210, 220))
            d.point((bx + 2, 18), fill=(235, 245, 250))
        rect(d, 6, 26, 11, 30, OUT); rect(d, 7, 27, 10, 29, (90, 150, 80))              # горстка листьев
    return rows(im)


def cauldron_split(path):
    """котёл автора 64x64 -> [задняя стенка с варевом (строки 16..26), передний край (26..63)], без пузырьков в воздухе"""
    im = Image.open(path).convert('RGBA'); px = im.load()
    back = Image.new('RGBA', (64, 64), (0, 0, 0, 0)); front = Image.new('RGBA', (64, 64), (0, 0, 0, 0))
    bp, fp = back.load(), front.load()
    for y in range(64):
        for x in range(64):
            c = px[x, y]
            if c[3] == 0: continue
            if y < 16: continue                     # пузырьки над котлом — убраны
            if y <= 26: bp[x, y] = c
            if y >= 26: fp[x, y] = c
    return [rows(back), rows(front)]


def mask_box(w, h):
    """прозрачный кадр для маски (bbox задаётся вручную)"""
    return [rows(Image.new('RGBA', (w, h), (0, 0, 0, 0)))]


if __name__ == '__main__':
    import sys
    out = sys.argv[1]
    def save(name, fr, sc=2):
        fs = fr if isinstance(fr[0][0], list) else [fr]
        for i, f in enumerate(fs):
            im = Image.new('RGBA', (len(f[0]), len(f)))
            im.putdata([p for r in f for p in r]); im = im.resize((im.width * sc, im.height * sc), Image.NEAREST)
            im.save(f'{out}/{name}_{i}.png')
    save('room', room_bg(), 2); save('candle', candle_frames(), 6); save('books', books_frames(), 4)
    save('table0', table(0), 4); save('table1', table(1), 4)
