# b94: оживление фермы (после b93).
# - курицы и цыплята гуляют во дворе у курятника (вместо статичных F018/F025/F020), клюют; ночью — в курятнике;
# - листья: лежат на траве, порыв ветра раз в 10-20 с поднимает 1-3 (как в Нижнем городе и деревне);
# - блики: по окнам дома, сарая и пекарни изредка пробегает отблеск, мерцают искорки на фонарях, бидоне и лейке;
# - фонари светятся тёплым жёлтым (днём мягко, вечером и ночью ярче);
# - два солнечных столба света (у колодца и в саду) с плавающими пылинками.
# Всё — только отрисовка: маски кустов и предметов, события и сохранения не меняются.
# python3 b94_farm_fx.py <project>
import sys, os, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_res

P = sys.argv[1]
DAY = '(!instance_exists(obj_day_controller) || (obj_day_controller.hour >= 6 && obj_day_controller.hour < 20))'
PAUSE = 'if (variable_global_exists("paused") && global.paused) exit;'

# ---------------------------------------------------------------- воздух: ветер, листья, свет, сборка оживления
AIR_CREATE = r'''// ===== ФЕРМА: ВЕТЕР, ЛЕТЯЩИЕ ЛИСТЬЯ, СТОЛБЫ СВЕТА С ПЫЛИНКАМИ (CREATE), b94 =====
// Создаётся obj_mfq_decor после украшений. Здесь же статичные курицы, вывески, подсолнухи и кусты
// заменяются живыми курицами obj_mfq_hen.
depth = -1500;
t = 0;
gust_t = irandom_range(600, 1200); gust_dir = 1; gust_boost = 0;

// --- курицы и цыплята (спрайт смотрит вправо; ноги курицы — (12,26) от левого верха)
var _hens = [];
with (obj_mz_deco) {
    if (sprite_index == spr_mfq_hen) { array_push(_hens, [x + 12 * image_xscale, y + 26]); instance_destroy(); }
    else if (sprite_index == spr_mfq_chicks) instance_destroy();
}
var _lead = noone;
for (var i = 0; i < array_length(_hens); i++) {
    var _h = instance_create_depth(_hens[i][0], _hens[i][1], -_hens[i][1], obj_mfq_hen);
    _h.kind = 0; _h.face = (i == 0) ? 1 : -1;
    if (_lead == noone) _lead = _h;
}
if (_lead != noone) for (var k = 0; k < 2; k++) {
    var _c = instance_create_depth(_lead.x - 16 - k * 8, _lead.y + 3 + k * 3, 0, obj_mfq_hen);
    _c.kind = 1; _c.part = k; _c.leader = _lead;
}

// --- блики на окнах (по зданию — свой объект на глубине здания) и искорки
var _win = [[obj_barn, [[83, 170, 29, 25]]], [obj_home, [[425, 122, 30, 23], [402, 180, 28, 30]]],
            [obj_bakery_outside, [[997, 195, 68, 35]]]];
for (var i = 0; i < array_length(_win); i++) {
    var _b = instance_find(_win[i][0], 0);
    if (_b == noone) continue;
    var _g = instance_create_depth(0, 0, _b.depth - 1, obj_mfq_shine);
    _g.rects = _win[i][1]; _g.target = _b;
    _g.timers = []; for (var j = 0; j < array_length(_g.rects); j++) array_push(_g.timers, -irandom_range(60, 420));
}
sparks = [];                                            // [x, y, таймер] — фонари (стекло), бидон, лейка
var _sp = [[306, 135], [538, 372], [1133, 608], [22, 243], [389, 618]];
for (var i = 0; i < array_length(_sp); i++) array_push(sparks, [_sp[i][0], _sp[i][1], -irandom_range(30, 300)]);
lamps = [[309, 140], [535, 377], [1136, 613]];          // тёплое свечение у стекла фонарей

// --- столбы света: низ (cx, cy) на земле, верх смещён вправо-вверх; пылинки u — по высоте, v — поперёк
beams = [[430, 578], [760, 610]];
motes = [];
for (var i = 0; i < array_length(beams); i++) repeat (18)
    array_push(motes, { b: i, u: random(1), v: random_range(-0.8, 0.8), du: random_range(-0.0012, 0.0012), ph: random(6.28) });

// --- листья на траве (рисует obj_mfq_fx_ground), полёт — здесь
leaf_pts = [[70, 110], [250, 84], [470, 98], [860, 112], [1010, 122], [1230, 150], [300, 300], [520, 302], [780, 305],
            [1100, 306], [420, 446], [560, 470], [740, 600], [960, 612], [1110, 640], [470, 690], [700, 690], [1240, 470]];
leaves = [];
for (var i = 0; i < array_length(leaf_pts); i++)
    array_push(leaves, { x: leaf_pts[i][0] + irandom_range(-6, 6), y: leaf_pts[i][1] + irandom_range(-4, 4), gy: 0, st: "ground",
                         f: choose(0, 2), col: choose(make_color_rgb(214, 160, 80), make_color_rgb(165, 160, 80), c_white),
                         vx: 0, vy: 0, t: 0, off: false });
'''

