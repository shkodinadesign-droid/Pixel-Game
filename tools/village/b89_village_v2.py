# b89: центр деревни по утверждённому эскизу V2 (art_incoming/village_v2, 12-29).
# - edits: двор Джастина на 64 px выше (дом, дверь, конюшня, изгороди, бочка, ящик, листья), скрыты 1 куст и 5 пучков травы;
# - выключен старый слой village_plaza_ring_32; земля spr_vc_ground_detail (635) и spr_vc_ground_shading (634);
# - additions: 125 украшений (без клумбы id 106 — «некрасивый куст» между двумя скамейками у дома Мэгги, по просьбе автора).
#   Спрайты, у которых в проекте есть объект (деревья, ограды, кусты, горшки, фонари) — экземпляры этих объектов
#   (их маски у основания); новые spr_vc_* — obj_mz_deco через obj_vc_decor, крупным — obj_wall у основания;
# - фонтан полупрозрачный, когда Макс за ним; конюшня x0.875 в коде obj_justin_stable (S(v) = floor(v*s+0.5)).
# python3 b89_village_v2.py <project> <art_incoming/village_v2>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
ROOM = f'{P}/rooms/rm_village/rm_village.yy'
pl = json.load(open(f'{A}/placement.json'))
SKIP_IDS = {106}

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, im):
    b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, name, [frames_of(im)], (0, 0), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))
for f in sorted(os.listdir(f'{A}/art')):
    if f.endswith('.png'): spr(f[:-4], Image.open(f'{A}/art/{f}').convert('RGBA'))

# ---------- спрайт -> объект проекта ----------
OBJ = {}
for d in sorted(os.listdir(f'{P}/objects')):
    if not os.path.isfile(f'{P}/objects/{d}/{d}.yy'): continue
    t = open(f'{P}/objects/{d}/{d}.yy').read(); m = re.search(r'"spriteId":\{\s*"name":"([^"]+)"', t)
    if m and d.startswith(('obj_vn_', 'obj_village3_', 'obj_village_lamp', 'obj_village_flower_bed')): OBJ.setdefault(m.group(1), d)

# ---------- комната ----------
s = open(ROOM).read()
def inst_re(name): return re.compile(r'(\{"\$GMRInstance":"v4","%Name":"' + name + r'",[^\n]*?"x":)(-?[\d.]+)(,"y":)(-?[\d.]+)(,\},)')
for e in pl['edits']:
    m = inst_re(e['id']).search(s); assert m, e['id']
    if e['to'] is None:                                   # скрыть декор вместе с коллизией — убрать экземпляр
        s = s[:m.start()] + s[m.end():]
        s = re.sub(r'\s*\{"name":"' + e['id'] + r'","path":"rooms/rm_village/rm_village.yy",\},', '', s)
    else:
        s = s[:m.start()] + m.group(1) + f'{float(e["to"][0])}' + m.group(3) + f'{float(e["to"][1])}' + m.group(5) + s[m.end():]
s = re.sub(r'\n[ \t]*\n', '\n', s)
i = s.index('"%Name":"village_plaza_ring_32"'); j = s.index('"visible":', i)
if s[j:j + 14] == '"visible":true': s = s[:j] + '"visible":false' + s[j + 14:]

T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":{sx},"scaleY":{sy},"x":{x},"y":{y},}},'
INST = []; DECO = []; WALLS = []
SOLID = {   # spr_vc_*: (отступ по бокам, высота основания) — твёрдое только основание
    'spr_vc_bench': (4, 12), 'spr_vc_cafe': (10, 22), 'spr_vc_clock': (14, 10), 'spr_vc_florist': (6, 16),
    'spr_vc_lamp': (26, 10), 'spr_vc_mail': (6, 10), 'spr_vc_sign': (10, 8), 'spr_vc_topiary': (8, 10), 'spr_vc_flowers': (4, 12)}
for a in pl['additions']:
    if a['id'] in SKIP_IDS: continue
    n = a['sprite']
    if n in OBJ:
        INST.append((OBJ[n], float(a['scaleX']), 1.0, float(a['x']), float(a['y'])))
    else:
        DECO.append((n, a['x'], a['y'], a['depth_ref']))
        l, t, w, h = a['left'], a['top'], a['width'], a['height']
        if n in SOLID:
            px, bh = SOLID[n]; WALLS.append((l + px, t + h - bh, l + w - px, t + h))
        if n == 'spr_vc_fountain':                        # узкая маска у основания чаши
            WALLS.append((l + 14, t + h - 24, l + w - 14, t + h - 2))
