#!/usr/bin/env python3
# Партия 77 (12-28): Макс у конюшни (Claude_Max_Horses_RU.md, графика до.zip/MaxStable -> art_incoming/max_horses).
#  - У ближайшего свободного стойла [E] -> меню «Погладить / Дать яблоко / Дать морковь / Отойти» (obj_ui_choice).
#    Нет плода — пункт с пометкой «(нет)», выбор — короткая реплика Макс, ничего не тратится.
#  - Макс подходит шагом (сначала по дорожке вбок, потом к кормушке), смотрит вправо, 16 кадров за 2 с, общий
#    таймер для Макс, лошади и сердечка. Плод списывается ровно один раз при первом переходе через кадр 8 (Step).
#  - Стойло резервируется за Макс: Джастин туда не идёт и ждёт на своей остановке; стойло Джастина недоступно.
#  - Квесты не меняются, дружбы как механики нет.
# Перезаписывает события obj_justin_stable (b76). Повторный запуск не создаёт копий.
# Запуск (GameMaker закрыт): python3 tools/village/b77_max_horses.py
import os, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, mazagor_art as art
from PIL import Image
ROOT = os.path.abspath(os.path.join(HERE, '..', '..')); P = f'{ROOT}/max_farm_demo'; A = f'{ROOT}/art_incoming/max_horses'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s): open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
rows = art.rows
def strip(path, n=16):
    im = Image.open(path).convert('RGBA'); w = im.width // n
    return [rows(im.crop((i * w, 0, i * w + w, im.height))) for i in range(n)]
FOLD = ('Justin Stable', 'folders/Sprites/Justin Stable.yy')
assert '"folders/Sprites/Justin Stable.yy"' in rd('max_farm_demo.yyp'), 'сначала b76'

# ---------- 1. спрайты ----------
for k in ['pet', 'apple', 'carrot']:
    gm_anim.sprite(P, f'spr_mxs_{k}', strip(f'{A}/anim/spr_max_{k}_strip16.png'), (16, 48), (9, 43, 22, 47), 8, FOLD)
for h in ['belok', 'koritsa', 'chernysh']:
    gm_anim.sprite(P, f'spr_js_{h}_treat', strip(f'{A}/anim/spr_{h}_treat_strip16.png'), (0, 0), (0, 0, 55, 63), 8, FOLD)
gm_anim.sprite(P, 'spr_mxs_friendship', strip(f'{A}/anim/spr_friendship_strip16.png'), (0, 0), (0, 0, 23, 31), 8, FOLD)