AIR_STEP = r'''// ===== ФЕРМА: ПОРЫВЫ ВЕТРА, ЛИСТЬЯ, ПЫЛИНКИ, ИСКОРКИ (STEP), b94 =====
''' + PAUSE + r'''
t++;
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam), _vy = camera_get_view_y(_cam), _vw = camera_get_view_width(_cam), _vh = camera_get_view_height(_cam);
if (--gust_t <= 0) {
    gust_t = irandom_range(600, 1200); gust_dir = choose(1, -1); gust_boost = 60;
    var _cand = [];
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st == "ground" && L.x > _vx - 40 && L.x < _vx + _vw + 40 && L.y > _vy && L.y < _vy + _vh + 40) array_push(_cand, i);
    }
    var _n = min(array_length(_cand), irandom_range(1, 3));
    for (var k = 0; k < _n; k++) {
        var _j = irandom(array_length(_cand) - 1);
        var L2 = leaves[_cand[_j]]; array_delete(_cand, _j, 1);
        L2.st = "slide"; L2.t = irandom(12); L2.gy = L2.y; L2.off = (k == 0 && irandom(3) == 0);
    }
}
if (gust_boost > 0) gust_boost -= 1;
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    switch (L.st) {
        case "slide":
            L.t += 1; L.x += gust_dir * 0.35;
            if (L.t >= 24) { L.st = "fly"; L.t = 0; L.vx = gust_dir * random_range(1.4, 2.2); L.vy = random_range(-1.5, -1.0); }
            break;
        case "fly":
            L.t += 1; L.x += L.vx; L.y += L.vy;
            L.vy += L.off ? 0.004 : 0.022; L.vx *= 0.998;
            L.f = [0, 1, 2, 1][(L.t div 6) mod 4];
            if (L.off && (L.x < _vx - 40 || L.x > _vx + _vw + 40 || L.y < _vy - 40)) {
                L.st = "ground"; L.f = choose(0, 2); L.off = false; L.vx = 0; L.vy = 0;     // унесло — ложится в другом месте
                var _p = leaf_pts[irandom(array_length(leaf_pts) - 1)];
                L.x = _p[0] + irandom_range(-10, 10); L.y = _p[1] + irandom_range(-6, 6);
            } else if (!L.off && L.vy > 0 && L.y >= L.gy + 4) { L.y = L.gy + 4; L.st = "ground"; L.f = choose(0, 2); }
            break;
    }
}
for (var i = 0; i < array_length(motes); i++) {                  // пылинки медленно плывут, при порыве — быстрее вбок
    var M = motes[i];
    M.u += M.du; M.v += sin(t * 0.01 + M.ph) * 0.002 + gust_dir * (gust_boost / 60) * 0.01;
    if (M.u < 0 || M.u > 1 || abs(M.v) > 1) { M.u = random(1); M.v = random_range(-0.7, 0.7); M.du = random_range(-0.0012, 0.0012); }
}
for (var i = 0; i < array_length(sparks); i++) { sparks[i][2] += 1; if (sparks[i][2] > 40) sparks[i][2] = -irandom_range(180, 420); }
'''

