# b99: утверждённое оформление боевого магического леса (rm_magic_path, art_incoming/magic_forest, 12-29) — как Роща (b98).
# - 52 спрайта spr_mpb_* с origin из placement.json (предметы — середина нижнего ряда, четверти слоёв — (0,0));
# - obj_mpb_decor (Logic, (0,0), последним): Create — 229 проходимых деталей obj_mz_deco, глубина указателя inst_B66P_0006,
#   579 огней; End Step — арка M002 и коряга M033 приглушаются, пока под ними Макс, Пуф или активный враг;
#   Draw — тень Макс; Draw End — сумерки, лунные лучи, свет, искры, дым, ветви, глаза в чаще;
# - obj_mystic_forest/Draw_73: ветка b98 (только светлячки) — и для rm_magic_path при наличии obj_mpb_decor.
# Бой, Пуф, Гилберт, Мазагор, сундуки, Мау и переходы не меняются.
# python3 b99_magic_path.py <project> <art_incoming/magic_forest>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
ROOM = f'{P}/rooms/rm_magic_path/rm_magic_path.yy'
pl = json.load(open(f'{A}/placement.json'))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
assets = pl['assets'] if isinstance(pl['assets'], dict) else {a['name']: a for a in pl['assets']}
n = 0
for name, a in assets.items():
    if not a.get('import', True) or not a.get('file', '').startswith('art/'): continue
    im = Image.open(f'{A}/{a["file"]}').convert('RGBA'); b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, name, [frames_of(im)], tuple(a['origin']), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))
    n += 1
assert n == 52, n

if os.path.exists(f'{P}/objects/obj_mpb_decor'): shutil.rmtree(f'{P}/objects/obj_mpb_decor')
G = f'{A}/gml'
gm_res.obj(P, 'obj_mpb_decor', None, None, {(0, 0, 'Create_0.gml'): open(f'{G}/obj_mpb_decor_Create_0.gml').read(),
                                            (3, 2, 'Step_2.gml'): open(f'{G}/obj_mpb_decor_Step_2.gml').read(),
                                            (8, 0, 'Draw_0.gml'): open(f'{G}/obj_mpb_decor_Draw_0.gml').read(),
                                            (8, 73, 'Draw_73.gml'): open(f'{G}/obj_mpb_decor_Draw_73.gml').read()}, solid=False)
gm_res.add_to_yyp(P, ['obj_mpb_decor'])

s = open(ROOM).read()
if 'objects/obj_mpb_decor/obj_mpb_decor.yy' not in s:
    T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"obj_mpb_decor","path":"objects/obj_mpb_decor/obj_mpb_decor.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,}},'
    iid = 'inst_MPB99_' + uuid.uuid4().hex[:6].upper()
    li = s.index('"%Name":"Logic"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
    ii = s.index('"instances":[', ls) + len('"instances":[')
    s = s[:ii] + '\n        ' + T.format(i=iid) + s[ii:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()
    s = s[:ce] + f'\n    {{"name":"{iid}","path":"rooms/rm_magic_path/rm_magic_path.yy",}},' + s[ce:]
    open(ROOM, 'w').write(s)

dp = f'{P}/objects/obj_mystic_forest/Draw_73.gml'; d = open(dp).read()
OLD = 'if (room == rm_mystic_forest && instance_exists(obj_mfqwood_decor)) {\n'
NEW = ('// b99: та же ветка — и для боевой тропы с obj_mpb_decor (свет и сумрак рисует контроллер)\n'
       'if ((room == rm_mystic_forest && instance_exists(obj_mfqwood_decor)) ||\n'
       '    (room == rm_magic_path && instance_exists(obj_mpb_decor))) {\n')
if NEW not in d:
    assert d.count(OLD) == 1; open(dp, 'w').write(d.replace(OLD, NEW))
print('b99 ok')
