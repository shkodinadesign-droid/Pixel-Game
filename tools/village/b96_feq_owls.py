# b96: совы Предлесья живые (после b95).
# - spr_feq_owl делится на spr_feq_owl_bird (сова: строки 0-28, ниже — коричневые перья и лапки, но не мох) и spr_feq_owl_stump (пень; мох под совой дорисован);
#   холст тот же 61x60, origin (0,0) — рисуются в той же точке;
# - obj_feq_owl вместо двух украшений-сов: Макс подходит ближе 70 px — сова улетает за кроны;
#   если сова улетела, а Макс идёт к западному выходу (ноги X < 170, Y 760..900) — сова прилетает
#   (на свой пень у входа или на указатель) и говорит: «Ууу-уууу!» — «Совушка, я не понимаю тебя...».
#   Если global.animal_talk = true (зелье понимания животных — пока в игре не выдаётся), Макс её понимает.
# python3 b96_feq_owls.py <project> <art_incoming/forest_edge>
import sys, os, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
src = Image.open(f'{A}/art/new/spr_feq_owl.png').convert('RGBA'); sp = src.load(); W, H = src.size
bird = Image.new('RGBA', (W, H), (0, 0, 0, 0)); stump = src.copy(); bp, tp = bird.load(), stump.load()
feet = lambda v: v[3] > 0 and v[0] > 190 and v[1] > 110 and v[2] < 90
moss = lambda v: v[1] / max(v[0], 1) > 0.8                         # мох оливковый (g/r > 0.8), сова коричневая
for y in range(H):
    for x in range(W):
        v = sp[x, y]
        if v[3] == 0: continue
        if y <= 28 or (29 <= y <= 33 and 18 <= x <= 49 and (feet(v) or not moss(v))): bp[x, y] = v; tp[x, y] = (0, 0, 0, 0)
# пень под совой: пустые места строк 29..33 — мох из строки 35 того же столбца, сверху — тёмный контур мха
edge = sp[19, 29]
for x in range(18, 50):
    col = [y for y in range(29, 34) if tp[x, y][3] == 0 and sp[x, 35][3] > 0]
    for y in col: tp[x, y] = sp[x, 35]
    top = next((y for y in range(24, 36) if tp[x, y][3] > 0), None)
    if top is not None and top >= 29 and col: tp[x, top] = edge
