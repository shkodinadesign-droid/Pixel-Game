# b82: тайная комната бабушки Сони в пекарне (rm_secret_room) по макету art_incoming/sonya (12-29), по схеме b81.
# Комната по центру экрана: всё +176 по x (видимая часть 608x540). События, взаимодействия и возврат в пекарню прежние.
# Размеры сверены с Макс 32x48 и старой мебелью spr_secret_*: письменный стол с глобусом, гербарием и чернильницей x0.65,
# камин и огонь x0.8, купол с грибами x0.75. Подушка — к новому центру стола.
# Фон spr_sny_room: пол, стены, лунный ковёр, настенный декор, тени. Вещи на полу — obj_mz_deco (глубина по низу).
# python3 b82_sonya_room.py <project> <art_incoming/sonya>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image, ImageDraw

P, A = sys.argv[1], sys.argv[2]
OX = 176
ROOM = f'{P}/rooms/rm_secret_room/rm_secret_room.yy'
pl = json.load(open(f'{A}/room/placement.json'))
props = pl['props']
img = lambda n: Image.open(f'{A}/props/{n}.png').convert('RGBA')

DESK = ['spr_sny_desk', 'spr_sny_globe', 'spr_sny_herbarium', 'spr_sny_ink']; DESK_S = 0.65
dk = next(p for p in props if p['name'] == 'spr_sny_desk'); DPX, DPY = dk['left'], dk['top'] + dk['height']
hr = next(p for p in props if p['name'] == 'spr_sny_hearth'); HPX, HPY = hr['left'] + hr['width'] / 2, hr['top'] + hr['height']; HS = 0.8
SCALE = {'spr_sny_dome': 0.75}

items = []                                               # [name, img, left, top, shadow]
for p in props:
    n, im, l, t, sh = p['name'], img(p['name']), p['left'], p['top'], p['shadow']
    if n in DESK:
        im = pxscale.scale(im, DESK_S); l = round(DPX + (l - DPX) * DESK_S); t = round(DPY + (t - DPY) * DESK_S); sh = round(sh * DESK_S)
    elif n == 'spr_sny_hearth':
        im = pxscale.scale(im, HS); l = round(HPX - im.width / 2); t = HPY - im.height; sh = round(sh * HS)
    elif n in SCALE:
        s = SCALE[n]; w0, h0 = im.width, im.height; im = pxscale.scale(im, s)
        l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height; sh = round(sh * s)
    items.append([n, im, l, t, sh])
desk = next(i for i in items if i[0] == 'spr_sny_desk')
cu = next(i for i in items if i[0] == 'spr_sny_cushion')
bk = next(i for i in items if i[0] == 'spr_mz_books')
cu[2] = max(round(desk[2] + desk[1].width / 2 - cu[1].width / 2), bk[2] + bk[1].width + 2)   # подушка — у середины уменьшенного стола, не на книгах
bottom = lambda i: i[3] + i[1].height
get = lambda n, k=0: [i for i in items if i[0] == n][k]

OBJ = {'spr_secret_window': 'obj_secret_window', 'spr_secret_bookshelf': 'obj_secret_bookshelf', 'spr_secret_plant_table': 'obj_secret_plant_table',
       'spr_secret_potion_table': 'obj_secret_potion_table', 'spr_secret_wardrobe': 'obj_secret_wardrobe', 'spr_secret_rug': 'obj_secret_rug',
       'spr_secret_chair_l': 'obj_secret_chair_l', 'spr_secret_chair_r': 'obj_secret_chair_r', 'spr_secret_round_table': 'obj_secret_notebook',
       'spr_secret_rocking_chair': 'obj_secret_rocking_chair'}
BAKE = {'spr_sny_moon_rug', 'spr_sny_sketches', 'spr_sny_banner', 'spr_sny_mobile', 'spr_mz_rack', 'spr_sny_candle'}
SKIP = {'spr_sny_notebook'}                              # тетрадь рисует obj_secret_notebook
ON_TOP = {'spr_sny_globe': 'spr_sny_desk', 'spr_sny_herbarium': 'spr_sny_desk', 'spr_sny_ink': 'spr_sny_desk'}

# ---------- фон ----------
bg = Image.open(f'{A}/room/floor_walls.png').convert('RGBA')
bg.alpha_composite(get('spr_sny_moon_rug')[1], (get('spr_sny_moon_rug')[2], get('spr_sny_moon_rug')[3]))
sh_l = Image.new('RGBA', bg.size, (0, 0, 0, 0)); d = ImageDraw.Draw(sh_l)
for n, im, l, t, sh in items:                            # тени: тот же цвет, что в shadows.png автора
    if sh > 0:
        cx, cy = l + im.width / 2, t + im.height - 3
        d.ellipse((cx - sh, cy - 5, cx + sh, cy + 5), fill=(42, 20, 39, 120))
