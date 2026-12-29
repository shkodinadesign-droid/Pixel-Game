# b88: Мадам Бамбан и её ателье «С иголочки» (12-29).
# - спрайты Бамбан (art_incoming/bamban/strips, origin из sprites.json), портрет -> гладкое лицо spr_bamban_face в диалоге;
# - дом в rm_lower_town правее и чуть ниже киоска медвежонка, фасадом к тропинке (spr_bamban_shop x0.6 — по росту
#   как клиника и кузница), маска только у основания; деревья и кусты на месте дома убраны;
# - комната rm_bamban_shop по образу магазина Майли: помещение 704x576 по центру (128,0), стены и плитка
#   перекрашены в тона ателье, мебель из проекта, манекены с платьями и плащ, вывеска — вырезаны из Bamban_Exterior.png;
# - obj_bamban_npc (наследник obj_joshua_npc): своё знакомство и запас, продаёт платья; жесты разговора [0,1,0,2,0,3,0].
# python3 b88_bamban.py <project> <art_incoming/bamban> <art_incoming/miley>
import sys, os, re, json, uuid, shutil, colorsys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
import numpy as np
from collections import deque
from PIL import Image, ImageDraw

P, A, ML = sys.argv[1], sys.argv[2], sys.argv[3]
RN = 'rm_bamban_shop'
OX, OY = 128, 0
H_X, H_Y = 1150, 780                                    # дом: низ по центру в rm_lower_town
HS = 0.6

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, ims, origin=(0, 0), speed=1, bbox=None, manual=False):
    W, H = ims[0].size; bb = [W, H, 0, 0]
    for im in ims:
        b = im.getbbox()
        if b: bb = [min(bb[0], b[0]), min(bb[1], b[1]), max(bb[2], b[2] - 1), max(bb[3], b[3] - 1)]
    if bb[0] > bb[2]: bb = [0, 0, W - 1, H - 1]
    gm_anim.sprite(P, name, [frames_of(i) for i in ims], origin, tuple(bbox or bb), speed, ('Sprites', 'folders/Sprites.yy'))
    if manual:                                            # ручная маска (bbox как задан)
        p = f'{P}/sprites/{name}/{name}.yy'; t = open(p).read(); open(p, 'w').write(re.sub(r'"bboxMode":\d+', '"bboxMode":2', t))
def hue_shift(im, to_h, s_mul=1.0, hmin=0.0, hmax=1.0):
    a = np.array(im.convert('RGBA')).astype(np.float32) / 255; out = a.copy()
    for y in range(a.shape[0]):
        for x in range(a.shape[1]):
            r, g, b, al = a[y, x]
            if al == 0: continue
            h, l, s = colorsys.rgb_to_hls(r, g, b)
            if hmin <= h <= hmax and s > 0.08:
                out[y, x, :3] = colorsys.hls_to_rgb(to_h, l, min(1, s * s_mul))
    return Image.fromarray((out * 255).astype(np.uint8), 'RGBA')

# ---------- персонаж ----------
sj = json.load(open(f'{A}/sprites.json'))
for name, d in sj.items():
    st = Image.open(f'{A}/strips/{name}_strip{d["frames"]}.png').convert('RGBA')
    fr = [st.crop((i * d['width'], 0, (i + 1) * d['width'], d['height'])) for i in range(d['frames'])]
    spr(name, fr, tuple(d['origin']), speed=d['fps'] or 1)

