# b87: приёмная доктора Леона (rm_clinic_reception) по макету art_incoming/clinic (12-29), по схеме b81-b85.
# Комната 960x576, помещение 704x576 по центру по X (128,0) — как магазин Майли. Точки ТЗ пересчитаны из placement.json.
# Прежние obj_clinic_* на местах макета, доктор за стойкой (книга на стойке перед ним). Новый obj_leon_analyzer —
# анализатор трав на тумбе: E -> 4 с анализа образца доктора -> подсказка; ничего не тратит и не выдаёт.
# Размеры по Макс 32x48: кушетка x0.8 (была больше дивана в доме Макс). Остальное — как в макете.
# python3 b87_clinic.py <project> <art_incoming/clinic>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image, ImageDraw

P, A = sys.argv[1], sys.argv[2]
OX, OY = 128, 0
ROOM = f'{P}/rooms/rm_clinic_reception/rm_clinic_reception.yy'
pl = json.load(open(f'{A}/room/placement.json'))
props = pl['props']
img = lambda n: Image.open(f'{A}/props/{n}.png').convert('RGBA')

SCALE = {'spr_leon_couch': 0.8}
SKIP = {'spr_leon_analyzer'}                             # вместо статичного прибора — obj_leon_analyzer с анимацией анализа
items = []                                               # [name, img, left, top, shadow] — локальные координаты
for p in props:
    n, im, l, t, sh = p['name'], img(p['name']), p['left'], p['top'], p['shadow']
    if n in SKIP: continue
    if n in SCALE:
        s_ = SCALE[n]; w0, h0 = im.width, im.height; im = pxscale.scale(im, s_)
        l = round(l + w0 / 2 - im.width / 2); t = t + h0 - im.height; sh = round(sh * s_)
    items.append([n, im, l, t, sh])
bottom = lambda i: i[3] + i[1].height
get = lambda n, k=0: [i for i in items if i[0] == n][k]

OBJ = {n: 'obj_' + n[4:] for n in (p['name'] for p in props) if n.startswith('spr_clinic_')}
BAKE = {'spr_leon_window', 'spr_leon_sign', 'spr_leon_lamp', 'spr_leon_herbs'}
EXIST = set()
ON_TOP = {'spr_leon_book': 'spr_clinic_counter', 'spr_leon_mortar': 'spr_leon_drawers'}   # книга на стойке — поверх доктора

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

spr('spr_cl_room', [bg])
DECO = []; made = set()
for ii, (n, im, l, t, sh) in enumerate(items):
    if n in OBJ or n in BAKE: continue
    if n not in made and n not in EXIST: spr(n, [im]); made.add(n)   # у одинаковых копий один спрайт
    if n in ON_TOP: base = bottom(get(ON_TOP[n])) + 2
    else: base = bottom([n, im, l, t])
    DECO.append([n, l, t, base, 0])

def strip(a):
    s = Image.open(f'{A}/anim/{a["name"]}.png').convert('RGBA')
    return [s.crop((i * a['width'], 0, (i + 1) * a['width'], a['height'])) for i in range(a['count'])]
OVER = {'cooler': 'spr_leon_water', 'bell': 'spr_clinic_counter', 'clock_tick': None, 'sun': None}
for a in pl['anim']:
    k = a['n']
    if k == 'doctor': continue                           # демо: в игре — штатные spr_doctor_idle_down / spr_doctor_talk
    if k == 'analysis':                                  # кадры прибора — спрайт obj_leon_analyzer (без цикла)
        spr('spr_leon_analysis', strip(a), speed=a['fps']); AN_POS = a['positions'][0]; continue
    name = f'spr_leon_{k}_fx'; spr(name, strip(a), speed=a['fps'])
    for x, y in a['positions']:
        if k in OVER and OVER[k] is None: base = 200    # часы и солнце на стене
        elif k in OVER: base = bottom(get(OVER[k])) + 3
        else: base = 600                                 # свет ламп — поверх
        DECO.append([name, x, y, base, 1])

# ---------- контроллер комнаты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y + OY}, {b + OY}, {a}]' for n, x, y, b, a in DECO)
create = (f'''// ===== ПРИЁМНАЯ ДОКТОРА ЛЕОНА (CREATE), b87: макет art_incoming/clinic, помещение 704x576 по центру по X (128,0) =====
// Фон spr_cl_room, глубина 150 — над старыми плитками (скрыты), под мебелью. Мебель — прежние obj_clinic_*, глубина
// по основанию; книга на стойке — перед доктором. Новые вещи на полу — obj_mz_deco; свет ламп, лучи из окон, часы,
// пузырьки кулера, звонок — spr_leon_*_fx. Анализатор трав — obj_leon_analyzer. Экземпляр — последним в порядке создания.
depth = 150;
var _f = OBJ_LIST;
for (var k = 0; k < array_length(_f); k++) with (asset_get_index(_f[k])) depth = -bbox_bottom;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][4]) {{ _o.image_speed = 1; _o.image_index = irandom(sprite_get_number(_d[i][0]) - 1); }}
}}
''').replace('OBJ_LIST', '[' + ', '.join(f'"{o}"' for o in sorted(set(OBJ.values()))) + ']')
draw = '// ===== ПРИЁМНАЯ ДОКТОРА ЛЕОНА (DRAW) =====\ndraw_sprite(spr_cl_room, 0, 128, 0);\n'
if os.path.exists(f'{P}/objects/obj_cl_room'): shutil.rmtree(f'{P}/objects/obj_cl_room')
gm_res.obj(P, 'obj_cl_room', None, None, {(0, 0, 'Create_0.gml'): create, (8, 0, 'Draw_0.gml'): draw}, solid=False)
gm_res.add_to_yyp(P, ['obj_cl_room'])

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
npc = pl['npc']; move('obj_clinic_doctor', npc[0] + OX, npc[1] + OY)
move('obj_clinic_exit', 285 + OX, 544 + OY)
EXTRA_WIN.append(('obj_leon_analyzer', AN_POS[0] + OX, AN_POS[1] + OY))   # анализатор на тумбе — один экземпляр
def bx(i, dy0, pad=2):
    n, im, l, t, sh = i; b = im.getbbox(); return (l + b[0] + pad, t + im.height - dy0, l + b[2] - pad, t + im.height)
