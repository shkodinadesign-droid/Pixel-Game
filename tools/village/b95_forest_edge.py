# b95: утверждённый дневной вид Предлесья (art_incoming/forest_edge, 12-29) в rm_forest_entrance — как ферма (b93).
# - 30 спрайтов spr_feq_*: 16 предметов, 2 слоя земли, 3 слоя света, 4 ореола, 4 искры, полоса теней spr_feq_contact (23 кадра 40x12);
# - obj_feq_decor (без спрайта и родителя, один экземпляр в (0,0) слоя Logic): Create — 188 деталей obj_mz_deco
#   (земля, 137 предметов, небо/солнце/дымка, 46 огоньков); Draw (370) — тени под ягодами, грибами, ежами и лягушонком;
# - obj_forest_sign: в Предлесье доска рисуется в 1x (маска прежняя 0.59), глубина -925.
# Переносов и удалений нет, стены выключены (_use_walls = false).
# python3 b95_forest_edge.py <project> <art_incoming/forest_edge>
import sys, os, re, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
ROOM = f'{P}/rooms/rm_forest_entrance/rm_forest_entrance.yy'

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def bbox(im):
    b = im.getbbox() or (0, 0, im.width, im.height); return (b[0], b[1], b[2] - 1, b[3] - 1)
for d in ('new', 'ground', 'fx'):
    for f in sorted(os.listdir(f'{A}/art/{d}')):
        if not f.endswith('.png'): continue
        im = Image.open(f'{A}/art/{d}/{f}').convert('RGBA')
        m = re.match(r'(.+)_strip(\d+)$', f[:-4])
        if m:                                                        # полоса: кадры слева направо, без отступов
            n = int(m.group(2)); w = im.width // n
            fr = [frames_of(im.crop((i * w, 0, (i + 1) * w, im.height))) for i in range(n)]
            gm_anim.sprite(P, m.group(1), fr, (0, 0), (0, 0, w - 1, im.height - 1), 0, ('Sprites', 'folders/Sprites.yy'))
        else:
            gm_anim.sprite(P, f[:-4], [frames_of(im)], (0, 0), bbox(im), 1, ('Sprites', 'folders/Sprites.yy'))

if os.path.exists(f'{P}/objects/obj_feq_decor'): shutil.rmtree(f'{P}/objects/obj_feq_decor')
gm_res.obj(P, 'obj_feq_decor', None, None, {(0, 0, 'Create_0.gml'): open(f'{A}/gml/obj_feq_decor_Create_0.gml').read(),
                                            (8, 0, 'Draw_0.gml'): open(f'{A}/gml/obj_feq_decor_Draw_0.gml').read()}, solid=False)
gm_res.add_to_yyp(P, ['obj_feq_decor'])

s = open(ROOM).read()
if 'objects/obj_feq_decor/obj_feq_decor.yy' not in s:
    T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"obj_feq_decor","path":"objects/obj_feq_decor/obj_feq_decor.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,}},'
    iid = 'inst_FEQ95_' + uuid.uuid4().hex[:6].upper()
    li = s.index('"%Name":"Logic"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
    ii = s.index('"instances":[', ls) + len('"instances":[')
    s = s[:ii] + '\n        ' + T.format(i=iid) + s[ii:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()
    s = s[:ce] + f'\n    {{"name":"{iid}","path":"rooms/rm_forest_entrance/rm_forest_entrance.yy",}},' + s[ce:]
    open(ROOM, 'w').write(s)

sc = f'{P}/objects/obj_forest_sign/Create_0.gml'; c = open(sc).read()
if 'depth = -925' not in c: open(sc, 'w').write(c.rstrip('\n') + '\n// b95: в Предлесье доска на (192,864) рисуется в 1x — глубина по утверждённой расстановке\n' + open(f'{A}/gml/obj_forest_sign_Create_0_append.gml').read())
sd = f'{P}/objects/obj_forest_sign/Draw_0.gml'; d = open(sd).read()
NEW = ('if (room == rm_forest_entrance && x == 192 && y == 864) {   // b95: в Предлесье — 1x, маска прежняя (0.59)\n'
       '    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, image_angle, image_blend, image_alpha);\n'
       '} else {\n    draw_self();\n}\n')
if NEW not in d:
    assert d.count('\ndraw_self();\n') == 1; open(sd, 'w').write(d.replace('\ndraw_self();\n', '\n' + NEW, 1))
print('b95 ok')
