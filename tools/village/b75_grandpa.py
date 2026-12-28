#!/usr/bin/env python3
# Партия 75 (12-28): дедушка Джастина — NPC в доме Джастина (Grandpa_GameMaker.zip -> art_incoming/grandpa).
#  - Читает в кресле-качалке (spr_gpa_reading, 12 кадров 64x80, 4 кадра/с, кресло в кадре) в (76,339) интерьера.
#    Пока сидит — фон spr_jhh_room_read (без кресла и книги на комоде), obj_mz_deco кресла и книги скрыты.
#  - Раз в 30-50 с встаёт, идёт погреться к печи (стойки spr_gpa_*, ходьба spr_gpa_walk_*, 5 кадров/с) и возвращается.
#  - [E] — разговор (2 варианта по очереди), портрет spr_gpa_face 112x112, имя «Дедушка:».
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b75_grandpa.py
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; A = f'{ROOT}/art_incoming/grandpa'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:70]); wr(path, s.replace(old, new))
assert 'obj_jh_grandpa' not in rd('max_farm_demo.yyp'), 'b75 уже применён'
FOLD = ('characters', 'folders/Sprites/characters.yy')
rows = art.rows
def strip(path, n):
    im = Image.open(path).convert('RGBA'); w = im.width // n
    return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(n)]

# ---------- 1. спрайты ----------
FEET = (8, 50, 23, 55)
for d in ['down', 'up', 'left', 'right']:
    gm_anim.sprite(P, f'spr_gpa_{d}', [rows(Image.open(f'{A}/idle/spr_gpa_{d}.png'))], (16, 56), FEET, 0, FOLD)
    gm_anim.sprite(P, f'spr_gpa_walk_{d}', strip(f'{A}/anim/spr_gpa_walk_{d}_strip4.png', 4), (16, 56), FEET, 5, FOLD)
gm_anim.sprite(P, 'spr_gpa_reading', strip(f'{A}/anim/spr_gpa_reading_strip12.png', 12), (32, 80), (6, 60, 57, 79), 4, FOLD)
gm_anim.sprite(P, 'spr_gpa_face', [rows(Image.open(f'{A}/spr_gpa_portrait.png'))], (0, 0), (0, 0, 111, 111), 0, FOLD)
gm_anim.sprite(P, 'spr_jhh_room_read', [rows(Image.open(f'{A}/room_reading_base.png'))], (0, 0), (0, 0, 575, 415), 0, FOLD)