AIR_DRAW = r'''// ===== ФЕРМА: ЛЕТЯЩИЕ ЛИСТЬЯ, СВЕТ, ПЫЛИНКИ, ИСКОРКИ (DRAW), b94 =====
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
// фонари: жёлтое свечение вокруг стекла — днём мягкое, в сумерках и ночью ярче, чуть мерцает
var _dk = instance_exists(obj_day_controller) ? obj_day_controller.darkness : 0;
var _lk = 1 + 1.2 * clamp(_dk * 2, 0, 1);
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(lamps); i++) {
    var _fl = 1 + 0.08 * sin(t * 0.07 + i * 1.7) + 0.05 * sin(t * 0.29 + i);
    var _lx = lamps[i][0], _ly = lamps[i][1];
    draw_set_alpha(0.16 * _lk * _fl); draw_circle_color(_lx, _ly, 30, make_color_rgb(255, 200, 70), c_black, false);
    draw_set_alpha(0.30 * _lk * _fl); draw_circle_color(_lx, _ly, 13, make_color_rgb(255, 225, 110), c_black, false);
    draw_set_alpha(0.22 * _lk * _fl); draw_circle_color(_lx, _ly + 22, 16, make_color_rgb(255, 190, 60), c_black, false);   // пятно на земле под фонарём
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
if (!''' + DAY + r''') exit;
var _warm = make_color_rgb(255, 226, 150);
// столбы света: трапеция от верха (вправо-вверх, гаснет) к пятну на земле; светлит (bm_add), дышит
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(beams); i++) {
    var _bx = beams[i][0], _by = beams[i][1], _a = 0.16 + 0.04 * sin(t * 0.012 + i * 2);
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex_color(_bx + 70 - 18, _by - 170, _warm, 0.02);
    draw_vertex_color(_bx + 70 + 18, _by - 170, _warm, 0.02);
    draw_vertex_color(_bx - 2, _by - 85, _warm, _a * 0.8);
    draw_vertex_color(_bx + 70 - 35 + 26, _by - 85, _warm, _a * 0.8);
    draw_vertex_color(_bx - 32, _by, _warm, _a);
    draw_vertex_color(_bx + 32, _by, _warm, _a);
    draw_primitive_end();
}
gpu_set_blendmode(bm_normal);
for (var i = 0; i < array_length(motes); i++) {
    var M = motes[i], _b = beams[M.b];
    var _cx = lerp(_b[0] + 70, _b[0], M.u), _hw = lerp(18, 32, M.u);
    var _mx = round(_cx + M.v * _hw), _my = round(lerp(_b[1] - 170, _b[1], M.u));
    var _tw = 0.5 + 0.5 * sin(t * 0.05 + M.ph);
    var _ma = (0.45 + 0.5 * _tw) * min(1, M.u * 4) * min(1, (1 - abs(M.v)) * 3);
    draw_set_alpha(_ma); draw_point_color(_mx, _my, make_color_rgb(255, 250, 220));
    if (_tw > 0.8) { draw_set_alpha(_ma * 0.45); draw_point_color(_mx + 1, _my, c_white); draw_point_color(_mx, _my + 1, c_white); }
}
// искорки
gpu_set_blendmode(bm_normal);
for (var i = 0; i < array_length(sparks); i++) {
    var _st = sparks[i][2];
    if (_st < 0) continue;
    var _k = sin(pi * _st / 40), _x = sparks[i][0], _y = sparks[i][1], _r = (_k > 0.6) ? 2 : 1;
    draw_set_alpha(0.9 * _k);
    draw_point_color(_x, _y, c_white);
    draw_line_color(_x - _r, _y, _x + _r + 1, _y, c_white, c_white);
    draw_line_color(_x, _y - _r, _x, _y + _r + 1, c_white, c_white);
}
draw_set_alpha(1);
'''

GROUND_DRAW = r'''// ===== ФЕРМА: ЛИСТЬЯ НА ЗЕМЛЕ (DRAW), b94 — над землёй и грядками, под тенью Макс =====
if (!instance_exists(obj_mfq_fx_air)) exit;
with (obj_mfq_fx_air) for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "ground" || L.st == "slide") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
'''