bg.alpha_composite(sh_l)
for n, im, l, t, sh in items:
    if n in BAKE and n != 'spr_sny_moon_rug': bg.alpha_composite(im, (l, t))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, ims, origin=(0, 0), speed=1):
    W, H = ims[0].size; bb = [W, H, 0, 0]
    for im in ims:
        b = im.getbbox()
        if b: bb = [min(bb[0], b[0]), min(bb[1], b[1]), max(bb[2], b[2] - 1), max(bb[3], b[3] - 1)]
    if bb[0] > bb[2]: bb = [0, 0, W - 1, H - 1]
    gm_anim.sprite(P, name, [frames_of(i) for i in ims], origin, tuple(bb), speed, ('Sprites', 'folders/Sprites.yy'))

spr('spr_sny_room', [bg])
spr('spr_sny_notebook', [img('spr_sny_notebook')])
DECO = []                                                # [sprite, x, y, depth_base, anim]
made = set()
for n, im, l, t, sh in items:
    if n in OBJ or n in BAKE or n in SKIP: continue
    ox = oy = 0
    if n.startswith('spr_sny_'):
        if n not in made: spr(n, [im]); made.add(n)
    else:
        y_ = open(f'{P}/sprites/{n}/{n}.yy').read()
        ox = int(re.search(r'"xorigin":(-?\d+)', y_).group(1)); oy = int(re.search(r'"yorigin":(-?\d+)', y_).group(1))
    base = bottom(get(ON_TOP[n])) + 1 if n in ON_TOP else bottom([n, im, l, t])
    DECO.append([n, l + ox, t + oy, base, 0])

def strip(a):
    s = Image.open(f'{A}/anim/{a["name"]}.png').convert('RGBA')
    return [s.crop((i * a['width'], 0, (i + 1) * a['width'], a['height'])) for i in range(a['count'])]
AN = {a['n']: a for a in pl['anim']}
OVER = {'fire': ('spr_sny_hearth', 1), 'potion': ('spr_secret_potion_table', 1), 'tea_steam': ('spr_sny_tea', 1)}
for k, a in AN.items():
    if k == 'unread':                                    # свечение непрочитанной тетради рисует obj_secret_notebook
        spr('spr_sny_unread', strip(a), speed=a['fps']); continue
    fr = strip(a); pos = a['positions']
    if k == 'fire':                                      # огонь — вместе с уменьшенным камином
        fr = [pxscale.scale(f, HS) for f in fr]
        pos = [[round(HPX + (x - HPX) * HS), round(HPY + (y - HPY) * HS)] for x, y in pos]
    name = f'spr_sny_{k}'; spr(name, fr, speed=a['fps'])
    for x, y in pos:
        if k == 'glint' and abs(x - 395) < 3 and abs(y - 452) < 3:   # искорка купола — к уменьшенному куполу
            dm = get('spr_sny_dome'); x = round(dm[2] + dm[1].width / 2 - a['width'] / 2); y = dm[3] - 2
        if k in OVER: base = bottom(get(OVER[k][0])) + OVER[k][1]
        elif k == 'glint': base = 600                   # искорки — поверх своих предметов
        elif k == 'candle_glow': base = 200 if y < 100 else bottom(get('spr_secret_plant_table')) + 1
        else: base = 600                                 # пылинки в лучах — поверх всего
        DECO.append([name, x, y, base, 1])

# ---------- контроллер комнаты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y}, {b}, {a}]' for n, x, y, b, a in DECO)
create = f'''// ===== ТАЙНАЯ КОМНАТА СОНИ (CREATE), b82: макет art_incoming/sonya, комната по центру (+176) =====
// Фон spr_sny_room в (176,0) 608x540, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель с логикой
// (тетрадь на столе, котёл, растения, книжный шкаф, кресло...) — прежние объекты. Вещи на полу — obj_mz_deco
// с глубиной по низу; огонь, пузырьки, пар, свечи, искорки и пылинки — анимации из макета.
depth = 150;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }}
}}
'''
draw = '// ===== ТАЙНАЯ КОМНАТА СОНИ (DRAW) =====\ndraw_sprite(spr_sny_room, 0, 176, 0);\n'
if os.path.exists(f'{P}/objects/obj_sny_room'): shutil.rmtree(f'{P}/objects/obj_sny_room')
gm_res.obj(P, 'obj_sny_room', None, None, {(0, 0, 'Create_0.gml'): create, (8, 0, 'Draw_0.gml'): draw}, solid=False)
gm_res.add_to_yyp(P, ['obj_sny_room'])

