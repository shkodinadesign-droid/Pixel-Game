# b81: новый интерьер дома Макс и бабушки Сони (rm_house_inside) по макету art_incoming/max_home (12-29).
# Видимая часть 480x540 от (0,0), как раньше; размер комнаты, камера, переходы и логика объектов не меняются.
# Размеры сверены с мебелью дома (кровать 44x81, комод 40x62, шкафы 55x81) и Макс 32x48:
#   стол spr_mh_desk и вещи на нём x0.65, чайник x0.7, сапоги x0.65, пирог x0.75, корзинка фруктов x0.8, крючки x0.8.
# Фон spr_mh_room: пол и стены + коврик, полка-кладовая, часы, крючки и тени. Вещи на полу — obj_mz_deco (глубина по низу).
# python3 b81_max_home.py <project> <art_incoming/max_home>
import sys, os, re, json, uuid
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image, ImageDraw

P, A = sys.argv[1], sys.argv[2]
OX = 240                                                 # комната по центру экрана 960x540, как у лесника и Мэгги (12-29)
ROOM = f'{P}/rooms/rm_house_inside/rm_house_inside.yy'
pl = json.load(open(f'{A}/room/placement.json'))
props = pl['props']
img = lambda n: Image.open(f'{A}/props/{n}.png').convert('RGBA')

# ---------- масштаб: (имя, множитель, опора) ----------
SCALE = {'spr_mh_kettle': (0.7, 'bc'), 'spr_mh_boots': (0.65, 'bc'), 'spr_mh_pie': (0.75, 'bc'),
         'spr_mh_fruit': (0.8, 'bc'), 'spr_mh_hooks': (0.8, 'tl')}
DESK = ['spr_mh_desk', 'spr_mh_lamp', 'spr_mh_recipes', 'spr_mh_photo']   # стол и вещи на нём — вместе, от левого низа стола
DESK_S = 0.65
dk = next(p for p in props if p['name'] == 'spr_mh_desk'); DPX, DPY = dk['left'], dk['top'] + dk['height']

items = []                                               # [name, img, left, top, shadow]
for p in props:
    n, im, l, t, sh = p['name'], img(p['name']), p['left'], p['top'], p['shadow']
    if n in DESK:
        s = DESK_S
        im = pxscale.scale(im, s); l = round(DPX + (l - DPX) * s); t = round(DPY + (t - DPY) * s); sh = round(sh * s)
    elif n in SCALE:
        s, piv = SCALE[n]; w0, h0 = im.width, im.height
        im = pxscale.scale(im, s)
        if piv == 'bc': l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height
        sh = round(sh * s)
    items.append([n, im, l, t, sh])
# табурет у стола — под новый центр стола
desk = next(i for i in items if i[0] == 'spr_mh_desk')
st = [i for i in items if i[0] == 'spr_house_stool' and i[2] < 200][0]
st[2] = round(desk[2] + desk[1].width / 2 - st[1].width / 2)

# ---------- что куда ----------
OBJ = {'Spr_room_hall_bed': 'obj_bed', 'spr_comode': 'obj_comode', 'spr_closet': 'obj_closet', 'spr_house_wardrobe': 'obj_house_wardrobe',
       'spr_window': 'obj_window', 'spr_house_shelf_cat': 'obj_house_shelf_cat', 'spr_house_shelf_books': 'obj_house_shelf_books',
       'spr_carpet': 'obj_carpet', 'spr_house_flower_pot': 'obj_house_flower_pot', 'spr_house_sofa': 'obj_house_sofa',
       'spr_secret_round_table': 'obj_table', 'spr_chair': 'obj_chair', 'spr_house_chest': 'obj_house_chest'}
BAKE = {'spr_mh_rug', 'spr_mh_pantry', 'spr_mh_clock', 'spr_mh_hooks'}
ON_TOP = {'spr_mh_kettle': 'spr_mh_stove', 'spr_mh_lamp': 'spr_mh_desk', 'spr_mh_recipes': 'spr_mh_desk', 'spr_mh_photo': 'spr_mh_desk',
          'spr_mh_pie': 'spr_secret_round_table', 'spr_fr_lamp': 'spr_house_stool', 'spr_mh_ivy': 'spr_house_wardrobe'}
