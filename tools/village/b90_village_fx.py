# b90: оживление центра деревни (12-29): фонтан, блики на реке у моста, флажки на ветру, листья (как в Нижнем городе).
# Три объекта по глубине: obj_vc_fx_ground (633 — над землёй и водой, под мостом и объектами: блики реки, листья на земле),
# obj_vc_fx_fountain (сразу над фонтаном: струи, круги от капель, блики в чашах, мерцание искорок),
# obj_vc_fx_air (-1500 — в воздухе: летящие листья и флажки над мостом). Создаёт obj_vc_decor (b89).
# python3 b90_village_fx.py <project> <art_incoming/village_v2>
import sys, os, json, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_res

P, A = sys.argv[1], sys.argv[2]
pl = json.load(open(f'{A}/placement.json'))
fa = next(a for a in pl['additions'] if a['sprite'] == 'spr_vc_fountain')
fl = next(a for a in pl['additions'] if a['sprite'] == 'spr_vc_bridge_flags')
FX, FY = fa['left'], fa['top']; FD = fa['depth_ref']

ground = {
(0, 0, 'Create_0.gml'): '''// ===== ДЕРЕВНЯ: БЛИКИ НА РЕКЕ, ЛИСТЬЯ НА ЗЕМЛЕ (CREATE), b90 =====
// Глубина 633 — над тайлами воды и земли (и затенением 634), под мостом и всеми объектами.
// Блики — короткие светлые чёрточки на воде, плывут по течению вниз и тают; гуще у моста.
depth = 633;
glints = [];
RIVER_X0 = 152; RIVER_X1 = 232;              // середина русла (у берегов не рисуем)
''',
(3, 0, 'Step_0.gml'): '''// ===== ДЕРЕВНЯ: БЛИКИ НА РЕКЕ (STEP) =====
for (var i = array_length(glints) - 1; i >= 0; i--) {
    var g = glints[i]; g.t += 1; g.y += g.vy;
    if (g.t >= g.life) array_delete(glints, i, 1);
}
if (array_length(glints) < 48 && irandom(2) == 0) {
    var _near = irandom(2) > 0;                                  // 2/3 — у моста
    var _gy = _near ? random_range(300, 540) : random_range(0, 736);
    array_push(glints, { x: random_range(RIVER_X0, RIVER_X1), y: _gy, vy: random_range(0.12, 0.3), t: 0,
                         life: irandom_range(80, 170), w: choose(3, 4, 4, 5, 6, 7), c: choose(c_white, make_color_rgb(190, 235, 255)) });
}
''',
(8, 0, 'Draw_0.gml'): '''// ===== ДЕРЕВНЯ: БЛИКИ НА РЕКЕ И ЛИСТЬЯ НА ЗЕМЛЕ (DRAW) =====
for (var i = 0; i < array_length(glints); i++) {
    var g = glints[i];
    var _ga = sin(g.t / g.life * pi);
    draw_set_alpha(_ga * 0.5); draw_set_color(make_color_rgb(120, 205, 240));   // голубой перелив под бликом
    draw_rectangle(round(g.x) - 1, round(g.y) + 1, round(g.x) + g.w, round(g.y) + 1, false);
    draw_set_alpha(_ga * 0.95); draw_set_color(g.c);
    draw_rectangle(round(g.x), round(g.y), round(g.x) + g.w - 1, round(g.y), false);
    if (g.w >= 4) draw_point(round(g.x) + 1, round(g.y) - 1);   // искорка над длинным бликом
}
draw_set_alpha(1); draw_set_color(c_white);
if (instance_exists(obj_vc_fx_air)) with (obj_vc_fx_air)
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st != "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
    }
'''}

