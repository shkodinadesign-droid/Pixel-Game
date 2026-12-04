"""Финальная графика второго испытания (art_incoming/trial2_ice_v1) -> спрайты GameMaker.
Заменяет заглушки b41 под теми же именами и размерами.

  spr_trial2_ice_cave        32x32 x16  тайлы пещеры (порядок атласа 4x4, см. manifest_cave_tiles.json)
  spr_trial2_board_base      128x128    каменное основание поля
  spr_trial2_ice_tile_base   32x32      общая ледяная основа (сейчас не рисуется — плиты уже готовые)
  spr_trial2_ice_tiles       32x32 x8   готовые плиты с рисунком, кадр k = фрагмент k+1
  spr_trial2_pattern_master  96x96      цельный рисунок (для вспышки решения)
  spr_trial2_hint_frame      112x112    пустая рамка таблички
  spr_trial2_hint_complete   112x112    табличка с образцом внутри
  spr_trial2_silver_key      22x22      ключ на поле, origin 11,11 (16 — не читался)
  spr_item_silver_key        30x30      ключ для хотбара
  spr_trial2_door            64x96 x3   дверь: закрыта, приоткрыта, открыта; origin 32,92 (середина порога)
  spr_trial2_icicles_01..03, spr_trial2_frozen_moss_01..02, spr_trial2_crystal_01..02 — декор
  spr_trial2_key_ice         32x32 x4   ледяная корка над ключом: целая, трещины, осколки, пусто

    python3 tools/village/b42_trial2_final_art.py [preview.png]
"""
import os, sys
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..', '..', 'max_farm_demo')
SRC = os.path.join(HERE, '..', '..', 'art_incoming', 'trial2_ice_v1')

def load(name):
    return Image.open(os.path.join(SRC, name)).convert('RGBA')

def split(im, w, h):
    return [im.crop((x, y, x + w, y + h)) for y in range(0, im.height, h) for x in range(0, im.width, w)]

def px(im):
    return [[tuple(im.getpixel((x, y))) for x in range(im.width)] for y in range(im.height)]

def save(name, ims, origin=(0, 0)):
    W, H = ims[0].size
    for i in ims: assert i.size == (W, H), name
    gm_anim.sprite(ROOT, name, [px(i) for i in ims], origin, (0, 0, W - 1, H - 1), 1, folder=('Sprites', 'folders/Sprites.yy'))
    print(name, f'{W}x{H}', len(ims))

def key_from_gpt(size):
    """Большой рисунок ключа -> маленький: обрезать по альфе, уменьшить по площади, жёсткая альфа."""
    im = load('silver_key_gpt_v1.png')
    a = np.array(im)
    ys, xs = np.where(a[..., 3] > 128)
    im = im.crop((xs.min(), ys.min(), xs.max() + 1, ys.max() + 1))
    k = size / max(im.size)
    w, h = max(1, round(im.width * k)), max(1, round(im.height * k))
    s = np.array(im.convert('RGBa').resize((w, h), Image.BOX).convert('RGBA'))
    s[..., 3] = np.where(s[..., 3] >= 90, 255, 0)
    out = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    out.alpha_composite(Image.fromarray(s), ((size - w) // 2, (size - h) // 2))
    return out

prev = []
cave = split(load('ts_trial2_ice_cave.png'), 32, 32);          save('spr_trial2_ice_cave', cave)
b = load('spr_trial2_board_base.png');                          save('spr_trial2_board_base', [b]); prev.append(b)
save('spr_trial2_ice_tile_base', [load('spr_trial2_ice_tile_base.png')])
tiles = split(load('spr_trial2_ice_tiles_strip8.png'), 32, 32); save('spr_trial2_ice_tiles', tiles)
save('spr_trial2_pattern_master', [load('spr_trial2_pattern_master.png')])
save('spr_trial2_hint_frame', [load('spr_trial2_hint_frame.png')])
h = load('spr_trial2_hint_complete.png');                       save('spr_trial2_hint_complete', [h]); prev.append(h)
k16 = key_from_gpt(22);                                         save("spr_trial2_silver_key", [k16], (11, 11)); prev.append(k16)
k30 = key_from_gpt(30);                                         save('spr_item_silver_key', [k30]); prev.append(k30)
save('spr_trial2_key_ice', split(load('spr_trial2_key_ice_strip4.png'), 32, 32))

# дверь — готовая полоса от ChatGPT (origin 32,92 — середина каменного порога)
dr = split(load('spr_trial2_door_strip3.png'), 64, 96);         save('spr_trial2_door', dr, (32, 92)); prev += dr

# декор (без коллизий): сосульки и висячий мох — origin сверху (крепление к кромке), остальное — снизу
DECOR = [('icicles_01', (8, 2)), ('icicles_02', (16, 2)), ('icicles_03', (16, 2)), ('frozen_moss_01', (16, 14)),
         ('frozen_moss_02', (8, 2)), ('crystal_01', (8, 14)), ('crystal_02', (16, 30))]
for n, org in DECOR:
    im = load('decor/spr_trial2_' + n + '.png');                save('spr_trial2_' + n, [im], org); prev.append(im)

if len(sys.argv) > 1:                       # превью 4x: python3 b42_trial2_final_art.py out.png
    g = 8; W = sum(p.width + g for p in prev) + g; H = max(p.height for p in prev) + 2 * g
    o = Image.new('RGBA', (W, H), (40, 34, 56, 255)); x = g
    for p in prev: o.alpha_composite(p, (x, g)); x += p.width + g
    o.resize((W * 4, H * 4), Image.NEAREST).save(sys.argv[1])