# ---------- тетрадь: спрайт вместо прямоугольников ----------
nb = f'{P}/objects/obj_secret_notebook/Draw_0.gml'
open(nb, 'w').write('''// ===== СТОЛ С ЗЕЛЁНОЙ ТЕТРАДЬЮ (DRAW) =====
draw_self();
// зелёная тетрадь на столешнице (b82, макет art_incoming/sonya); после прочтения остаётся на столе
draw_sprite(spr_sny_notebook, 0, x - 9, y - 36);
// мягкое свечение, пока тетрадь не прочитана (6 кадров/с)
if (!global.secret_room_opened) draw_sprite(spr_sny_unread, (current_time div 167) mod sprite_get_number(spr_sny_unread), x - 28, y - 55);
if (near_player && !global.control_locked) draw_hint("[E] Зелёная тетрадь", x, y - 40, true);
''')

# ---------- комната: +176 всем экземплярам, новые стены, контроллер, плитки скрыты ----------
s = open(ROOM).read()
def shift(m): return m.group(1) + f'{float(m.group(2)) + OX}' + m.group(3)
s = re.sub(r'(\{"\$GMRInstance":"v4",[^\n]*?"x":)(-?[\d.]+)(,"y":-?[\d.]+,\},)', shift, s)
def bx(i, dy0, pad=2):
    n, im, l, t, sh = i; b = im.getbbox(); return (l + b[0] + pad + OX, t + im.height - dy0, l + b[2] - pad + OX, t + im.height)
WALLS = [(OX, 0, OX + 12, 540), (OX + 596, 0, OX + 608, 540), (OX, 518, OX + 244, 540), (OX + 366, 518, OX + 608, 540),
         bx(get('spr_sny_desk'), 18), bx(get('spr_sny_hearth'), 22), bx(get('spr_sny_tea'), 10, 4),
         bx(get('spr_sny_blanket'), 12), bx(get('spr_sny_bells'), 10, 8)]
lay_i = s.index('"%Name":"Instances_1"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
add = ''; ids = []
for w in WALLS + [None]:
    iid = 'inst_SR82_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    if w is None: add += '\n        ' + T.format(i=iid, o='obj_sny_room', sx=1.0, sy=1.0, x=0.0, y=0.0)
    else:
        x0, y0, x1, y1 = w
        add += '\n        ' + T.format(i=iid, o='obj_wall', sx=f'{(x1 - x0) / 32:.4f}', sy=f'{(y1 - y0) / 32:.4f}', x=float(x0), y=float(y0))
s = s[:ins_i] + add + s[ins_i:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
s = s[:co] + ''.join(f'\n    {{"name":"{i}","path":"rooms/rm_secret_room/rm_secret_room.yy",}},' for i in ids) + s[co:]
i = s.index('"%Name":"Tiles_1"'); j = s.index('"visible":', i)
if s[j:j + 14] == '"visible":true': s = s[:j] + '"visible":false' + s[j + 14:]
open(ROOM, 'w').write(s)

# ---------- координаты комнаты в коде: +176 (повторный запуск не сдвигает второй раз) ----------
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old); open(p, 'w').write(t.replace(old, new))
code('rooms/rm_secret_room/RoomCreationCode.gml', '    p.x = 288;\n', '    p.x = 464;   // b82: комната по центру (+176)\n')
code('scripts/scr_forest_episode/scr_forest_episode.gml', '            global.next_spawn_x   = 288;\n', '            global.next_spawn_x   = 464;   // тайная комната по центру (b82)\n')
code('objects/obj_secret_room_exit/Create_0.gml', 'door_init(236, 482, 372, 540, "down", rm_bakery, 544, 580);',
     'door_init(412, 482, 548, 540, "down", rm_bakery, 544, 580);   // b82: комната по центру (+176), возврат в пекарню прежний')
# старая процедурная «атмосфера» тайной комнаты (дымка, виньетка, пятна света по старым координатам, пылинки по всему экрану)
# заменена светом из макета (свечи, котёл, огонь, пылинки в лучах) — для этой комнаты выключаем
code('objects/obj_ambience/Draw_73.gml', 'var _secret = (room == rm_secret_room);',
     'var _secret = false;   // b82: свет и дымка тайной комнаты теперь в арте (obj_sny_room); было room == rm_secret_room')
code('objects/obj_ambience/Step_0.gml', 'var _motes_on = (room == rm_secret_room) || (', 'var _motes_on = /* b82: в тайной комнате — пылинки из арта */ (')
print('walls', WALLS)
for x in DECO: print(x)