def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for n, im in (('spr_feq_owl_bird', bird), ('spr_feq_owl_stump', stump)):
    b = im.getbbox(); gm_anim.sprite(P, n, [frames_of(im)], (0, 0), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

CREATE = r'''// ===== ПРЕДЛЕСЬЕ: СОВА НА ПНЕ (CREATE), b96 =====
// Создаётся obj_feq_decor вместо украшения spr_feq_owl. x, y — левый верх холста 61x60 (пень остаётся на месте).
// st: perch — сидит; away — улетает; gone — улетела; back — летит к Макс у выхода; talk — говорит; home — летит на пень.
home_x = x; home_y = y; home_depth = depth;
st = "perch"; t = 0; fx = x; fy = y; tx = x; ty = y; face = 1; talked = false; alpha = 1;
'''

STEP = r'''// ===== ПРЕДЛЕСЬЕ: СОВА (STEP), b96 =====
if (variable_global_exists("paused") && global.paused) exit;
t++;
if (!instance_exists(obj_max)) exit;
var _p = instance_find(obj_max, 0);
var _mx = (_p.bbox_left + _p.bbox_right) * 0.5, _my = _p.bbox_bottom;
var _fly = function(_sp) {                                    // полёт к (tx, ty) по дуге, лицом по ходу
    var _d = point_distance(fx, fy, tx, ty);
    if (_d < _sp) { fx = tx; fy = ty; return true; }
    fx += (tx - fx) / _d * _sp; fy += (ty - fy) / _d * _sp - sin(t * 0.25) * 0.6;
    if (abs(tx - fx) > 1) face = sign(tx - fx);
    return false;
};
switch (st) {
    case "perch":
        if (point_distance(_mx, _my, home_x + 34, home_y + 31) < 70 && !global.control_locked) {
            st = "away"; t = 0; face = (_mx > home_x + 34) ? -1 : 1;
            tx = home_x + face * 320; ty = home_y - 300;
            audio_play_sound(snd_owl, 0, false, 0.35);                  // вспугнутая сова ухает
        }
        break;
    case "away":
        alpha = clamp(1 - (t - 40) / 30, 0, 1);
        if (_fly(min(3, 0.8 + t * 0.06)) || alpha <= 0) { st = "gone"; alpha = 0; }
        break;
    case "gone":
        // Макс уходит из Предлесья — к западному выходу; разговор один раз за визит, первая улетевшая сова
        if (!talked && _mx < 170 && _my > 760 && _my < 900 && !global.control_locked && !instance_exists(obj_ui_dialog_seq)) {
            var _first = true;
            with (obj_feq_owl) if (id != other.id && (st == "back" || st == "talk")) _first = false;
            if (!_first) break;
            talked = true; st = "back"; t = 0; alpha = 1;
            var _near = point_distance(home_x, home_y, 334, 674) < 4;       // своя пень у входа или указатель
            tx = _near ? home_x : 206; ty = _near ? home_y : 812;
            fx = tx + 260; fy = ty - 240; face = -1;
            global.control_locked = true;                                    // Макс оборачивается и ждёт
            with (obj_max) { if (variable_instance_exists(id, "facing")) facing = 1; }
        }
        break;
    case "back":
        if (_fly(2.2)) {
            st = "talk"; t = 0; face = (_mx > fx + 34) ? 1 : -1;
            audio_play_sound(snd_owl, 0, false, 0.5);
            global.control_locked = false;                                   // диалог поставит свою блокировку
            var _pages = (variable_global_exists("animal_talk") && global.animal_talk)
                ? [forest_page("owl", ["Уху! Ты меня слышишь? Наконец-то!", "Я присматриваю за Предлесьем."]),
                   forest_page("owl", ["В лесу будь осторожна", "и возвращайся до темноты. Ууу!"]),
                   forest_page("max", ["Спасибо, совушка!", "Я буду осторожна."])]
                : [forest_page("owl", ["Ууу-уууу!"]),
                   forest_page("max", ["Совушка, я не понимаю тебя..."])];
            dialog_seq_start(_pages, "");
        }
        break;
    case "talk":
        if (t > 10 && !instance_exists(obj_ui_dialog_seq)) {
            st = "home"; t = 0; tx = home_x; ty = home_y;
            if (point_distance(fx, fy, tx, ty) < 1) st = "perch";
        }
        break;
    case "home":
        if (_fly(1.8)) { st = "perch"; fx = home_x; fy = home_y; face = 1; }
        break;
}
if (st == "perch" || st == "talk") depth = (point_distance(fx, fy, home_x, home_y) < 1) ? home_depth - 1 : -(round(fy) + 60);
else depth = -1400;                                                         // в полёте — над кронами
'''

DRAW = r'''// ===== ПРЕДЛЕСЬЕ: СОВА (DRAW), b96 — пень всегда на месте, сова сидит или летит (взмах — шаг 1 px) =====
draw_sprite(spr_feq_owl_stump, 0, home_x, home_y);
if (alpha <= 0 || st == "gone") exit;
var _bob = (st == "away" || st == "back" || st == "home") ? (((t div 4) mod 2) ? -1 : 1) : 0;
var _x = round(fx), _y = round(fy) + _bob;
if (face >= 0) draw_sprite_ext(spr_feq_owl_bird, 0, _x, _y, 1, 1, 0, c_white, alpha);
else draw_sprite_ext(spr_feq_owl_bird, 0, _x + 61, _y, -1, 1, 0, c_white, alpha);
'''

if os.path.exists(f'{P}/objects/obj_feq_owl'): shutil.rmtree(f'{P}/objects/obj_feq_owl')
gm_res.obj(P, 'obj_feq_owl', None, None, {(0, 0, 'Create_0.gml'): CREATE, (3, 0, 'Step_0.gml'): STEP, (8, 0, 'Draw_0.gml'): DRAW}, solid=False)
gm_res.add_to_yyp(P, ['obj_feq_owl'])

def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:60]); open(p, 'w').write(t.replace(old, new))
cp = f'{P}/objects/obj_feq_decor/Create_0.gml'; c = open(cp).read()
if 'obj_feq_owl' not in c:
    open(cp, 'w').write(c.rstrip('\n') + '\n\n// b96: совы на пнях — живые (улетают, когда Макс рядом; на выходе прилетают поговорить)\n'
        'with (obj_mz_deco) if (sprite_index == spr_feq_owl) { instance_create_depth(x, y, depth, obj_feq_owl); instance_destroy(); }\n')
code('scripts/scr_forest_episode/scr_forest_episode.gml',
     '        case "hedgehog": _name = "Ежонок:";       break;   // лесной друг (obj_mz_friend) и ёжики Рощи\n',
     '        case "hedgehog": _name = "Ежонок:";       break;   // лесной друг (obj_mz_friend) и ёжики Рощи\n'
     '        case "owl":      _name = "Сова:";         break;   // сова на пне в Предлесье (obj_feq_owl, b96)\n')
code('objects/obj_ui_dialog_seq/Draw_64.gml',
     '    case "hedgehog": _spr = spr_hedgehog;',
     '    case "owl":      _spr = spr_feq_owl_bird;       break;   // сова Предлесья (b96)\n    case "hedgehog": _spr = spr_hedgehog;')
print('b96 ok')
