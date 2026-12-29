# b104: пещера испытания на доброту (rm_trial3_tish) по утверждённому виду (art_incoming/kindness_trial, 12-29).
# - 322 однокадровых спрайта spr_kt_* из art/ по assets.csv (размер холста, origin ox/oy — как в таблице);
# - obj_trial3_tish: заменены только Draw (задник, Древо доброты, свод, печать, ступени, разлом, настил по фазе, моток,
#   ящик, верёвка) и Draw End (ореол фонаря, корень, Тиш, свет, пыль, импульс спасения). Create, Step, Draw GUI,
#   поверхности, кража, обвал, выбор, сохранение выбора и выдача меча — без изменений.
# python3 b104_kindness_trial.py <project> <art_incoming/kindness_trial>
import sys, os, csv, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
rows = [r for r in csv.DictReader(open(f'{A}/assets.csv')) if r['import'] == 'true']
assert len(rows) == 322, len(rows)
def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for r in rows:
    im = Image.open(f'{A}/{r["file"]}').convert('RGBA')
    assert (im.width, im.height) == (int(r['width']), int(r['height'])), r['sprite']
    b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, r['sprite'], [frames_of(im)], (int(r['ox']), int(r['oy'])), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

# события: исходное содержимое — проверенная версия forest-v2 (blob сверен), заменяем целиком
O = f'{P}/objects/obj_trial3_tish'
for ev in ('Draw_0.gml', 'Draw_73.gml'):
    new = open(f'{A}/gml/obj_trial3_tish/{ev}').read()
    cur = open(f'{O}/{ev}').read()
    if cur != new: open(f'{O}/{ev}', 'w').write(new)
print('b104 ok')
