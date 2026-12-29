# b84: магазин Майли (rm_joshua_shop) по макету art_incoming/miley (12-29), по схеме b81-b83.
# Помещение 704x576 выше экрана 540 — комната 960x576, помещение по центру по X (128,0); по Y камера сдвигается
# максимум на 36 px. Точки ТЗ (Майли, вход, выход, задняя торговая зона) пересчитаны из локальных координат placement.json.
# Размеры по Макс 32x48: верстаки — уже уменьшенный в b83 spr_iv_bench (x0.75) вместе с вещами на них
# (семена x0.75, кофемолка x0.5, мешок зёрен x0.6); деревца в горшках, мука и корзинка с цветами x0.8.
# Дверь obj_bakery_secret_door в этой комнате — только декорация spr_secret_door (без диалога Сони у прилавка).
# python3 b84_miley_shop.py <project> <art_incoming/miley>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image, ImageDraw

P, A = sys.argv[1], sys.argv[2]
OX, OY = 128, 0
ROOM = f'{P}/rooms/rm_joshua_shop/rm_joshua_shop.yy'
pl = json.load(open(f'{A}/room/placement.json'))
props = pl['props']
img = lambda n: Image.open(f'{A}/props/{n}.png').convert('RGBA')

BS = 0.75
EXTRA = {'spr_ml_grinder': 0.5 / BS, 'spr_ml_beans': 0.6 / BS}      # кофемолка и мешок зёрен — ещё мельче, чем верстак
SCALE = {'spr_ml_apple': 0.8, 'spr_ml_pear': 0.8, 'spr_ml_flour': 0.8, 'spr_ml_flowers': 0.8}
benches = [p for p in props if p['name'] == 'spr_iv_bench']
def on_bench(p):                                         # вещь стоит на верстаке, если её низ на столешнице
    for bn in benches:
        if p is not bn and bn['left'] - 4 <= p['left'] + p['width'] / 2 <= bn['left'] + bn['width'] + 4 and bn['top'] - 4 <= p['top'] + p['height'] <= bn['top'] + bn['height'] * 0.6:
            return bn
    return None
items = []                                               # [name, img, left, top, shadow] — локальные координаты
ON_TOP_B = {}; IDX = {}
for p in props:
    n, im, l, t, sh = p['name'], img(p['name']), p['left'], p['top'], p['shadow']
    bn = p if n == 'spr_iv_bench' else on_bench(p)
    if bn is not None:
        BPX, BPY = bn['left'], bn['top'] + bn['height']
        im = pxscale.scale(im, BS); l = round(BPX + (l - BPX) * BS); t = round(BPY + (t - BPY) * BS); sh = round(sh * BS)
        if n in EXTRA:
            e = EXTRA[n]; w0, h0 = im.width, im.height; im = pxscale.scale(im, e)
            l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height
        ON_TOP_B[len(items)] = props.index(bn)
    elif n in SCALE:
        s_ = SCALE[n]; w0, h0 = im.width, im.height; im = pxscale.scale(im, s_)
        l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height; sh = round(sh * s_)
    items.append([n, im, l, t, sh])
bottom = lambda i: i[3] + i[1].height
get = lambda n, k=0: [i for i in items if i[0] == n][k]

OBJ = {'spr_shelfr': 'obj_shelfr', 'spr_storesh1': 'obj_storesh1', 'spr_storesh2': 'obj_storesh2', 'spr_frozen': 'obj_frozen',
       'spr_fruitbox1': 'obj_fruitbox1', 'spr_fruitbox2': 'obj_fruitbox2', 'spr_window': 'obj_window'}
BAKE = {'spr_ml_sign', 'spr_ml_ivy', 'spr_ml_clock', 'spr_ml_lamp', 'spr_ml_jam'}   # навесы — над стеллажами, не в фоне
EXIST = {'spr_iv_bench', 'spr_iv_bell', 'spr_secret_door'}   # уже есть в проекте — не импортируем заново
ON_TOP = {'spr_iv_bell': 'spr_shelfr', 'spr_ml_cup': 'spr_shelfr'}   # чашка и звонок на стойке — поверх Майли

# ---------- фон ----------
bg = Image.open(f'{A}/room/floor_walls.png').convert('RGBA')
sh_l = Image.new('RGBA', bg.size, (0, 0, 0, 0)); d = ImageDraw.Draw(sh_l)
for n, im, l, t, sh in items:                            # тени — цвет слоя shadows.png автора
    if sh > 0:
        cx, cy = l + im.width / 2, t + im.height - 3
        d.ellipse((cx - sh, cy - 5, cx + sh, cy + 5), fill=(56, 22, 36, 110))