# ---------- 2. контроллер конюшни ----------
CREATE = r'''// ===== КОНЮШНЯ ДЖАСТИНА И ДЕДУШКИ (CREATE) — rm_village, b76 + Макс у лошадей b77 =====
// Экземпляр — левый верх здания spr_js_stable (288x126). Все позиции от x,y: двигать всю группу этим экземпляром.
// Стойло i = 0,1,2 (Белок, Корица, Черныш): центр X = x+66+78*i; лошадь (X-28, y+44); кормушка (X-29, y+100);
// ноги Джастина при ласке (X-26, y+126); ноги Макс: ласка (X-26, y+126), угощение (X-31, y+126).
// Ведро (x, y+102), сено (x+254, y+89).
ch2_init();
depth = -(y + 126);
HX = [x + 66, x + 144, x + 222];
HORSE_NAME  = ["Белок", "Корица", "Черныш"];
horse_eat   = [spr_js_belok_eat,   spr_js_koritsa_eat,   spr_js_chernysh_eat];
horse_pet   = [spr_js_belok_pet,   spr_js_koritsa_pet,   spr_js_chernysh_pet];
horse_treat = [spr_js_belok_treat, spr_js_koritsa_treat, spr_js_chernysh_treat];
eat_t   = [0, 5 / 8, 10 / 8];                // своя фаза у каждой лошади: начальные кадры 0, 5, 10
petting = -1;                                // какую лошадь сейчас гладит Джастин
DT = 1 / game_get_speed(gamespeed_fps);

// ---- маршрут Джастина ----
ROUTE  = [0, 1, 2, 1];                       // Белок -> Корица -> Черныш -> Корица -> повтор
rk     = 0;
state  = "stand";                            // stand / pet / walk
st_t   = 0;                                  // общий таймер пары (с)
WALK_T = 1.875; PET_T = 2; STAND_T = 1;
jx = HX[0] - 26; jy = y + 126; jdir = 1; jframe = 0;
here = false;                                // Джастин сейчас во дворе

// ---- Макс у лошади ----
mx_state = "";                               // "" / menu / walk / act
mx_stall = -1;                               // зарезервированное за Макс стойло
mx_kind  = "";                               // pet / apple / carrot
mx_t = 0; mx_paid = false; mx_cool = 0;
mx_x = 0; mx_y = 0; mx_tx = 0; mx_ty = 0;    // левый верх Макс (как у obj_max) и цель
mx_face = "right";
near_stall = -1;

// коллизия: основание здания и стойла с кормушками (без крыши и прозрачного поля), ведро и сено
var _w = instance_create_depth(x, y + 64, 0, obj_wall);
_w.image_xscale = 300 / sprite_get_width(spr_wall); _w.image_yscale = (120 - 64) / sprite_get_height(spr_wall);

justin = instance_create_depth(jx, jy, -jy - 1, obj_js_justin);  justin.owner = id;
maxact = instance_create_depth(0, 0, depth - 1, obj_js_maxact);  maxact.owner = id;

// Джастин во дворе: днём и не когда он ждёт Макс дома («Геройские будни», scr_chapter2)
yard_ok = function() {
    var _h = instance_exists(obj_day_controller) ? obj_day_controller.hour : 12;
    if (_h < 8 || _h >= 19) return false;
    if (ch2_active() && global.ch2.frog_met && global.ch2.justin != "done") return false;
    return true;
};
// стойло занято Джастином: он у него или идёт к нему
justin_at = function(_i) {
    if (!here) return false;
    if (ROUTE[rk] == _i) return true;
    return (state == "walk" && ROUTE[(rk + 1) mod array_length(ROUTE)] == _i);
};
// вернуть Макс управление (любой выход из действия)
max_release = function() {
    if (instance_exists(obj_max) && (mx_state == "walk" || mx_state == "act")) {
        obj_max.x = mx_x; obj_max.y = mx_y; obj_max.visible = true;
        obj_max.direction_facing = mx_face; obj_max.sprite_index = spr_max_idle_right; obj_max.image_index = 0;
        global.control_locked = false;
    }
    mx_state = ""; mx_stall = -1; mx_kind = ""; mx_cool = 20;
};
// выбор в меню (stable_on_event, scr_stable)
max_choose = function(_e) {
    var _s = mx_stall;
    if (_e == "mh_leave" || _s < 0 || !instance_exists(obj_max)) { mx_state = ""; mx_stall = -1; mx_cool = 15; return; }
    var _kind = string_delete(_e, 1, 3);
    var _item = (_kind == "apple") ? ITEM_APPLE : ((_kind == "carrot") ? ITEM_CARROT : "");
    if (_item != "" && inventory_get_amount(_item) <= 0) {
        mx_state = ""; mx_stall = -1; mx_cool = 15;
        dialog_seq_start([forest_page("max", [_kind == "apple" ? "Ой, яблок у меня нет." : "Ой, моркови у меня нет.",
                                              _kind == "apple" ? "Можно собрать на ферме, в саду." : "Можно вырастить на ферме."])], "");
        return;
    }
    if (justin_at(_s)) { mx_state = ""; mx_stall = -1; mx_cool = 15; return; }
    mx_kind = _kind;
    mx_x = obj_max.x; mx_y = obj_max.y;
    mx_tx = HX[_s] - (_kind == "pet" ? 26 : 31) - 16; mx_ty = y + 126 - 48;
    mx_face = "right";
    global.control_locked = true;
    obj_max.visible = false;                 // Макс рисует obj_js_maxact — одна фигура
    mx_state = "walk";
};
'''
STEP = r'''// ===== КОНЮШНЯ (STEP) =====
var _busy_max = (mx_state == "walk" || mx_state == "act");
var _pause = (global.control_locked && !_busy_max) || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice);
// лошади жуют всегда, кроме тех, с кем сейчас Джастин или Макс (их фаза ждёт)
if (!_pause) for (var i = 0; i < 3; i++) if (i != petting && !(i == mx_stall && mx_state == "act")) eat_t[i] += DT;
if (mx_cool > 0) mx_cool--;

// ---------- Макс ----------
near_stall = -1;
if (mx_state == "" && instance_exists(obj_max) && obj_max.visible && !global.control_locked
&&  !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice)) {
    var _fx = max_fx(), _fy = max_fy(), _bd = 999;
    if (_fy >= y + 118 && _fy <= y + 190)
        for (var i = 0; i < 3; i++) { var _d = abs(_fx - (HX[i] - 28)); if (_d < 40 && _d < _bd) { _bd = _d; near_stall = i; } }
    if (near_stall >= 0 && !justin_at(near_stall) && mx_cool <= 0 && keyboard_check_pressed(ord("E"))) {
        mx_stall = near_stall; mx_state = "menu";
        var _na = inventory_get_amount(ITEM_APPLE), _nc = inventory_get_amount(ITEM_CARROT);
        mz_choice(HORSE_NAME[mx_stall], "",
            ["Погладить", _na > 0 ? "Дать яблоко (" + string(_na) + ")" : "Дать яблоко (нет)",
                          _nc > 0 ? "Дать морковь (" + string(_nc) + ")" : "Дать морковь (нет)", "Отойти"],
            ["mh_pet", "mh_apple", "mh_carrot", "mh_leave"]);
    }
}
if (mx_state == "menu" && !instance_exists(obj_ui_choice)) { mx_state = ""; mx_stall = -1; }   // закрыли меню без выбора
if (mx_state == "walk") {                    // подход: сначала вбок по дорожке, потом к кормушке
    var _sp = 1.6;
    if (abs(mx_tx - mx_x) > 0.01) { var _d = clamp(mx_tx - mx_x, -_sp, _sp); mx_x += _d; mx_face = (_d > 0) ? "right" : "left"; }
    else if (abs(mx_ty - mx_y) > 0.01) { var _d = clamp(mx_ty - mx_y, -_sp, _sp); mx_y += _d; mx_face = (_d > 0) ? "down" : "up"; }
    else { mx_x = mx_tx; mx_y = mx_ty; mx_face = "right"; mx_state = "act"; mx_t = 0; mx_paid = false; }
    obj_max.x = mx_x; obj_max.y = mx_y;      // камера идёт за ней
} else if (mx_state == "act") {
    mx_t += DT;
    var _f = min(15, floor(mx_t * 8));
    if (_f >= 8 && !mx_paid && mx_kind != "pet") {           // лошадь забирает угощение — списать ровно один плод
        mx_paid = true;
        if (!inventory_remove(mx_kind == "apple" ? ITEM_APPLE : ITEM_CARROT, 1)) { max_release(); }
    }
    if (mx_state == "act" && mx_t >= 2) max_release();
}

// ---------- Джастин ----------
here = yard_ok();
if (!here) { petting = -1; exit; }
if (_pause) exit;

var _a = ROUTE[rk];
switch (state) {
case "stand":
    jx = HX[_a] - 26; jy = y + 126; jdir = 1; jframe = 0;
    st_t += DT;
    if (st_t >= STAND_T && _a != mx_stall) { state = "pet"; st_t = 0; petting = _a; }
    break;
case "pet":
    jx = HX[_a] - 26; jy = y + 126; jdir = 1;
    st_t += DT;
    jframe = min(15, floor(st_t * 8));
    if (st_t >= PET_T) { petting = -1; state = "walk"; st_t = 0; jframe = 0; }
    break;
case "walk":
    var _b = ROUTE[(rk + 1) mod array_length(ROUTE)];
    if (st_t == 0 && (_b == mx_stall)) { jframe = 0; jdir = 1; break; }   // стойло у Макс — ждёт на месте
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
DRAW = r'''// ===== КОНЮШНЯ (DRAW): здание -> лошади -> кормушки -> ведро и сено (Джастин и Макс — свои объекты, по ногам) =====
draw_sprite(spr_js_stable, 0, x, y);
for (var i = 0; i < 3; i++) {
    if (i == mx_stall && mx_state == "act")
        draw_sprite(mx_kind == "pet" ? horse_pet[i] : horse_treat[i], min(15, floor(mx_t * 8)), HX[i] - 28, y + 44);
    else if (i == petting) draw_sprite(horse_pet[i], min(15, floor(st_t * 8)), HX[i] - 28, y + 44);
    else                   draw_sprite(horse_eat[i], floor(eat_t[i] * 8) mod 16, HX[i] - 28, y + 44);
}
for (var i = 0; i < 3; i++) draw_sprite(spr_js_manger, 0, HX[i] - 29, y + 100);
draw_sprite(spr_js_bucket, 0, x, y + 102);
draw_sprite(spr_js_hay, 0, x + 254, y + 89);
'''
CLEAN = '// ===== КОНЮШНЯ (CLEAN UP): уход из комнаты посреди действия — вернуть Макс и управление =====\nmax_release();\n'
MA_DRAW = r'''// ===== МАКС У ЛОШАДИ (DRAW) — состояние у obj_justin_stable =====
var o = owner;
if (!instance_exists(o)) exit;
if (o.mx_state == "walk") {
    var _s = spr_max_walk_right;
    switch (o.mx_face) { case "left": _s = spr_max_walk_left; break; case "up": _s = spr_max_walk_up; break; case "down": _s = spr_max_walk_down; break; }
    depth = -(o.mx_y + 48) - 1;
    draw_sprite(_s, (current_time div 125) mod sprite_get_number(_s), round(o.mx_x), round(o.mx_y));
} else if (o.mx_state == "act") {
    var _f = min(15, floor(o.mx_t * 8));
    var _s = (o.mx_kind == "apple") ? spr_mxs_apple : ((o.mx_kind == "carrot") ? spr_mxs_carrot : spr_mxs_pet);
    depth = -(o.mx_y + 48) - 1;
    draw_sprite(_s, _f, round(o.mx_x) + 16, round(o.mx_y) + 48);                     // ноги (16,48)
    draw_sprite(spr_mxs_friendship, _f, o.HX[o.mx_stall] - 2, o.y + 44 + 1);          // сердечко над лошадью
} else if (o.near_stall >= 0) {
    depth = o.depth - 2;
    var _hx = o.HX[o.near_stall] - 16, _hy = o.y + 40;
    if (o.justin_at(o.near_stall)) draw_hint("Тут Джастин", _hx, _hy, true);
    else draw_hint("[E] " + o.HORSE_NAME[o.near_stall], _hx, _hy, true);
}
'''
for name, ev in [('obj_justin_stable', {(0, 0, 'Create_0.gml'): CREATE, (3, 0, 'Step_0.gml'): STEP, (8, 0, 'Draw_0.gml'): DRAW, (12, 0, 'CleanUp_0.gml'): CLEAN}),
                 ('obj_js_maxact', {(0, 0, 'Create_0.gml'): '// ===== МАКС У ЛОШАДИ (CREATE) — создаёт obj_justin_stable =====\nowner = noone;\n',
                                    (8, 0, 'Draw_0.gml'): MA_DRAW})]:
    if os.path.exists(f'{P}/objects/{name}'): shutil.rmtree(f'{P}/objects/{name}')
    gm_res.obj(P, name, None, None, ev, solid=False)
gm_res.add_to_yyp(P, ['obj_justin_stable', 'obj_js_maxact'])

# ---------- 3. событие меню ----------
if not os.path.exists(f'{P}/scripts/scr_stable'):
    os.makedirs(f'{P}/scripts/scr_stable')
    t = rd('scripts/scr_mazagor/scr_mazagor.yy').replace('scr_mazagor', 'scr_stable'); wr('scripts/scr_stable/scr_stable.yy', t)
    y = rd('max_farm_demo.yyp')
    i = y.index('  "resources":['); j = y.index('\n  ],', i)
    y = y[:j] + '\n    {"id":{"name":"scr_stable","path":"scripts/scr_stable/scr_stable.yy",},},' + y[j:]; wr('max_farm_demo.yyp', y)
wr('scripts/scr_stable/scr_stable.gml', '''// ===== КОНЮШНЯ ДЖАСТИНА: выбор Макс у лошади (b77) =====
// События меню obj_ui_choice: mh_pet / mh_apple / mh_carrot / mh_leave -> obj_justin_stable.max_choose.
function stable_on_event(_e) {
    if (string_copy(_e, 1, 3) != "mh_") return false;
    with (obj_justin_stable) max_choose(_e);
    return true;
}
''')
FE = 'scripts/scr_forest_episode/scr_forest_episode.gml'; s = rd(FE)
hook = '            if (mz_on_event(_event)) break;   // Мазагор, дары, ежонок (scr_mazagor, b71)'
if 'stable_on_event' not in s:
    assert s.count(hook) == 1
    s = s.replace(hook, hook + '\n            if (stable_on_event(_event)) break;   // Макс у лошадей конюшни (scr_stable, b77)'); wr(FE, s)
print('b77: Макс у лошадей')
