# b85: мастерская изобретателя — новая комната rm_inventor_workshop по макету art_incoming/workshop (12-29), по схеме b81-b84.
# Комната 960x576, помещение 704x576 по центру по X (128,0) — как магазин Майли (по Y камера сдвигается до 36 px).
# Изобретатель переезжает внутрь: тот же obj_lt_inventor (логика, знакомство, магазин), но в мастерской он не рисуется —
# его рисует анимация сборки за столом (spr_ws_assembly, стол, стул, лампа и он сам в кадре); уличный двойник убран.
# Вход — у крыльца дома obj_lt_inventor_house в rm_lower_town (scr_doors), выход — вниз через проём.
# Размеры по Макс 32x48: кресло x0.75, растения x0.8, верстаки — уменьшенный spr_iv_bench с чемоданами-наборами x0.75,
# свёрток палатки x0.75. Стол со сборкой не уменьшаем: изобретатель в кадре стал бы ниже Макс.
# Наборы (палатка, теплица, загон) на витрине — только декор: товары и строительство — отдельной задачей.
# python3 b85_inventor_workshop.py <project> <art_incoming/workshop>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image, ImageDraw

P, A = sys.argv[1], sys.argv[2]
OX, OY = 128, 0
RN = 'rm_inventor_workshop'
pl = json.load(open(f'{A}/room/placement.json'))
props = pl['props']
def img(n):
    for d in ('props', 'goods'):
        if os.path.exists(f'{A}/{d}/{n}.png'): return Image.open(f'{A}/{d}/{n}.png').convert('RGBA')
    raise FileNotFoundError(n)

SKIP = {'spr_ws_duck', 'spr_ws_desk', 'spr_ws_chair', 'spr_ws_lamp', 'spr_lt_fan_0'}   # их заменяют полосы duck_roll, assembly, fan
BAKE = {'spr_ws_window', 'spr_ws_drawing', 'spr_ws_clock', 'spr_ws_tools', 'spr_ws_light'}
EXIST = {'spr_iv_bench', 'spr_sprinkler', 'spr_lt_iron_shelf', 'spr_lt_workbench', 'spr_lt_wire_reel', 'spr_lt_pulley_crate', 'spr_lt_signal_meter'}
BS = 0.75
SCALE = {'spr_ws_armchair': 0.75, 'spr_ws_plant': 0.8, 'spr_kit_roll': 0.75}
benches = [p for p in props if p['name'] == 'spr_iv_bench']
def on_bench(p):
    for bn in benches:
        if p is not bn and bn['left'] - 4 <= p['left'] + p['width'] / 2 <= bn['left'] + bn['width'] + 4 and bn['top'] - 4 <= p['top'] + p['height'] <= bn['top'] + bn['height'] * 0.6:
            return bn
    return None
XF = {}                                                  # id(prop) -> функция пересчёта точки (для искорок на чемоданах)
items = []; ON_B = {}
for p in props:
    n = p['name']
    if n in SKIP: continue
    im, l, t, sh = img(n), p['left'], p['top'], p['shadow']
    bn = p if n == 'spr_iv_bench' else on_bench(p)
    if bn is not None:
        BPX, BPY = bn['left'], bn['top'] + bn['height']
        im = pxscale.scale(im, BS); l = round(BPX + (l - BPX) * BS); t = round(BPY + (t - BPY) * BS); sh = round(sh * BS)
        XF[id(p)] = (lambda X, Y, a=BPX, b=BPY: (round(a + (X - a) * BS), round(b + (Y - b) * BS)))
        if bn is not p: ON_B[len(items)] = props.index(bn)
    elif n in SCALE:
        s_ = SCALE[n]; w0, h0 = im.width, im.height; im = pxscale.scale(im, s_)
        l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height; sh = round(sh * s_)
    items.append([n, im, l, t, sh, p])
bottom = lambda i: i[3] + i[1].height
get = lambda n, k=0: [i for i in items if i[0] == n][k]
by_prop = lambda pi: next(i for i in items if i[5] is props[pi])
ON_TOP = {'spr_ws_orrery': 'spr_ws_parts'}

# ---------- фон ----------
bg = Image.open(f'{A}/room/floor_walls.png').convert('RGBA')
sh_l = Image.new('RGBA', bg.size, (0, 0, 0, 0)); d = ImageDraw.Draw(sh_l)
desk = next(p for p in props if p['name'] == 'spr_ws_desk')       # тень стола со сборкой
shadow_src = [(i[2], i[3], i[1].width, i[1].height, i[4]) for i in items] + [(desk['left'], desk['top'], desk['width'], desk['height'], desk['shadow'])]
for l, t, w, h, sh in shadow_src:
    if sh > 0:
        cx, cy = l + w / 2, t + h - 3
        d.ellipse((cx - sh, cy - 5, cx + sh, cy + 5), fill=(56, 22, 36, 110))
