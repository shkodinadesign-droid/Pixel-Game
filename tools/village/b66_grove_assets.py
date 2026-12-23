# b66 (часть 1): графика «Магический лес / Роща» (Magic_Forest_GameMaker.zip, 12-23) + декор для большой тропы.
#  1) Grove/sprites -> spr_mf_* (origin: середина низа) + obj_mf_*: деревья, дом, бревно, рунный камень — препятствия
#     (obj_village_prop, маска у основания), остальное — без столкновений (obj_village_prop_soft).
#  2) Grove/anim -> spr_mf_chest (сундук этой комнаты, obj_treasure_chest), spr_mf_ripples/spark/star_blue/smoke + объекты
#     (крутятся сами, с разного кадра).
#  3) Grove/tiles -> spr_mf_tiles_<слой> + тайлсеты tls_mf_shade/meadow/path/lake (атлас 16x5 по 32, индекс = 16*вариант + углы).
#  4) Лист декора игрока (Unknown-319.png, 3x4 клетки 512x256, сглаженный, ~x4) -> spr_mp_* + obj_mp_* для rm_magic_path:
#     лианы сверху (рисуются поверх всех), колючки, светящиеся колокольчики, сиреневые грибы, золотые ягоды,
#     указатель, рунный камень, полое бревно.
# Запуск (GameMaker закрыт): python3 tools/village/b66_grove_assets.py <папка Grove> <лист декора.png>
import os, sys, shutil, json, csv
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gm_res, gm_anim
from PIL import Image
from collections import Counter
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'
ART = f'{ROOT}/art_incoming/magic_forest_grove_v1'
if len(sys.argv) > 2:                                  # сохранить исходники в проекте
    if os.path.exists(ART): shutil.rmtree(ART)
    shutil.copytree(sys.argv[1], f'{ART}/Grove'); shutil.copy(sys.argv[2], f'{ART}/magic_path_decor_sheet.png')
G = f'{ART}/Grove'
def grid(im):
    px = im.load(); return [[px[x, y] for x in range(im.size[0])] for y in range(im.size[1])]
FOLDER = ('Village room', 'folders/Sprites/Village room.yy')
made = []
EV_CREATE = (0, 0, 'Create_0.gml')

# ---------- 1. статичные спрайты Рощи ----------
SOLID_TREES = ['oak_a', 'oak_b', 'oak_c', 'fir_a', 'fir_b', 'fir_c', 'bare_a', 'bare_b', 'bare_c']
def trunk_mask(img, half=8, rows=10):
    h, w = len(img), len(img[0])
    cols = [x for x in range(w) if any(img[y][x][3] for y in range(h - 14, h))]
    cx = (min(cols) + max(cols)) // 2 if cols else w // 2
    return (max(0, cx - half), h - rows, min(w - 1, cx + half), h - 1)
