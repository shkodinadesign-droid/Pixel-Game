#!/usr/bin/env python3
# Партия 76 (12-28): конюшня Джастина и дедушки в rm_village справа от их дома (ТЗ Justin_Stable_Claude_RU.md,
# графика Justin_Stable_GameMaker_v2.zip -> art_incoming/justin_stable_v2).
#  - Здание props/stable.png 384x168 уменьшено nearest neighbour до 288x126 (spr_js_stable); лошади, кормушки,
#    сено, ведро и Джастин — 1:1. Группа спрайтов «Justin Stable».
#  - obj_justin_stable (один экземпляр, левый верх здания 520,112): все позиции от x,y; рисует здание, лошадей
#    (eat, начальные кадры 0,5,10, своя фаза у каждой), кормушки, ведро, сено; ставит obj_wall по основанию.
#  - obj_js_justin — уличный Джастин (только рисует, логика у контроллера): Белок -> Корица -> Черныш -> Корица,
#    на остановке ласка 16 кадров за 2 с синхронно с лошадью, переход 78 px за 1,875 с с дугой 24*sin(pi*t).
#    Ждёт, если Макс на пути; во время диалога / блокировки управления — пауза.
#  - Во дворе Джастин только днём (8:00-19:00) и не когда ждёт Макс дома для «Геройских будней»
#    (ch2_active() && frog_met && justin != "done") — тогда лошади просто едят.
#  - Сцена в доме (obj_justin_home, obj_jh_grandpa) не тронута. Ничего не засчитывается в квестах.
#  - Декор деревни: убраны два забора внутри здания (608,192), (704,192) и травинка (662,152) под крышей,
#    широкий куст (608,224) убран, бочка (544,224) перенесена к углу дома (488,250), дерево (608,352) -> (608,370).
# Повторный запуск не создаёт копий (ресурсы пересоздаются на месте, правки комнаты пропускаются).
# Запуск (GameMaker закрыт): python3 tools/village/b76_justin_stable.py
import os, re, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; A = f'{ROOT}/art_incoming/justin_stable_v2'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
rows = art.rows
def strip(path, n):
    im = Image.open(path).convert('RGBA'); w = im.width // n
    return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(n)]

# ---------- 0. группа спрайтов ----------
FOLD = ('Justin Stable', 'folders/Sprites/Justin Stable.yy')
y = rd('max_farm_demo.yyp')
if '"folders/Sprites/Justin Stable.yy"' not in y:
    i = y.index('"Folders":[') + len('"Folders":[')
    y = y[:i] + '\n    {"$GMFolder":"","%Name":"Justin Stable","folderPath":"folders/Sprites/Justin Stable.yy","name":"Justin Stable","resourceType":"GMFolder","resourceVersion":"2.0",},' + y[i:]
    wr('max_farm_demo.yyp', y)

# ---------- 1. спрайты ----------
st = Image.open(f'{A}/props/stable.png').convert('RGBA').resize((288, 126), Image.NEAREST)
gm_anim.sprite(P, 'spr_js_stable', [rows(st)], (0, 0), (0, 64, 287, 125), 0, FOLD)
for n, src in [('spr_js_manger', 'manger'), ('spr_js_hay', 'hay'), ('spr_js_bucket', 'bucket')]:
    im = Image.open(f'{A}/props/{src}.png').convert('RGBA')
    gm_anim.sprite(P, n, [rows(im)], (0, 0), (0, 0, im.width - 1, im.height - 1), 0, FOLD)
for h in ['belok', 'koritsa', 'chernysh']:
    for a in ['eat', 'pet']:
        gm_anim.sprite(P, f'spr_js_{h}_{a}', strip(f'{A}/anim/spr_{h}_{a}_strip16.png', 16), (0, 0), (0, 0, 55, 63), 8, FOLD)
gm_anim.sprite(P, 'spr_js_justin_pet', strip(f'{A}/anim/spr_justin_pet_strip16.png', 16), (20, 56), (12, 50, 27, 55), 8, FOLD)
for d in ['left', 'right']:
    gm_anim.sprite(P, f'spr_js_justin_walk_{d}', strip(f'{A}/anim/spr_justin_{d}_strip8.png', 8), (16, 56), (8, 50, 23, 55), 8, FOLD)