fountain = {
(0, 0, 'Create_0.gml'): f'''// ===== ДЕРЕВНЯ: ФОНТАН ОЖИВАЕТ (CREATE), b90 =====
// Поверх спрайта фонтана ({FX},{FY}, 102x96): капли бегут по двум струям из верхней чаши в бассейн,
// в местах падения расходятся круги, по воде чаш переливаются блики; искорки spr_vc_spark мерцают.
depth = {FD} - 1;
FX = {FX}; FY = {FY};
t = 0;
JETS = [[44, 21, 26, 57], [58, 21, 76, 57]];   // начало струи (у верхней чаши) -> место падения в бассейн
sparks = [];
with (obj_mz_deco) if (sprite_index == spr_vc_spark) array_push(other.sparks, id);
''',
(3, 0, 'Step_0.gml'): '''// ===== ФОНТАН (STEP) =====
t++;
for (var i = 0; i < array_length(sparks); i++) if (instance_exists(sparks[i]))
    sparks[i].image_alpha = 0.35 + 0.65 * abs(sin((t + i * 37) / 34));
''',
(8, 0, 'Draw_0.gml'): '''// ===== ФОНТАН (DRAW) =====
var _fa = 1;                                                     // за фонтаном Макс — эффекты тоже прозрачнее
with (obj_vc_decor) if (instance_exists(fountain)) _fa = fountain.image_alpha;
// капли по струям: x — линейно, y — дуга вниз (как у нарисованной струи)
for (var j = 0; j < 2; j++) {
    var J = JETS[j];
    for (var k = 0; k < 9; k++) {
        var _p = frac((t / 60) + k / 9 + j * 0.08);
        var _x = FX + lerp(J[0], J[2], _p), _y = FY + J[1] - 5 * sin(_p * pi * 0.9) + 38 * _p * _p;
        draw_set_alpha(_fa * (0.55 + 0.45 * (k mod 2))); draw_set_color(k mod 2 ? c_white : make_color_rgb(170, 225, 250));
        draw_point(round(_x), round(_y));
        if (k mod 3 == 0) draw_rectangle(round(_x), round(_y), round(_x) + 1, round(_y) + 1, false);   // крупная капля
    }
    // круги от падающих капель
    var _r = (t + j * 23) mod 46;
    draw_set_alpha(_fa * (1 - _r / 46)); draw_set_color(c_white);
    draw_ellipse(FX + J[2] - 2 - _r / 7, FY + J[3] - 1 - _r / 16, FX + J[2] + 2 + _r / 7, FY + J[3] + 1 + _r / 16, true);
}
// блики на воде бассейна и верхней чаши — переливаются по кругу
for (var k = 0; k < 9; k++) {
    var _ang = t * 0.6 + k * 40, _rx = 30 + (k mod 3) * 4;
    var _x = FX + 51 + lengthdir_x(_rx, _ang), _y = FY + 59 + lengthdir_y(_rx * 0.22, _ang);
    draw_set_alpha(_fa * abs(sin((t + k * 19) / 22))); draw_set_color(c_white);
    draw_rectangle(round(_x), round(_y), round(_x) + 2, round(_y), false);
}
for (var k = 0; k < 3; k++) {
    var _x = FX + 44 + k * 6 + round(sin((t + k * 30) / 16) * 2), _y = FY + 36;
    draw_set_alpha(_fa * abs(sin((t + k * 23) / 18)) * 0.8); draw_point(_x, _y);
}
draw_set_alpha(1); draw_set_color(c_white);
'''}

