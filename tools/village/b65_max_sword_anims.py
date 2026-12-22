# b65: Макс с мечом (раскадровка Max_Forest_GameMaker_v2.zip, 12-21) -> спрайты GameMaker.
#  Кадры 64x64, ноги в (32,56). У обычной Макс origin (0,0) при кадре 32x48 и ноги в (16,48),
#  поэтому у новых спрайтов origin (16,8): obj_max рисует их на том же месте. Маска у obj_max постоянная (spr_max_idle_down).
#  spr_max_sword_walk/idle/attack_<dir>, spr_max_hurt_<dir>, spr_max_fall, spr_max_pickup
#  + spr_loot_dew_leaf (лист с земли из кадра pickup_0) и obj_loot_leaf (росный лист, который роняет Шиш).
# Запуск (GameMaker закрыт): python3 tools/village/b65_max_sword_anims.py  [путь к распакованной папке Max_Forest]
import os, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import gm_anim, gm_res
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'
ART = f'{ROOT}/art_incoming/max_sword_v2'
SRC = sys.argv[1] if len(sys.argv) > 1 else ART
if os.path.abspath(SRC) != ART:                       # сохранить исходники в проекте
    if os.path.exists(ART): shutil.rmtree(ART)
    shutil.copytree(SRC, ART)

def frames(name):
    d = f'{ART}/frames/{name}'; n = len([f for f in os.listdir(d) if f.endswith('.png')])
    out = []
    for i in range(n):
        im = Image.open(f'{d}/{name}_{i}.png').convert('RGBA'); assert im.size == (64, 64), (name, im.size)
        px = im.load(); out.append([[px[x, y] for x in range(64)] for y in range(64)])
    return out
def bbox(fr):
    bs = [gm_res.opaque(f) for f in fr]
    return (min(b[0] for b in bs), min(b[1] for b in bs), max(b[2] for b in bs), max(b[3] for b in bs))

FOLDER = ('Max', 'folders/Sprites/characters/Max.yy')
made = []
for d in ('down', 'left', 'right', 'up'):
    for kind, speed in (('sword_walk', 40), ('sword_idle', 1), ('sword_attack', 1), ('hurt', 1)):
        fr = frames(f'{kind}_{d}')
        name = f'spr_max_{kind}_{d}'
        gm_anim.sprite(P, name, fr, (16, 8), bbox(fr), speed, FOLDER); made.append(name)
for kind in ('fall', 'pickup'):
    fr = frames(kind); name = f'spr_max_{kind}'
    gm_anim.sprite(P, name, fr, (16, 8), bbox(fr), 1, FOLDER); made.append(name)

# росный лист на земле: в pickup_0 он справа от ног (x 37..48, y 46..58), Макс левее x 37
src = frames('pickup')[0]
leaf = [[src[y][x] for x in range(37, 49)] for y in range(46, 59)]
b = gm_res.opaque(leaf)
leaf = [row[b[0]:b[2] + 1] for row in leaf[b[1]:b[3] + 1]]
lw, lh = len(leaf[0]), len(leaf)
if not os.path.exists(f'{P}/sprites/spr_loot_dew_leaf'):
    gm_res.sprite(P, 'spr_loot_dew_leaf', leaf, (lw // 2, lh - 1), (0, 0, lw - 1, lh - 1)); made.append('spr_loot_dew_leaf')
if not os.path.exists(f'{P}/objects/obj_loot_leaf'):
    gm_res.obj(P, 'obj_loot_leaf', 'spr_loot_dew_leaf', None, {
        (0, 0, 'Create_0.gml'):
            '// Росный лист на земле (роняет побеждённый Шиш, obj_enemy). Макс подходит -> анимация подбора (scr_battle max_pickup_start)\n'
            'item = "dew_leaf"; t = irandom(60); depth = -y;\n',
        (3, 0, 'Step_0.gml'):
            't++;\n'
            'if (!visible || !instance_exists(obj_max)) exit;\n'
            'if (point_distance(x, y, max_fx(), max_fy()) < 18) max_pickup_start(id);\n',
        (8, 0, 'Draw_0.gml'):
            '// лист чуть покачивается и поблёскивает, чтобы его было видно в тёмном лесу\n'
            'draw_set_alpha(0.25); draw_set_color(c_black); draw_ellipse(x - 5, y - 2, x + 5, y + 1, false); draw_set_alpha(1);\n'
            'draw_sprite_ext(sprite_index, 0, x, y - abs(sin(t / 14)) * 2, 1, 1, 0, c_white, 1);\n'
            'if ((t div 40) mod 3 == 0) { draw_set_alpha(0.6); draw_set_color(make_color_rgb(200, 255, 220)); draw_circle(x + 2, y - 6, 1, false); draw_set_alpha(1); }\n'
            'draw_set_color(c_white);\n',
    }, solid=False); made.append('obj_loot_leaf')
gm_res.add_to_yyp(P, made)
print('ok:', ', '.join(made))