bg.alpha_composite(sh_l)
for i in items:
    if i[0] in BAKE: bg.alpha_composite(i[1], (i[2], i[3]))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, ims, origin=(0, 0), speed=1):
    W, H = ims[0].size; bb = [W, H, 0, 0]
    for im in ims:
        b = im.getbbox()
        if b: bb = [min(bb[0], b[0]), min(bb[1], b[1]), max(bb[2], b[2] - 1), max(bb[3], b[3] - 1)]
    if bb[0] > bb[2]: bb = [0, 0, W - 1, H - 1]
    gm_anim.sprite(P, name, [frames_of(i) for i in ims], origin, tuple(bb), speed, ('Sprites', 'folders/Sprites.yy'))
def origin(sp):
    y = open(f'{P}/sprites/{sp}/{sp}.yy').read()
    return int(re.search(r'"xorigin":(-?\d+)', y).group(1)), int(re.search(r'"yorigin":(-?\d+)', y).group(1))

spr('spr_ws_room', [bg])
DECO = []; made = set()
for ii, (n, im, l, t, sh, p) in enumerate(items):
    if n in BAKE: continue
    ox = oy = 0
    if n in EXIST: ox, oy = origin(n)
    elif n not in made: spr(n, [im]); made.add(n)
    if n in ON_TOP: base = bottom(get(ON_TOP[n])) + 1
    elif ii in ON_B: base = bottom(by_prop(ON_B[ii])) + 1
    else: base = bottom([n, im, l, t])
    DECO.append([n, l + ox, t + oy, base, 0])

def strip(a):
    s = Image.open(f'{A}/anim/{a["name"]}.png').convert('RGBA')
    return [s.crop((i * a['width'], 0, (i + 1) * a['width'], a['height'])) for i in range(a['count'])]
def owner(x, y, w, h):                                   # предмет, на котором стоит эффект (по центру кадра)
    cx, cy = x + w / 2, y + h / 2; best = None
    for i in items:
        if i[0] in BAKE: continue
        p = i[5]
        if p['left'] <= cx <= p['left'] + p['width'] and p['top'] <= cy <= p['top'] + p['height']:
            if best is None or p['width'] * p['height'] < best[5]['width'] * best[5]['height']: best = i
    return best
DESK_BASE = desk['top'] + desk['height']
for a in pl['anim']:
    k = a['n']
    if k == 'seated': continue                           # основной вариант — assembly (стол, стул, лампа и инженер в кадре)
    name = f'spr_ws_{k}_fx'; spr(name, strip(a), speed=a['fps'])
    for x, y in a['positions']:
        if k == 'assembly': base = DESK_BASE
        elif k == 'fan': base = y + a['height']
        elif k == 'duck_roll': base = y + a['height']
        elif k == 'lamp_glow': base = 600
        else:
            o = owner(x, y, a['width'], a['height'])
            if o is not None and id(o[5]) in XF: x, y = XF[id(o[5])](x, y)     # искорка — на уменьшенном чемодане
            base = (bottom(o) + 1) if o is not None else y + a['height']
            if k == 'sprinkler': base = bottom(get('spr_sprinkler')) + 1
        DECO.append([name, x, y, base, 1])

# ---------- объекты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y + OY}, {b + OY}, {a}]' for n, x, y, b, a in DECO)
create = f'''// ===== МАСТЕРСКАЯ ИЗОБРЕТАТЕЛЯ (CREATE), b85: макет art_incoming/workshop, помещение 704x576 по центру по X (128,0) =====
// Фон spr_ws_room, глубина 150. Мебель и наборы на витрине — obj_mz_deco с глубиной по низу (у готовых спрайтов
// нижнего города origin — у основания). Изобретатель за столом — анимация сборки spr_ws_assembly_fx (8 кадров/с,
// 4 с по кругу); его логика — obj_lt_inventor (в мастерской он сам не рисуется). Лампы, вентилятор, пузырьки в баке,
// разряд катушки, блики на чемоданах, капли поливалки, утёнок на колёсиках — тоже анимации из макета.
depth = 150;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = (_d[i][0] == spr_ws_assembly_fx) ? 0 : irandom(sprite_get_number(_d[i][0]) - 1); }}
}}
'''
draw = '// ===== МАСТЕРСКАЯ ИЗОБРЕТАТЕЛЯ (DRAW) =====\ndraw_sprite(spr_ws_room, 0, 128, 0);\n'
for o in ('obj_ws_room', 'obj_ws_exit', 'obj_lt_workshop_door'):
    if os.path.exists(f'{P}/objects/{o}'): shutil.rmtree(f'{P}/objects/{o}')
