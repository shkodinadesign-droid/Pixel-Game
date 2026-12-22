# Партия 58: первая вылазка — тропа за пещерой (12-17).
#  - rm_mystic_forest: справа от поляны с пещерой открыт проход к правому краю (тайлы тропы, стены, убраны
#    сосны и куст на пути), у края — переход obj_mystic_to_magic (проверка подготовки prep_gate — здесь).
#  - rm_magic_path (новая комната 1280x1600): вход слева, тропа поворачивает и ведёт вниз; внизу — obj_magic_path_end
#    (реплика Макс: дальше лес магии). Обратно — obj_magic_to_mystic у левого края.
# Запуск (GameMaker закрыт): python3 tools/village/b58_magic_path.py
import os, re, sys, random
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gmtiles
P = os.path.join(HERE, '..', '..', 'max_farm_demo')
SRC = 'rm_mystic_forest'; NEW = 'rm_magic_path'
EV = '{{"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":{n},"eventType":{t},"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",}},'
rnd = random.Random(58)

def rd(p): return open(os.path.join(P, p)).read()
def wr(p, s):
    os.makedirs(os.path.dirname(os.path.join(P, p)), exist_ok=True); open(os.path.join(P, p), 'w').write(s)

# ---------- объекты-переходы ----------
def make_obj(name, events):
    t = rd('objects/obj_mystic_exit/obj_mystic_exit.yy').replace('obj_mystic_exit', name)
    t = re.sub(r'"eventList":\[.*?\n  \],', '"eventList":[\n' + '\n'.join('    ' + EV.format(n=n, t=ty) for ty, n, _ in events) + '\n  ],', t, flags=re.S)
    if os.path.exists(os.path.join(P, f'objects/{name}')): return
    wr(f'objects/{name}/{name}.yy', t)
    for ty, n, code in events: wr(f'objects/{name}/{ {0: "Create", 3: "Step"}[ty] }_{n}.gml', code)

make_obj('obj_mystic_to_magic', [
    (0, 0, '''// ===== ИЗ ЧАЩИ С ПЕЩЕРОЙ ДАЛЬШЕ — В ЛЕС МАГИИ (тропа за пещерой, переход шагом вправо) =====
// Первая вылазка: проход открыт только при полной подготовке (prep_gate, scr_chapter2) — иначе Макс называет,
// чего не хватает, и остаётся. Потом — без проверок. Тропа и стены — tools/village/b58_magic_path.py.
door_init(1762, 384, 1792, 448, "right", rm_magic_path, MAGIC_PATH_SPAWN_X, MAGIC_PATH_SPAWN_Y, function() { return prep_gate(); });
'''), (3, 0, 'door_step();\n')])
make_obj('obj_magic_to_mystic', [
    (0, 0, '''// ===== С ТРОПЫ В ЛЕС МАГИИ ОБРАТНО В ЧАЩУ С ПЕЩЕРОЙ — переход шагом влево =====
door_init(0, 384, 30, 448, "left", rm_mystic_forest, 1730, 430);
'''), (3, 0, 'door_step();\n')])
make_obj('obj_magic_path_end', [
    (0, 0, '''// ===== НИЗ ТРОПЫ — НАЧАЛО ЛЕСА МАГИИ (CREATE) =====
// Пока дальше комнаты нет: у нижнего края Макс говорит, что впереди лес магии, и дальше не идёт (стена внизу).
said = false;
visible = false;
'''), (3, 0, '''// ===== НИЗ ТРОПЫ (STEP) — реплика Макс один раз за заход =====
if (said || !instance_exists(obj_max) || global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;
if (obj_max.bbox_bottom > y) {
    said = true;
    dialog_seq_start([
        forest_page("max", ["Деревья тут совсем другие...", "Кажется, отсюда и начинается лес магии."], 3),
        forest_page("max", ["Дальше пойду в следующий раз."])
    ], "");
}
''')])

# ---------- тайлы: автотайл по карте земли ----------
def autotile(W, H, dirt):
    D = lambda x, y: 0 <= x < W and 0 <= y < H and (x, y) in dirt
    out = []
    for y in range(H):
        for x in range(W):
            if D(x, y): t = 4
            else:
                n, s, w, e = D(x, y-1), D(x, y+1), D(x-1, y), D(x+1, y)
                if (n or s) and (w or e): t = 13                      # внутренний угол
                elif s: t = rnd.choice((7, 8))                         # над тропой — верхний край
                elif n: t = rnd.choice((5, 6))                         # под тропой — нижний край
                elif e: t = rnd.choice((11, 12))                       # слева от тропы
                elif w: t = rnd.choice((9, 10))                        # справа от тропы
                elif D(x-1, y-1) or D(x+1, y-1) or D(x-1, y+1) or D(x+1, y+1): t = 14   # внешний угол
                else: t = rnd.choice((1, 1, 1, 1, 2, 2, 3))
            out.append(t)
    return out
