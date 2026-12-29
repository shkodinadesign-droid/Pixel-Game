# b101: пещера Глиняного стража (rm_cave_arena) по утверждённому кадру пробуждения (art_incoming/clay_guardian, 12-29).
# - 214 однокадровых спрайтов spr_cga_* из art/ по assets.csv (размер холста, origin ox/oy — как в таблице);
# - obj_clay_arena: заменены только Draw (фон шахты и зала, архитектура, свод, печать, уступы, ворота, растения, тени,
#   упавшие глыбы) и Draw End (страж, свет, виньетка, выход; исходный блок опасностей и частиц сохранён). Create, Step,
#   Step_2, Draw GUI, CleanUp, платформы, обе преграды, три фазы, камера и награды — без изменений.
# python3 b101_clay_guardian.py <project> <art_incoming/clay_guardian>
import sys, os, csv, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
rows = [r for r in csv.DictReader(open(f'{A}/assets.csv')) if r['import'] == 'true']
assert len(rows) == 214, len(rows)
def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for r in rows:
    im = Image.open(f'{A}/{r["file"]}').convert('RGBA')
    assert (im.width, im.height) == (int(r['width']), int(r['height'])), r['sprite']
    b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, r['sprite'], [frames_of(im)], (int(r['ox']), int(r['oy'])), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

# события: исходное содержимое — проверенная версия forest-v2 (blob сверен), заменяем целиком
O = f'{P}/objects/obj_clay_arena'
for ev in ('Draw_0.gml', 'Draw_73.gml'):
    new = open(f'{A}/gml/obj_clay_arena/{ev}').read()
    cur = open(f'{O}/{ev}').read()
    if cur != new: open(f'{O}/{ev}', 'w').write(new)
print('b101 ok')
