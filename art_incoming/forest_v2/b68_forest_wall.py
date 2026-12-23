#!/usr/bin/env python3
# b68: лес магии rm_magic_path — плотная стена деревьев, чистые опушки, волшебные деревья, неровная тропа (12-23).
#  Берёт готовую раскладку b68_layout.json (лежит рядом со скриптом).
#  Меняет: деревья obj_mf_oak/fir/bare_*, подлесок, слой тайлов GroundPath, порядок создания экземпляров.
#  НЕ трогает: стены obj_forest_blocker, врагов, Пуфа, Гилберта, сундуки, указатели, руны, брёвна, ветви, огоньки,
#  слои GroundMeadow и Ground, переходы и остальные комнаты. Новых ресурсов не создаёт.
# Запуск (GameMaker закрыт):  python3 b68_forest_wall.py <папка max_farm_demo> [--check]
#  --check — только проверить и показать, что изменится, ничего не записывая.
import json, os, re, sys, shutil, collections
HERE = os.path.dirname(os.path.abspath(__file__))
args = [a for a in sys.argv[1:] if not a.startswith('--')]; CHECK = '--check' in sys.argv
if len(args) != 1: sys.exit('Укажи папку max_farm_demo')
P = os.path.abspath(args[0]); ROOM = 'rm_magic_path'; RP = f'{P}/rooms/{ROOM}/{ROOM}.yy'
L = json.load(open(f'{HERE}/b68_layout.json', encoding='utf-8'))
r = open(RP, encoding='utf-8', newline='').read(); src = r
load = lambda s: json.loads(re.sub(r',(\s*[}\]])', r'\1', s))
if 'inst_B68_' in r: sys.exit('b68 уже применён')
old = load(r)

REMOVE = re.compile(r'^obj_(mf_(oak|fir|bare)_[abc]|mf_(grass|grass_high|bush|berries|shrub|stones|rock|mushrooms|moss|bells)'
                    r'|mp_(thorns_[ab]|bramble_berry|bells|mushrooms|goldberry))$')
def decode(a, n):
    o, i = [], 0
    while i < len(a) and len(o) < n:
        c = a[i]; i += 1
        if c < 0: o += [a[i]] * -c; i += 1
        else: o += a[i:i + c]; i += c
    return o
def encode(v):
    o, i, n = [], 0, len(v)
    while i < n:
        j = i
        while j + 1 < n and v[j + 1] == v[i]: j += 1
        if j > i: o += [-(j - i + 1), v[i]]; i = j + 1; continue
        k, lit = i, []
        while k < n and not (k + 1 < n and v[k + 1] == v[k]): lit.append(v[k]); k += 1
        o += [len(lit)] + lit; i = k
    return o
N = L['width'] * L['height']
tiles = {l['name']: l for l in old['layers'] if 'tiles' in l}
if decode(tiles['GroundPath']['tiles']['TileCompressedData'], N) != L['path_before']:
    sys.exit('Тропа в комнате уже изменена вручную: раскладка рассчитана на версию коммита 21f6fdc. Остановлено.')
for o in sorted({i['obj'] for i in L['instances']}):
    if not os.path.exists(f'{P}/objects/{o}/{o}.yy'): sys.exit('Нет объекта ' + o)

# 1. убрать старые деревья и подлесок
drop = [i['name'] for l in old['layers'] for i in l.get('instances', []) if REMOVE.match(i['objectId']['name'])]
ds = set(drop); out = []
for line in r.split('\n'):
    m = re.search(r'"%Name":"([^"]+)"', line)
    if m and m.group(1) in ds and '"$GMRInstance"' in line: continue
    m = re.match(r'\s*\{"name":"([^"]+)","path":"rooms/', line)
    if m and m.group(1) in ds: continue
    out.append(line)
r = '\n'.join(out)

# 2. поставить новые
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":%d,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%.1f,"scaleY":1.0,"x":%.1f,"y":%.1f,},')
add = collections.defaultdict(list); names = []
for k, i in enumerate(L['instances']):
    nm = f'inst_B68_{k:04d}'; names.append(nm); R, G, B = i['rgb']; o = i['obj']
    add[i['layer']].append(TPL % (nm, 0xFF000000 | B << 16 | G << 8 | R, nm, o, o, o, i['sx'], i['x'], i['y']))
for layer, items in add.items():
    a = r.index(f'"%Name":"{layer}"'); b = r.index('"instances":[', a) + len('"instances":[')
    r = r[:b] + ''.join('\n        ' + s for s in items) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{ROOM}/{ROOM}.yy",}},' for n in names) + r[b:]

# 3. тропа
a = r.index('"%Name":"GroundPath"'); b = r.index('"TileCompressedData":[', a) + len('"TileCompressedData":['); c = r.index(']', b)
r = r[:b] + '\n          ' + ','.join(map(str, encode(L['path']))) + ',\n        ' + r[c:]

# 4. проверка результата
new = load(r)
inst = lambda d: {i['name']: i for l in d['layers'] for i in l.get('instances', [])}
A, B = inst(old), inst(new); order = [i['name'] for i in new['instanceCreationOrder']]
assert set(B) == (set(A) - ds) | set(names) and all(A[n] == B[n] for n in set(A) - ds), 'изменились чужие экземпляры'
assert len(order) == len(set(order)) and set(order) == set(B), 'порядок создания не совпал'
nt = {l['name']: l for l in new['layers'] if 'tiles' in l}
assert decode(nt['GroundPath']['tiles']['TileCompressedData'], N) == L['path']
assert all(nt[k] == tiles[k] for k in tiles if k != 'GroundPath')
print(f'убрано {len(drop)}, поставлено {len(names)}, осталось на местах {len(A) - len(drop)}, всего {len(B)}')
if CHECK: print('--check: файл не изменён'); sys.exit()
if open(RP, encoding='utf-8', newline='').read() != src: sys.exit('Комната изменилась во время работы скрипта')
open(RP, 'w', encoding='utf-8', newline='').write(r); print('записано', RP)
