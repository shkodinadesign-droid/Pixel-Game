# Нижний город: кузнец у кузницы и «жизнь» улицы — воробьи на доске объявлений у лечебницы, пылинки над дорогой,
# сухие листья, которые подхватывает ветер (art_incoming/lower_town_v1/smith_sheet.png, sparrows_leaves.png).
# Воробей: сидит / повернул голову / чистит перья / 2 фазы взмаха — 13 px в ширину (Макс 32). Лист: плашмя / ребро / обратная.
# Логика — obj_lt_ambient (воздух, поверх всего) и obj_lt_ground_leaves (листья на земле, под Макс и домами).
import sys,os,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_anim,gm_res
from b06_nature_convert import down,kmeans,crop
from lt_comps import comps,opaque
A,P=sys.argv[1],sys.argv[2]; new=[]
CH=('characters','folders/Sprites/characters.yy'); OUT=('Village room','folders/Sprites/Village room.yy')
def clean(p,box):
    x0,y0,x1,y1=box
    return [[(c[:3]+(255,) if opaque(c) else (0,0,0,0)) for c in r[x0:x1+1]] for r in p[y0:y1+1]]
def shrink(im,f):
    s=down(im,len(im[0]),len(im),f)
    return [[(tuple(int(round(v)) for v in c[:3])+(255,) if c[3] else (0,0,0,0)) for c in r] for r in s]
def quant(frames,K=32):
    pts=[c[:3] for fr in frames for r in fr for c in r if c[3]][::2]
    cent=kmeans(pts,min(K,len(set(pts)))); cache={}
    def near(c):
        if c not in cache: cache[c]=min(cent,key=lambda k:sum((k[i]-c[i])**2 for i in range(3)))
        return cache[c]
    return [[[(near(c[:3])+(255,) if c[3] else c) for c in r] for r in fr] for fr in frames]
def place(frames,valign='bottom'):
    W=max(len(f[0]) for f in frames); H=max(len(f) for f in frames); out=[]
    for f in frames:
        c=[[(0,0,0,0)]*W for _ in range(H)]; ox=(W-len(f[0]))//2; oy=(H-len(f)) if valign=='bottom' else (H-len(f))//2
        for y,r in enumerate(f):
            for x,v in enumerate(r):
                if v[3]: c[oy+y][ox+x]=v
        out.append(c)
    return out