fx = next(a for a in pl['additions'] if a['sprite'] == 'spr_vc_fountain')
deco_txt = ',\n'.join(f'    [{n}, {x}, {y}, {d}]' for n, x, y, d in DECO)
create = f'''// ===== ЦЕНТР ДЕРЕВНИ V2 (CREATE), b89 — эскиз art_incoming/village_v2 =====
// Земля: spr_vc_ground_detail (глубина 635) и запечённое затенение spr_vc_ground_shading (634) — над тайлами, под мостом.
// Новые украшения spr_vc_* (фонари, часы, кафе, скамейки, клумбы, тележка цветочницы, флажки, фонтан...) — obj_mz_deco
// с глубиной по ногам из эскиза; препятствия — obj_wall у основания (в комнате). Фонтан — полупрозрачный, когда Макс за ним.
var _g = instance_create_depth(0, 0, 635, obj_mz_deco); _g.sprite_index = spr_vc_ground_detail;
var _s = instance_create_depth(0, 0, 634, obj_mz_deco); _s.sprite_index = spr_vc_ground_shading;
fountain = noone;
var _d = [
{deco_txt}
];
for (var i = 0; i < array_length(_d); i++) {{
    var _o = instance_create_depth(_d[i][1], _d[i][2], _d[i][3], obj_mz_deco);
    _o.sprite_index = _d[i][0];
    if (_d[i][0] == spr_vc_fountain) fountain = _o;
}}
'''
step = f'''// ===== ЦЕНТР ДЕРЕВНИ V2 (STEP): Макс за фонтаном — верх фонтана полупрозрачный =====
if (!instance_exists(fountain) || !instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
var _behind = _fx > {fx["left"] - 6} && _fx < {fx["left"] + fx["width"] + 6} && _fy > {fx["top"]} && _fy < {fx["top"] + fx["height"] - 24};
fountain.image_alpha = lerp(fountain.image_alpha, _behind ? 0.55 : 1, 0.2);
'''
if os.path.exists(f'{P}/objects/obj_vc_decor'): shutil.rmtree(f'{P}/objects/obj_vc_decor')
gm_res.obj(P, 'obj_vc_decor', None, None, {(0, 0, 'Create_0.gml'): create, (3, 0, 'Step_0.gml'): step}, solid=False)
gm_res.add_to_yyp(P, ['obj_vc_decor'])
INST += [('obj_wall', f'{(x1 - x0) / 32:.4f}', f'{(y1 - y0) / 32:.4f}', float(x0), float(y0)) for x0, y0, x1, y1 in WALLS]
INST += [('obj_vc_decor', 1.0, 1.0, 0.0, 0.0)]
li = s.index('"%Name":"village_concept"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
ii = s.index('"instances":[', ls) + len('"instances":[')
ids = []; add = ''
for o, sx, sy, x, y in INST:
    iid = 'inst_VC89_' + uuid.uuid4().hex[:6].upper(); ids.append(iid)
    add += '\n        ' + T.format(i=iid, o=o, sx=sx, sy=sy, x=x, y=y)
s = s[:ii] + add + s[ii:]
co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()
s = s[:ce] + ''.join(f'\n    {{"name":"{i}","path":"rooms/rm_village/rm_village.yy",}},' for i in ids) + s[ce:]
open(ROOM, 'w').write(s)

# ---------- двери Джастина ----------
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:70]); open(p, 'w').write(t.replace(old, new))
code('objects/obj_justin_house_door/Create_0.gml', 'door_init(368, 248, 408, 290, "up", rm_justin_house, 464, 381);',
     'door_init(368, 184, 408, 226, "up", rm_justin_house, 464, 381);   // b89: двор Джастина на 64 px выше (эскиз V2)')
code('objects/obj_justin_house_exit/Create_0.gml', 'door_init(448, 440, 512, 478, "down", rm_village, 372, 246);',
     'door_init(448, 440, 512, 478, "down", rm_village, 372, 182);   // b89: дом на 64 px выше')

# ---------- конюшня x0.875: всё от x,y через S(v) ----------
C = 'objects/obj_justin_stable/Create_0.gml'
code(C, '''ch2_init();
depth = -(y + 126);
HX = [x + 66, x + 144, x + 222];''', '''// b89: конюшня меньше — локальный масштаб SC (эскиз V2). Смещения от x,y — через S(v), люди и сердечко не масштабируются.
ch2_init();
SC = 0.875;
S = function(_v) { return floor(_v * SC + 0.5); };
U = [66, 144, 222];                          // центры стойл в исходных координатах спрайта
HX = [x + S(U[0]), x + S(U[1]), x + S(U[2])];
HORSE_X = [x + S(U[0] - 28), x + S(U[1] - 28), x + S(U[2] - 28)];   // лошадь и зона выбора стойла
PET_X   = [x + S(U[0] - 26), x + S(U[1] - 26), x + S(U[2] - 26)];   // ноги при ласке (Джастин и Макс)
TREAT_X = [x + S(U[0] - 31), x + S(U[1] - 31), x + S(U[2] - 31)];   // ноги Макс при угощении
FEET_Y  = y + S(126);
depth = -FEET_Y;''')
code(C, 'jx = HX[0] - 26; jy = y + 126; jdir = 1; jframe = 0;', 'jx = PET_X[0]; jy = FEET_Y; jdir = 1; jframe = 0;')
code(C, '''var _w = instance_create_depth(x, y + 64, 0, obj_wall);
_w.image_xscale = 300 / sprite_get_width(spr_wall); _w.image_yscale = (120 - 64) / sprite_get_height(spr_wall);''',
'''var _w = instance_create_depth(x, y + S(64), 0, obj_wall);
_w.image_xscale = S(300) / sprite_get_width(spr_wall); _w.image_yscale = (S(120) - S(64)) / sprite_get_height(spr_wall);''')
code(C, '    mx_tx = HX[_s] - (_kind == "pet" ? 26 : 31) - 16; mx_ty = y + 126 - 48;',
        '    mx_tx = (_kind == "pet" ? PET_X[_s] : TREAT_X[_s]) - 16; mx_ty = FEET_Y - 48;')