def edge_or_dirt(W, H, dirt):
    """клетки тропы и её края (проходимые)"""
    s = set()
    for (x, y) in dirt:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1): s.add((x + dx, y + dy))
    return s

# ---------- экземпляры ----------
src = rd(f'rooms/{SRC}/{SRC}.yy')
LINE_RE = r'(?m)^[ \t]*\{"\$GMRInstance":"v4","%Name":"(inst_\w+)"[^\n]*$'
def tpl(obj):
    for m in re.finditer(LINE_RE, src):
        if f'"objectId":{{"name":"{obj}",' in m.group(0): return m.group(0)
    raise KeyError(obj)
cnt = [0]
def inst(room, obj, x, y, sx=1.0, sy=1.0, prefix='inst_MP_'):
    cnt[0] += 1; name = f'{prefix}{cnt[0]:03d}'
    try: l = tpl(obj)
    except KeyError: l = tpl('obj_mystic_exit')                          # новые объекты — по шаблону перехода
    l = re.sub(r'"%Name":"inst_\w+"', f'"%Name":"{name}"', l); l = re.sub(r'"name":"inst_\w+"', f'"name":"{name}"', l)
    l = re.sub(r'"objectId":\{"name":"\w+","path":"objects/\w+/\w+\.yy",\}', f'"objectId":{{"name":"{obj}","path":"objects/{obj}/{obj}.yy",}}', l)
    l = re.sub(r'"scaleX":[-\d.]+', f'"scaleX":{float(sx)}', l); l = re.sub(r'"scaleY":[-\d.]+', f'"scaleY":{float(sy)}', l)
    l = re.sub(r'"x":[-\d.]+,"y":[-\d.]+', f'"x":{float(x)},"y":{float(y)}', l)
    return name, l

def set_layer(r, layer, lines):
    i = r.index(f'"%Name":"{layer}","depth"'); a = r.index('"instances":[', i) + len('"instances":[')
    b = r.index('\n      ],"layers"', a)
    return r[:a] + ''.join('\n' + l for l in lines) + r[b:]
def layer_lines(r, layer):
    i = r.index(f'"%Name":"{layer}","depth"'); a = r.index('"instances":[', i) + len('"instances":[')
    b = r.index('\n      ],"layers"', a)
    return [m.group(0) for m in re.finditer(LINE_RE, r[a:b])]
def set_order(r, room, names):
    a = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":['); b = r.index('\n  ],', a)
    return r[:a] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{room}/{room}.yy",}},' for n in names) + r[b:]
def all_names(r): return re.findall(r'"%Name":"(inst_\w+)","colour"', r)
def tiles_get(r):
    m = re.search(r'"TileCompressedData":\[(.*?)\]', r, re.S); w = int(re.search(r'"SerialiseWidth":(\d+)', r).group(1)); h = int(re.search(r'"SerialiseHeight":(\d+)', r).group(1))
    return gmtiles.decode([int(v) for v in re.findall(r'-?\d+', m.group(1))], w * h), w, h
def tiles_set(r, vals, w, h):
    enc = gmtiles.encode(vals)
    r = re.sub(r'"TileCompressedData":\[.*?\]', '"TileCompressedData":[\n          ' + ','.join(map(str, enc)) + ',\n        ]', r, count=1, flags=re.S)
    r = re.sub(r'"SerialiseHeight":\d+', f'"SerialiseHeight":{h}', r, count=1); r = re.sub(r'"SerialiseWidth":\d+', f'"SerialiseWidth":{w}', r, count=1)
    return r