def save(name,frames,folder,solid_rows=None,speed=0,origin='bc',K=32):
    frames=quant(frames,K); W,H=len(frames[0][0]),len(frames[0])
    org={'bc':(W//2,H-1),'tl':(0,0),'c':(W//2,H//2)}[origin]
    bb=(0,0,W-1,H-1) if solid_rows is None else (2,max(0,H-solid_rows),W-3,H-1)
    gm_anim.sprite(P,name,frames,org,bb,speed,folder=folder); new.append(name); print(name,W,'x',H,len(frames))
# ---------- кузнец (лист как у изобретателя и доктора) ----------
fn=f'{A}/smith_sheet.png'; w,h,p=png.read(fn)
_,_,_,o=comps(fn,3000); o.sort(key=lambda t:(t[1]//120,t[0]))
fr=lambda i,H=53:crop(shrink(clean(p,o[i][:4]),H/(o[i][3]-o[i][1]+1)))
save('spr_smith_idle_down',place([fr(0),fr(1)]),CH,solid_rows=6)
save('spr_smith_idle_right',place([fr(2),fr(3)]),CH,solid_rows=6)
save('spr_smith_idle_up',place([fr(4),fr(5)]),CH,solid_rows=6)
save('spr_smith_idle_left',place([fr(6),fr(7)]),CH,solid_rows=6)
save('spr_smith_walk_right',place([fr(i) for i in range(8,16)]),CH,solid_rows=6,speed=10)
save('spr_smith_talk',place([fr(i,58) for i in range(16,20)]),CH,solid_rows=6)
por=[]
for i in range(20,25):
    x0,y0,x1,y1=o[i][:4]; s=crop(shrink(clean(p,(x0,y0,x1,y1)),56/(y1-y0+1)))
    c=[[(0,0,0,0)]*56 for _ in range(56)]; ox=(56-len(s[0]))//2
    for y,r in enumerate(s[:56]):
        for x,v in enumerate(r):
            if 0<=ox+x<56 and v[3]: c[56-len(s[:56])+y][ox+x]=v
    por.append(c)
save('spr_smith_portrait_anim',por,CH,origin='tl')
# ---------- воробей и листья ----------
fn=f'{A}/sparrows_leaves.png'; w,h,p=png.read(fn)
_,_,_,o=comps(fn,400); o.sort(key=lambda t:(t[1]//120,t[0]))
# 0,1 — взмах (крылья вверх / вниз), 2 сидит, 3 повернул голову, 4 чистит перья; 5-7 лист
B=lambda i:crop(shrink(clean(p,o[i][:4]),0.04))
save('spr_sparrow',place([B(2),B(3),B(4),B(0),B(1)]),OUT,K=16)
L=lambda i:crop(shrink(clean(p,o[i][:4]),0.05))
save('spr_leaf_dry',place([L(5),L(6),L(7)],'center'),OUT,origin='c',K=12)
gm_res.add_to_yyp(P,new)

# ---------- объекты ----------
def mk(name,spr,parent,events):
    if os.path.exists(f'{P}/objects/{name}'): import shutil; shutil.rmtree(f'{P}/objects/{name}')
    gm_res.obj(P,name,spr,parent,events=events,solid=False); return name
objs=[]
objs.append(mk('obj_lt_smith','spr_smith_idle_down','obj_village_prop',{(3,0,'Step_0.gml'):
'''// ===== КУЗНЕЦ У НАКОВАЛЬНИ (STEP) — прокачка меча в следующем этапе =====
image_speed = 0;
image_index = ((current_time div 150) mod 30 == 0) ? 1 : 0;   // изредка моргает
'''}))
AMB_CREATE='''// ===== НИЖНИЙ ГОРОД: ВОРОБЬИ, ПЫЛИНКИ, ЛИСТЬЯ (CREATE) =====
// Всё в координатах комнаты (при движении камеры остаётся над своим участком). Спокойно, с паузами.
// Воробьи — на верхней планке доски объявлений у лечебницы (obj_lt_clinic_board), 2 точки посадки:
//   обычно сидит один, иногда подсаживается второй; поворачивает голову, чистит перья, перепрыгивает на свободную точку.
//   Макс ближе ~2 тайлов — улетает по диагонали вверх; Макс отошла — через 6-12 с может вернуться и сесть.
// Пылинки — над мощёной дорогой и у крыльца лечебницы, 3-6 на экран, 1-2 px, дрейф вбок, покачивание, плавное исчезание.
// Листья — у обочины, забора и дровника; раз в 12-25 с порыв подхватывает 1-3 листа: сдвиг по земле -> подъём ->
//   вращение (плашмя / ребро / обратная) -> пологая дуга дальше по дороге; иногда лист уносит за край экрана.
//   У порыва одно направление, ближайшие пылинки на секунду ускоряются туда же.
depth = -1500;                                 // в воздухе — поверх домов и Макс
// доска стоит в комнате на (880, 404), низ по центру, спрайт 86x92 -> верхняя планка на y ~316
// (экземпляр доски создаётся позже этого объекта — поэтому точки заданы числами; доску двигать вместе с ними)
slots = [[862, 316], [898, 316]];
slot_busy = [false, false];
// воробей: state sit / hop / flee / away / arrive
bird_new = function(_sitting, _slot, _away_t) {
    var _o = { state: _sitting ? "sit" : "away", slot: _slot, x: 0, y: 0, face: choose(1, -1), pose: 0, pose_t: 0,
               act_t: irandom_range(120, 300), t: 0, away_t: _away_t, sx: 0, sy: 0, tx: 0, ty: 0, vx: 0, vy: 0, stay_t: 0 };
    if (_sitting) { _o.x = slots[_slot][0]; _o.y = slots[_slot][1]; slot_busy[_slot] = true; }
    return _o;
};
birds = [bird_new(true, 0, 0), bird_new(false, 1, irandom_range(1800, 3600))];   // второй — иногда, через 30-60 с
birds[1].guest = true; birds[0].guest = false;
dust = [];
dust_target = irandom_range(3, 6);
gust_t   = irandom_range(720, 1500);           // следующий порыв через 12-25 с
gust_dir = 1;
gust_boost = 0;                                // ускорение пылинок (1 с после начала порыва)
// листья на земле: x, y, кадр (0 плашмя, 2 обратной стороной), цвет (охра / олива)
var _pts = [[548,140],[552,300],[546,470],[700,250],[704,430],[696,620],[700,760],[548,700],[544,880],
            [90,500],[210,505],[340,500],[470,505],[128,352],[60,360]];
leaves = [];
for (var i = 0; i < array_length(_pts); i++)
    array_push(leaves, { x: _pts[i][0] + irandom_range(-6, 6), y: _pts[i][1] + irandom_range(-4, 4), gy: 0,
                         st: "ground", f: choose(0, 2), col: choose(make_color_rgb(214, 160, 80), make_color_rgb(165, 160, 80), c_white),
                         vx: 0, vy: 0, t: 0, off: false });
max_feet = function() {
    if (!instance_exists(obj_max)) return [-9999, -9999];
    return [(obj_max.bbox_left + obj_max.bbox_right) * 0.5, obj_max.bbox_bottom];
};
'''
AMB_STEP='''// ===== НИЖНИЙ ГОРОД: ВОРОБЬИ, ПЫЛИНКИ, ЛИСТЬЯ (STEP) =====
if (variable_global_exists("paused") && global.paused) exit;          // пауза — всё замирает
var _m = max_feet();
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam), _vy = camera_get_view_y(_cam), _vw = camera_get_view_width(_cam), _vh = camera_get_view_height(_cam);

// ---------- воробьи ----------
for (var i = 0; i < 2; i++) {
    var b = birds[i];
    var _near = point_distance(_m[0], _m[1], b.x, b.y + 40) < 64;              // ~2 тайла (ноги Макс у доски)
    switch (b.state) {
        case "sit":
            b.pose_t = max(0, b.pose_t - 1);
            if (b.pose_t == 0) b.pose = 0;
            if (_near) {                                                       // отталкивается и улетает вверх по диагонали
                b.state = "flee"; slot_busy[b.slot] = false;
                b.vx = (b.x >= _m[0]) ? 2.0 : -2.0; b.face = sign(b.vx); b.vy = -1.6; b.t = 0;
                break;
            }
            if (--b.act_t <= 0) {
                b.act_t = irandom_range(150, 330);                             // 2.5-5.5 с покоя
                var _r = irandom(9);
                var _o = 1 - b.slot;
                if (_r < 4)      { b.pose = 1; b.pose_t = irandom_range(50, 110); }                    // поворот головы (кадр смотрит назад)
                else if (_r < 6) { b.pose = 2; b.pose_t = irandom_range(70, 120); }                     // чистит перья
                else if (_r < 8 && !slot_busy[_o]) {                                                    // прыжок на соседнюю точку
                    slot_busy[b.slot] = false; slot_busy[_o] = true;
                    b.state = "hop"; b.t = 0; b.sx = b.x; b.sy = b.y; b.tx = slots[_o][0]; b.ty = slots[_o][1];
                    b.slot = _o; b.face = sign(b.tx - b.sx);
                }
            }
            if (b.guest && --b.stay_t <= 0 && b.state == "sit") {             // гость улетает сам, спокойно
                b.state = "flee"; slot_busy[b.slot] = false; b.vx = 1.4 * b.face; b.vy = -1.2; b.t = 0;
            }
            break;
        case "hop":
            b.t += 1; var _k = b.t / 14;
            b.x = lerp(b.sx, b.tx, _k); b.y = lerp(b.sy, b.ty, _k) - sin(_k * pi) * 5;
            b.pose = 3;
            if (b.t >= 14) { b.x = b.tx; b.y = b.ty; b.state = "sit"; b.pose = 0; }
            break;
        case "flee":
            b.t += 1; b.x += b.vx; b.y += b.vy;
            b.pose = 3 + ((b.t div 4) mod 2);
            if (b.t > 160) { b.state = "away"; b.away_t = b.guest ? irandom_range(1800, 3600) : irandom_range(360, 720); }
            break;
        case "away":
            var _far = point_distance(_m[0], _m[1], slots[0][0], slots[0][1] + 40) > 128;
            if (_far) b.away_t -= 1;
            var _free = !slot_busy[b.slot] ? b.slot : (!slot_busy[1 - b.slot] ? 1 - b.slot : -1);
            if (b.away_t <= 0 && _far && _free >= 0) {
                b.slot = _free;
                slot_busy[b.slot] = true;
                b.state = "arrive"; b.t = 0;
                b.face = choose(1, -1);
                b.tx = slots[b.slot][0]; b.ty = slots[b.slot][1];
                b.sx = b.tx - b.face * 260; b.sy = b.ty - 200;
                b.stay_t = irandom_range(1200, 2400);                          // гость посидит 20-40 с
            }
            break;
        case "arrive":                                                         // подлетает, складывает крылья, садится
            b.t += 1; var _a = min(1, b.t / 110); var _e = 1 - (1 - _a) * (1 - _a);
            b.x = lerp(b.sx, b.tx, _e); b.y = lerp(b.sy, b.ty, _e);
            b.pose = (b.t > 100) ? 4 : 3 + ((b.t div 4) mod 2);
            if (_near && b.t < 100) { b.state = "flee"; slot_busy[b.slot] = false; b.vx = -b.face * 2; b.vy = -1.6; b.t = 0; }
            else if (b.t >= 112) { b.state = "sit"; b.pose = 0; b.act_t = irandom_range(120, 300); }
            break;
    }
}

// ---------- порыв ветра ----------
if (--gust_t <= 0) {
    gust_t = irandom_range(720, 1500);
    gust_dir = choose(1, -1);
    gust_boost = 60;
    var _cand = [];
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st == "ground" && L.x > _vx - 40 && L.x < _vx + _vw + 40 && L.y > _vy && L.y < _vy + _vh + 40) array_push(_cand, i);
    }
    var _n = min(array_length(_cand), irandom_range(1, 3));
    for (var k = 0; k < _n; k++) {
        var _j = irandom(array_length(_cand) - 1);
        var L2 = leaves[_cand[_j]]; array_delete(_cand, _j, 1);
        L2.st = "slide"; L2.t = irandom(12); L2.gy = L2.y;
        L2.off = (k == 0 && irandom(3) == 0);                                  // иногда лист уносит за край экрана
    }
}
if (gust_boost > 0) gust_boost -= 1;
// ---------- листья ----------
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    switch (L.st) {
        case "slide":                                                          // чуть сдвигается по земле
            L.t += 1; L.x += gust_dir * 0.35;
            if (L.t >= 24) { L.st = "fly"; L.t = 0; L.vx = gust_dir * random_range(1.4, 2.2); L.vy = random_range(-1.5, -1.0); }
            break;
        case "fly":                                                            // поднимается, переворачивается, пологая дуга
            L.t += 1; L.x += L.vx; L.y += L.vy;
            L.vy += L.off ? 0.004 : 0.022; L.vx *= 0.998;
            L.f = [0, 1, 2, 1][(L.t div 6) mod 4];
            if (L.off && (L.x < _vx - 40 || L.x > _vx + _vw + 40 || L.y < _vy - 40)) {
                // унесло — новый лист тихо ложится у обочины в другом месте (число листьев не меняется)
                L.st = "ground"; L.f = choose(0, 2); L.off = false; L.vx = 0; L.vy = 0;
                L.x = choose(548, 700) + irandom_range(-6, 6); L.y = irandom_range(120, 980);
            } else if (!L.off && L.vy > 0 && L.y >= L.gy + 4) {
                L.y = L.gy + 4; L.st = "ground"; L.f = choose(0, 2);
            }
            break;
    }
}
// ---------- пылинки ----------
var _vis = 0;
for (var i = array_length(dust) - 1; i >= 0; i--) {
    var d = dust[i];
    d.t += 1;
    d.x += d.vx + (gust_boost > 0 ? gust_dir * 0.7 * (gust_boost / 60) : 0);
    d.y = d.y0 + sin((d.t + d.ph) / 40) * 2.5;
    if (d.t >= d.life) array_delete(dust, i, 1);
    else if (d.x > _vx && d.x < _vx + _vw && d.y > _vy && d.y < _vy + _vh) _vis += 1;
}
if (_vis < dust_target && irandom(40) == 0) {
    var _zone = irandom(4);
    var _dx, _dy;
    if (_zone == 0) { _dx = random_range(900, 1010); _dy = random_range(330, 380); }             // у крыльца лечебницы
    else            { _dx = random_range(570, 680);  _dy = random_range(_vy + 20, _vy + _vh - 20); }   // над мощёной дорогой
    if (_dx > _vx && _dx < _vx + _vw && _dy > _vy && _dy < _vy + _vh)
        array_push(dust, { x: _dx, y0: _dy, y: _dy, vx: choose(1, -1) * random_range(0.05, 0.15), t: 0,
                           life: irandom_range(300, 540), ph: irandom(200), s: choose(1, 1, 2),
                           c: choose(make_color_rgb(240, 222, 184), make_color_rgb(232, 210, 165)) });
    if (irandom(5) == 0) dust_target = irandom_range(3, 6);
}
'''
AMB_DRAW='''// ===== НИЖНИЙ ГОРОД: ВОРОБЬИ, ПЫЛИНКИ, ЛЕТЯЩИЕ ЛИСТЬЯ (DRAW) =====
for (var i = 0; i < array_length(dust); i++) {
    var d = dust[i];
    var _a = min(1, d.t / 60, (d.life - d.t) / 80) * 0.85;                // плавно появляется и исчезает
    draw_set_alpha(_a); draw_set_color(d.c);
    draw_rectangle(round(d.x), round(d.y), round(d.x) + d.s - 1, round(d.y) + d.s - 1, false);
}
draw_set_alpha(1); draw_set_color(c_white);
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
for (var i = 0; i < 2; i++) {
    var b = birds[i];
    if (b.state == "away") continue;
    draw_sprite_ext(spr_sparrow, b.pose, round(b.x), round(b.y), b.face, 1, 0, c_white, 1);   // кадры смотрят вправо
}
'''
GROUND_CREATE='''// ===== НИЖНИЙ ГОРОД: ЛИСТЬЯ НА ЗЕМЛЕ (CREATE) — под Макс и домами, над землёй =====
depth = 350;
'''
GROUND_DRAW='''// ===== НИЖНИЙ ГОРОД: ЛИСТЬЯ НА ЗЕМЛЕ (DRAW) — данные в obj_lt_ambient =====
if (!instance_exists(obj_lt_ambient)) exit;
with (obj_lt_ambient) {
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st != "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
    }
}
'''
objs.append(mk('obj_lt_ambient',None,None,{(0,0,'Create_0.gml'):AMB_CREATE,(3,0,'Step_0.gml'):AMB_STEP,(8,0,'Draw_0.gml'):AMB_DRAW}))
objs.append(mk('obj_lt_ground_leaves',None,None,{(0,0,'Create_0.gml'):GROUND_CREATE,(8,0,'Draw_0.gml'):GROUND_DRAW}))
gm_res.add_to_yyp(P,objs)
# ---------- в комнату: кузнец у наковальни, оживление — в слое Logic ----------
rp=f'{P}/rooms/rm_lower_town/rm_lower_town.yy'; t=open(rp).read()
TPL='{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":@X@,"y":@Y@,},'
for nm,lay,o,x,y in [('inst_LTL_SMITH','Decor','obj_lt_smith',248,816),('inst_LTL_AMB','Logic','obj_lt_ambient',0,0),
                     ('inst_LTL_LEAVES','Logic','obj_lt_ground_leaves',0,0)]:
    if f'"{nm}"' in t: continue
    line=TPL.replace('NAME',nm).replace('OBJ',o).replace('@X@',f'{float(x)}').replace('@Y@',f'{float(y)}')
    m=re.search(r'\{"\$GMRInstanceLayer":"","%Name":"'+lay+r'",[^\n]*"instances":\[',t); assert m,lay
    t=t[:m.end()]+'\n        '+line+t[m.end():]
    t=t.replace('"instanceCreationOrder":[','"instanceCreationOrder":[\n    {"name":"'+nm+'","path":"rooms/rm_lower_town/rm_lower_town.yy",},',1)
open(rp,'w').write(t); print('готово')
