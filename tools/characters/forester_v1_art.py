#!/usr/bin/env python3
# Временная пиксельная графика лесника и камина (12-28). Рисуется кодом; заменить рисунком автора.
#  forester_frames() -> 4 кадра 32x48 (стоит лицом вниз, дышит/моргает), низ ног на строке 47
#  forester_portrait() -> 200x200 (лицо 50x50, увеличено x4)
#  fireplace_frames() -> 4 кадра 64x112 (каменный очаг с трубой, огонь мерцает)
# Возвращает списки строк пикселей [[(r,g,b,a),...],...] — формат gm_res / gm_anim.
from PIL import Image, ImageDraw

def to_rows(im):
    im = im.convert('RGBA'); w, h = im.size; px = im.load()
    return [[px[x, y] for x in range(w)] for y in range(h)]

OUT = (40, 26, 20, 255)
SKIN = (232, 180, 140, 255); SKIN_D = (196, 140, 104, 255)
BEARD = (196, 192, 184, 255); BEARD_D = (150, 146, 140, 255)
HAT = (110, 74, 42, 255); HAT_D = (80, 52, 30, 255); BAND = (60, 110, 60, 255)
COAT = (66, 112, 66, 255); COAT_D = (44, 80, 46, 255); COAT_L = (94, 142, 86, 255)
BELT = (92, 60, 34, 255); BUCKLE = (220, 190, 90, 255)
PANTS = (96, 78, 56, 255); BOOT = (60, 40, 28, 255)
EYE = (40, 30, 26, 255); NOSE = (210, 150, 116, 255)