MASKS = {'cabin': (16, 150, 282, 223), 'log': (10, 44, 86, 63), 'rune': (18, 70, 62, 95)}
man = {r['name']: r for r in csv.DictReader(open(f'{G}/manifest.csv'))}
for n in sorted(os.listdir(f'{G}/sprites')):
    name = n[:-4]; short = name[len('spr_mf_'):]
    im = Image.open(f'{G}/sprites/{n}').convert('RGBA'); img = grid(im); w, h = im.size
    solid = short in SOLID_TREES or short in MASKS
    bb = MASKS.get(short) or (trunk_mask(img) if short in SOLID_TREES else gm_res.opaque(img))
    if not os.path.exists(f'{P}/sprites/{name}'):
        gm_res.sprite(P, name, img, (w // 2, h), bb, FOLDER); made.append(name)
    o = f'obj_mf_{short}'
    if not os.path.exists(f'{P}/objects/{o}'):
        gm_res.obj(P, o, name, 'obj_village_prop' if solid else 'obj_village_prop_soft', solid=solid); made.append(o)

# ---------- 2. анимации ----------
for n in sorted(os.listdir(f'{G}/anim')):
    if not n.endswith('.png'): continue
    name = n.rsplit('_strip', 1)[0]; short = name[len('spr_mf_'):]
    m = man[name]; fw, fh, cnt, fps = int(m['width']), int(m['height']), int(m['frames']), int(m['fps'])
    im = Image.open(f'{G}/anim/{n}').convert('RGBA')
    frames = [grid(im.crop((i * fw, 0, i * fw + fw, fh))) for i in range(cnt)]
    bs = [gm_res.opaque(f) for f in frames if any(c[3] for r in f for c in r)]
    bb = (min(b[0] for b in bs), min(b[1] for b in bs), max(b[2] for b in bs), max(b[3] for b in bs))
    gm_anim.sprite(P, name, frames, (fw // 2, fh), bb, fps, FOLDER); made.append(name)
    if short == 'chest': continue                       # рисует obj_treasure_chest
    o = f'obj_mf_{short}'
    if not os.path.exists(f'{P}/objects/{o}'):
        code = ('event_inherited();\nimage_index = irandom(image_number - 1);   // для разнообразия — с разного кадра\nimage_speed = 1;\n'
                + ('depth = -(y + 260);   // дым над крышей дома\n' if short == 'smoke' else ''))
        gm_res.obj(P, o, name, 'obj_village_prop_soft', {EV_CREATE: code}, solid=False); made.append(o)

# ---------- 3. тайлсеты ----------
TPL = open(f'{P}/tilesets/tls_forest_v2/tls_forest_v2.yy').read()
for layer in ('shade', 'meadow', 'path', 'lake'):
    spr = f'spr_mf_tiles_{layer}'; tls = f'tls_mf_{layer}'
    im = Image.open(f'{G}/tiles/tls_mf_{layer}.png').convert('RGBA'); assert im.size == (512, 160)
    if not os.path.exists(f'{P}/sprites/{spr}'):
        gm_res.sprite(P, spr, grid(im), (0, 0), (0, 0, 511, 159), FOLDER); made.append(spr)
    if not os.path.exists(f'{P}/tilesets/{tls}'):
        t = TPL.replace('tls_forest_v2', tls).replace('spr_forest_tiles_v2', spr)
        t = t.replace('"out_columns":4', '"out_columns":16').replace('"tile_count":16', '"tile_count":80')
        os.makedirs(f'{P}/tilesets/{tls}'); open(f'{P}/tilesets/{tls}/{tls}.yy', 'w').write(t)
    yp = f'{P}/max_farm_demo.yyp'; s = open(yp).read()
    if f'"{tls}"' not in s:
        i = s.index('  "resources":['); j = s.index('\n  ],', i)
        s = s[:j] + f'\n    {{"id":{{"name":"{tls}","path":"tilesets/{tls}/{tls}.yy",}},}},' + s[j:]; open(yp, 'w').write(s)

# ---------- 4. декор большой тропы (лист игрока) ----------
sheet = Image.open(f'{ART}/magic_path_decor_sheet.png').convert('RGBA'); assert sheet.size == (1536, 1024)
NAMES = [['vines_a', 'vines_b', 'vines_c'], ['thorns_a', 'bramble_berry', 'thorns_b'],
         ['bells', 'mushrooms', 'goldberry'], ['sign', 'runestone', 'hollow_log']]
S = 4
def shrink(cell):
    """Сглаженный ~x4 рисунок -> пиксели: в каждом блоке 4x4 — самый частый цвет непрозрачных точек."""
    a = cell.getchannel('A').point(lambda v: 255 if v > 128 else 0); bb = a.getbbox()
    cell = cell.crop((bb[0] - 2, bb[1] - 2, bb[2] + 2, bb[3] + 2)); px = cell.load(); W, H = cell.size
    out = []
    for by in range(0, H - S + 1, S):
        row = []
        for bx in range(0, W - S + 1, S):
            cs = [px[x, y] for y in range(by, by + S) for x in range(bx, bx + S)]
            op = [c for c in cs if c[3] > 128]
            if len(op) * 2 < len(cs): row.append((0, 0, 0, 0)); continue
            q = Counter((c[0] // 6, c[1] // 6, c[2] // 6) for c in op).most_common(1)[0][0]
            m = [c for c in op if (c[0] // 6, c[1] // 6, c[2] // 6) == q]
            row.append(tuple(sum(c[i] for c in m) // len(m) for i in range(3)) + (255,))
        out.append(row)
    b = gm_res.opaque(out)
    return [r[b[0]:b[2] + 1] for r in out[b[1]:b[3] + 1]]
MP_SOLID = {'sign': 7, 'runestone': 12, 'hollow_log': 24}     # полуширина маски у основания
GLOW = {'bells': (120, 240, 210), 'runestone': (110, 230, 190), 'mushrooms': (190, 140, 255)}
for r, row in enumerate(NAMES):
    for c, short in enumerate(row):
        img = shrink(sheet.crop((c * 512, r * 256, c * 512 + 512, r * 256 + 256)))
        h, w = len(img), len(img[0]); name = f'spr_mp_{short}'
        if short in MP_SOLID: bb = (max(0, w // 2 - MP_SOLID[short]), h - 9, min(w - 1, w // 2 + MP_SOLID[short]), h - 1)
        else: bb = gm_res.opaque(img)
        if not os.path.exists(f'{P}/sprites/{name}'):
            gm_res.sprite(P, name, img, (w // 2, h - 1), bb, FOLDER); made.append(name)
        o = f'obj_mp_{short}'
        if os.path.exists(f'{P}/objects/{o}'): continue
        ev = {}
        if short.startswith('vines'):
            ev[EV_CREATE] = 'event_inherited();\ndepth = -20000;   // ветви над тропой — Макс проходит под ними\n'
        if short in GLOW:
            col = GLOW[short]
            ev[(8, 0, 'Draw_0.gml')] = (
                '// мягкое свечение (лист игрока), пульсирует\n'
                f'var _a = 0.16 + 0.06 * sin(current_time / 600 + x);\n'
                'gpu_set_blendmode(bm_add); draw_set_alpha(_a);\n'
                f'draw_set_color(make_color_rgb({col[0]}, {col[1]}, {col[2]}));\n'
                'draw_circle(x, y - sprite_height * 0.55, sprite_width * 0.6, false);\n'
                'draw_set_alpha(1); gpu_set_blendmode(bm_normal); draw_set_color(c_white);\n'
                'draw_self();\n')
        solid = short in MP_SOLID
        gm_res.obj(P, o, name, 'obj_village_prop' if solid else 'obj_village_prop_soft', ev or None, solid=solid); made.append(o)
        print(f'{name}: {w}x{h}')
gm_res.add_to_yyp(P, made)
print('добавлено:', len(made))