# ---------- 2. объект ----------
# координаты интерьера + (192,62). Кресло (76,339) -> мир (268,401); встаёт перед креслом (76,358) -> (268,420).
PATH = [(268, 420), (268, 442), (392, 442), (392, 312), (592, 312), (592, 238)]   # к печи; обратно — наоборот
path_gml = ', '.join(f'[{x}, {y}]' for x, y in PATH)
gm_res.obj(P, 'obj_jh_grandpa', 'spr_gpa_reading', None, {
    (0, 0, 'Create_0.gml'): f'''// ===== ДЕДУШКА ДЖАСТИНА (CREATE) — rm_justin_house (b75) =====
// Сидит в кресле-качалке и читает (spr_gpa_reading, кресло в кадре; x,y — точка кресла, ноги).
// Пока сидит — фон без кресла и книги (spr_jhh_room_read у obj_jhh_room), кресло и книга obj_mz_deco скрыты.
// Иногда встаёт и идёт по точкам path к печи погреться, потом обратно. [E] — разговор (grandpa_pages).
depth = -y;
seat_x = x; seat_y = y;
path = [{path_gml}];
state = "sit";                   // sit / walk / warm
wp = 0; wdir = 1;                // текущая точка пути и направление (1 — к печи, -1 — назад)
face = "down";
timer = irandom_range(1800, 3000);   // сидит 30-50 с
spd = 0.7;
near_player = false; talking = false;
talk_n = 0;
image_speed = 1;
''',
    (3, 0, 'Step_0.gml'): '''// ===== ДЕДУШКА (STEP) =====
talking = instance_exists(obj_ui_dialog_seq);
var _sit = (state == "sit");
with (obj_mz_deco) if (sprite_index == spr_jh_rocker || sprite_index == spr_jh_book) visible = !_sit;

near_player = false;
if (instance_exists(obj_max)) {
    var _fx = max_fx(), _fy = max_fy();
    near_player = point_distance(x, y - (_sit ? 10 : 0), _fx, _fy) < (_sit ? 64 : 48);
    if (talking && !_sit) {                  // смотрит на Макс, пока говорят
        var _dx = _fx - x, _dy = _fy - y;
        face = (abs(_dx) > abs(_dy)) ? (_dx > 0 ? "right" : "left") : (_dy > 0 ? "down" : "up");
    }
}
if (talking) exit;

if (near_player && !global.control_locked && keyboard_check_pressed(ord("E"))) {
    dialog_seq_start(grandpa_pages(talk_n), "");
    talk_n++;
    exit;
}

switch (state) {
case "sit":
    if (--timer <= 0) { state = "walk"; x = path[0][0]; y = path[0][1]; wp = 1; wdir = 1; face = "down"; }
    break;
case "warm":
    face = "up";
    if (--timer <= 0) { state = "walk"; wdir = -1; wp = array_length(path) - 2; }
    break;
case "walk":
    if (near_player && instance_exists(obj_max)) break;      // пропускает Макс
    var _tx = path[wp][0], _ty = path[wp][1];
    var _d = point_distance(x, y, _tx, _ty);
    if (_d <= spd) {
        x = _tx; y = _ty;
        wp += wdir;
        if (wdir > 0 && wp >= array_length(path)) { state = "warm"; timer = irandom_range(300, 480); }
        if (wdir < 0 && wp < 0) { state = "sit"; x = seat_x; y = seat_y; timer = irandom_range(1800, 3000); }
    } else {
        x += (_tx - x) / _d * spd; y += (_ty - y) / _d * spd;
        face = (abs(_tx - x) > abs(_ty - y)) ? (_tx > x ? "right" : "left") : (_ty > y ? "down" : "up");
    }
    break;
}
depth = -y;
''',
    (8, 0, 'Draw_0.gml'): '''// ===== ДЕДУШКА (DRAW) =====
if (state == "sit") {
    draw_sprite(spr_gpa_reading, image_index, x, y);
} else {
    var _moving = (state == "walk" && !talking && !(near_player && instance_exists(obj_max)));
    var _s;
    switch (face) {
        case "up":    _s = _moving ? spr_gpa_walk_up    : spr_gpa_up;    break;
        case "left":  _s = _moving ? spr_gpa_walk_left  : spr_gpa_left;  break;
        case "right": _s = _moving ? spr_gpa_walk_right : spr_gpa_right; break;
        default:      _s = _moving ? spr_gpa_walk_down  : spr_gpa_down;
    }
    draw_sprite(_s, _moving ? floor(current_time / 200) mod 4 : 0, round(x), round(y));
}
if (near_player && !global.control_locked && !instance_exists(obj_ui_dialog_seq))
    draw_hint("[E] Поговорить", x, y - (state == "sit" ? 82 : 60), true);
'''}, solid=False)
gm_res.add_to_yyp(P, ['obj_jh_grandpa'])

# ---------- 3. фон комнаты, реплики, портрет, имя ----------
sub1('objects/obj_jhh_room/Draw_0.gml', 'draw_sprite(spr_jhh_room, 0, 192, 62);',
     '// пока дедушка сидит в кресле — фон без кресла и книги (кресло нарисовано в его кадре)\n'
     'var _read = instance_exists(obj_jh_grandpa) && obj_jh_grandpa.state == "sit";\n'
     'draw_sprite(_read ? spr_jhh_room_read : spr_jhh_room, 0, 192, 62);')
sub1('objects/obj_jhh_room/Create_0.gml', '''    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}''', '''    if (_d[i][4]) { _o.image_speed = 1; _o.image_index = irandom(7); }
}
// дедушка Джастина в кресле-качалке (76,339 интерьера), b75
instance_create_depth(268, 401, -401, obj_jh_grandpa);''')
FE = 'scripts/scr_forest_episode/scr_forest_episode.gml'
sub1(FE, '        case "forester": _name = "Лесник:";       break;   // лесник в избушке в Роще (obj_forester, b69)',
     '        case "forester": _name = "Лесник:";       break;   // лесник в избушке в Роще (obj_forester, b69)\n'
     '        case "grandpa":  _name = "Дедушка:";      break;   // дедушка Джастина (obj_jh_grandpa, b75)')
s = rd(FE)
s += '''
// ---------- дедушка Джастина (obj_jh_grandpa, b75): реплики по очереди ----------
function grandpa_pages(_n) {
    switch (_n mod 2) {
        case 0: return [forest_page("grandpa", ["А, Макс! Проходи, не стесняйся.", "Джастин опять с подковой возится. Весь в меня в молодости."])];
        default: return [forest_page("grandpa", ["Чайник на плите ещё горячий.", "Наливай себе сама, а я дочитаю главу."])];
    }
}
'''
wr(FE, s)
sub1('objects/obj_ui_dialog_seq/Draw_64.gml', '    case "forester": _spr = spr_forester_face;      break;',
     '    case "forester": _spr = spr_forester_face;      break;\n    case "grandpa":  _spr = spr_gpa_face;           break;   // дедушка Джастина — портрет автора 112x112 (b75)')
print('b75: дедушка Джастина')
