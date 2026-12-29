# b100: Зал Хранителя (rm_trial3_sword) по утверждённому кадру (art_incoming/sword_cave, 12-29).
# - 132 однокадровых спрайта spr_swc_* из art/ по assets.csv (размер холста, origin ox/oy — как в таблице);
# - obj_trial3_sword: заменены только Draw (озеро, архитектура, свод, лучи, печать, клинок, постамент) и Draw End
#   (живой Хранитель, ближний план, свечение, частицы, карты цвета, подсказки). Create, Step, Draw GUI,
#   CleanUp, поверхности side_solid, выдача меча и переходы — без изменений.
# python3 b100_sword_cave.py <project> <art_incoming/sword_cave>
import sys, os, csv, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
rows = [r for r in csv.DictReader(open(f'{A}/assets.csv')) if r['import'] == 'true']
assert len(rows) == 132, len(rows)
def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for r in rows:
    im = Image.open(f'{A}/{r["file"]}').convert('RGBA')
    assert (im.width, im.height) == (int(r['width']), int(r['height'])), r['sprite']
    b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, r['sprite'], [frames_of(im)], (int(r['ox']), int(r['oy'])), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

# события: исходное содержимое — проверенная версия forest-v2 (blob сверен), заменяем целиком
O = f'{P}/objects/obj_trial3_sword'
for ev in ('Draw_0.gml', 'Draw_73.gml'):
    new = open(f'{A}/gml/obj_trial3_sword/{ev}').read()
    cur = open(f'{O}/{ev}').read()
    if cur != new: open(f'{O}/{ev}', 'w').write(new)
print('b100 ok')
