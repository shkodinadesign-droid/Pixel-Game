# b83: мясная лавка Ивана (rm_butcher_shop) по макету art_incoming/ivan (12-29), по схеме b81/b82.
# Игра всегда показывает 960x540, камера идёт за Макс: при комнате 1366x768 (как в ТЗ) лавка ездила бы по экрану.
# Поэтому комната 960x540 и помещение 704x512 по центру — смещение (128,14) вместо (331,128); все точки ТЗ
# (Иван, вход, выход, торговый ряд) пересчитаны из локальных координат placement.json.
# Размеры сверены с Макс 32x48 и мебелью лавки: верстак с весами и свёртком x0.75, подсолнухи и растение x0.7.
# python3 b83_ivan_shop.py <project> <art_incoming/ivan>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image, ImageDraw

P, A = sys.argv[1], sys.argv[2]
OX, OY = 128, 14
ROOM = f'{P}/rooms/rm_butcher_shop/rm_butcher_shop.yy'
pl = json.load(open(f'{A}/room/placement.json'))
props = pl['props']
img = lambda n: Image.open(f'{A}/props/{n}.png').convert('RGBA')

BENCH = ['spr_iv_bench', 'spr_iv_scale', 'spr_iv_parcel']; BS = 0.75
bn = next(p for p in props if p['name'] == 'spr_iv_bench'); BPX, BPY = bn['left'], bn['top'] + bn['height']
SCALE = {'spr_iv_flowers': 0.7, 'spr_iv_plant': 0.7}

items = []                                               # [name, img, left, top, shadow] — локальные координаты
for p in props:
    n, im, l, t, sh = p['name'], img(p['name']), p['left'], p['top'], p['shadow']
    if n in BENCH:
        im = pxscale.scale(im, BS); l = round(BPX + (l - BPX) * BS); t = round(BPY + (t - BPY) * BS); sh = round(sh * BS)
    elif n in SCALE:
        s = SCALE[n]; w0, h0 = im.width, im.height; im = pxscale.scale(im, s)
        l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height; sh = round(sh * s)
    items.append([n, im, l, t, sh])
bottom = lambda i: i[3] + i[1].height
get = lambda n, k=0: [i for i in items if i[0] == n][k]

OBJ = {n: 'obj_' + n[4:] for n in (p['name'] for p in props) if n.startswith('spr_butcher_')}
OBJ['spr_window'] = 'obj_window'
BAKE = {'spr_iv_apron', 'spr_iv_sign', 'spr_iv_lamp', 'spr_iv_clock', 'spr_iv_menu'}
ON_TOP = {'spr_iv_scale': 'spr_iv_bench', 'spr_iv_parcel': 'spr_iv_bench',
          'spr_iv_bell': 'spr_butcher_counter', 'spr_iv_cash': 'spr_butcher_counter'}   # касса и звонок — перед Иваном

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

spr('spr_iv_room', [bg])
for n in ('spr_iv_cheese', 'spr_iv_butter'):            # иконки магазина 32x32, origin как у spr_milk_icon (0,0)
    spr(n, [img(n)])
DECO = []; made = set()
for n, im, l, t, sh in items:
    if n in OBJ or n in BAKE: continue
    if n not in made: spr(n, [im]); made.add(n)        # у одинаковых копий (растение, цветы) один спрайт
    base = bottom(get(ON_TOP[n])) + (2 if ON_TOP[n] == 'spr_butcher_counter' else 1) if n in ON_TOP else bottom([n, im, l, t])
    DECO.append([n, l, t, base, 0])

def strip(a):
    s = Image.open(f'{A}/anim/{a["name"]}.png').convert('RGBA')
    return [s.crop((i * a['width'], 0, (i + 1) * a['width'], a['height'])) for i in range(a['count'])]
OVER = {'meat': 'spr_butcher_meat_case', 'milk': 'spr_butcher_dairy_case', 'bell': 'spr_butcher_counter'}
for a in pl['anim']:
    k = a['n']
    if k == 'ivan': continue                             # демо разговора: в игре — штатные spr_ivan_idle_down / spr_ivan_talk
    name = f'spr_iv_{k}_fx'; spr(name, strip(a), speed=a['fps'])   # _fx: звонок-предмет и звонок-анимация — разные спрайты
    for x, y in a['positions']:
        base = bottom(get(OVER[k])) + (3 if k == 'bell' else 1) if k in OVER else 600   # пылинки у окна и свет ламп — поверх
        DECO.append([name, x, y, base, 1])