bottom = lambda i: i[3] + i[1].height

# ---------- фон ----------
bg = Image.open(f'{A}/room/floor_walls.png').convert('RGBA').crop((0, 0, 480, 540))
sh_l = Image.new('RGBA', bg.size, (0, 0, 0, 0)); d = ImageDraw.Draw(sh_l)
for n, im, l, t, sh in items:                            # тени: овал, половина высоты 5, по низу предмета
    if sh > 0:
        cx, cy = l + im.width / 2, t + im.height - 3
        d.ellipse((cx - sh, cy - 5, cx + sh, cy + 5), fill=(28, 16, 32, 82))
bg.alpha_composite(sh_l)
for n, im, l, t, sh in items:
    if n in BAKE: bg.alpha_composite(im, (l, t))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, ims, origin=(0, 0), speed=1):
    W, H = ims[0].size
    bb = [W, H, 0, 0]
    for im in ims:
        b = im.getbbox()
        if b: bb = [min(bb[0], b[0]), min(bb[1], b[1]), max(bb[2], b[2] - 1), max(bb[3], b[3] - 1)]
    gm_anim.sprite(P, name, [frames_of(i) for i in ims], origin, tuple(bb), speed, ('Sprites', 'folders/Sprites.yy'))

spr('spr_mh_room', [bg])
DECO = []                                                # [sprite, x, y, depth_base, anim]
for n, im, l, t, sh in items:
    if n in OBJ or n in BAKE: continue
    ox = oy = 0
    if n.startswith('spr_mh_'):
        spr(n, [im])
    else:
        y_ = open(f'{P}/sprites/{n}/{n}.yy').read()                     # готовый спрайт проекта — со своим origin
        ox = int(re.search(r'"xorigin":(-?\d+)', y_).group(1)); oy = int(re.search(r'"yorigin":(-?\d+)', y_).group(1))
    base = bottom(next(i for i in items if i[0] == ON_TOP[n] and abs(i[2] - l) < 60)) + 1 if n in ON_TOP else bottom([n, im, l, t])
    DECO.append([n, l + ox, t + oy, base, 0])

def strip(name, n):
    s = Image.open(f'{A}/anim/{name}.png').convert('RGBA'); w = s.width // n
    return [s.crop((i * w, 0, (i + 1) * w, s.height)) for i in range(n)]
anim = {a['name']: a for a in pl['animations']}
kt = next(i for i in items if i[0] == 'spr_mh_kettle'); kt_old = next(p for p in props if p['name'] == 'spr_mh_kettle')
st_a = anim['spr_mh_steam_strip12']                      # пар — от носика нового (меньшего) чайника
ocx, oby = kt_old['left'] + kt_old['width'] / 2, kt_old['top'] + kt_old['height']
ncx, nby = kt[2] + kt[1].width / 2, kt[3] + kt[1].height
scx, sby = st_a['left'] + st_a['width'] / 2, st_a['top'] + st_a['height']
st_l = round(ncx + (scx - ocx) * 0.7 - st_a['width'] / 2); st_t = round(nby + (sby - oby) * 0.7 - st_a['height'])
spr('spr_mh_fire', strip('spr_mh_fire_strip8', 8), speed=6)
spr('spr_mh_steam', strip('spr_mh_steam_strip12', 12), speed=6)
spr('spr_mh_lights', strip('spr_mh_lights_strip8', 8), speed=4)
stove = next(i for i in items if i[0] == 'spr_mh_stove')
fa = anim['spr_mh_fire_strip8']
DECO.append(['spr_mh_fire', fa['left'], fa['top'], bottom(stove) + 1, 1])
DECO.append(['spr_mh_steam', st_l, st_t, bottom(stove) + 3, 1])   # над плитой и чайником