def _forester(breath, blink):
    im = Image.new('RGBA', (32, 48), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    b = breath  # 0/1: грудь и голова на 1 px выше
    # сапоги и штаны
    d.rectangle([10, 43, 14, 47], fill=BOOT, outline=OUT); d.rectangle([17, 43, 21, 47], fill=BOOT, outline=OUT)
    d.rectangle([11, 38, 14, 43], fill=PANTS); d.rectangle([17, 38, 20, 43], fill=PANTS)
    # куртка
    d.rectangle([8, 22 - b, 23, 39], fill=COAT, outline=OUT)
    d.line([15, 23 - b, 15, 39], fill=COAT_D); d.line([16, 23 - b, 16, 39], fill=COAT_D)
    d.line([9, 23 - b, 9, 38], fill=COAT_L)
    d.rectangle([9, 32, 22, 33], fill=BELT); d.rectangle([14, 32, 17, 33], fill=BUCKLE)
    d.rectangle([10, 26, 13, 28], fill=COAT_D); d.rectangle([18, 26, 21, 28], fill=COAT_D)   # карманы
    # руки
    d.rectangle([5, 23 - b, 8, 36], fill=COAT, outline=OUT); d.rectangle([23, 23 - b, 26, 36], fill=COAT, outline=OUT)
    d.rectangle([5, 36, 8, 38], fill=SKIN, outline=OUT); d.rectangle([23, 36, 26, 38], fill=SKIN, outline=OUT)
    # голова
    hy = 8 - b
    d.rectangle([10, hy, 21, hy + 12], fill=SKIN, outline=OUT)
    d.rectangle([10, hy + 8, 21, hy + 16], fill=BEARD, outline=OUT)   # борода
    d.line([11, hy + 15, 20, hy + 15], fill=BEARD_D)
    d.rectangle([13, hy + 8, 18, hy + 9], fill=BEARD_D)                # усы
    d.point([15, hy + 7], fill=NOSE); d.point([16, hy + 7], fill=NOSE)
    if blink: d.line([12, hy + 5, 14, hy + 5], fill=EYE); d.line([17, hy + 5, 19, hy + 5], fill=EYE)
    else: d.rectangle([13, hy + 4, 13, hy + 5], fill=EYE); d.rectangle([18, hy + 4, 18, hy + 5], fill=EYE)
    d.line([12, hy + 3, 14, hy + 3], fill=BEARD_D); d.line([17, hy + 3, 19, hy + 3], fill=BEARD_D)   # брови
    # шляпа
    d.rectangle([6, hy - 1, 25, hy + 1], fill=HAT, outline=OUT)
    d.rectangle([10, hy - 6, 21, hy - 1], fill=HAT, outline=OUT)
    d.line([11, hy - 2, 20, hy - 2], fill=BAND)
    d.line([11, hy - 5, 20, hy - 5], fill=HAT_D)
    return im

def forester_frames():
    return [to_rows(_forester(b, k)) for b, k in [(0, 0), (1, 0), (1, 0), (0, 1)]]

def forester_portrait():
    im = Image.new('RGBA', (50, 50), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    d.rectangle([6, 40, 43, 49], fill=COAT, outline=OUT); d.line([24, 41, 24, 49], fill=COAT_D); d.line([25, 41, 25, 49], fill=COAT_D)
    d.ellipse([12, 12, 37, 40], fill=SKIN, outline=OUT)
    d.ellipse([11, 26, 38, 47], fill=BEARD, outline=OUT)
    d.ellipse([17, 26, 32, 31], fill=BEARD_D)
    d.ellipse([22, 22, 27, 28], fill=NOSE, outline=SKIN_D)
    d.rectangle([17, 19, 19, 22], fill=EYE); d.rectangle([30, 19, 32, 22], fill=EYE)
    d.point([18, 19], fill=(255, 255, 255, 255)); d.point([31, 19], fill=(255, 255, 255, 255))
    d.line([15, 16, 20, 15], fill=BEARD_D, width=2); d.line([29, 15, 34, 16], fill=BEARD_D, width=2)
    d.rectangle([3, 10, 46, 14], fill=HAT, outline=OUT)
    d.rectangle([12, 0, 37, 11], fill=HAT, outline=OUT)
    d.rectangle([13, 8, 36, 10], fill=BAND); d.line([13, 3, 36, 3], fill=HAT_D)
    return to_rows(im.resize((200, 200), Image.NEAREST))

STONE = (128, 120, 116, 255); STONE_D = (92, 86, 84, 255); STONE_L = (160, 152, 146, 255)
SOOT = (30, 22, 22, 255); MANTEL = (110, 70, 40, 255); MANTEL_D = (78, 48, 28, 255)
FIRE = [(255, 214, 90, 255), (250, 150, 50, 255), (210, 80, 30, 255)]
LOG = (100, 64, 36, 255)

def _stones(d, x0, y0, x1, y1, seed):
    d.rectangle([x0, y0, x1, y1], fill=STONE, outline=OUT)
    row = 0
    for y in range(y0 + 1, y1, 7):
        off = 0 if row % 2 == 0 else 6
        d.line([x0 + 1, y, x1 - 1, y], fill=STONE_D)
        for x in range(x0 + off + 4, x1, 12):
            d.line([x, y, x, min(y + 6, y1 - 1)], fill=STONE_D)
            d.point([x + 2, y + 2], fill=STONE_L)
        row += 1

def _fireplace(k):
    im = Image.new('RGBA', (64, 112), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    _stones(d, 18, 0, 45, 58, 1)                       # труба
    _stones(d, 2, 52, 61, 111, 2)                      # очаг
    d.rectangle([0, 50, 63, 56], fill=MANTEL, outline=OUT); d.line([1, 55, 62, 55], fill=MANTEL_D)   # полка
    d.rectangle([14, 72, 49, 108], fill=SOOT, outline=OUT)                                          # топка
    d.pieslice([14, 62, 49, 84], 180, 360, fill=SOOT, outline=OUT)
    d.rectangle([15, 73, 48, 80], fill=SOOT)
    d.rectangle([18, 102, 45, 106], fill=LOG, outline=OUT); d.line([22, 100, 40, 105], fill=LOG, width=3)
    # огонь: три языка разной высоты по кадру
    hs = [[14, 20, 12], [18, 15, 16], [12, 21, 14], [17, 17, 11]][k]
    for i, (cx, h) in enumerate(zip([24, 31, 39], hs)):
        for j, col in enumerate(FIRE):
            w = 5 - j * 2 + 2; top = 102 - h + j * 4
            d.polygon([(cx - w, 102), (cx + w, 102), (cx + (1 if (k + i) % 2 else -1), top)], fill=col)
    # пол перед очагом
    d.rectangle([0, 108, 63, 111], fill=STONE_D, outline=OUT)
    return im

def fireplace_frames():
    return [to_rows(_fireplace(k)) for k in range(4)]

if __name__ == '__main__':   # превью
    import sys
    out = sys.argv[1] if len(sys.argv) > 1 else 'forester_preview.png'
    sheet = Image.new('RGBA', (4 * 72 + 4 * 40 + 210, 210), (60, 50, 44, 255))
    for k in range(4):
        sheet.alpha_composite(_fireplace(k), (k * 72, 10))
        sheet.alpha_composite(_forester(*[(0, 0), (1, 0), (1, 0), (0, 1)][k]), (4 * 72 + k * 40, 60))
    p = Image.new('RGBA', (200, 200)); px = p.load(); rows = forester_portrait()
    for y in range(200):
        for x in range(200): px[x, y] = rows[y][x]
    sheet.alpha_composite(p, (4 * 72 + 4 * 40 + 5, 5))
    sheet.resize((sheet.width * 2, sheet.height * 2), Image.NEAREST).save(out)
