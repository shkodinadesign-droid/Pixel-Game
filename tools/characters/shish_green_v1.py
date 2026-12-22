# Шиш — зелёный росток (Shish_Green_GameMaker.zip, 12-21) -> spr_shish_walk_<dir>, _emerge, _windup, _stunned,
# _dash_left/_right, _vanish (48x48, origin 24,37 — ноги) + портрет spr_shish_face 112 / spr_shish_portrait 56.
# Исходники: art_incoming/shish_green_v1. Кадры по таймерам выбирает obj_enemy Draw (enemy_id "shish").
# Запуск (GameMaker закрыт): python3 tools/characters/shish_green_v1.py [распакованная папка ShishGreen]
import os, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', 'village'))
import gm_anim, gm_res
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; ART = f'{ROOT}/art_incoming/shish_green_v1'
SRC = sys.argv[1] if len(sys.argv) > 1 else ART
if os.path.abspath(SRC) != ART:
    if os.path.exists(ART): shutil.rmtree(ART)
    shutil.copytree(SRC, ART)
def grid(im):
    px = im.load(); return [[px[x, y] for x in range(im.size[0])] for y in range(im.size[1])]
F = ('characters', 'folders/Sprites/characters.yy')
for kind in ('walk_down', 'walk_left', 'walk_right', 'walk_up', 'emerge', 'windup', 'stunned', 'dash_left', 'dash_right', 'vanish'):
    fr = []
    for i in range(4):
        im = Image.open(f'{ART}/frames/{kind}_{i}.png').convert('RGBA'); assert im.size == (48, 48), (kind, im.size)
        fr.append(grid(im))
    bs = [gm_res.opaque(f) for f in fr]
    bb = (min(b[0] for b in bs), min(b[1] for b in bs), max(b[2] for b in bs), max(b[3] for b in bs))
    gm_anim.sprite(P, f'spr_shish_{kind}', fr, (24, 37), bb, 1, F); print('ok', kind)
# портрет: гладкий 112 как есть, пиксельный 56 (по нему диалог находит гладкий — scr_dialog_draw_bg)
face = Image.open(f'{ART}/portrait/spr_shish_portrait.png').convert('RGBA'); assert face.size == (112, 112)
pix = face.resize((56, 56), Image.BOX)
g = grid(pix); g = [[(c[:3] + (255,)) if c[3] >= 128 else (0, 0, 0, 0) for c in r] for r in g]
gm_anim.sprite(P, 'spr_shish_face', [grid(face)], (0, 0), (0, 0, 111, 111), 0, F)
gm_anim.sprite(P, 'spr_shish_portrait', [g], (0, 0), (0, 0, 55, 55), 0, F)
print('ok portrait')