# ---------- контроллер комнаты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y}, {b}, {a}]' for n, x, y, b, a in DECO)
create = f'''// ===== ДОМ МАКС И БАБУШКИ СОНИ — КОМНАТА (CREATE), b81: макет art_incoming/max_home =====
// Фон spr_mh_room в (240,0) 480x540 — по центру экрана, глубина 150 — над старым слоем Tiles_1 (200), под мебелью. Мебель с логикой
// (кровать, шкаф с книгами Сони, гардероб, стол, стулья, диван, сундук...) — прежние объекты комнаты.
// Новые вещи на полу — obj_mz_deco с глубиной по низу; огонь в печи и пар над чайником — 6 кадров/с.
// Вечером — тёплый свет ламп и печки (spr_mh_lights) поверх обычного затемнения obj_day_controller, без второго затемнения.
depth = 150; t = 0;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = irandom(7); }}
}}
'''
step = '// ===== ДОМ МАКС (STEP) =====\nt++;\n'
draw = '// ===== ДОМ МАКС (DRAW) =====\ndraw_sprite(spr_mh_room, 0, 240, 0);\n'
draw_end = '''// ===== ДОМ МАКС (DRAW END): вечером светятся лампы и печка (слой автора, обычное смешивание) =====
var _dk = instance_exists(obj_day_controller) ? obj_day_controller.darkness : 0;
if (_dk <= 0.01) exit;
draw_sprite_ext(spr_mh_lights, (t div max(1, round(game_get_speed(gamespeed_fps) / 4))) mod 8, 240, 0, 1, 1, 0, c_white, min(1, _dk / 0.4));
'''
import shutil
if os.path.exists(f'{P}/objects/obj_mh_room'): shutil.rmtree(f'{P}/objects/obj_mh_room')
gm_res.obj(P, 'obj_mh_room', None, None, {(0, 0, 'Create_0.gml'): create, (3, 0, 'Step_0.gml'): step,
                                          (8, 0, 'Draw_0.gml'): draw, (8, 73, 'Draw_73.gml'): draw_end}, solid=False)
gm_res.add_to_yyp(P, ['obj_mh_room'])

# ---------- комната: переставить мебель, стены, контроллер ----------
s = open(ROOM).read()
def origin(sp):
    y = open(f'{P}/sprites/{sp}/{sp}.yy').read()
    return int(re.search(r'"xorigin":(-?\d+)', y).group(1)), int(re.search(r'"yorigin":(-?\d+)', y).group(1))
def inst_re(obj): return re.compile(r'(\{"\$GMRInstance":"v4","%Name":"(inst_\w+)",[^\n]*?"objectId":\{"name":"' + obj + r'",[^\n]*?"x":)(-?[\d.]+)(,"y":)(-?[\d.]+)(,\},)')
used = {}
chair_ids = [m.group(2) for m in sorted(inst_re('obj_chair').finditer(s), key=lambda m: float(m.group(3)))]   # по исходному x
for n, im, l, t, sh in items:
    if n not in OBJ: continue
    o = OBJ[n]; sp = 'spr_table' if o == 'obj_table' else n
    ox, oy = origin(n)
    ms = list(inst_re(o).finditer(s)); k = used.get(o, 0); used[o] = k + 1
    m = next(mm for mm in ms if mm.group(2) == chair_ids[k]) if o == 'obj_chair' else ms[k]
    x, y = l + ox, t + oy
    if o == 'obj_bed': x = 32                                 # кровать зеркальная (scaleX -1): x — середина, как было
    x += OX
    s = s[:m.start()] + m.group(1) + f'{float(x)}' + m.group(4) + f'{float(y)}' + m.group(6) + s[m.end():]
    print(o, m.group(2), x, y)

# obj_table: в этом доме — круглый столик (spr_secret_round_table), логика объекта прежняя
m = inst_re('obj_table').search(s); tn = m.group(2)
blk_s = s.rfind('{"$GMRInstance"', 0, m.end()); blk = s[blk_s:m.end()]
s = s.replace(blk, blk.replace('"hasCreationCode":false', '"hasCreationCode":true'))
open(f'{P}/rooms/rm_house_inside/InstanceCreationCode_{tn}.gml', 'w').write(
    '// b81: в доме Макс обеденный стол — круглый столик с пирогом (макет art_incoming/max_home)\n'
    'sprite_index = spr_secret_round_table; mask_index = spr_secret_round_table;\ndepth = -bbox_bottom;\n')

