# b80: пиксель-арт для ТЗ «рюкзак, ёжик и грибница» (12-29).
# Рюкзак лесника (иконка, накладки на Макс по 4 направлениям, на земле), грибница (3 стадии), иконка светящегося гриба.
# Палитра ёжика — из spr_hedgehog; накладки выровнены по кадрам Макс 32x48 (origin 0,0).
# python3 b80_hedgehog_art.py <project> [preview.png]
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, random
RND = random.Random(80)

P = sys.argv[1]
T = (0, 0, 0, 0)
O  = (44, 34, 24, 255)      # контур
C  = (112, 128, 74, 255)    # холст рюкзака
CS = (84, 98, 56, 255)
CH = (146, 162, 98, 255)
L  = (110, 80, 50, 255)     # кожаный клапан
LS = (80, 58, 36, 255)
LH = (146, 108, 68, 255)
B  = (226, 196, 96, 255)    # пряжка
K  = (72, 52, 34, 255)      # лямки
IN = (40, 30, 22, 255)      # тёмное нутро открытого рюкзака
HS = (149, 93, 53, 255)     # ёжик: иглы
HD = (98, 68, 29, 255)
HE = (63, 49, 11, 255)
HY = (251, 215, 166, 255)   # мордочка
HYS = (202, 165, 119, 255)
HN = (36, 26, 16, 255)


def canvas(w, h):
    return [[T] * w for _ in range(h)]


def put(c, x, y, col):
    if 0 <= y < len(c) and 0 <= x < len(c[0]):
        c[y][x] = col


def rect(c, x0, y0, x1, y1, col):
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            put(c, x, y, col)


def outline(c, col=O):
    h, w = len(c), len(c[0]); add = []
    for y in range(h):
        for x in range(w):
            if c[y][x][3]:
                continue
            for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                xx, yy = x + dx, y + dy
                if 0 <= xx < w and 0 <= yy < h and c[yy][xx][3] == 255 and c[yy][xx] != col:
                    add.append((x, y)); break
    for x, y in add:
        c[y][x] = col


def bag_body(c, x0, y0, w, h, flap_h, pocket=True, buckle=True):
    """Рюкзак спереди/сзади: холст, клапан сверху, карман."""
    rect(c, x0, y0, x0 + w - 1, y0 + h - 1, C)
    for y in range(y0, y0 + h):
        put(c, x0, y, CH); put(c, x0 + w - 1, y, CS)
    rect(c, x0, y0 + h - 1, x0 + w - 1, y0 + h - 1, CS)
    rect(c, x0, y0, x0 + w - 1, y0 + flap_h - 1, L)
    rect(c, x0, y0, x0 + w - 1, y0, LH)
    rect(c, x0 + 1, y0 + flap_h - 1, x0 + w - 2, y0 + flap_h - 1, LS)
    put(c, x0, y0, T); put(c, x0 + w - 1, y0, T)       # скруглённые углы
    if buckle:
        cx = x0 + w // 2 - 1
        rect(c, cx, y0 + flap_h - 1, cx + 1, y0 + flap_h, B)
    if pocket and h - flap_h >= 6:
        py = y0 + flap_h + 2
        rect(c, x0 + 2, py, x0 + w - 3, y0 + h - 3, CS)
        rect(c, x0 + 2, py, x0 + w - 3, py, O)


def hh_head(c, x, y, face_right=True, blink=False):
    """Голова ёжика 8x6, выглядывает: иглы дугой и мордочка сбоку. (x,y) — левый верх."""
    sp = ["..*.*...",
          ".******.",
          "********",
          "********",
          "*******.",
          "........"]
    for j, row in enumerate(sp):
        for i, ch in enumerate(row):
            if ch == '*':
                put(c, x + i, y + j, HD if (i + j) % 3 == 0 else HS)
    fx = x + 5 if face_right else x - 1          # мордочка
    for j in range(2, 5):
        for i in range(4):
            put(c, fx + i, y + j, HY if j < 4 else HYS)
    nx = fx + 3 if face_right else fx
    put(c, nx + (1 if face_right else -1), y + 3, HN)        # носик
    ex = fx + 1 if face_right else fx + 2
    put(c, ex, y + 2, HYS if blink else HN)                   # глазик / моргнул


def bag_side(c, x0, y0, w, h, flip):
    """Рюкзак сбоку: узкий, клапан сверху, лямка не видна."""
    rect(c, x0, y0, x0 + w - 1, y0 + h - 1, C)
    for y in range(y0, y0 + h):
        put(c, x0 + (w - 1 if flip else 0), y, CS)
    rect(c, x0, y0, x0 + w - 1, y0 + 3, L)
    rect(c, x0, y0, x0 + w - 1, y0, LH)
    put(c, x0 + (0 if flip else w - 1), y0, T)
    rect(c, x0 + (0 if flip else w - 2), y0 + 6, x0 + (1 if flip else w - 1), y0 + h - 3, CS)   # боковой карман


