# b102: живой огонь в жаровнях пещеры Глиняного стража (после b101).
# - spr_cga_fire_anim: 8 кадров из spr_cga_fire — языки пламени плавно вытягиваются/опускаются (растяжение столбцов
#   от основания, соседние столбцы похожи), кончики мерцают; чаша и постамент (строки 34+) неподвижны; origin (24,102);
# - obj_clay_arena Draw: обе жаровни C159/C160 рисуют кадр по flick (10 к/с), вторая — со сдвигом фазы;
# - Draw End: угольки поднимаются над каждым огнём и гаснут (без состояния — от flick).
# python3 b102_clay_fire.py <project> <art_incoming/clay_guardian>
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
src = Image.open(f'{A}/art/new/spr_cga_fire.png').convert('RGBA'); W, H = src.size; p = src.load()
TOP, N = 34, 8
def frame(f):
    im = src.copy(); q = im.load()
    for x in range(W):
        for y in range(TOP): q[x, y] = (0, 0, 0, 0)
    ph = 2 * math.pi * f / N
    for x in range(W):
        s = 1 + 0.10 * math.sin(ph + x * 0.35) + 0.06 * math.sin(2 * ph - x * 0.6 + 1.3)
        for y in range(TOP):
            yi = int(round(TOP - 1 - (TOP - 1 - y) / s))
            if 0 <= yi < TOP and p[x, yi][3] > 0: q[x, y] = p[x, yi]
    for x in range(W):
        col = [y for y in range(TOP) if q[x, y][3] > 0]
        if not col: continue
        t, k = col[0], math.sin(ph * 2 + x * 1.7)
        if k > 0.55 and len(col) > 3: q[x, t] = (0, 0, 0, 0)
        elif k < -0.75 and t > 0: q[x, t - 1] = (255, 150, 60, 255)
    return [[q[x, y] for x in range(W)] for y in range(H)]
gm_anim.sprite(P, 'spr_cga_fire_anim', [frame(f) for f in range(N)], (24, 102), (0, 0, W - 1, H - 1), 0, ('Sprites', 'folders/Sprites.yy'))

def code(path, old, new):
    fp = f'{P}/{path}'; t = open(fp).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:60]); open(fp, 'w').write(t.replace(old, new))
D0 = 'objects/obj_clay_arena/Draw_0.gml'
code(D0, 'draw_sprite_ext(spr_cga_fire, 0, 147, 1020, 1, 1, 0, c_white, 1); // C159 Жаровня со спиралью',
         'draw_sprite_ext(spr_cga_fire_anim, (flick div 6) mod 8, 147, 1020, 1, 1, 0, c_white, 1); // C159 Жаровня со спиралью (b102: живой огонь)')
code(D0, 'draw_sprite_ext(spr_cga_fire, 0, 800, 1020, -1, 1, 0, c_white, 1); // C160 Жаровня со спиралью',
         'draw_sprite_ext(spr_cga_fire_anim, ((flick div 6) + 3) mod 8, 800, 1020, -1, 1, 0, c_white, 1); // C160 Жаровня со спиралью (b102)')
D73 = 'objects/obj_clay_arena/Draw_73.gml'
A221 = 'draw_sprite_ext(spr_cga_flame_800, 0, 800, 940, 1, 1, 0, c_white, 0.94 + 0.06 * sin(flick / 11 + 4)); // C221 Искры над огнём\n'
code(D73, A221, A221 +
     '// b102: угольки — поднимаются над жаровнями, покачиваются и гаснут (позиция от flick, без состояния)\n'
     'gpu_set_blendmode(bm_add);\n'
     'for (var _fb = 0; _fb < 2; _fb++) {\n'
     '    var _bx = (_fb == 0) ? 147 : 800;\n'
     '    for (var _ei = 0; _ei < 9; _ei++) {\n'
     '        var _u = frac(flick * (0.006 + 0.0015 * (_ei mod 3)) + _ei * 0.131 + _fb * 0.37);\n'
     '        var _ex = round(_bx + ((_ei * 7) mod 13) - 6 + sin(flick * 0.04 + _ei * 2.1) * 3 * _u);\n'
     '        var _ey = round(946 - _u * 70);\n'
     '        draw_set_alpha((1 - _u) * 0.9);\n'
     '        draw_set_color((_u < 0.4) ? make_color_rgb(255, 214, 110) : make_color_rgb(255, 130, 50));\n'
     '        draw_point(_ex, _ey);\n'
     '        if (_u < 0.25) draw_point(_ex, _ey + 1);\n'
     '    }\n'
     '}\n'
     'gpu_set_blendmode(bm_normal); draw_set_alpha(1); draw_set_color(c_white);\n')
print('b102 ok')