# стены: старая полоса obj_wall 800x192 -> контур комнаты 480x540 + основания новых вещей
s = re.sub(r'\n\s*\{"\$GMRInstance":"v4","%Name":"inst_30C9041A",[^\n]*\n', '\n', s)
s = s.replace('"inst_30C9041A",', '') if False else s
co = re.search(r'"instanceCreationOrder":\[(.*?)\]', s, re.S)
s = s[:co.start(1)] + re.sub(r'\s*\{"name":"inst_30C9041A","path":"rooms/rm_house_inside/rm_house_inside.yy",\},', '', co.group(1)) + s[co.end(1):]
def bx(i, dy0, pad=2):
    n, im, l, t, sh = i; b = im.getbbox(); return (l + b[0] + pad, t + im.height - dy0, l + b[2] - pad, t + im.height)
get = lambda n, k=0: [i for i in items if i[0] == n][k]
WALLS = [(0, 0, 480, 148), (0, 512, 158, 540), (274, 512, 480, 540),
         bx(get('spr_mh_sink'), 18), bx(get('spr_mh_stove'), 23), bx(get('spr_mh_desk'), 18),
         bx(get('spr_house_stool'), 11, 3), bx(get('spr_house_stool', 1), 11, 3), bx(get('spr_mh_basket'), 10), bx(get('spr_mh_fruit'), 9), bx(get('spr_barn_cabinet'), 20)]
WALLS = [(x0 + OX, y0, x1 + OX, y1) for x0, y0, x1, y1 in WALLS] + [(0, 0, OX + 10, 540), (OX + 464, 0, 960, 540)]   # слева и справа от дома — стены
new_ids = []
lay_i = s.index('"%Name":"Instances"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
add = ''
for w in WALLS + [None]:
    iid = 'inst_' + uuid.uuid4().hex[:8].upper(); new_ids.append(iid)
    if w is None:
        add += f'\n        {{"$GMRInstance":"v4","%Name":"{iid}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{iid}","objectId":{{"name":"obj_mh_room","path":"objects/obj_mh_room/obj_mh_room.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,}},'
    else:
        x0, y0, x1, y1 = w
        add += f'\n        {{"$GMRInstance":"v4","%Name":"{iid}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{iid}","objectId":{{"name":"obj_wall","path":"objects/obj_wall/obj_wall.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{(x1 - x0) / 32:.4f},"scaleY":{(y1 - y0) / 32:.4f},"x":{float(x0)},"y":{float(y0)},}},'
s = s[:ins_i] + add + s[ins_i:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
s = s[:co] + ''.join(f'\n    {{"name":"{i}","path":"rooms/rm_house_inside/rm_house_inside.yy",}},' for i in new_ids) + s[co:]
m = inst_re('obj_exit_house').search(s)
s = s[:m.start()] + m.group(1) + f'{float(m.group(3)) + OX if float(m.group(3)) < 300 else float(m.group(3))}' + m.group(4) + m.group(5) + m.group(6) + s[m.end():]
i = s.index('"%Name":"Tiles_1"'); j = s.index('"visible":', i)                      # старые плитки слева — не видны (дом по центру)
s = s[:j] + '"visible":false' + s[j + len('"visible":true'):] if s[j:j + 14] == '"visible":true' else s
open(ROOM, 'w').write(s)

# ---------- координаты дома в коде: +OX (повторный запуск не сдвигает второй раз) ----------
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) >= 1, (path, old); open(p, 'w').write(t.replace(old, new))
code('objects/obj_door/Create_0.gml', 'rm_house_inside, 200, 423);', 'rm_house_inside, 440, 423);   // b81: дом по центру (+240)')
code('objects/obj_exit_house/Create_0.gml', 'door_init(150, 482, 300, 540, "down", rm_farm, 454, 227);', 'door_init(390, 482, 540, 540, "down", rm_farm, 454, 227);   // b81: дом по центру (+240)')
for f in ('objects/obj_day_controller/Step_0.gml', 'objects/obj_cutscene_frog_night/Step_0.gml'):
    code(f, 'global.next_spawn_x = 96;', 'global.next_spawn_x = 336;   // у кровати (дом по центру, b81)')
code('objects/obj_kitten/Create_0.gml', 'house_bed_x   = 31;    // центр кровати в rm_house_inside (obj_bed x=32, y=288, origin bottom-center)',
     'house_bed_x   = 271;   // центр кровати в rm_house_inside (obj_bed x=272, y=288, origin bottom-center; дом по центру, b81)')
print('walls', WALLS)
print('deco', DECO)