gm_res.obj(P, 'obj_ws_room', None, None, {(0, 0, 'Create_0.gml'): create, (8, 0, 'Draw_0.gml'): draw}, solid=False)
SPX, SPY = pl['spawn'][0] + OX, pl['spawn'][1] + OY - 8   # на 8 px выше точки макета — ноги не в зоне выхода
gm_res.obj(P, 'obj_ws_exit', None, None, {
    (0, 0, 'Create_0.gml'): f'// ===== ВЫХОД ИЗ МАСТЕРСКОЙ — переход шагом вперёд (down), b85 =====\n// Макс появляется в нижнем городе перед крыльцом дома изобретателя, ниже зоны входа obj_lt_workshop_door.\ndoor_init({285 + OX}, {544 + OY}, {420 + OX}, {576 + OY}, "down", rm_lower_town, 241, 389);\n',
    (3, 0, 'Step_0.gml'): '// ===== ВЫХОД ИЗ МАСТЕРСКОЙ (STEP) =====\ndoor_step();\n'}, solid=False)
gm_res.obj(P, 'obj_lt_workshop_door', None, None, {
    (0, 0, 'Create_0.gml'): f'// ===== ДВЕРЬ МАСТЕРСКОЙ ИЗОБРЕТАТЕЛЯ — переход шагом вперёд (up), b85 =====\n// Зона ног Макс у крыльца дома obj_lt_inventor_house (270,420): дверь x 242..272, низ ступеней y~417.\ndoor_init(238, 408, 278, 430, "up", {RN}, {SPX}, {SPY});\n',
    (3, 0, 'Step_0.gml'): '// ===== ДВЕРЬ МАСТЕРСКОЙ (STEP) =====\ndoor_step();\n'}, solid=False)
gm_res.add_to_yyp(P, ['obj_ws_room', 'obj_ws_exit', 'obj_lt_workshop_door'])

# ---------- комната: по образцу rm_butcher_shop (b83), без экземпляров ----------
src = open(f'{P}/rooms/rm_butcher_shop/rm_butcher_shop.yy').read()
s = src.replace('rm_butcher_shop', RN)
s = re.sub(r'\{"\$GMRInstance":"v4",[^\n]*?"y":-?[\d.]+,\},', '', s)   # только сами экземпляры (скобка слоя может быть на той же строке)
s = re.sub(r'\n[ \t]*\n', '\n', s)
s = re.sub(r'("instanceCreationOrder":\[)(.*?)(\n  \],)', r'\1\3', s, flags=re.S)
s = re.sub(r'("roomSettings":\{[^}]*?"Height":)\d+', r'\g<1>576', s)
rd = f'{P}/rooms/{RN}'
if os.path.exists(rd): shutil.rmtree(rd)
os.makedirs(rd)
open(f'{rd}/RoomCreationCode.gml', 'w').write('// rm_inventor_workshop — Creation Code (b85)\n// Мастерская изобретателя в нижнем городе: вход у крыльца obj_lt_inventor_house, выход вниз.\nroom_speed = 60;\ninstance_activate_all();\n\nif (variable_global_exists("paused"))     global.paused     = false;\nif (variable_global_exists("cutscene"))   global.cutscene   = false;\nif (variable_global_exists("input_lock")) global.input_lock = false;\n')
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
def bx(i, dy0, pad=3):
    n, im, l, t, sh, p = i; b = im.getbbox(); return (l + b[0] + pad, t + im.height - dy0, l + b[2] - pad, t + im.height)
LW = [(0, 0, 704, 172),                                  # задняя стена
      (0, 555, 287, 576), (418, 555, 704, 576),          # нижняя стена, проём двери 287..418
      (desk['left'] + 4, DESK_BASE - 18, desk['left'] + desk['width'] - 4, DESK_BASE)]   # стол изобретателя
for n, dy in (('spr_lt_iron_shelf', 14), ('spr_lt_workbench', 14), ('spr_lt_wire_reel', 12), ('spr_ws_parts', 14), ('spr_ws_books', 14),
              ('spr_ws_tank', 16), ('spr_lt_pulley_crate', 12), ('spr_ws_coil', 14), ('spr_iv_bench', 12), ('spr_lt_signal_meter', 10),
              ('spr_ws_armchair', 14), ('spr_ws_plant', 10)):
    for it in [i for i in items if i[0] == n]:
        if n in EXIST:                                   # у готовых спрайтов маска по тому же кадру
            LW.append(bx(it, dy))
        else: LW.append(bx(it, dy))