bg.alpha_composite(sh_l)
for n, im, l, t, sh in items:
    if n in BAKE: bg.alpha_composite(im, (l, t))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, ims, origin=(0, 0), speed=1):
    W, H = ims[0].size; bb = [W, H, 0, 0]
    for im in ims:
        b = im.getbbox()
        if b: bb = [min(bb[0], b[0]), min(bb[1], b[1]), max(bb[2], b[2] - 1), max(bb[3], b[3] - 1)]
    if bb[0] > bb[2]: bb = [0, 0, W - 1, H - 1]
    gm_anim.sprite(P, name, [frames_of(i) for i in ims], origin, tuple(bb), speed, ('Sprites', 'folders/Sprites.yy'))

spr('spr_ml_room', [bg])
DECO = []; made = set()
for ii, (n, im, l, t, sh) in enumerate(items):
    if n in OBJ or n in BAKE: continue
    if n not in made and n not in EXIST: spr(n, [im]); made.add(n)   # у одинаковых копий один спрайт
    if n in ON_TOP: base = bottom(get(ON_TOP[n])) + 2
    elif n == 'spr_ml_awning': base = max(bottom(i) for i in items if i[0] in ('spr_storesh1', 'spr_storesh2')) + 1
    elif ii in ON_TOP_B: base = bottom(items[ON_TOP_B[ii]]) + 1         # вещи на верстаке — над ним
    else: base = bottom([n, im, l, t])
    DECO.append([n, l, t, base, 0])

def strip(a):
    s = Image.open(f'{A}/anim/{a["name"]}.png').convert('RGBA')
    return [s.crop((i * a['width'], 0, (i + 1) * a['width'], a['height'])) for i in range(a['count'])]
OVER = {'glass': 'spr_frozen', 'bell': 'spr_shelfr', 'steam': 'spr_shelfr'}
for a in pl['anim']:
    k = a['n']
    if k == 'miley': continue                            # демо разговора: в игре — штатные spr_miley_idle_down / spr_miley_talk
    name = f'spr_ml_{k}_fx'; spr(name, strip(a), speed=a['fps'])   # _fx: звонок-предмет и звонок-анимация — разные спрайты
    for x, y in a['positions']:
        base = bottom(get(OVER[k])) + (3 if k in ('bell', 'steam') else 1) if k in OVER else 600   # пылинки у окон и свет ламп — поверх
        DECO.append([name, x, y, base, 1])

# ---------- контроллер комнаты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y + OY}, {b + OY}, {a}]' for n, x, y, b, a in DECO)
create = f'''// ===== МАГАЗИН МАЙЛИ (CREATE), b84: макет art_incoming/miley, помещение 704x576 по центру по X (128,0) =====
// Фон spr_ml_room, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель магазина — прежние объекты
// (стойка, стеллажи, холодильник, ящики, окна), глубина по основанию; чашка и звонок на стойке — перед Майли.
// Вещи на полу — obj_mz_deco; свет ламп, пар над чашкой, блик холодильника, пылинки у окон, звонок — spr_ml_*_fx.
// Экземпляр — последним в порядке создания.
depth = 150;
with (obj_window) depth = -bbox_bottom;
var _f = ["obj_shelfr", "obj_storesh1", "obj_storesh2", "obj_frozen", "obj_fruitbox1", "obj_fruitbox2"];
for (var k = 0; k < array_length(_f); k++) with (asset_get_index(_f[k])) depth = -bbox_bottom;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }}
}}
'''
draw = '// ===== МАГАЗИН МАЙЛИ (DRAW) =====\ndraw_sprite(spr_ml_room, 0, 128, 0);\n'
if os.path.exists(f'{P}/objects/obj_ml_room'): shutil.rmtree(f'{P}/objects/obj_ml_room')
gm_res.obj(P, 'obj_ml_room', None, None, {(0, 0, 'Create_0.gml'): create, (8, 0, 'Draw_0.gml'): draw}, solid=False)
gm_res.add_to_yyp(P, ['obj_ml_room'])

# ---------- комната ----------
s = open(ROOM).read()
s = re.sub(r'("roomSettings":\{[^}]*?"Height":)768', r'\g<1>576', s); s = re.sub(r'("roomSettings":\{[^}]*?"Width":)1366', r'\g<1>960', s)
def inst_re(obj): return re.compile(r'(\{"\$GMRInstance":"v4","%Name":"(inst_\w+)",[^\n]*?"objectId":\{"name":"' + obj + r'",[^\n]*?"x":)(-?[\d.]+)(,"y":)(-?[\d.]+)(,\},)')
cnt = {}
def origin(sp):
    y = open(f'{P}/sprites/{sp}/{sp}.yy').read()
    return int(re.search(r'"xorigin":(-?\d+)', y).group(1)), int(re.search(r'"yorigin":(-?\d+)', y).group(1))
def move(obj, x, y, k=0):
    global s
    m = list(inst_re(obj).finditer(s))[k]
    s = s[:m.start()] + m.group(1) + f'{float(x)}' + m.group(4) + f'{float(y)}' + m.group(6) + s[m.end():]