HEN_CREATE = r'''// ===== ФЕРМА: КУРИЦА / ЦЫПЛЁНОК ВО ДВОРЕ (CREATE), b94 — только декор, без взаимодействия =====
// x, y — точка ног. kind 0 — курица (бродит по двору у курятника), 1 — цыплёнок part 0/1 (бежит за leader).
kind = 0; part = 0; leader = noone; face = 1;
st = "idle"; st_t = irandom_range(30, 120); tx = x; ty = y;
t = irandom(100); dip = 0; bob = 0;
'''

HEN_STEP = r'''// ===== ФЕРМА: КУРИЦА / ЦЫПЛЁНОК (STEP), b94 =====
// Двор: X 536..624 (слева от курятника) и полоса перед курятником Y 144..152 до плитки чайного стола.
''' + PAUSE + r'''
visible = ''' + DAY + r''';                 // ночью куры в курятнике
t++; bob = 0;
if (kind == 0) {
    switch (st) {
        case "idle":
            dip = 0;
            if (--st_t <= 0) {
                if (irandom(2) == 0) { st = "peck"; st_t = irandom_range(60, 140); }
                else {
                    st = "walk"; tx = 580; ty = 124;
                    repeat (20) {
                        var _x = irandom_range(536, 700), _y = irandom_range(106, 152);
                        if (_x <= 624 || _y >= 144) { tx = _x; ty = _y; break; }
                    }
                }
            }
            break;
        case "peck":
            dip = ((st_t div 9) mod 3 == 0) ? 1 : 0;
            if (--st_t <= 0) { dip = 0; st = "idle"; st_t = irandom_range(40, 160); }
            break;
        case "walk":
            var _d = point_distance(x, y, tx, ty);
            if (_d < 0.5) { st = "idle"; st_t = irandom_range(30, 120); }
            else {
                var _sx = tx, _sy = ty;                                // в полосу перед курятником — сначала вниз
                if (y < 144 && tx > 618) { _sx = min(x, 618); _sy = 146; }
                if (x > 618 && y < 144) { _sx = x; _sy = 146; }
                var _ds = max(0.01, point_distance(x, y, _sx, _sy));
                x += (_sx - x) / _ds * 0.32; y += (_sy - y) / _ds * 0.32;
                if (abs(_sx - x) > 0.5) face = sign(_sx - x);
                bob = ((t div 8) mod 2 == 0) ? -1 : 0;
            }
            break;
    }
} else if (instance_exists(leader)) {
    var _gx = leader.x - leader.face * (14 + part * 8), _gy = leader.y + 2 + part * 4;
    var _d = point_distance(x, y, _gx, _gy);
    if (_d > 3) {
        var _sp = min(0.6, _d * 0.04 + 0.2);
        x += (_gx - x) / _d * _sp; y += (_gy - y) / _d * _sp;
        if (abs(_gx - x) > 0.5) face = sign(_gx - x);
        bob = ((t div 5) mod 2 == 0) ? -1 : 0; dip = 0;
    } else {
        face = (leader.x >= x) ? 1 : -1;
        dip = (((t + part * 37) div 11) mod 7 == 0) ? 1 : 0;              // клюёт рядом с наседкой
    }
}
depth = -round(y);
'''

HEN_DRAW = r'''// ===== ФЕРМА: КУРИЦА / ЦЫПЛЁНОК (DRAW), b94 — клевок: голова на 1 px вниз =====
var _x = round(x), _y = round(y) + bob, _xs = face;
if (kind == 0) {
    var _px = _x - 12 * _xs, _py = _y - 26;                         // спрайт 24x27, ноги (12,26)
    if (dip == 0) draw_sprite_ext(spr_mfq_hen, 0, _px, _py, _xs, 1, 0, c_white, 1);
    else {
        draw_sprite_part_ext(spr_mfq_hen, 0, 0, 12, 24, 15, _px, _py + 12, _xs, 1, c_white, 1);
        draw_sprite_part_ext(spr_mfq_hen, 0, 0, 0, 11, 12, _px, _py, _xs, 1, c_white, 1);
        draw_sprite_part_ext(spr_mfq_hen, 0, 11, 0, 13, 12, _x + _xs * (11 - 12), _py + 1, _xs, 1, c_white, 1);
    }
} else {
    var _L = (part == 0) ? 0 : 12, _T = (part == 0) ? 0 : 2, _w = (part == 0) ? 12 : 13, _h = (part == 0) ? 13 : 12;
    draw_sprite_part_ext(spr_mfq_chicks, 0, _L, _T, _w, _h, _x - 6 * _xs, _y - (_h - 1) + dip, _xs, 1, c_white, 1);
}
'''