# ---------- вырезки из большой картинки фасада ----------
SRC = Image.open(f'{A}/Bamban_Exterior.png').convert('RGBA')
def cut(box, thr=95):
    a = np.array(SRC.crop(box)).astype(int); H, W = a.shape[:2]
    lum = 0.3 * a[..., 0] + 0.59 * a[..., 1] + 0.11 * a[..., 2]
    bg = np.zeros((H, W), bool); q = deque([(y, x) for x in range(W) for y in (0, H - 1)] + [(y, x) for y in range(H) for x in (0, W - 1)])
    while q:
        y, x = q.popleft()
        if bg[y, x] or lum[y, x] < thr: continue
        bg[y, x] = True
        for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            yy, xx = y + dy, x + dx
            if 0 <= yy < H and 0 <= xx < W and not bg[yy, xx]: q.append((yy, xx))
    keep = ~bg; cy, cx = H // 2, W // 2
    comp = np.zeros((H, W), bool); q = deque([(cy, cx)])
    while q:
        y, x = q.popleft()
        if comp[y, x] or not keep[y, x]: continue
        comp[y, x] = True
        for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            yy, xx = y + dy, x + dx
            if 0 <= yy < H and 0 <= xx < W: q.append((yy, xx))
    a[..., 3] = np.where(comp, 255, 0)
    o = Image.fromarray(a.astype(np.uint8), 'RGBA'); return o.crop(o.getbbox())
dress = pxscale.scale(cut((255, 788, 418, 982)), 0);
DR = cut((255, 788, 418, 982)); CL = cut((945, 788, 1085, 982))
dress = pxscale.scale(DR, 50 / DR.height); cloak = pxscale.scale(CL, 50 / CL.height)
# варианты платьев — перекраска бордового (оттенки около 0.9-1.0 и 0-0.03)
def recolor(im, h):
    a = hue_shift(im, h, 1.0, 0.85, 1.0); return hue_shift(a, h, 1.0, 0.0, 0.03)
DRESSES = [('dress_plum', 'Бальное платье', dress, 60), ('dress_sky', 'Небесное платье', recolor(dress, 0.58), 45),
           ('dress_meadow', 'Луговое платье', recolor(dress, 0.30), 45)]