# ===== 1. rm_mystic_forest: проход за пещерой =====
m = src
if 'obj_mystic_to_magic' not in m:
    v, W, H = tiles_get(m)
    def put(x, y, t): v[y * W + x] = t
    put(47, 10, 1)                                                     # одиночный кусок земли над тропой
    put(44, 11, 8)
    for x in range(45, W): put(x, 11, 7 if x % 2 else 8)
    for x in range(44, W): put(x, 12, 4); put(x, 13, 4)
    put(45, 14, 6)
    for x in range(46, W): put(x, 14, 5 if x % 2 else 6)
    m = tiles_set(m, v, W, H)
    # стены: правый край открыт на высоте тропы (y 352..480)
    def rescale(m, x, y, nx, ny, sx, sy):
        pat = re.compile(r'(\{"\$GMRInstance":"v4"[^\n]*"objectId":\{"name":"obj_forest_blocker"[^\n]*"scaleX":)[\d.]+(,"scaleY":)[\d.]+(,"x":)' + re.escape(f'{float(x)}') + r'(,"y":)' + re.escape(f'{float(y)}'))
        m2, n = pat.subn(lambda q: f'{q.group(1)}{float(sx)}{q.group(2)}{float(sy)}{q.group(3)}{float(nx)}{q.group(4)}{float(ny)}', m); assert n == 1, (x, y); return m2
    m = rescale(m, 1696, 256, 1696, 256, 3, 3)
    m = rescale(m, 1664, 416, 1664, 480, 1, 19)
    m = rescale(m, 1632, 448, 1632, 480, 1, 19)
    # убрать с пути сосны, куст и цветы
    for nm in ['inst_MF_64F61529', 'inst_MF_DF19C3C8', 'inst_MF_E625A90F', 'inst_MF_586EDDF0', 'inst_MYSTIC_PLANT_35', 'inst_MYSTIC_PLANT_33', 'inst_MF_04422692', 'inst_MF_74524BA3']:
        m, n = re.subn(r'\n[ \t]*\{"\$GMRInstance":"v4","%Name":"' + nm + r'"[^\n]*', '', m); assert n == 1, nm
        m = m.replace(f'\n    {{"name":"{nm}","path":"rooms/{SRC}/{SRC}.yy",}},', '')
    walls = layer_lines(m, 'Walls'); logic = layer_lines(m, 'Logic')
    n1, l1 = inst(SRC, 'obj_forest_blocker', 1696, 480, 3, 19, prefix='inst_MF58_')
    n2, l2 = inst(SRC, 'obj_mystic_to_magic', 1762, 384, prefix='inst_MF58_')
    m = set_layer(m, 'Walls', walls + [l1]); m = set_layer(m, 'Logic', logic + [l2])
    m = set_order(m, SRC, all_names(m))
    wr(f'rooms/{SRC}/{SRC}.yy', m)
    print('rm_mystic_forest: проход открыт')

