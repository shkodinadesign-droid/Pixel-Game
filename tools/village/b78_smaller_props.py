#!/usr/bin/env python3
# Партия 78 (12-29): мебель и декор меньше — по просьбе автора («слишком большие», сравнить с прежними объектами).
#  - Роща: избушка лесника x0.75 (как дома деревни ~230x200), кусты и ягодники x0.75 (как кусты деревни ~45x38),
#    бревно x0.7. Спрайты общие — кусты станут меньше и на тропе леса магии. Дверь, дым и выход сдвинуты по избушке.
#  - Дом лесника x0.75 и дом Джастина x0.75 — вся мебель, лисёнок, огонь, пар; дом Мазагора x0.85 — мебель и кот.
#    Комната, стены и рамка — прежнего размера. Вещь уменьшается от той точки, которой касается стены/пола:
#    у верхней стены — от верха, у боковой — от бока, иначе от середины низа. Что стоит на вещи (лампа, чайник,
#    огонь, кружки) — вместе с ней. Коллизии obj_wall мебели — так же. Фон собирается из floor_walls + props.
#  - Не масштабируются: люди (лесник, Джастин, дедушка с креслом-качалкой), котёл и колдун, слой света.
# Уменьшение пиксель-арта: усреднение + ближайший цвет исходной палитры, альфа по порогу (без размытых краёв).
# Одноразовый. Запуск (GameMaker закрыт; нужны Pillow и numpy): python3 tools/village/b78_smaller_props.py
import os, re, sys, json, glob
import numpy as np
from PIL import Image, ImageDraw
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; AI = f'{ROOT}/art_incoming'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert 'b78' not in rd('objects/obj_frh_room/Create_0.gml'), 'b78 уже применён'
OX, OY = 192, 62

# ---------- уменьшение пиксель-арта ----------
def pxscale(im, s, size=None):
    im = im.convert('RGBA'); a = np.asarray(im).astype(np.float32)
    W, H = size or (max(1, round(im.width * s)), max(1, round(im.height * s)))
    pm = a.copy(); pm[..., :3] *= pm[..., 3:4] / 255
    r = np.asarray(Image.fromarray(pm.round().astype(np.uint8), 'RGBA').resize((W, H), Image.BOX)).astype(np.float32)
    al = r[..., 3]; rgb = np.where(al[..., None] > 0, r[..., :3] * 255 / np.maximum(al[..., None], 1), 0)
    op = a[..., 3] > 127
    res = np.zeros((H, W, 4), np.uint8)
    if ((a[..., 3] > 0) & (a[..., 3] < 255)).sum() > 0.3 * max(1, (a[..., 3] > 0).sum()):   # пар, дым — мягкая альфа
        res[..., :3] = np.clip(rgb, 0, 255); res[..., 3] = np.clip(al, 0, 255)
        return Image.fromarray(res, 'RGBA')
    pal = np.unique(a[op][:, :3].astype(np.int32), axis=0).astype(np.float32) if op.any() else np.zeros((1, 3), np.float32)
    flat = rgb.reshape(-1, 3); out = np.empty_like(flat)
    for i in range(0, len(flat), 2048):
        d = ((flat[i:i + 2048, None, :] - pal[None]) ** 2).sum(-1); out[i:i + 2048] = pal[d.argmin(1)]
    res[..., :3] = out.reshape(H, W, 3); res[..., 3] = np.where(al > 110, 255, 0)
    return Image.fromarray(res, 'RGBA')

def strip_scale(im, n, s):
    w = im.width // n; fr = [pxscale(im.crop((i * w, 0, i * w + w, im.height)), s) for i in range(n)]
    return fr

# ---------- спрайт проекта: заменить кадры на месте, пересчитать размер, начало и маску ----------
def resize_sprite(name, s=None, frames=None):
    d = f'{P}/sprites/{name}'; y = open(f'{d}/{name}.yy', encoding='utf-8').read()
    fids = re.findall(r'"\$GMSpriteFrame":"v1","%Name":"([0-9a-f-]+)"', y)
    W0 = int(re.search(r'"width":(\d+)', y).group(1)); H0 = int(re.search(r'"height":(\d+)', y).group(1))
    if frames is None: frames = [pxscale(Image.open(f'{d}/{f}.png'), s) for f in fids]
    assert len(frames) == len(fids), (name, len(frames), len(fids))
    W, H = frames[0].size; kx, ky = W / W0, H / H0
    for f, im in zip(fids, frames):
        im.save(f'{d}/{f}.png')
        for lp in glob.glob(f'{d}/layers/{f}/*.png'): im.save(lp)
    def g(k): return int(re.search(r'"' + k + r'":(-?\d+)', y).group(1))
    ox, oy = g('xorigin'), g('yorigin')
    nv = {'width': W, 'height': H, 'xorigin': W // 2 if ox == W0 // 2 else round(ox * kx), 'yorigin': H if oy == H0 else round(oy * ky),
          'bbox_left': int(g('bbox_left') * kx), 'bbox_top': int(g('bbox_top') * ky),
          'bbox_right': min(W - 1, round((g('bbox_right') + 1) * kx) - 1), 'bbox_bottom': min(H - 1, round((g('bbox_bottom') + 1) * ky) - 1)}
    for k, v in nv.items():
        y, n = re.subn(r'"' + k + r'":-?\d+', f'"{k}":{v}', y); assert n >= 1, (name, k)
    open(f'{d}/{name}.yy', 'w', encoding='utf-8').write(y)
    return nv