def overlays():
    """Рюкзак на Макс 32x48, кадр = направление [вниз, вверх, влево, вправо].
    Вниз/вверх рисуется ПОВЕРХ Макс, влево/вправо — ПОД ней (за спиной)."""
    fr = []
    for d in ("down", "up", "left", "right"):
        c = canvas(32, 48)
        if d == "down":                                  # спереди видны только лямки на плечах
            for sx in (9, 21):
                rect(c, sx, 23, sx + 1, 30, K)
                put(c, sx, 23, LS)
        elif d == "up":
            bag_body(c, 10, 22, 12, 14, 5)
        else:
            bag_side(c, 17 if d == "left" else 9, 22, 7, 14, flip=(d == "right"))
        outline(c)
        fr.append(c)
    return fr


def heads():
    """Мордочка ёжика из рюкзака (всегда поверх Макс): кадр = направление*2 + (1 — моргнул)."""
    fr = []
    pos = {"down": (24, 17, False), "up": (11, 17, True), "left": (21, 17, True), "right": (3, 17, False)}
    for d in ("down", "up", "left", "right"):
        for blink in (False, True):
            c = canvas(32, 48)
            x, y, fr_r = pos[d]
            hh_head(c, x, y, face_right=fr_r, blink=blink)
            outline(c)
            fr.append(c)
    return fr


def icon():
    c = canvas(32, 32)
    rect(c, 13, 3, 18, 3, K); put(c, 12, 4, K); put(c, 19, 4, K); put(c, 12, 5, K); put(c, 19, 5, K)   # ручка
    bag_body(c, 7, 6, 18, 22, 8)
    for sx in (9, 22):                                   # шов лямок по бокам
        rect(c, sx, 14, sx, 26, CS)
    rect(c, 10, 20, 21, 20, CH)
    outline(c)
    return c


def ground():
    """Рюкзак на земле 22x20, origin (11,19): закрыт / открыт / открыт и выглядывает ёжик."""
    fr = []
    for mode in ("closed", "open", "hh"):
        c = canvas(22, 20)
        if mode == "closed":
            bag_body(c, 4, 6, 14, 13, 6)
        else:
            bag_body(c, 4, 8, 14, 11, 0, buckle=False)
            rect(c, 5, 8, 16, 10, IN)                     # горловина
            rect(c, 5, 4, 16, 7, L); rect(c, 5, 4, 16, 4, LH); rect(c, 5, 7, 16, 7, LS)   # клапан откинут назад
            rect(c, 10, 5, 11, 5, B)
            if mode == "hh":
                hh_head(c, 7, 4, face_right=True)
        outline(c)
        fr.append(c)
    return fr


MC = (90, 220, 200, 255); MCS = (52, 160, 150, 255); MCH = (190, 255, 240, 255)
MSP = (240, 255, 250, 255); MST = (236, 226, 200, 255); MSTS = (196, 182, 150, 255); MO = (28, 52, 56, 255)
GL = (140, 255, 230, 110)


CAP_BIG = ["....HHCCCC....",
           "..HHCCCCSCCC..",
           ".HCCSCCCCCCCD.",
           "HCCCCCCCCSCCCD",
           "HCSCCCCCCCCCCD",
           "DDDDDDDDDDDDDD"]
STEM_BIG = ["....TTTs....", "....TTTs....", "....TTTs....", "...TTTTss..."]
CAP_SM = ["..HCCC..", ".HCSCCD.", "HCCCCSCD", "DDDDDDDD"]
STEM_SM = ["..TTs...", "..TTs...", ".TTTss.."]
MP = {'H': MCH, 'C': MC, 'S': MSP, 'D': MCS, 'T': MST, 's': MSTS}


def mushroom(c, cx, by, big=True):
    """Светящийся гриб по пиксельной карте; cx — центр, by — низ ножки."""
    cap, stem = (CAP_BIG, STEM_BIG) if big else (CAP_SM, STEM_SM)
    w = len(cap[0]); x0 = cx - w // 2; ys = by - len(stem) + 1
    sw = len(stem[0]); sx = cx - sw // 2
    for j, row in enumerate(stem):
        for i, ch in enumerate(row):
            if ch != '.': put(c, sx + i, ys + j, MP[ch])
    for j, row in enumerate(cap):
        for i, ch in enumerate(row):
            if ch != '.': put(c, x0 + i, ys - len(cap) + j, MP[ch])


def glow_icon():
    c = canvas(32, 32)
    mushroom(c, 16, 27, True)
    outline(c, MO)
    for (x, y) in ((6, 9), (25, 7), (5, 21), (26, 20), (15, 4), (9, 28), (23, 28)):
        put(c, x, y, GL)
    return c