# ===== 2. rm_magic_path =====
if not os.path.exists(os.path.join(P, f'rooms/{NEW}')):
    W, H = 40, 50
    dirt = set()
    for x in range(0, 22):
        for y in (12, 13): dirt.add((x, y))
    # вниз — с небольшим изгибом
    col = 20
    for y in range(12, H):
        if y == 24: col = 18
        if y == 36: col = 19
        for dx in (0, 1): dirt.add((col + dx, y))
        if y in (24, 36): dirt.update({(18, y), (19, y), (20, y), (21, y)})
    vals = autotile(W, H, dirt)
    walk = edge_or_dirt(W, H, dirt)
    r = src.replace(SRC, NEW)
    r = re.sub(r'"Height":\d+', f'"Height":{H*32}', r, count=1); r = re.sub(r'"Width":\d+', f'"Width":{W*32}', r, count=1)
    r = tiles_set(r, vals, W, H)
    # стены: все клетки вне тропы и её краёв, построчно, слитые вертикально
    runs = {}
    for y in range(H):
        x = 0
        while x < W:
            if (x, y) in walk: x += 1; continue
            x0 = x
            while x < W and (x, y) not in walk: x += 1
            runs.setdefault((x0, x), []).append(y)
    walls = []
    for (x0, x1), ys in runs.items():
        ys.sort(); s = ys[0]; p = ys[0]
        for yy in ys[1:] + [None]:
            if yy is not None and yy == p + 1: p = yy; continue
            walls.append((x0 * 32, s * 32, x1 - x0, p - s + 1)); s = p = yy if yy is not None else 0
    walls.append((-32, 0, 1, H)); walls.append((W * 32, 0, 1, H))        # за краями комнаты
    walls.append((0, H * 32, W, 1))
    wall_lines = [inst(NEW, 'obj_forest_blocker', x, y, sx, sy)[1] for x, y, sx, sy in walls]
    # деревья и растения: сосны в глубине, кусты и волшебные растения у края тропы
    def dist(x, y): return min(abs(x - a) + abs(y - b) for a, b in dirt)
    deco = []; taken = []
    def free(px, py, d):
        return all((px - a) ** 2 + (py - b) ** 2 >= d * d for a, b in taken)
    for _ in range(2600):
        tx, ty = rnd.randrange(W), rnd.randrange(H)
        if (tx, ty) in walk: continue
        dd = dist(tx, ty); px = tx * 32 + rnd.randint(4, 28); py = ty * 32 + rnd.randint(8, 30)
        if dd >= 3 and free(px, py, 58):
            deco.append(('obj_tree_pine', px, py)); taken.append((px, py))
        elif dd == 2 and free(px, py, 40):
            o = rnd.choice(['obj_forest_bush', 'obj_forest_bush', 'obj_mystic_tree_twisted_a', 'obj_mystic_tree_twisted_b',
                            'obj_mystic_berry_purple', 'obj_mystic_berry_teal', 'obj_mystic_moss_cap'])
            deco.append((o, px, py)); taken.append((px, py))
    for _ in range(60):                                                     # мелочь на краях тропы (не мешает)
        a, b = rnd.choice(sorted(walk - dirt))
        if b * 32 > H * 32 - 80: continue
        o = rnd.choice(['obj_mystic_bellflower', 'obj_mystic_fern_a', 'obj_mystic_fern_b', 'obj_mystic_stone_purple',
                        'obj_mystic_stone_blue', 'obj_mystic_stone_moss', 'obj_flower2', 'obj_flower3', 'obj_grass'])
        px, py = a * 32 + rnd.randint(6, 26), b * 32 + rnd.randint(10, 28)
        if free(px, py, 30): deco.append((o, px, py)); taken.append((px, py))
    deco.sort(key=lambda d: d[2])
    inst_lines = [inst(NEW, o, x, y)[1] for o, x, y in deco]
    # obj_max не ставим: Макс persistent, вторая копия давала два хотбара (12-18)
    logic_lines = [inst(NEW, 'obj_mystic_forest', 0, 0)[1], inst(NEW, 'obj_magic_to_mystic', 0, 384)[1],
                   inst(NEW, 'obj_magic_path_end', 0, H * 32 - 70)[1]]
    r = set_layer(r, 'Logic', logic_lines); r = set_layer(r, 'Instances', inst_lines)
    r = set_layer(r, 'Walls', wall_lines); r = set_layer(r, 'Decor', [])
    r = set_order(r, NEW, all_names(r))
    wr(f'rooms/{NEW}/{NEW}.yy', r)
    wr(f'rooms/{NEW}/RoomCreationCode.gml', '''// rm_magic_path — Creation Code
// Тропа за пещерой: вход слева (из чащи с пещерой) -> поворот -> вниз, к началу леса магии (tools/village/b58_magic_path.py).
room_speed = 60;
instance_activate_all();

if (variable_global_exists("paused"))     global.paused     = false;
if (variable_global_exists("cutscene"))   global.cutscene   = false;
if (variable_global_exists("input_lock")) global.input_lock = false;
''')
    print('rm_magic_path создана:', len(deco), 'растений,', len(walls), 'стен')

# ===== 3. yyp =====
y = rd('max_farm_demo.yyp')
for n in ['obj_mystic_to_magic', 'obj_magic_to_mystic', 'obj_magic_path_end']:
    if f'"name":"{n}"' not in y:
        y = y.replace('  "resources":[', f'  "resources":[\n    {{"id":{{"name":"{n}","path":"objects/{n}/{n}.yy",}},}},', 1)
if f'"name":"{NEW}"' not in y:
    a = f'    {{"id":{{"name":"{SRC}","path":"rooms/{SRC}/{SRC}.yy",}},}},'
    assert a in y; y = y.replace(a, a + f'\n    {{"id":{{"name":"{NEW}","path":"rooms/{NEW}/{NEW}.yy",}},}},', 1)
    a = f'    {{"roomId":{{"name":"{SRC}","path":"rooms/{SRC}/{SRC}.yy",}},}},'
    assert a in y; y = y.replace(a, a + f'\n    {{"roomId":{{"name":"{NEW}","path":"rooms/{NEW}/{NEW}.yy",}},}},', 1)
wr('max_farm_demo.yyp', y)
print('yyp обновлён')