# ---------- 2. объекты ----------
CTRL_CREATE = r'''// ===== КОНЮШНЯ ДЖАСТИНА И ДЕДУШКИ (CREATE) — rm_village, b76 =====
// Экземпляр — левый верх здания spr_js_stable (288x126). Все позиции от x,y: двигать всю группу этим экземпляром.
// Стойло i = 0,1,2 (Белок, Корица, Черныш): центр X = x+66+78*i; лошадь (X-28, y+44); кормушка (X-29, y+100);
// ноги Джастина при ласке (X-26, y+126). Ведро (x, y+102), сено (x+254, y+89).
ch2_init();
depth = -(y + 126);
HX = [x + 66, x + 144, x + 222];
horse_eat = [spr_js_belok_eat, spr_js_koritsa_eat, spr_js_chernysh_eat];
horse_pet = [spr_js_belok_pet, spr_js_koritsa_pet, spr_js_chernysh_pet];
eat_t   = [0, 5 / 8, 10 / 8];                // своя фаза у каждой лошади: начальные кадры 0, 5, 10
petting = -1;                                // какую лошадь сейчас гладят
DT = 1 / game_get_speed(gamespeed_fps);

// маршрут Джастина
ROUTE  = [0, 1, 2, 1];                       // Белок -> Корица -> Черныш -> Корица -> повтор
rk     = 0;                                  // текущая остановка в ROUTE
state  = "stand";                            // stand (пауза перед первой лаской) / pet / walk
st_t   = 0;                                  // общий таймер пары (с)
WALK_T = 1.875;                              // переход 78 px
PET_T  = 2;                                  // 16 кадров при 8 кадр/с
STAND_T = 1;
jx = HX[0] - 26; jy = y + 126;               // ноги Джастина
jdir = 1;                                    // 1 вправо, -1 влево
jframe = 0;
here = false;                                // Джастин сейчас во дворе

// коллизия: основание здания и стойла с кормушками (без крыши и прозрачного поля), ведро и сено
var _w = instance_create_depth(x, y + 64, 0, obj_wall);
_w.image_xscale = 300 / sprite_get_width(spr_wall); _w.image_yscale = (122 - 64) / sprite_get_height(spr_wall);

justin = instance_create_depth(jx, jy, -jy - 1, obj_js_justin);
justin.owner = id;

// Джастин во дворе: днём и не когда он ждёт Макс дома («Геройские будни», scr_chapter2)
yard_ok = function() {
    var _h = instance_exists(obj_day_controller) ? obj_day_controller.hour : 12;
    if (_h < 8 || _h >= 19) return false;
    if (ch2_active() && global.ch2.frog_met && global.ch2.justin != "done") return false;
    return true;
};
'''
CTRL_STEP = r'''// ===== КОНЮШНЯ (STEP) =====
var _pause = global.control_locked || instance_exists(obj_ui_dialog_seq);
// лошади жуют всегда, кроме той, которую гладят (её фаза ждёт)
if (!_pause) for (var i = 0; i < 3; i++) if (i != petting) eat_t[i] += DT;

here = yard_ok();
if (!here) { petting = -1; exit; }
if (_pause) exit;

var _a = ROUTE[rk];
switch (state) {
case "stand":
    jx = HX[_a] - 26; jy = y + 126; jdir = 1; jframe = 0;
    st_t += DT;
    if (st_t >= STAND_T) { state = "pet"; st_t = 0; petting = _a; }
    break;
case "pet":
    jx = HX[_a] - 26; jy = y + 126; jdir = 1;
    st_t += DT;
    jframe = min(15, floor(st_t * 8));
    if (st_t >= PET_T) { petting = -1; state = "walk"; st_t = 0; }
    break;
case "walk":
    var _b = ROUTE[(rk + 1) mod array_length(ROUTE)];
    var _ax = HX[_a] - 26, _bx = HX[_b] - 26;
    jdir = sign(_bx - _ax);
    var _nt = min(1, (st_t + DT) / WALK_T);
    var _nx = lerp(_ax, _bx, _nt), _ny = y + 126 + 24 * sin(pi * _nt);
    // Макс на пути — ждёт, без толчков и телепортации
    if (instance_exists(obj_max) && point_distance(_nx, _ny, max_fx(), max_fy()) < 22) { jframe = 0; break; }
    st_t += DT;
    jx = _nx; jy = _ny;
    jframe = floor(st_t * 8) mod 8;
    if (_nt >= 1) { rk = (rk + 1) mod array_length(ROUTE); state = "pet"; st_t = 0; petting = ROUTE[rk]; jframe = 0; }
    break;
}
'''
CTRL_DRAW = r'''// ===== КОНЮШНЯ (DRAW): здание -> лошади -> кормушки -> ведро и сено (Джастин — obj_js_justin, глубина по ногам) =====
draw_sprite(spr_js_stable, 0, x, y);
for (var i = 0; i < 3; i++) {
    if (i == petting) draw_sprite(horse_pet[i], min(15, floor(st_t * 8)), HX[i] - 28, y + 44);
    else              draw_sprite(horse_eat[i], floor(eat_t[i] * 8) mod 16, HX[i] - 28, y + 44);
}
for (var i = 0; i < 3; i++) draw_sprite(spr_js_manger, 0, HX[i] - 29, y + 100);
draw_sprite(spr_js_bucket, 0, x, y + 102);
draw_sprite(spr_js_hay, 0, x + 254, y + 89);
'''
J_DRAW = r'''// ===== УЛИЧНЫЙ ДЖАСТИН У КОНЮШНИ (DRAW) — координаты и кадр задаёт obj_justin_stable =====
if (!instance_exists(owner) || !owner.here) exit;
var _x = round(owner.jx), _y = round(owner.jy);
depth = -_y - 1;                                   // при равной глубине рука поверх мордочки
if (owner.state == "pet") draw_sprite(spr_js_justin_pet, owner.jframe, _x, _y);
else draw_sprite(owner.jdir < 0 ? spr_js_justin_walk_left : spr_js_justin_walk_right, owner.jframe, _x, _y);
'''
for name, ev in [('obj_justin_stable', {(0, 0, 'Create_0.gml'): CTRL_CREATE, (3, 0, 'Step_0.gml'): CTRL_STEP, (8, 0, 'Draw_0.gml'): CTRL_DRAW}),
                 ('obj_js_justin', {(0, 0, 'Create_0.gml'): '// ===== УЛИЧНЫЙ ДЖАСТИН (CREATE) — создаёт obj_justin_stable =====\nowner = noone;\n',
                                    (8, 0, 'Draw_0.gml'): J_DRAW})]:
    if os.path.exists(f'{P}/objects/{name}'): shutil.rmtree(f'{P}/objects/{name}')
    gm_res.obj(P, name, None, None, ev, solid=False)