CLOAK = ('cloak_forest', 'Лесной плащ', cloak, 55)
for iid, title, im, price in DRESSES + [CLOAK]:
    spr(f'spr_bb_{iid}', [im])                            # манекен в ателье (низ по центру)
    ic = Image.new('RGBA', (32, 32), (0, 0, 0, 0)); sm = pxscale.scale(im, 30 / im.height)
    ic.alpha_composite(sm, ((32 - sm.width) // 2, 31 - sm.height)); spr(f'spr_{iid}_icon', [ic])
# вывеска с ножницами: овал + золотая рамка
c = np.array(SRC.crop((560, 575, 842, 692))).astype(int); Hh, Ww = c.shape[:2]
yy, xx = np.mgrid[0:Hh, 0:Ww]; ell = ((yy - (Hh - 1) / 2) / (Hh / 2 - 3)) ** 2 + ((xx - (Ww - 1) / 2) / (Ww / 2 - 3)) ** 2 <= 1
c[..., 3] = np.where(ell, 255, 0)
m = np.array(pxscale.scale(Image.fromarray(c.astype(np.uint8), 'RGBA'), 32 / Hh)); h2, w2 = m.shape[:2]
sg = np.zeros((h2 + 6, w2 + 6, 4), np.uint8); sg[3:-3, 3:-3] = m; Am = sg[..., 3] > 0
def dil(M):
    D = M.copy(); D[1:] |= M[:-1]; D[:-1] |= M[1:]; D[:, 1:] |= M[:, :-1]; D[:, :-1] |= M[:, 1:]; return D
sg[dil(dil(Am)) & ~Am] = (232, 184, 64, 255); sg[dil(dil(dil(Am))) & ~dil(dil(Am))] = (92, 52, 24, 255)
SIGN = Image.fromarray(sg, 'RGBA')

# ---------- дом снаружи ----------
house = pxscale.scale(Image.open(f'{A}/spr_bamban_shop.png').convert('RGBA'), HS)
HW, HH = house.size
spr('spr_lt_bamban_house', [house], (HW // 2, HH - 1), bbox=(4, HH - 34, HW - 5, HH - 1), manual=True)   # маска — только основание
print('house', house.size)

# ---------- фон комнаты: каркас магазина Майли в тонах ателье ----------
bg = Image.open(f'{ML}/room/floor_walls.png').convert('RGBA')
bg = hue_shift(bg, 0.93, 0.75, 0.15, 0.55)              # зелёные стены, плитка и дорожка -> пыльная роза
mp = lambda n: Image.open(f'{ML}/props/{n}.png').convert('RGBA')
WALL = [(mp('spr_ml_ivy'), 37, 5), (mp('spr_ml_lamp'), 220, 11), (mp('spr_ml_lamp'), 443, 11), (mp('spr_ml_clock'), 624, 32),
        (mp('spr_window'), 135, 57), (mp('spr_window'), 492, 57), (SIGN, 352 - SIGN.width // 2, 48)]
FLOOR = [  # (sprite, left, top, shadow) — локально; готовые спрайты проекта с их origin
    ('spr_house_wardrobe', 24, 168, 26), ('spr_house_wardrobe', 84, 168, 26),
    ('spr_shelfr', 282, 140, 0), ('spr_iv_bell', 290, 215, 0), ('spr_ml_cup', 349, 213, 0),
    ('spr_bb_cloak_forest', 478, 200, 14), ('spr_bb_dress_sky', 540, 200, 16), ('spr_bb_dress_meadow', 602, 200, 16),
    ('spr_bb_dress_plum', 40, 320, 18), ('spr_bb_dress_sky', 100, 320, 18),
    ('spr_jh_sewing', 160, 344, 14), ('spr_leon_screen', 540, 316, 40),
    ('spr_ws_armchair', 610, 446, 22), ('spr_secret_round_table', 556, 462, 18),
    ('spr_house_flower_pot', 30, 520, 14), ('spr_clinic_plant_pot', 206, 478, 24), ('spr_house_chest', 40, 452, 26)]
def sp_img(n):
    y = open(f'{P}/sprites/{n}/{n}.yy').read(); fid = re.findall(r'"\$GMSpriteFrame":"[^"]*","%Name":"([^"]+)"', y)[0]
    ox = int(re.search(r'"xorigin":(-?\d+)', y).group(1)); oy = int(re.search(r'"yorigin":(-?\d+)', y).group(1))
    return Image.open(f'{P}/sprites/{n}/{fid}.png').convert('RGBA'), ox, oy
items = []
for n, l, t, sh in FLOOR:
    im, ox, oy = sp_img(n); items.append((n, im, l, t, sh, ox, oy))
shl = Image.new('RGBA', bg.size, (0, 0, 0, 0)); d = ImageDraw.Draw(shl)
for n, im, l, t, sh, ox, oy in items:
    if sh: cx, cy = l + im.width / 2, t + im.height - 3; d.ellipse((cx - sh, cy - 5, cx + sh, cy + 5), fill=(56, 22, 36, 110))
bg.alpha_composite(shl)
for im, l, t in WALL: bg.alpha_composite(im, (l, t))
spr('spr_bb_room', [bg])
bottom = lambda i: i[3] + i[1].height
ON_TOP = {'spr_iv_bell': 'spr_shelfr', 'spr_ml_cup': 'spr_shelfr', 'spr_secret_round_table': None}
DECO = []
counter = next(i for i in items if i[0] == 'spr_shelfr')
for it in items:
    n, im, l, t, sh, ox, oy = it
    base = bottom(counter) + 2 if n in ('spr_iv_bell', 'spr_ml_cup') else bottom(it)   # чашка и звонок — перед Бамбан
    DECO.append([n, l + ox, t + oy, base])

# ---------- объекты ----------
deco_txt = ',\n'.join(f'    [{n}, {x + OX}, {y + OY}, {b + OY}]' for n, x, y, b in DECO)
create = f'''// ===== АТЕЛЬЕ «С ИГОЛОЧКИ» МАДАМ БАМБАН (CREATE), b88 — по образу магазина Майли, помещение по центру (128,0) =====
// Фон spr_bb_room (каркас магазина Майли в тонах ателье, лампы, часы, окна, вывеска с ножницами), глубина 150.
// Мебель и манекены — obj_mz_deco с глубиной по низу; чашка и звонок на стойке — перед Бамбан.
depth = 150;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], -_d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
}}
'''
for o in ('obj_bb_room', 'obj_bb_exit', 'obj_lt_bamban_door', 'obj_lt_bamban_house', 'obj_bamban_npc'):
    if os.path.exists(f'{P}/objects/{o}'): shutil.rmtree(f'{P}/objects/{o}')
gm_res.obj(P, 'obj_bb_room', None, None, {(0, 0, 'Create_0.gml'): create, (8, 0, 'Draw_0.gml'): '// ===== АТЕЛЬЕ (DRAW) =====\ndraw_sprite(spr_bb_room, 0, 128, 0);\n'}, solid=False)
SPX, SPY = 352 + OX, 497 - 8                              # как в магазине Майли
BACK_X, BACK_Y = H_X - 16, H_Y - 29                       # снаружи: ноги ~ (H_X, H_Y+18) — ниже зоны входа
gm_res.obj(P, 'obj_bb_exit', None, None, {
    (0, 0, 'Create_0.gml'): f'// ===== ВЫХОД ИЗ АТЕЛЬЕ — шаг вниз (scr_doors), b88 =====\ndoor_init({285 + OX}, {544 + OY}, {420 + OX}, {576 + OY}, "down", rm_lower_town, {BACK_X}, {BACK_Y});\n',
    (3, 0, 'Step_0.gml'): '// ===== ВЫХОД ИЗ АТЕЛЬЕ (STEP) =====\ndoor_step();\n'}, solid=False)
gm_res.obj(P, 'obj_lt_bamban_door', None, None, {
    (0, 0, 'Create_0.gml'): f'// ===== ДВЕРЬ АТЕЛЬЕ МАДАМ БАМБАН — шаг вверх (scr_doors), b88 =====\n// Дом obj_lt_bamban_house (низ по центру {H_X},{H_Y}); дверь посередине фасада.\ndoor_init({H_X - 14}, {H_Y - 10}, {H_X + 14}, {H_Y + 12}, "up", {RN}, {SPX}, {SPY});\n',
    (3, 0, 'Step_0.gml'): '// ===== ДВЕРЬ АТЕЛЬЕ (STEP) =====\ndoor_step();\n'}, solid=False)
gm_res.obj(P, 'obj_lt_bamban_house', 'spr_lt_bamban_house', 'obj_village_prop', {
    (8, 64, 'Draw_64.gml'): '// Табличка с названием, когда Макс рядом (как у домов деревни)\nscr_house_name_hint("Ателье «С иголочки»");\n'}, solid=True)

# ---------- Мадам Бамбан ----------
items_gml = ',\n'.join(f'    {{ id: "{iid}", spr: spr_{iid}_icon, col: make_color_rgb(150,60,90), name: "{title}", price: {price} }}' for iid, title, im, price in DRESSES + [CLOAK])
npc_create = f'''// ===== МАДАМ БАМБАН — АТЕЛЬЕ «С ИГОЛОЧКИ» (CREATE), b88 =====
// Продавщица (родитель obj_joshua_npc): знакомство при первом входе, потом по E — короткий разговор и витрина.
// Свои ключи знакомства и запаса. Продаёт платья и походный плащ (цены предварительные). Спрайты 32x56 / talk 48x56,
// начало у ступней — тело не смещается при смене ширины.
npc_name        = "Мадам Бамбан";
npc_speaker     = "Бамбан:";
npc_spr_idle    = spr_bamban_idle_down;
npc_spr_talk    = spr_bamban_talk;
npc_portrait    = spr_bamban_portrait_anim;
first_visit_key = "bamban_first_visit_done";
stock_key       = "bamban_inventory";
shop_title      = "АТЕЛЬЕ «С ИГОЛОЧКИ»";
repeat_line     = "Дорогая, вам что-нибудь к лицу? У меня как раз новые фасоны.";
intro_lines = [
    ["Бамбан:", "В лес? В этих туфельках?", "Дорогая, вы с папоротниками на бал собрались?"],
    ["Макс:",   "Я вообще-то за сапогами.", ""],
    ["Бамбан:", "Тогда мы с вами уже прекрасно ладим.", "Пройдитесь до зеркала. Пятка не скользит?"],
];
shop_items = [
{items_gml}
];
event_inherited();
'''
par_draw = open(f'{P}/objects/obj_joshua_npc/Draw_0.gml').read()
old = 'draw_sprite(npc_spr_talk, [0, 1, 2, 1][(current_time div 300) mod 4], x, y);'
assert old in par_draw
npc_draw = '// ===== МАДАМ БАМБАН (DRAW) — как у obj_joshua_npc, свой порядок жестов: ждёт, руки сложены, у щеки, приглашает к витрине =====\n' + \
    par_draw.replace(old, 'draw_sprite(npc_spr_talk, [0, 1, 0, 2, 0, 3, 0][(current_time div 300) mod 7], x, y);')
gm_res.obj(P, 'obj_bamban_npc', 'spr_bamban_idle_down', 'obj_joshua_npc', {(0, 0, 'Create_0.gml'): npc_create, (8, 0, 'Draw_0.gml'): npc_draw}, solid=False)
gm_res.add_to_yyp(P, ['obj_bb_room', 'obj_bb_exit', 'obj_lt_bamban_door', 'obj_lt_bamban_house', 'obj_bamban_npc'])

# ---------- комната: по образцу rm_joshua_shop (b84), без экземпляров ----------
s = open(f'{P}/rooms/rm_joshua_shop/rm_joshua_shop.yy').read().replace('rm_joshua_shop', RN)
s = re.sub(r'\{"\$GMRInstance":"v4",[^\n]*?"y":-?[\d.]+,\},', '', s)
s = re.sub(r'\n[ \t]*\n', '\n', s)
s = re.sub(r'("instanceCreationOrder":\[)(.*?)(\n[ \t]*\],)', r'\1\3', s, flags=re.S)
rd = f'{P}/rooms/{RN}'
if os.path.exists(rd): shutil.rmtree(rd)
os.makedirs(rd)
open(f'{rd}/RoomCreationCode.gml', 'w').write('// rm_bamban_shop — Creation Code (b88)\n// Ателье Мадам Бамбан в нижнем городе: вход у двери obj_lt_bamban_door, выход вниз.\nroom_speed = 60;\ninstance_activate_all();\n\nif (variable_global_exists("paused"))     global.paused     = false;\nif (variable_global_exists("cutscene"))   global.cutscene   = false;\nif (variable_global_exists("input_lock")) global.input_lock = false;\n')
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
def bx(it, dy0, pad=3):
    n, im, l, t, sh, ox, oy = it; b = im.getbbox(); return (l + b[0] + pad, t + im.height - dy0, l + b[2] - pad, t + im.height)
LW = [(0, 250, 704, 280), (0, 557, 287, 576), (418, 557, 704, 576)]   # торговая зона за стойкой, нижняя стена с проёмом
for it in items:
    if it[3] + it[1].height > 290 and it[0] not in ('spr_iv_bell', 'spr_ml_cup'): LW.append(bx(it, 12))   # основания мебели в зале
WALLS = [(x0 + OX, y0 + OY, x1 + OX, y1 + OY) for x0, y0, x1, y1 in LW] + [(0, 0, OX + 16, 576), (OX + 686, 0, 960, 576)]
INST = [('obj_bamban_npc', 1.0, 1.0, 306 + OX, 225 + OY),   # на 20 px левее Майли: длинная подпись не уходит под кассу
         ('obj_bb_exit', 1.0, 1.0, 285 + OX, 544 + OY)]
INST += [('obj_wall', f'{(x1 - x0) / 32:.4f}', f'{(y1 - y0) / 32:.4f}', x0, y0) for x0, y0, x1, y1 in WALLS] + [('obj_bb_room', 1.0, 1.0, 0, 0)]
lay_i = s.index('"%Name":"Instances"'); lay_start = s.rfind('{"$GMRInstanceLayer"', 0, lay_i)
ins_i = s.index('"instances":[', lay_start) + len('"instances":[')
ids = []; add = ''
for o, sx, sy, x, y in INST:
    iid = 'inst_BB88_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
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

# ---------- нижний город: дом и дверь, убрать деревья на месте дома ----------
LT = f'{P}/rooms/rm_lower_town/rm_lower_town.yy'; s = open(LT).read()
for iid in ('inst_71AAF8B1', 'inst_1C52724D', 'inst_LT_041', 'inst_61BAF6E7', 'inst_3D30329A', 'inst_52998EC3', 'inst_70F3C704', 'inst_LT_037', 'inst_5C42BC31'):
    s = re.sub(r'\{"\$GMRInstance":"v4","%Name":"' + iid + r'",[^\n]*?"y":-?[\d.]+,\},', '', s)
    s = re.sub(r'\s*\{"name":"' + iid + r'","path":"rooms/rm_lower_town/rm_lower_town.yy",\},', '', s)
s = re.sub(r'\n[ \t]*\n', '\n', s)
def add_inst(layer, o, x, y):
    global s
    if f'"name":"{o}"' in s: return
    li = s.index(f'"%Name":"{layer}"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
    ii = s.index('"instances":[', ls) + len('"instances":[')
    iid = 'inst_LT88_' + uuid.uuid4().hex[:6].upper()
    s = s[:ii] + '\n        ' + T.format(i=iid, o=o, sx=1.0, sy=1.0, x=float(x), y=float(y)) + s[ii:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    s = s[:co] + f'\n    {{"name":"{iid}","path":"rooms/rm_lower_town/rm_lower_town.yy",}},' + s[co:]
add_inst('Decor', 'obj_lt_bamban_house', H_X, H_Y)
add_inst('Logic', 'obj_lt_bamban_door', H_X - 14, H_Y - 10)
open(LT, 'w').write(s)

# ---------- предметы, портрет ----------
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:60]); open(p, 'w').write(t.replace(old, new))
db = ''.join(f'    ds_map_add(global.item_database, "{iid}", {{ name: "{title}", category: "other", sell_price: {price // 2}, grow_days: 0, icon: spr_{iid}_icon }});   // ателье Бамбан (b88)\n' for iid, title, im, price in DRESSES + [CLOAK])
code('scripts/scr_storage/scr_storage.gml', '    ds_map_add(global.item_database, "glow_mushroom",', db + '    ds_map_add(global.item_database, "glow_mushroom",')
ic = ''.join(f'        case "{iid}": _spr = spr_{iid}_icon; break;   // ателье Бамбан (b88)\n' for iid, title, im, price in DRESSES + [CLOAK])
code('scripts/scr_storage/scr_storage.gml', '        case "glow_mushroom":      _spr = spr_opt("spr_glow_mushroom_icon"); break;\n',
     '        case "glow_mushroom":      _spr = spr_opt("spr_glow_mushroom_icon"); break;\n' + ic)
code('scripts/scr_dialog_draw_bg/scr_dialog_draw_bg.gml', '        case spr_inventor_portrait_anim:  return spr_inventor_face;',
     '        case spr_inventor_portrait_anim:  return spr_inventor_face;\n        case spr_bamban_portrait_anim:    return spr_bamban_face;    // Мадам Бамбан: 0/1 говорит, 2 моргает, 3 губы, 4 в сторону (b88)')
print('b88 ok', len(DECO), 'walls', len(WALLS))