# =================== 1. Роща ===================
RS = {'spr_mf_cabin': 0.75, 'spr_mf_bush': 0.75, 'spr_mf_berries': 0.75, 'spr_mf_log': 0.7}
for n, s in RS.items(): resize_sprite(n, s)
# избушка (814,418), начало — середина низа. Дверь на спрайте x 778..815 -> 787..815; труба (837,216) -> (831,266)
sub1('objects/obj_forester_house_door/Create_0.gml', '// Избушка obj_mf_cabin (814,418; дверь на спрайте x 778..815, низ 418).',
     '// Избушка obj_mf_cabin (814,418; x0.75 с b78 — дверь на спрайте x 787..815, низ 418).')
sub1('objects/obj_forester_house_door/Create_0.gml', 'door_init(774, 404, 820, 448, "up"', 'door_init(783, 404, 819, 448, "up"')
sub1('objects/obj_forester_house_exit/Create_0.gml', 'rm_mystic_forest, 781, 404);', 'rm_mystic_forest, 786, 404);')
R = 'rooms/rm_mystic_forest/rm_mystic_forest.yy'; r = rd(R)
r, k = re.subn(r'("objectId":\{"name":"obj_mf_smoke".*?"x":)837\.0,"y":216\.0', r'\g<1>831.0,"y":266.0', r); assert k == 1
r, k = re.subn(r'("objectId":\{"name":"obj_forester_house_door".*?"x":)774\.0,"y":404\.0', r'\g<1>783.0,"y":404.0', r); assert k == 1
wr(R, r)

# =================== 2. интерьеры ===================
SH_COL = (0x1C, 0x10, 0x20, round(0.57 * 255))