SHINE_CREATE = r'''// ===== ФЕРМА: ОТБЛЕСК НА ОКНАХ (CREATE), b94 — на глубине здания; rects/timers задаёт obj_mfq_fx_air =====
rects = []; timers = []; target = noone;   // здание выставляет depth в своём Step — подстраиваемся каждый кадр
'''

SHINE_STEP = r'''// ===== ФЕРМА: ОТБЛЕСК НА ОКНАХ (STEP), b94 — раз в 6-12 с по окну пробегает косая полоса света =====
''' + PAUSE + r'''
if (instance_exists(target)) depth = target.depth - 1;
for (var i = 0; i < array_length(timers); i++) { timers[i] += 1; if (timers[i] > 46) timers[i] = -irandom_range(360, 720); }
'''

SHINE_DRAW = r'''// ===== ФЕРМА: ОТБЛЕСК НА ОКНАХ (DRAW), b94 =====
// строка полосы — два треугольника ровно по пикселям [x, x+w) x [y, y+1)
var mfq_quad = function(_x, _y, _w, _a) {
    draw_primitive_begin(pr_trianglelist);
    draw_vertex_color(_x, _y, c_white, _a); draw_vertex_color(_x + _w, _y, c_white, _a); draw_vertex_color(_x, _y + 1, c_white, _a);
    draw_vertex_color(_x + _w, _y, c_white, _a); draw_vertex_color(_x + _w, _y + 1, c_white, _a); draw_vertex_color(_x, _y + 1, c_white, _a);
    draw_primitive_end();
};
if (!''' + DAY + r''') exit;
draw_set_color(c_white);
for (var i = 0; i < array_length(rects); i++) {
    var _st = timers[i];
    if (_st < 0) continue;
    var R = rects[i], _w = R[2], _h = R[3];
    var _s = -_h * 0.6 + (_w + _h * 1.2) * _st / 46;                 // полоса идёт слева направо, наклон 0.6
    for (var r = 0; r < _h; r++) {
        var _c = floor(_s + (_h - r) * 0.6);
        var _a = clamp(_c, 0, _w), _b = clamp(_c + 3, 0, _w);
        if (_b > _a) mfq_quad(R[0] + _a, R[1] + r, _b - _a, 0.34);
        var _a2 = clamp(_c + 6, 0, _w), _b2 = clamp(_c + 7, 0, _w);
        if (_b2 > _a2) mfq_quad(R[0] + _a2, R[1] + r, _b2 - _a2, 0.22);
    }
}
draw_set_alpha(1);
'''

OBJS = {
    'obj_mfq_fx_air':    {(0, 0, 'Create_0.gml'): AIR_CREATE, (3, 0, 'Step_0.gml'): AIR_STEP, (8, 0, 'Draw_0.gml'): AIR_DRAW},
    'obj_mfq_fx_ground': {(8, 0, 'Draw_0.gml'): GROUND_DRAW},
    'obj_mfq_hen':       {(0, 0, 'Create_0.gml'): HEN_CREATE, (3, 0, 'Step_0.gml'): HEN_STEP, (8, 0, 'Draw_0.gml'): HEN_DRAW},
    'obj_mfq_shine':     {(0, 0, 'Create_0.gml'): SHINE_CREATE, (3, 0, 'Step_0.gml'): SHINE_STEP, (8, 0, 'Draw_0.gml'): SHINE_DRAW},
}
if os.path.exists(f'{P}/objects/obj_mfq_sway'): shutil.rmtree(f'{P}/objects/obj_mfq_sway')   # качание убрано по просьбе
for n, ev in OBJS.items():
    if os.path.exists(f'{P}/objects/{n}'): shutil.rmtree(f'{P}/objects/{n}')
    gm_res.obj(P, n, None, None, ev, solid=False)