EXTRA_WIN = []
for n, im, l, t, sh in items:
    if n not in OBJ: continue
    o = OBJ[n]; k = cnt.get(o, 0); cnt[o] = k + 1
    ox, oy = origin(n)
    if len(list(inst_re(o).finditer(s))) > k: move(o, l + ox + OX, t + oy + OY, k)
    else: EXTRA_WIN.append((o, l + ox + OX, t + oy + OY))   # второе окно — новый экземпляр
npc = pl['npc']; move('obj_joshua_npc', npc[0] + OX, npc[1] + OY)
move('obj_joshua_shop_exit', 285 + OX, 544 + OY)
m = inst_re('obj_bakery_secret_door').search(s)          # дверь тайной комнаты в магазине — декорация
if m:
    did = m.group(2); ln0 = s.rfind('\n', 0, m.start()); ln1 = s.index('\n', m.end())
    s = s[:ln0] + s[ln1:]
    s = re.sub(r'\s*\{"name":"' + did + r'","path":"rooms/rm_joshua_shop/rm_joshua_shop.yy",\},', '', s)
def bx(i, dy0, pad=2):
    n, im, l, t, sh = i; b = im.getbbox(); return (l + b[0] + pad, t + im.height - dy0, l + b[2] - pad, t + im.height)
get_all = lambda n: [i for i in items if i[0] == n]
LW = [(0, 250, 704, 280),                                # задняя торговая зона: за стойку и стеллажи не пройти
      (0, 557, 287, 576), (418, 557, 704, 576)]          # нижняя стена, проём двери 287..418
for n, dy in (('spr_fruitbox1', 16), ('spr_fruitbox2', 16), ('spr_frozen', 16), ('spr_ml_tomatoes', 12), ('spr_ml_baskets', 10),
              ('spr_iv_bench', 12), ('spr_ml_apple', 10), ('spr_ml_pear', 10), ('spr_ml_flour', 12), ('spr_ml_flowers', 10)):
    for it in get_all(n): LW.append(bx(it, dy, 3))
WALLS = [(x0 + OX, y0 + OY, x1 + OX, y1 + OY) for x0, y0, x1, y1 in LW] + [(0, 0, OX + 16, 576), (OX + 686, 0, 960, 576)]
lay_i = s.index('"%Name":"Instances"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
add = ''; ids = []
for o, x, y in EXTRA_WIN:
    iid = 'inst_ML84_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    add += '\n        ' + T.format(i=iid, o=o, sx=1.0, sy=1.0, x=float(x), y=float(y))
for w in WALLS + [None]:
    iid = 'inst_ML84_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    if w is None: add += '\n        ' + T.format(i=iid, o='obj_ml_room', sx=1.0, sy=1.0, x=0.0, y=0.0)
    else:
        x0, y0, x1, y1 = w
        add += '\n        ' + T.format(i=iid, o='obj_wall', sx=f'{(x1 - x0) / 32:.4f}', sy=f'{(y1 - y0) / 32:.4f}', x=float(x0), y=float(y0))
s = s[:ins_i] + add + s[ins_i:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
ce = s.index('\n  ],', co)                               # в конец порядка создания: контроллер видит всю мебель
s = s[:ce] + ''.join(f'\n    {{"name":"{i}","path":"rooms/rm_joshua_shop/rm_joshua_shop.yy",}},' for i in ids) + s[ce:]
for L in ('wall', 'Tiles_1'):
    i = s.index(f'"%Name":"{L}"'); j = s.index('"visible":', i)
    if s[j:j + 14] == '"visible":true': s = s[:j] + '"visible":false' + s[j + 14:]
open(ROOM, 'w').write(s)

# ---------- вход, выход, иконки магазина ----------
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old); open(p, 'w').write(t.replace(old, new))
sp = pl['spawn']
SPX, SPY = sp[0] + OX, sp[1] + OY - 8                   # на 8 px выше точки макета — ноги не касаются зоны выхода
code('objects/obj_joshua_shop_entrance/Create_0.gml', 'rm_joshua_shop, 128, 643);', f'rm_joshua_shop, {SPX}, {SPY});   // b84: магазин по центру')
code('objects/obj_joshua_shop_exit/Create_0.gml', 'door_init(32, 702, 224, 768, "down", rm_village, 938, 331);',
     f'door_init({285 + OX}, {544 + OY}, {420 + OX}, {576 + OY}, "down", rm_village, 938, 331);   // b84: проём внизу по центру')
code('objects/obj_joshua_npc/Create_0.gml', '{ id: "tomato",             spr: -1,  ', '{ id: "tomato",             spr: spr_tomato_icon,')
print('walls', WALLS)
for x in DECO: print(x)