fan = next(a for a in pl['anim'] if a['n'] == 'fan'); fx, fy = fan['positions'][0]
LW.append((fx + 10, fy + fan['height'] - 10, fx + fan['width'] - 10, fy + fan['height']))
WALLS = [(x0 + OX, y0 + OY, x1 + OX, y1 + OY) for x0, y0, x1, y1 in LW] + [(0, 0, OX + 16, 576), (OX + 686, 0, 960, 576)]
npc = pl['npc_interaction']
INST = [('obj_lt_inventor', 1.0, 1.0, npc[0] + OX, npc[1] + OY), ('obj_ws_exit', 1.0, 1.0, 285 + OX, 544 + OY)]
INST += [('obj_wall', f'{(x1 - x0) / 32:.4f}', f'{(y1 - y0) / 32:.4f}', x0, y0) for x0, y0, x1, y1 in WALLS]
INST += [('obj_ws_room', 1.0, 1.0, 0, 0)]                # последним: видит всё
lay_i = s.index('"%Name":"Instances"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
ids = []; add = ''
for o, sx, sy, x, y in INST:
    iid = 'inst_WS85_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    add += '\n        ' + T.format(i=iid, o=o, sx=sx, sy=sy, x=float(x), y=float(y))
s = s[:ins_i] + add + s[ins_i:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
s = s[:co] + ''.join(f'\n    {{"name":"{i}","path":"rooms/{RN}/{RN}.yy",}},' for i in ids) + s[co:]
open(f'{rd}/{RN}.yy', 'w').write(s)
yp = f'{P}/max_farm_demo.yyp'; y = open(yp).read()
if f'"{RN}"' not in y:
    i = y.index('  "resources":['); j = y.index('\n  ],', i)
    y = y[:j] + f'\n    {{"id":{{"name":"{RN}","path":"rooms/{RN}/{RN}.yy",}},}},' + y[j:]
    k = y.index('"RoomOrderNodes":['); k = y.index('\n  ],', k)
    y = y[:k] + f'\n    {{"roomId":{{"name":"{RN}","path":"rooms/{RN}/{RN}.yy",}},}},' + y[k:]
    open(yp, 'w').write(y)

# ---------- нижний город: убрать уличного изобретателя, поставить дверь ----------
LT = f'{P}/rooms/rm_lower_town/rm_lower_town.yy'; s = open(LT).read()
m = re.search(r'\n\s*\{"\$GMRInstance":"v4","%Name":"(inst_\w+)",[^\n]*"objectId":\{"name":"obj_lt_inventor",[^\n]*', s)
if m:
    s = s[:m.start()] + s[m.end():]
    s = re.sub(r'\s*\{"name":"' + m.group(1) + r'","path":"rooms/rm_lower_town/rm_lower_town.yy",\},', '', s)
if 'obj_lt_workshop_door' not in s:
    lay_i = s.index('"%Name":"Logic"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
    ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
    iid = 'inst_LT85_' + uuid.uuid4().hex[:6].upper()
    s = s[:ins_i] + '\n        ' + T.format(i=iid, o='obj_lt_workshop_door', sx=1.0, sy=1.0, x=238.0, y=408.0) + s[ins_i:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    s = s[:co] + f'\n    {{"name":"{iid}","path":"rooms/rm_lower_town/rm_lower_town.yy",}},' + s[co:]
open(LT, 'w').write(s)

# ---------- obj_lt_inventor: в мастерской не рисуется и без препятствия у ног ----------
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old); open(p, 'w').write(t.replace(old, new))
code('objects/obj_lt_inventor/Create_0.gml',
     'var _w = instance_create_depth(x - 10, y - 6, 0, obj_wall);   // препятствие у ног\n_w.image_xscale = 20 / 32; _w.image_yscale = 8 / 32;',
     'if (room != rm_inventor_workshop) {                            // в мастерской он сидит за столом — стол и так препятствие (b85)\n    var _w = instance_create_depth(x - 10, y - 6, 0, obj_wall);   // препятствие у ног\n    _w.image_xscale = 20 / 32; _w.image_yscale = 8 / 32;\n}')
code('objects/obj_lt_inventor/Draw_0.gml',
     '// ===== ИЗОБРЕТАТЕЛЬ (DRAW) — как у родителя + показательная поливалка рядом, брызгает (иногда — ему на ботинок) =====\n',
     '// ===== ИЗОБРЕТАТЕЛЬ (DRAW) — как у родителя + показательная поливалка рядом, брызгает (иногда — ему на ботинок) =====\n'
     'if (room == rm_inventor_workshop) exit;   // b85: в мастерской его рисует анимация сборки за столом (obj_ws_room)\n')
code('objects/obj_lt_inventor/Create_0.gml',
     '// ===== ИЗОБРЕТАТЕЛЬ У МАСТЕРСКОЙ (CREATE)',
     '// ===== ИЗОБРЕТАТЕЛЬ — В МАСТЕРСКОЙ rm_inventor_workshop с b85 (CREATE)')
print('walls', WALLS)
for x in DECO: print(x)