# ---------- контроллер комнаты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y + OY}, {b + OY}, {a}]' for n, x, y, b, a in DECO)
create = f'''// ===== МЯСНАЯ ЛАВКА ИВАНА (CREATE), b83: макет art_incoming/ivan, помещение 704x512 по центру (128,14) =====
// Фон spr_iv_room, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель лавки — прежние obj_butcher_*,
// глубина по основанию (Макс заходит за верх); касса и звонок на прилавке — перед Иваном. Вещи на полу — obj_mz_deco;
// мясо и молочка за стеклом, звонок, пылинки у окна, свет ламп — анимации из макета (spr_iv_*_fx). Экземпляр — последним в порядке создания.
depth = 150;
with (obj_window) depth = -bbox_bottom;
var _f = ["obj_butcher_banner", "obj_butcher_cheese_table", "obj_butcher_counter", "obj_butcher_cream_barrel", "obj_butcher_dairy_case",
          "obj_butcher_egg_crate", "obj_butcher_meat_case", "obj_butcher_meat_rack", "obj_butcher_milk_can", "obj_butcher_shelf_garlic",
          "obj_butcher_shelf_herbs", "obj_butcher_shelf_lavender", "obj_butcher_shelf_pepper", "obj_butcher_spice_cabinet"];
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
draw = '// ===== МЯСНАЯ ЛАВКА ИВАНА (DRAW) =====\ndraw_sprite(spr_iv_room, 0, 128, 14);\n'
if os.path.exists(f'{P}/objects/obj_iv_room'): shutil.rmtree(f'{P}/objects/obj_iv_room')
gm_res.obj(P, 'obj_iv_room', None, None, {(0, 0, 'Create_0.gml'): create, (8, 0, 'Draw_0.gml'): draw}, solid=False)
gm_res.add_to_yyp(P, ['obj_iv_room'])

# ---------- комната ----------
s = open(ROOM).read()
s = re.sub(r'("roomSettings":\{[^}]*?"Height":)768', r'\g<1>540', s); s = re.sub(r'("roomSettings":\{[^}]*?"Width":)1366', r'\g<1>960', s)
def inst_re(obj): return re.compile(r'(\{"\$GMRInstance":"v4","%Name":"(inst_\w+)",[^\n]*?"objectId":\{"name":"' + obj + r'",[^\n]*?"x":)(-?[\d.]+)(,"y":)(-?[\d.]+)(,\},)')
def move(obj, x, y):
    global s
    m = inst_re(obj).search(s); assert m, obj
    s = s[:m.start()] + m.group(1) + f'{float(x)}' + m.group(4) + f'{float(y)}' + m.group(6) + s[m.end():]
for n, im, l, t, sh in items:
    if n in OBJ: move(OBJ[n], l + OX, t + OY)          # у spr_butcher_* и окна origin (0,0)
npc = pl['npc']; move('obj_ivan_npc', npc[0] + OX, npc[1] + OY)
move('obj_butcher_exit', 285 + OX, 480 + OY)
def bx(i, dy0, pad=2):
    n, im, l, t, sh = i; b = im.getbbox(); return (l + b[0] + pad, t + im.height - dy0, l + b[2] - pad, t + im.height)
LW = [(0, 252, 704, 278),                                # торговый ряд: за прилавок и витрины не пройти
      (0, 493, 287, 512), (418, 493, 704, 512),          # нижняя стена, проём двери 287..418
      bx(get('spr_iv_salami'), 14), bx(get('spr_iv_bench'), 14), bx(get('spr_iv_carrots'), 12),
      bx(get('spr_butcher_cheese_table'), 14), bx(get('spr_butcher_cream_barrel'), 12), bx(get('spr_butcher_egg_crate'), 12)]
WALLS = [(x0 + OX, y0 + OY, x1 + OX, y1 + OY) for x0, y0, x1, y1 in LW] + [(0, 0, OX + 16, 540), (OX + 686, 0, 960, 540)]
lay_i = s.index('"%Name":"Instances"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
add = ''; ids = []
for w in WALLS + [None]:
    iid = 'inst_BU83_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    if w is None: add += '\n        ' + T.format(i=iid, o='obj_iv_room', sx=1.0, sy=1.0, x=0.0, y=0.0)
    else:
        x0, y0, x1, y1 = w
        add += '\n        ' + T.format(i=iid, o='obj_wall', sx=f'{(x1 - x0) / 32:.4f}', sy=f'{(y1 - y0) / 32:.4f}', x=float(x0), y=float(y0))
s = s[:ins_i] + add + s[ins_i:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
ce = s.index('\n  ],', co)                               # в конец порядка создания: контроллер видит всю мебель
s = s[:ce] + ''.join(f'\n    {{"name":"{i}","path":"rooms/rm_butcher_shop/rm_butcher_shop.yy",}},' for i in ids) + s[ce:]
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
code('objects/obj_butcher_entrance/Create_0.gml', 'rm_butcher_shop, 128, 643);', f'rm_butcher_shop, {sp[0] + OX}, {sp[1] + OY});   // b83: лавка по центру')
code('objects/obj_butcher_exit/Create_0.gml', 'door_init(32, 702, 224, 768, "down", rm_village, 1365, 271);',
     f'door_init({285 + OX}, {480 + OY}, {420 + OX}, {512 + OY}, "down", rm_village, 1365, 271);   // b83: проём внизу по центру')
code('objects/obj_ivan_npc/Create_0.gml', '{ id: "cheese",    spr: -1,', '{ id: "cheese",    spr: spr_iv_cheese,')
code('objects/obj_ivan_npc/Create_0.gml', '{ id: "butter",    spr: -1,', '{ id: "butter",    spr: spr_iv_butter,')
print('walls', WALLS)
for x in DECO: print(x)
