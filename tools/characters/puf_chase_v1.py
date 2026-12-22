# Пуф — первая погоня (Puf_Chase_GameMaker.zip, 12-21) -> spr_puf_steal/run_down/breath/scared/return/wave_escape
# Кадр 48x48, origin (24,37) — ноги. Исходники: art_incoming/puf_chase_v1. Скорость и кадры ведёт obj_puf (image по таймеру).
# Запуск (GameMaker закрыт): python3 tools/characters/puf_chase_v1.py [распакованная папка Puf]
import os, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', 'village'))
import gm_anim, gm_res
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; ART = f'{ROOT}/art_incoming/puf_chase_v1'
SRC = sys.argv[1] if len(sys.argv) > 1 else ART
if os.path.abspath(SRC) != ART:
    if os.path.exists(ART): shutil.rmtree(ART)
    shutil.copytree(SRC, ART)
for kind in ('steal', 'run_down', 'breath', 'scared', 'return', 'wave_escape'):
    fr = []
    for i in range(4):
        im = Image.open(f'{ART}/frames/{kind}_{i}.png').convert('RGBA'); assert im.size == (48, 48)
        px = im.load(); fr.append([[px[x, y] for x in range(48)] for y in range(48)])
    bs = [gm_res.opaque(f) for f in fr]
    bb = (min(b[0] for b in bs), min(b[1] for b in bs), max(b[2] for b in bs), max(b[3] for b in bs))
    gm_anim.sprite(P, f'spr_puf_{kind}', fr, (24, 37), bb, 1, ('characters', 'folders/Sprites/characters.yy'))
    print('ok', f'spr_puf_{kind}')