gm_res.add_to_yyp(P, ['obj_justin_stable', 'obj_js_justin'])

# ---------- 3. комната ----------
R = 'rooms/rm_village/rm_village.yy'; r = rd(R)
if '"inst_JS_STABLE"' not in r:
    for nm in ['inst_65FE94F3', 'inst_42CD95A9', 'inst_VN_065', 'inst_VN_019']:          # заборы внутри здания, травинка, куст
        n0 = len(r); r = '\n'.join(ln for ln in r.split('\n') if f'"{nm}"' not in ln); assert len(r) < n0, nm
    for nm, (ox, oy), (nx, ny) in [('inst_VCFD3892', (544, 224), (488, 250)), ('inst_VN_002', (608, 352), (608, 370))]:
        r, k = re.subn(r'("name":"' + nm + r'".*?"x":)' + f'{ox}\\.0,"y":{oy}\\.0', r'\g<1>' + f'{nx}.0,"y":{ny}.0', r); assert k == 1, nm
    ln = ('{"$GMRInstance":"v4","%Name":"inst_JS_STABLE","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
          '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"inst_JS_STABLE","objectId":{"name":"obj_justin_stable","path":"objects/obj_justin_stable/obj_justin_stable.yy",},'
          '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":520.0,"y":112.0,},')
    a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
    r = r[:b] + '\n        ' + ln + r[b:]
    b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    r = r[:b] + f'\n    {{"name":"inst_JS_STABLE","path":"{R}",}},' + r[b:]
    wr(R, r)
print('b76: конюшня Джастина')