air = {
(0, 0, 'Create_0.gml'): f'''// ===== ДЕРЕВНЯ: ФЛАЖКИ НА ВЕТРУ, ЛЕТЯЩИЕ ЛИСТЬЯ (CREATE), b90 — листья как в Нижнем городе (obj_lt_ambient) =====
// Флажки над мостом ({fl["left"]},{fl["top"]}): гирлянда колышется волной, концы на фонарях неподвижны; при порыве — сильнее.
// Листья лежат у дорожек и под деревьями; раз в 12-25 с порыв подхватывает 1-3 листа: сдвиг -> подъём -> вращение -> дуга.
depth = -1500;
FLX = {fl["left"]}; FLY = {fl["top"]}; FLW = sprite_get_width(spr_vc_bridge_flags); FLH = sprite_get_height(spr_vc_bridge_flags);
with (obj_mz_deco) if (sprite_index == spr_vc_bridge_flags) visible = false;   // рисуем сами, с волной
t = 0;
gust_t = irandom_range(720, 1500); gust_dir = 1; gust_boost = 0;
var _pts = [[330, 300], [430, 296], [600, 340], [640, 470], [880, 520], [940, 560], [1110, 520], [1300, 540], [1500, 520],
            [520, 430], [300, 560], [700, 700], [960, 700], [1200, 300], [1450, 330], [60, 430], [330, 452], [1000, 250]];
leaves = [];
for (var i = 0; i < array_length(_pts); i++)
    array_push(leaves, {{ x: _pts[i][0] + irandom_range(-6, 6), y: _pts[i][1] + irandom_range(-4, 4), gy: 0, st: "ground",
                         f: choose(0, 2), col: choose(make_color_rgb(214, 160, 80), make_color_rgb(165, 160, 80), c_white),
                         vx: 0, vy: 0, t: 0, off: false }});
''',
(3, 0, 'Step_0.gml'): '''// ===== ДЕРЕВНЯ: ПОРЫВЫ ВЕТРА И ЛИСТЬЯ (STEP) =====
if (variable_global_exists("paused") && global.paused) exit;
t++;
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam), _vy = camera_get_view_y(_cam), _vw = camera_get_view_width(_cam), _vh = camera_get_view_height(_cam);
if (--gust_t <= 0) {
    gust_t = irandom_range(720, 1500); gust_dir = choose(1, -1); gust_boost = 60;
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
                L.x = irandom_range(300, 1500); L.y = choose(296, 452, 520, 700) + irandom_range(-6, 6);
            } else if (!L.off && L.vy > 0 && L.y >= L.gy + 4) { L.y = L.gy + 4; L.st = "ground"; L.f = choose(0, 2); }
            break;
    }
}
''',
(8, 0, 'Draw_0.gml'): '''// ===== ДЕРЕВНЯ: ФЛАЖКИ И ЛЕТЯЩИЕ ЛИСТЬЯ (DRAW) =====
// флажки: по столбцу в 1 px, сдвиг по Y волной; у концов (фонари) — ноль, в середине — до 2 px (при порыве — до 3)
var _amp = 1.6 + (gust_boost / 60) * 1.4;
for (var c = 0; c < FLW; c++) {
    var _m = sin(pi * c / (FLW - 1));
    var _dy = round(sin(t * 0.09 + c * 0.16) * _amp * _m);
    draw_sprite_part(spr_vc_bridge_flags, 0, c, 0, 1, FLH, FLX + c, FLY + _dy);
}
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
'''}

for name, ev in (('obj_vc_fx_ground', ground), ('obj_vc_fx_fountain', fountain), ('obj_vc_fx_air', air)):
    if os.path.exists(f'{P}/objects/{name}'): shutil.rmtree(f'{P}/objects/{name}')
    gm_res.obj(P, name, None, None, ev, solid=False)
gm_res.add_to_yyp(P, ['obj_vc_fx_ground', 'obj_vc_fx_fountain', 'obj_vc_fx_air'])

p = f'{P}/objects/obj_vc_decor/Create_0.gml'; t = open(p).read()
if 'obj_vc_fx_air' not in t:
    t += ('\n// b90: оживление — фонтан, блики на реке, флажки и листья (после украшений: эффекты находят свои спрайты)\n'
          'instance_create_depth(0, 0, 633, obj_vc_fx_ground);\n'
          'instance_create_depth(0, 0, 0, obj_vc_fx_fountain);\n'
          'instance_create_depth(0, 0, -1500, obj_vc_fx_air);\n')
    open(p, 'w').write(t)
print('b90 ok')