def build(cfg):
    A = f"{AI}/{cfg['src']}"; s = cfg['s']; keep = set(cfg['keep'])
    pj = json.load(open(f'{A}/room/props.json')); props = pj['props'] if isinstance(pj, dict) else pj
    src = {}
    def img(n):
        if n not in src: src[n] = Image.open(f'{A}/props/{n}.png').convert('RGBA')
        return src[n]
    floor_y = cfg['floor']                                   # низ верхней стены (начало пола) в координатах интерьера
    def rect(n, x, y):
        w, h = img(n).size; return (x - w // 2, y - h, x - w // 2 + w, y)
    # вещи на полу (не на стене и не на другой вещи) — их точка опоры
    items = []
    for p in props:
        n, x, y = p['name'], p['x'], p['y']; L, T, R_, B = rect(n, x, y)
        par = None
        for q in items:                                      # стоит на вещи, нарисованной раньше: опора внутри её силуэта, выше её низа
            if q['wall'] or q['name'] in cfg['flat']: continue
            if q['L'] <= x <= q['R'] and q['T'] <= y < q['B'] - 2: par = q
        wall = par is None and B <= floor_y + 6
        if n in keep: piv = (x, y)
        elif par is not None: piv = par['piv']
        elif wall or n in cfg['flat']: piv = (x, y) if wall else ((L + R_) / 2, (T + B) / 2)
        else:
            px = L if L <= 30 else (R_ if R_ >= 546 else x)
            py = T if T <= floor_y + 12 else B
            piv = (px, py)
        sc = 1.0 if n in keep else (par['s'] if par is not None else s)
        it = dict(name=n, x=x, y=y, L=L, T=T, R=R_, B=B, piv=piv, s=sc, wall=wall, par=par, shadow=p.get('shadow'))
        it['nx'] = round(piv[0] + (x - piv[0]) * sc); it['ny'] = round(piv[1] + (y - piv[1]) * sc)
        items.append(it)
    for n, x, y, w, h in cfg.get('extra', []):              # анимация, стоящая на полу сама (лисёнок) — не в фоне
        L, T = x - w // 2, y - h; piv = (x, T if T <= floor_y + 12 else y)
        items.append(dict(name=n, x=x, y=y, L=L, T=T, R=L + w, B=y, piv=piv, s=s, wall=False, par=None, shadow=0,
                          nx=round(x), ny=round(piv[1] + (y - piv[1]) * s), nodraw=True))
    def mp(it, X, Y): return (it['piv'][0] + (X - it['piv'][0]) * it['s'], it['piv'][1] + (Y - it['piv'][1]) * it['s'])
    def owner(X, Y, base=None):                                  # вещь на полу, к которой относится точка / коллизия
        best = None
        for it in items:
            if it['wall'] or it['par'] is not None: continue
            if it['L'] - 2 <= X <= it['R'] + 2 and it['T'] - 2 <= Y <= it['B'] + 2 and (base is None or abs(it['B'] - base) <= 2):
                if best is None or (it['R'] - it['L']) * (it['B'] - it['T']) < (best['R'] - best['L']) * (best['B'] - best['T']): best = it
        return best
    # фон: floor_walls + вещи (уменьшенные) с тенями, в порядке props.json
    small = {}
    def simg(n, sc):
        if (n, sc) not in small: small[(n, sc)] = img(n) if sc == 1 else pxscale(img(n), sc)
        return small[(n, sc)]
    def compose(skip=()):
        bg = Image.open(f'{A}/room/floor_walls.png').convert('RGBA')
        if 'slab' in cfg:                                    # каменная плита под печкой нарисована на полу — ниже, по уменьшенной печке
            x1, y1, x2, y2 = cfg['slab']; w, h = x2 - x1, y2 - y1
            slab = pxscale(bg.crop((x1, y1, x2, y2)), 1, (w, round(h * s)))
            bg.paste(bg.crop((x2, y1, x2 + w, y2)), (x1, y1))    # те же ряды досок справа от плиты
            bg.paste(slab, (x1, y1))
        for it in items:
            if it['name'] in skip or it.get('nodraw'): continue
            im = simg(it['name'], it['s']); w, h = im.size
            rx = it['shadow'] if it['shadow'] is not None else (0 if it['wall'] or it['par'] is not None or it['name'] in cfg['flat'] or it['name'] in cfg['noshadow'] else w * 0.42 / it['s'])
            if rx:
                rx *= it['s']; ry = 6 * it['s']; cx, cy = it['nx'], it['ny'] - 3 * it['s']
                sh = Image.new('RGBA', bg.size, (0, 0, 0, 0)); ImageDraw.Draw(sh).ellipse([cx - rx, cy - ry, cx + rx, cy + ry], fill=SH_COL)
                bg.alpha_composite(sh)
            bg.alpha_composite(im, (it['nx'] - w // 2, it['ny'] - h))
        return bg
    resize_sprite(cfg['bg'], frames=[compose()])
    for n, skip in cfg.get('bg_extra', []): resize_sprite(n, frames=[compose(skip)])
    # спрайты вещей и анимаций проекта
    done = set()
    for it in items:
        n = it['name']
        if n in done or n in keep or it.get('nodraw') or not os.path.isdir(f'{P}/sprites/{n}'): continue
        resize_sprite(n, frames=[simg(n, it['s'])]); done.add(n)
    for n, k in cfg['anims'].items():
        resize_sprite(n, frames=strip_scale(Image.open(f'{A}/anim/{n}_strip8.png').convert('RGBA'), 8, s)) if k == 8 else resize_sprite(n, s)
    # список obj_mz_deco в Create комнаты: (спрайт, x, y, base[, anim]) — координаты комнаты
    C = f"objects/{cfg['obj']}/Create_0.gml"; c = rd(C)
    def fix(m):
        parts = [v.strip() for v in m.group(1).split(',')]; n = parts[0]
        x, y, b = int(parts[1]) - OX, int(parts[2]) - OY, int(parts[3]) - OY
        if n in keep: return m.group(0)
        cand = [i for i in items if i['name'] == n and i['x'] == x and i['y'] == y]
        if cand:                                             # вещь из props.json; глубина — по низу вещи-опоры
            it = cand[0]; ow = it['par'] or it
            nx, ny, nb = it['nx'], it['ny'], ow['ny']
        else:                                                # анимация: огонь и пар — вместе с печкой, лисёнок — сам по себе
            ow = owner(x, b, b)
            assert ow is not None, (cfg['obj'], n, x, y)
            nx, ny = mp(ow, x, y); nb = ow['ny']
        parts[1:4] = [str(round(nx) + OX), str(round(ny) + OY), str(nb + OY)]
        return '[' + ', '.join(parts) + ']'
    c2, k = re.subn(r'\[(spr_\w+, \d+, \d+, \d+(?:, \d)?)\]', fix, c); assert k >= 10, k
    c2 = c2.replace(cfg['head'], cfg['head'] + f"\n// b78: мебель x{s} (рамка и комната прежние); фон собран из floor_walls + props, коллизии по уменьшенным основаниям.", 1)
    wr(C, c2)
    # коллизии мебели obj_wall: стены комнаты (WALLS) не трогаем, остальные — вместе со своей вещью
    R = f"rooms/{cfg['room']}/{cfg['room']}.yy"; r = rd(R)
    walls = {(OX + a, OY + b) for a, b, _, _ in cfg['walls']}
    def fw(m):
        sx, sy, x, y = float(m.group(2)), float(m.group(3)), float(m.group(4)), float(m.group(5))
        if (x, y) in walls: return m.group(0)
        x1, y1, x2, y2 = x - OX, y - OY, x - OX + sx * 32, y - OY + sy * 32
        ow = owner((x1 + x2) / 2, y2, None) or owner((x1 + x2) / 2, (y1 + y2) / 2)
        assert ow is not None, (cfg['room'], x1, y1, x2, y2)
        if ow['name'] in keep: return m.group(0)
        a = mp(ow, x1, y1); b = mp(ow, x2, y2)
        return f'{m.group(1)}"scaleX":{(b[0] - a[0]) / 32!r},"scaleY":{(b[1] - a[1]) / 32!r},"x":{round(a[0] + OX, 1)},"y":{round(a[1] + OY, 1)}'
    r, k = re.subn(r'("objectId":\{"name":"obj_wall","path":"objects/obj_wall/obj_wall.yy",\},.*?)"scaleX":([\d.]+),"scaleY":([\d.]+),"x":([\d.]+),"y":([\d.]+)', fw, r)
    assert k >= len(cfg['walls']) + 8, k
    # люди у ковра — вместе с ковром
    for obj, rug in cfg.get('npc', []):
        ow = [i for i in items if i['name'] == rug][0]
        def fn(m):
            x, y = float(m.group(2)) - OX, float(m.group(3)) - OY; nx, ny = mp(ow, x, y)
            return f'{m.group(1)}"x":{round(nx + OX, 1)},"y":{round(ny + OY, 1)}'
        r, k = re.subn(r'("objectId":\{"name":"' + obj + r'",.*?)"x":([\d.]+),"y":([\d.]+)', fn, r); assert k == 1, obj
    wr(R, r)
    return items

W3 = lambda fy: [(0, 0, 576, fy), (0, fy, 24, 388), (552, fy, 576, 388), (0, 388, 256, 416), (320, 388, 576, 416), (256, 416, 320, 448)]
build(dict(src='ranger_interior', s=0.75, floor=112, bg='spr_frh_room', obj='obj_frh_room', room='rm_forester_house',
           keep=['spr_fr_keeper'], flat=['spr_fr_rug'], noshadow=[], walls=W3(112),
           anims={'spr_fr_fire': 8, 'spr_fr_steam': 8, 'spr_fr_fox_sleep': 8}, extra=[('spr_fr_fox_sleep', 211, 156, 42, 35)], slab=(48, 112, 230, 170),
           head='// ===== ДОМ ЛЕСНИКА — КОМНАТА (CREATE), рисунок автора (b73) =====', npc=[('obj_forester', 'spr_fr_rug')]))
build(dict(src='justin_interior', s=0.75, floor=116, bg='spr_jhh_room', obj='obj_jhh_room', room='rm_justin_house',
           keep=['spr_jh_rocker'], flat=['spr_jh_rug'], noshadow=[], walls=W3(116),
           anims={'spr_jh_fire': 8, 'spr_jh_steam': 8}, slab=(355, 116, 448, 170),
           bg_extra=[('spr_jhh_room_read', ('spr_jh_rocker', 'spr_jh_book'))],
           head='// ===== ДОМ ДЖАСТИНА — КОМНАТА (CREATE), рисунок автора (b74) =====', npc=[('obj_justin_home', 'spr_jh_rug')]))
build(dict(src='mazagor_interior', s=0.85, floor=104, bg='spr_mzh_room', obj='obj_mzh_room', room='rm_mazagor_hut',
           keep=[], flat=['spr_mz_rug'], noshadow=['spr_mz_candle', 'spr_mz_broom'],
           walls=[(0, 0, 576, 104), (0, 104, 24, 386), (552, 104, 576, 386), (0, 386, 256, 416), (320, 386, 576, 416), (256, 416, 320, 448)],
           anims={}, head='// ===== ХИЖИНА МАЗАГОРА — КОМНАТА (CREATE) ====='))
print('b78: мебель и декор уменьшены')