get_all = lambda n: [i for i in items if i[0] == n]
LW = [(0, 0, 704, 170),                                  # задняя стена
      (0, 557, 287, 576), (418, 557, 704, 576)]          # нижняя стена, проём двери 287..418
for n, dy in (('spr_clinic_counter', 16), ('spr_clinic_cabinet_a', 14), ('spr_clinic_cabinet_b', 14), ('spr_clinic_plant_pot', 12),
              ('spr_clinic_plant_palm', 14), ('spr_leon_drawers', 16), ('spr_leon_water', 12), ('spr_clinic_chair', 10),
              ('spr_clinic_table', 12), ('spr_clinic_bench', 12), ('spr_clinic_plant_ficus', 12), ('spr_leon_screen', 10),
              ('spr_leon_couch', 14), ('spr_leon_cart', 10)):
    for it in get_all(n): LW.append(bx(it, dy, 3))     # только основания: пол у ширмы и проходы свободны
WALLS = [(x0 + OX, y0 + OY, x1 + OX, y1 + OY) for x0, y0, x1, y1 in LW] + [(0, 0, OX + 16, 576), (OX + 686, 0, 960, 576)]
lay_i = s.index('"%Name":"Instances"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
add = ''; ids = []
for o, x, y in EXTRA_WIN:
    iid = 'inst_CL87_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    add += '\n        ' + T.format(i=iid, o=o, sx=1.0, sy=1.0, x=float(x), y=float(y))
for w in WALLS + [None]:
    iid = 'inst_CL87_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    if w is None: add += '\n        ' + T.format(i=iid, o='obj_cl_room', sx=1.0, sy=1.0, x=0.0, y=0.0)
    else:
        x0, y0, x1, y1 = w
        add += '\n        ' + T.format(i=iid, o='obj_wall', sx=f'{(x1 - x0) / 32:.4f}', sy=f'{(y1 - y0) / 32:.4f}', x=float(x0), y=float(y0))
s = s[:ins_i] + add + s[ins_i:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()     # в конец порядка создания (скобка — с отступом или без)
s = s[:ce] + ''.join(f'\n    {{"name":"{i}","path":"rooms/rm_clinic_reception/rm_clinic_reception.yy",}},' for i in ids) + s[ce:]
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
code('objects/obj_lt_clinic_entrance/Create_0.gml', 'rm_clinic_reception, 128, 643);', f'rm_clinic_reception, {SPX}, {SPY});   // b87: приёмная по центру')
code('objects/obj_clinic_exit/Create_0.gml', 'door_init(32, 702, 224, 768, "down", rm_lower_town, 952, 330);',
     f'door_init({285 + OX}, {544 + OY}, {420 + OX}, {576 + OY}, "down", rm_lower_town, 952, 330);   // b87: проём внизу по центру')
# анализатор трав (код автора; шрифт с кириллицей и проверка открытых окон — местные)
GS = f'{A}/gml'
if os.path.exists(f'{P}/objects/obj_leon_analyzer'): shutil.rmtree(f'{P}/objects/obj_leon_analyzer')
create_a = '// ===== АНАЛИЗАТОР ТРАВ ДОКТОРА ЛЕОНА (CREATE), b87 — образец доктора: ничего не тратит и не выдаёт =====\n// phase: 0 ждёт / 1 анализ 4 с / 2 результат готов / 3 подсказка показана. Объект непостоянный — при выходе сброс.\n' + open(f'{GS}/Create_0.gml').read() + 'depth = -(y + 115);   // поверх тумбы spr_leon_drawers (низ тумбы — y + 114)\n'
step_a = open(f'{GS}/Step_0.gml').read().replace(
    'in_range = instance_exists(obj_max) && !global.control_locked\n    && !instance_exists(obj_ui_dialog_seq)',
    'in_range = instance_exists(obj_max) && !global.control_locked\n    && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice)\n    && !(instance_exists(obj_clinic_doctor) && obj_clinic_doctor.shop_state != 0)   // открыт разговор или витрина доктора')
assert 'obj_ui_choice' in step_a
draw_a = open(f'{GS}/Draw_0.gml').read().replace('var _c = draw_get_color(), _h = draw_get_halign(), _v = draw_get_valign();',
    'var _c = draw_get_color(), _h = draw_get_halign(), _v = draw_get_valign();\ndraw_set_font(fnt_ui);   // шрифт проекта с кириллицей')
assert 'fnt_ui' in draw_a
draw_a = draw_a.replace('Анализ…', 'Анализ...')   # в fnt_ui нет символа «…»
gm_res.obj(P, 'obj_leon_analyzer', 'spr_leon_analysis', None, {(0, 0, 'Create_0.gml'): create_a, (3, 0, 'Step_0.gml'): '// ===== АНАЛИЗАТОР ТРАВ (STEP) =====\n' + step_a,
           (8, 0, 'Draw_0.gml'): '// ===== АНАЛИЗАТОР ТРАВ (DRAW) =====\n' + draw_a}, solid=False)
gm_res.add_to_yyp(P, ['obj_leon_analyzer'])
print('walls', WALLS)
for x in DECO: print(x)