code(C, '// Стойло i = 0,1,2 (Белок, Корица, Черныш): центр X = x+66+78*i;', '// (до b89, без масштаба) Стойло i = 0,1,2 (Белок, Корица, Черныш): центр X = x+66+78*i;')
D = 'objects/obj_justin_stable/Draw_0.gml'
open(f'{P}/{D}', 'w').write('''// ===== КОНЮШНЯ (DRAW): здание -> лошади -> кормушки -> ведро и сено, всё x SC (b89); Джастин и Макс — свои объекты =====
draw_sprite_ext(spr_js_stable, 0, x, y, SC, SC, 0, c_white, 1);
for (var i = 0; i < 3; i++) {
    var _spr = horse_eat[i], _f = floor(eat_t[i] * 8) mod 16;
    if (i == mx_stall && mx_state == "act") { _spr = (mx_kind == "pet") ? horse_pet[i] : horse_treat[i]; _f = min(15, floor(mx_t * 8)); }
    else if (i == petting) { _spr = horse_pet[i]; _f = min(15, floor(st_t * 8)); }
    draw_sprite_ext(_spr, _f, HORSE_X[i], y + S(44), SC, SC, 0, c_white, 1);
}
for (var i = 0; i < 3; i++) draw_sprite_ext(spr_js_manger, 0, x + S(U[i] - 29), y + S(100), SC, SC, 0, c_white, 1);
draw_sprite_ext(spr_js_bucket, 0, x, y + S(102), SC, SC, 0, c_white, 1);
draw_sprite_ext(spr_js_hay, 0, x + S(254), y + S(89), SC, SC, 0, c_white, 1);
''')
St = 'objects/obj_justin_stable/Step_0.gml'
code(St, '''    if (_fy >= y + 118 && _fy <= y + 190)
        for (var i = 0; i < 3; i++) { var _d = abs(_fx - (HX[i] - 28)); if (_d < 40 && _d < _bd) { _bd = _d; near_stall = i; } }''',
'''    if (_fy >= y + S(118) && _fy <= y + S(190))
        for (var i = 0; i < 3; i++) { var _d = abs(_fx - HORSE_X[i]); if (_d < S(40) && _d < _bd) { _bd = _d; near_stall = i; } }''')
code(St, '    jx = HX[_a] - 26; jy = y + 126; jdir = 1; jframe = 0;\n    st_t += DT;', '    jx = PET_X[_a]; jy = FEET_Y; jdir = 1; jframe = 0;\n    st_t += DT;')
code(St, '    jx = HX[_a] - 26; jy = y + 126; jdir = 1;\n    st_t += DT;\n    jframe = min', '    jx = PET_X[_a]; jy = FEET_Y; jdir = 1;\n    st_t += DT;\n    jframe = min')
code(St, '    var _ax = HX[_a] - 26, _bx = HX[_b] - 26;', '    var _ax = PET_X[_a], _bx = PET_X[_b];')
code(St, '    var _nx = lerp(_ax, _bx, _nt), _ny = y + 126 + 24 * sin(pi * _nt);', '    var _nx = lerp(_ax, _bx, _nt), _ny = FEET_Y + S(24) * sin(pi * _nt);')
M = 'objects/obj_js_maxact/Draw_0.gml'
code(M, '    draw_sprite(spr_mxs_friendship, _f, o.HX[o.mx_stall] - 2, o.y + 44 + 1);          // сердечко над лошадью',
        '    draw_sprite(spr_mxs_friendship, _f, o.HX[o.mx_stall] - 2, o.y + o.S(44) + 1);     // сердечко над лошадью (размер прежний)')
code(M, '    var _hx = o.HX[o.near_stall] - 16, _hy = o.y + 40;', '    var _hx = o.HX[o.near_stall] - 16, _hy = o.y + o.S(40);')
print('b89 ok: inst', len(INST), 'deco', len(DECO), 'walls', len(WALLS))
