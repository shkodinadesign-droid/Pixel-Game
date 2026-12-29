# b91: утверждённый Нижний город (art_incoming/lower_town, 12-29) в rm_lower_town.
# - 15 новых спрайтов (art/new — 13 предметов, art/ground — мощение и тени), один кадр, origin (0,0);
# - edits: 53 переноса и 5 удалений кустов по ID (сверены с объектом и исходной позицией);
# - obj_ltq_decor (без спрайта и родителя, один экземпляр в (0,0) слоя Logic): Create — из gml/obj_ltq_decor_Create_0.gml
#   (земля на 390/380, 118 украшений obj_mz_deco, 69 узких obj_wall у оснований);
# - obj_lt_ambient: воробьи на доске у лечебницы — slots (779,238), (815,238);
# - obj_lt_bees: три пчелы над новыми ульями (дописано в конец Draw_0 один раз).
# python3 b91_lower_town.py <project> <art_incoming/lower_town>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
ROOM = f'{P}/rooms/rm_lower_town/rm_lower_town.yy'
pl = json.load(open(f'{A}/placement.json'))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for d in ('new', 'ground'):
    for f in sorted(os.listdir(f'{A}/art/{d}')):
        if not f.endswith('.png'): continue
        im = Image.open(f'{A}/art/{d}/{f}').convert('RGBA'); b = im.getbbox() or (0, 0, im.width, im.height)
        gm_anim.sprite(P, f[:-4], [frames_of(im)], (0, 0), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

s = open(ROOM).read()
def inst_re(name): return re.compile(r'\{"\$GMRInstance":"v4","%Name":"' + name + r'",[^\n]*?"objectId":\{"name":"([^"]+)",[^\n]*?"x":(-?[\d.]+),"y":(-?[\d.]+),\},')
moved = removed = skipped = 0
for e in pl['edits']:
    m = inst_re(e['id']).search(s)
    if not m: print('нет экземпляра', e['id']); continue
    assert m.group(1) == e['object'], (e, m.group(1))
    x, y = float(m.group(2)), float(m.group(3))
    if e['to'] is None:
        s = s[:m.start()] + s[m.end():]
        s = re.sub(r'\s*\{"name":"' + e['id'] + r'","path":"rooms/rm_lower_town/rm_lower_town.yy",\},', '', s); removed += 1
    elif abs(x - e['to'][0]) < 1 and abs(y - e['to'][1]) < 1: skipped += 1   # уже на месте
    else:
        assert abs(x - e['from'][0]) < 1 and abs(y - e['from'][1]) < 1, (e, x, y)
        blk = m.group(0); nb = re.sub(r'"x":-?[\d.]+,"y":-?[\d.]+,\},$', f'"x":{float(e["to"][0])},"y":{float(e["to"][1])},}},', blk)
        s = s[:m.start()] + nb + s[m.end():]; moved += 1
s = re.sub(r'\n[ \t]*\n', '\n', s)

# obj_ltq_decor — по модели obj_vc_decor
if os.path.exists(f'{P}/objects/obj_ltq_decor'): shutil.rmtree(f'{P}/objects/obj_ltq_decor')
gm_res.obj(P, 'obj_ltq_decor', None, None, {(0, 0, 'Create_0.gml'): open(f'{A}/gml/obj_ltq_decor_Create_0.gml').read()}, solid=False)
gm_res.add_to_yyp(P, ['obj_ltq_decor'])
if '"obj_ltq_decor"' not in s.split('"layers"')[1] or 'objects/obj_ltq_decor/obj_ltq_decor.yy' not in s:
    T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"obj_ltq_decor","path":"objects/obj_ltq_decor/obj_ltq_decor.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,}},'
    iid = 'inst_LTQ91_' + uuid.uuid4().hex[:6].upper()
    li = s.index('"%Name":"Logic"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
    ii = s.index('"instances":[', ls) + len('"instances":[')
    s = s[:ii] + '\n        ' + T.format(i=iid) + s[ii:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()
    s = s[:ce] + f'\n    {{"name":"{iid}","path":"rooms/rm_lower_town/rm_lower_town.yy",}},' + s[ce:]
open(ROOM, 'w').write(s)

def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:70]); open(p, 'w').write(t.replace(old, new))
code('objects/obj_lt_ambient/Create_0.gml', 'slots = [[862, 316], [898, 316]];',
     'slots = [[779, 238], [815, 238]];   // b91: верхняя планка доски у лечебницы (доска в 800,320)')
code('objects/obj_lt_ambient/Create_0.gml', '// доска стоит в комнате на (880, 404), низ по центру, спрайт 86x92 -> верхняя планка на y ~316',
     '// доска стоит в комнате на (800, 320), низ по центру, спрайт 86x92 -> верхняя планка на y ~238 (b91; было 880,404 -> 316)')
bp = f'{P}/objects/obj_lt_bees/Draw_0.gml'; bt = open(bp).read()
if '_ltq_hives' not in bt:
    open(bp, 'w').write(bt.rstrip('\n') + '\n\n// ===== b91: три пчелы над ульями пасеки (утверждённый Нижний город) =====\n' + open(f'{A}/gml/obj_lt_bees_Draw_0_APPEND.gml').read())
print('b91 ok: moved', moved, 'removed', removed, 'skipped', skipped)