gm_res.add_to_yyp(P, list(OBJS))

cp = f'{P}/objects/obj_mfq_decor/Create_0.gml'; c = open(cp).read()
if 'obj_mfq_fx_air' not in c:
    c = c.rstrip('\n') + '\n\n// b94: оживление — листья на земле, затем ветер, курицы, качание, блики и столбы света\n' \
        'instance_create_depth(0, 0, 1360, obj_mfq_fx_ground);\ninstance_create_depth(0, 0, -1500, obj_mfq_fx_air);\n'
    open(cp, 'w').write(c)
# --- бабочки (obj_ambience): к двум над огородом — ещё четыре, у каждой своя цветочная зона
def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:60]); open(p, 'w').write(t.replace(old, new))
code('objects/obj_ambience/Create_0.gml', 'bfly_alpha = 0;\n',
     'bfly_alpha = 0;\n'
     '// b94: ещё четыре бабочки по ферме — у каждой своя зона (zx1, zx2, zy1, zy2): цветы у дома, подсолнухи у курятника,\n'
     '// подсолнухи у пекарни, сад\n'
     'var _bz = [[300, 480, 200, 290, 130, 180, 240, 60, 90, 170], [700, 860, 30, 120, 250, 220, 80, 150, 110, 30],\n'
     '           [1100, 1250, 120, 240, 255, 170, 70, 140, 70, 30], [600, 1220, 420, 640, 250, 205, 225, 200, 110, 150]];\n'
     'for (var _i = 0; _i < array_length(_bz); _i++) {\n'
     '    var _z = _bz[_i], _sx = random_range(_z[0], _z[1]), _sy = random_range(_z[2], _z[3]);\n'
     '    array_push(butterflies, { x: _sx, y: _sy, tx: _sx, ty: _sy, vx: 0, vy: 0, ph: irandom(900), zx1: _z[0], zx2: _z[1], zy1: _z[2], zy2: _z[3],\n'
     '                              c1: make_color_rgb(_z[4], _z[5], _z[6]), c2: make_color_rgb(_z[7], _z[8], _z[9]) });\n'
     '}\n')
code('objects/obj_ambience/Step_0.gml',
     '            f.tx = random_range(GARDEN_X1, GARDEN_X2);\n            f.ty = random_range(GARDEN_Y1, GARDEN_Y2);\n',
     '            var _zn = variable_struct_exists(f, "zx1");                        // b94: своя зона или огород\n'
     '            f.tx = _zn ? random_range(f.zx1, f.zx2) : random_range(GARDEN_X1, GARDEN_X2);\n'
     '            f.ty = _zn ? random_range(f.zy1, f.zy2) : random_range(GARDEN_Y1, GARDEN_Y2);\n')
bb = f'{P}/objects/obj_bulletinboar'
d0 = open(f'{bb}/Draw_0.gml').read()
HINT = 'if (near_player && !global.control_locked) {\n    draw_hint("[E] Смотреть", (bbox_left + bbox_right) * 0.5, bbox_top - 8, true);\n}\n'
if HINT in d0:
    open(f'{bb}/Draw_0.gml', 'w').write(d0.replace('// Подсказка [E] когда игрок рядом\n' + HINT, '// Подсказка [E] — в Draw End (b94: поверх куриц и всего, что ходит рядом)\n'))
    open(f'{bb}/Draw_73.gml', 'w').write('// ===== ДОСКА ОБЪЯВЛЕНИЙ (DRAW END) — подсказка [E] поверх всего (b94) =====\n' + HINT +
        'draw_set_font(-1);\ndraw_set_halign(fa_left);\ndraw_set_valign(fa_top);\ndraw_set_color(c_white);\n')
    y = open(f'{bb}/obj_bulletinboar.yy').read()
    ev = '{"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":0,"eventType":8,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},'
    assert y.count(ev) == 1
    open(f'{bb}/obj_bulletinboar.yy', 'w').write(y.replace(ev, ev + '\n    ' + ev.replace('"eventNum":0', '"eventNum":73')))
print('b94 ok')