SO = (66, 46, 34, 255); SL = (92, 66, 46, 255); SH = (118, 88, 60, 255)
TW = (230, 228, 210, 255); ST = (128, 128, 120, 255)


def bed():
    """Грибница 40x24, origin (20,18): 0 пусто / 1 растёт (бугорок и мицелий) / 2 готов светящийся гриб."""
    fr = []; RND.seed(80)
    for stage in range(3):
        c = canvas(40, 24)
        for y in range(10, 22):                           # овал рыхлой земли
            for x in range(3, 37):
                if ((x - 20) / 17.0) ** 2 + ((y - 16) / 6.0) ** 2 <= 1:
                    put(c, x, y, SO if RND.random() < 0.16 else SL)
        for x in range(5, 35):                            # светлая кромка
            for y in range(10, 22):
                if c[y][x] != T and (y == 0 or c[y - 1][x] == T):
                    put(c, x, y, SH); break
        for (x, y) in ((4, 15), (36, 16), (9, 20), (31, 20), (20, 22)):   # камушки по краю
            put(c, x, y, ST)
        if stage >= 1:
            for (x0, y0, x1) in ((11, 16, 16), (24, 17, 29), (15, 19, 19), (21, 14, 25)):   # нити мицелия
                for x in range(x0, x1 + 1):
                    put(c, x, y0 + (1 if (x - x0) % 3 == 1 else 0), TW)
            if stage == 1:
                rect(c, 17, 13, 23, 16, SH); rect(c, 18, 12, 22, 12, SH); rect(c, 18, 16, 22, 16, SO)   # бугорок
                put(c, 19, 12, TW)
        if stage == 2:
            mushroom(c, 20, 17, True)
        outline(c, O)
        if stage == 2:
            put(c, 12, 9, GL); put(c, 28, 8, GL); put(c, 9, 13, GL); put(c, 31, 13, GL)
        fr.append(c)
    return fr


def save(name, frames, origin, folder=('objects_ui', 'folders/Sprites.yy')):
    W, H = len(frames[0][0]), len(frames[0])
    xs = [x for f in frames for y in range(H) for x in range(W) if f[y][x][3]]
    ys = [y for f in frames for y in range(H) for x in range(W) if f[y][x][3]]
    gm_anim.sprite(P, name, frames, origin, (min(xs), min(ys), max(xs), max(ys)), 1, ('Sprites', 'folders/Sprites.yy'))


def crouch():
    """spr_max_crouch: кадры 0-1 spr_max_pickup (тянется / присела) без веточки в руке — спрайт Макс не меняем."""
    from PIL import Image
    import re as _re
    y = open(f'{P}/sprites/spr_max_pickup/spr_max_pickup.yy').read()
    ids = _re.findall(r'"\$GMSpriteFrame":"[^"]*","%Name":"([^"]+)"', y)
    fr = []
    for k in (0, 1):
        im = Image.open(f'{P}/sprites/spr_max_pickup/{ids[k]}.png').convert('RGBA')
        c = [[im.getpixel((x, yy)) for x in range(64)] for yy in range(64)]
        if k == 0:
            rect(c, 39, 50, 48, 55, T)                     # веточка лежит на земле
        else:
            ol = c[51][44]
            for yy in range(50, 55):
                for x in range(45, 52): c[yy][x] = T
                r, g, b, a = c[yy][44]
                if a and (g > r + 15 or b > r + 30): c[yy][44] = ol
        fr.append(c)
    return fr


if __name__ == '__main__':
    ART = {
        'spr_max_crouch': (crouch(), (16, 8)),
        'spr_backpack_icon': ([icon()], (16, 16)),
        'spr_max_backpack': (overlays(), (0, 0)),
        'spr_max_backpack_hh': (heads(), (0, 0)),
        'spr_backpack_ground': (ground(), (11, 19)),
        'spr_mycelium_bed': (bed(), (20, 18)),
        'spr_glow_mushroom_icon': ([glow_icon()], (16, 16)),
    }
    if len(sys.argv) > 2:                                 # только превью
        from PIL import Image
        rows = list(ART.items()); sc = 6
        W = max(sum(len(f[0]) + 4 for f in fr) for _, (fr, _) in rows); H = sum(len(fr[0]) + 4 for _, (fr, _) in rows)
        im = Image.new('RGBA', (W, H), (96, 140, 84, 255)); y = 0
        for _, (fr, _) in rows:
            x = 0
            for f in fr:
                t = Image.new('RGBA', (len(f[0]), len(f)))
                t.putdata([p for r in f for p in r]); im.alpha_composite(t, (x, y)); x += len(f[0]) + 4
            y += len(fr[0]) + 4
        im.resize((W * sc, H * sc), Image.NEAREST).save(sys.argv[2])
    else:
        for n, (fr, org) in ART.items():
            save(n, fr, org)
            print('ok', n, len(fr))
