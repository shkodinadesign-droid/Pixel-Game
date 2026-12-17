# Портреты для диалогов (12-17): Пуф, кот Мау, Гилберт — большие картинки 1254x1254 (прозрачный фон).
# -> гладкие spr_<имя>_face 112x112 (как у доктора и медвежонка) + пиксельные spr_<имя>_portrait 56x56
#    (по ним диалог находит гладкий портрет, scr_dialog_portrait_pixel).
# Запуск: python3 tools/characters/forest_portraits_v1.py art_incoming/forest_portraits_v1 max_farm_demo
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'village')); import gm_anim
from PIL import Image
A, P = sys.argv[1], sys.argv[2]
def grid(img, soft):
    p = img.load()
    return [[(p[x, y] if p[x, y][3] >= 8 else (0, 0, 0, 0)) if soft else ((p[x, y][:3] + (255,)) if p[x, y][3] >= 128 else (0, 0, 0, 0))
             for x in range(img.size[0])] for y in range(img.size[1])]
for n in ['puf', 'mau', 'gilbert']:
    im = Image.open(f'{A}/{n}.png').convert('RGBA')
    bb = im.getchannel('A').point(lambda a: 255 if a > 40 else 0).getbbox(); im = im.crop(bb)
    s = max(im.size); sq = Image.new('RGBA', (s, s)); sq.paste(im, ((s - im.size[0]) // 2, s - im.size[1]))
    face = sq.resize((112, 112), Image.LANCZOS)
    pix = sq.resize((56, 56), Image.BOX)
    gm_anim.sprite(P, f'spr_{n}_face', [grid(face, True)], (0, 0), (0, 0, 111, 111), 0)
    gm_anim.sprite(P, f'spr_{n}_portrait', [grid(pix, False)], (0, 0), (0, 0, 55, 55), 0)
    print(n)
