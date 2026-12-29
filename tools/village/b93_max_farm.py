# b93: утверждённое оформление фермы Макс (art_incoming/max_farm, 12-29) в rm_farm — по образцу obj_ltq_decor.
# - 16 спрайтов spr_mfq_* (12 предметов, мощение и тени 1280x720, мягкая и плотная тень Макс), один кадр, origin (0,0);
# - obj_mfq_decor (без спрайта и родителя, один экземпляр в (0,0) слоя farm_decor):
#   Create — земля на 2090/2080 и 87 предметов obj_mz_deco; Draw (глубина 1350) — тень под ногами Макс;
# - переносов и удалений нет, стены выключены (_use_walls = false), грядки и посадки не трогаются.
# python3 b93_max_farm.py <project> <art_incoming/max_farm>
import sys, os, re, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
ROOM = f'{P}/rooms/rm_farm/rm_farm.yy'

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for d in ('new', 'ground', 'fx'):
    for f in sorted(os.listdir(f'{A}/art/{d}')):
        if not f.endswith('.png'): continue
        im = Image.open(f'{A}/art/{d}/{f}').convert('RGBA'); b = im.getbbox() or (0, 0, im.width, im.height)
        gm_anim.sprite(P, f[:-4], [frames_of(im)], (0, 0), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

if os.path.exists(f'{P}/objects/obj_mfq_decor'): shutil.rmtree(f'{P}/objects/obj_mfq_decor')
gm_res.obj(P, 'obj_mfq_decor', None, None, {(0, 0, 'Create_0.gml'): open(f'{A}/gml/obj_mfq_decor_Create_0.gml').read(),
                                            (8, 0, 'Draw_0.gml'): open(f'{A}/gml/obj_mfq_decor_Draw_0.gml').read()}, solid=False)
gm_res.add_to_yyp(P, ['obj_mfq_decor'])

s = open(ROOM).read()
if 'objects/obj_mfq_decor/obj_mfq_decor.yy' not in s:
    T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"obj_mfq_decor","path":"objects/obj_mfq_decor/obj_mfq_decor.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,}},'
    iid = 'inst_MFQ93_' + uuid.uuid4().hex[:6].upper()
    li = s.index('"%Name":"farm_decor"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
    ii = s.index('"instances":[', ls) + len('"instances":[')
    s = s[:ii] + '\n        ' + T.format(i=iid) + s[ii:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()
    s = s[:ce] + f'\n    {{"name":"{iid}","path":"rooms/rm_farm/rm_farm.yy",}},' + s[ce:]
    open(ROOM, 'w').write(s)
print('b93 ok')
