# b103: ледяная пещера второго испытания (rm_trial_2_ice) по утверждённому виду (art_incoming/ice_trial, 12-29).
# - 222 однокадровых спрайта spr_it2_* из art/ по assets.csv (размер холста, origin ox/oy — как в таблице);
# - obj_trial2_ice: заменены только Draw (озеро и акведук, свод, стена, арка, лёд, отражения, декор, печать, образец,
#   дверь из трёх кадров, основание, ключ, корка, плиты по ID, отражение и ореол Макс) и Draw End (свет, затем исходные
#   вспышка, подсказки, курсор, частицы). Create, Step, Draw GUI, CleanUp, головоломка, переходы и флаги — без изменений.
# python3 b103_ice_trial.py <project> <art_incoming/ice_trial>
import sys, os, csv, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
rows = [r for r in csv.DictReader(open(f'{A}/assets.csv')) if r['import'] == 'true']
assert len(rows) == 222, len(rows)
def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for r in rows:
    im = Image.open(f'{A}/{r["file"]}').convert('RGBA')
    assert (im.width, im.height) == (int(r['width']), int(r['height'])), r['sprite']
    b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, r['sprite'], [frames_of(im)], (int(r['ox']), int(r['oy'])), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

# события: исходное содержимое — проверенная версия forest-v2 (blob сверен), заменяем целиком
O = f'{P}/objects/obj_trial2_ice'
for ev in ('Draw_0.gml', 'Draw_73.gml'):
    new = open(f'{A}/gml/obj_trial2_ice/{ev}').read()
    cur = open(f'{O}/{ev}').read()
    if cur != new: open(f'{O}/{ev}', 'w').write(new)
print('b103 ok')
