# Нижний город, доработка:
# 1) рост: новая Макс 44 px (от подошв до макушки), взрослые деревни 53. Изобретатель — 60 (выше Макс, худой,
#    причёска входит в рост), кузнец — 64 (высокий, широкоплечий). Один масштаб на все кадры персонажа, низ по центру.
# 2) ветродуй: 4 фазы лопастей 0 / 22.5 / 45 / 67.5° (4 одинаковые лопасти — 90° = исходный кадр), 8 кадров/с.
#    Лопасти (бирюза + их тёмная обводка) отделены от кожуха, крестовины-решётки, обода и латунной втулки и повёрнуты
#    вокруг втулки на исходном листе; всё неподвижное уменьшается одинаково — решётка в кадрах совпадает пиксель в пиксель.
# 3) пчела 4x3, 2 кадра взмаха (рисунок в коде), пчёлы у медовой лавки — obj_lt_bees.
import sys,os,re,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_anim,gm_res
from b06_nature_convert import down,kmeans,crop
from lt_comps import comps,opaque
A,P=sys.argv[1],sys.argv[2]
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
def place(frames):
    W=max(len(f[0]) for f in frames); H=max(len(f) for f in frames); out=[]
    for f in frames:
        c=[[(0,0,0,0)]*W for _ in range(H)]; ox=(W-len(f[0]))//2; oy=H-len(f)
        for y,r in enumerate(f):
            for x,v in enumerate(r):
                if v[3]: c[oy+y][ox+x]=v
        out.append(c)
    return out
def save(name,frames,folder,solid_rows=None,speed=0,origin='bc',K=32,q=True):
    if q: frames=quant(frames,K)
    W,H=len(frames[0][0]),len(frames[0])
    org={'bc':(W//2,H-1),'tl':(0,0),'c':(W//2,H//2)}[origin]
    bb=(0,0,W-1,H-1) if solid_rows is None else (2,max(0,H-solid_rows),W-3,H-1)
    gm_anim.sprite(P,name,frames,org,bb,speed,folder=folder); print(name,W,'x',H,len(frames))
# ---------- 1) рост: один масштаб = высота стойки (row 1 листа) ----------
def person(fn,key,HT):
    w,h,p=png.read(f'{A}/{fn}')
    _,_,_,o=comps(f'{A}/{fn}',3000); o.sort(key=lambda t:(t[1]//120,t[0]))
    f=HT/(o[0][3]-o[0][1]+1)                                   # один масштаб для всех кадров
    fr=lambda i:crop(shrink(clean(p,o[i][:4]),f))
    save(f'spr_{key}_idle_down',place([fr(0),fr(1)]),CH,solid_rows=6)
    save(f'spr_{key}_idle_right',place([fr(2),fr(3)]),CH,solid_rows=6)
    save(f'spr_{key}_idle_up',place([fr(4),fr(5)]),CH,solid_rows=6)
    save(f'spr_{key}_idle_left',place([fr(6),fr(7)]),CH,solid_rows=6)
    save(f'spr_{key}_walk_right',place([fr(i) for i in range(8,16)]),CH,solid_rows=6,speed=10)
    save(f'spr_{key}_talk',place([fr(i) for i in range(16,20)]),CH,solid_rows=6)
person('inventor_sheet.png','inventor',60)
person('smith_sheet.png','smith',64)
# ---------- 2) ветродуй ----------
w,h,p=png.read(f'{A}/inventor_props.png'); x0,y0,x1,y1=225,29,550,444
src=[[(c[:3]+(255,) if c[3]>=200 else (0,0,0,0)) for c in r[x0:x1+1]] for r in p[y0:y1+1]]
H0,W0=len(src),len(src[0])
teal=lambda c:c[3] and c[2]>c[0]+25 and c[1]>c[0]+15
brown=lambda c:c[3] and c[0]>c[2]+12 and c[0]>50                # крестовина, обод, кожух (коричневое) и латунь
tm=[[teal(src[y][x]) for x in range(W0)] for y in range(H0)]
pts=[(x,y) for y in range(H0) for x in range(W0) if tm[y][x]]
CX=(min(a for a,b in pts)+max(a for a,b in pts))/2; CY=(min(b for a,b in pts)+max(b for a,b in pts))/2
R=max(math.hypot(a-CX,b-CY) for a,b in pts)+7
D=7                                                             # обводка лопастей ~ до 7 px вокруг бирюзы
blade=[[False]*W0 for _ in range(H0)]
for y in range(H0):
    for x in range(W0):
        if not src[y][x][3] or brown(src[y][x]): continue
        if math.hypot(x-CX,y-CY)>R: continue
        near=False
        for dy in range(-D,D+1,2):
            yy=y+dy
            if not 0<=yy<H0: continue
            for dx in range(-D,D+1,2):
                xx=x+dx
                if 0<=xx<W0 and tm[yy][xx]: near=True; break
            if near: break
        blade[y][x]=near
base=[[(src[y][x] if not blade[y][x] else (0,0,0,0)) for x in range(W0)] for y in range(H0)]
def frame(deg):
    a=math.radians(deg); ca,sa=math.cos(a),math.sin(a)
    out=[list(r) for r in base]
    for y in range(H0):
        for x in range(W0):
            dx,dy=x-CX,y-CY
            if math.hypot(dx,dy)>R: continue
            sx=int(round(CX+dx*ca+dy*sa)); sy=int(round(CY-dx*sa+dy*ca))     # обратный поворот (по часовой)
            if 0<=sx<W0 and 0<=sy<H0 and blade[sy][sx]:
                b=out[y][x]
                if not b[3] or not brown(b): out[y][x]=src[sy][sx]          # спереди остаются решётка и втулка
    return crop_box(shrink(out,0.13))
box=None
def crop_box(im):
    return im
frames=[frame(d) for d in (0,22.5,45,67.5)]
# общий кроп по всем кадрам (неподвижная часть одинакова)
ys=[y for y in range(len(frames[0])) if any(f[y][x][3] for f in frames for x in range(len(f[0])))]
xs=[x for x in range(len(frames[0][0])) if any(f[y][x][3] for f in frames for y in range(len(f)))]
frames=[[r[xs[0]:xs[-1]+1] for r in f[ys[0]:ys[-1]+1]] for f in frames]
save('spr_lt_fan',frames,OUT,solid_rows=6,speed=8)
# ---------- 3) пчела ----------
Y=(245,200,60,255); K=(60,40,25,255); Wg=(225,240,255,255); N=(0,0,0,0)
cm={'Y':Y,'K':K,'W':Wg,'.':N}
F0=[".WW.","YKYK","...."]; F1=["....","YKYK",".WW."]                    # голова справа (K), крылья вверх / вниз
save('spr_bee',[[[cm[ch] for ch in row] for row in F] for F in (F0,F1)],OUT,origin='c',q=False,speed=12)
gm_res.add_to_yyp(P,['spr_bee'])

BEES_CREATE='''// ===== ПЧЁЛЫ У МЕДОВОЙ ЛАВКИ (CREATE) =====
// 2-3 пчелы с разным стартом: одна кружит у вывески с сотами, другая летает от баночек к цветку у порога,
// зависает и возвращается, третья (иногда) петляет слева у лавки. Окошко и мордочка медвежонка не заслоняются.
// Точки — от лавки (obj_lt_honey_kiosk, низ по центру; спрайт 87x75, начало 43,74).
var _k = instance_find(obj_lt_honey_kiosk, 0);
var _kx = (_k != noone) ? _k.x : 960, _ky = (_k != noone) ? _k.y : 690;
var _lx = _kx - 43, _ly = _ky - 74;                    // левый верх лавки
sign_x   = _lx + 78; sign_y   = _ly + 40;              // вывеска с сотами (справа)
flower_x = _lx + 11; flower_y = _ly + 58;              // цветок у порога (слева внизу), над ним
jars_x   = _lx + 14; jars_y   = _ly + 46;              // баночки (левый край прилавка), снаружи окошка
depth = -_ky - 2;                                      // перед лавкой
bees = [
    { kind: "sign",   t: irandom(300), x: sign_x, y: sign_y, face: 1, ph: random(6.28) },
    { kind: "flower", t: -irandom_range(30, 120), x: jars_x, y: jars_y, face: -1, st: 0, st_t: 60, ph: random(6.28) },
];
if (irandom(2) > 0) array_push(bees, { kind: "loop", t: -irandom_range(120, 300), x: _lx - 10, y: _ly + 50, face: 1, ph: random(6.28) });
'''
BEES_STEP='''// ===== ПЧЁЛЫ (STEP) =====
if (variable_global_exists("paused") && global.paused) exit;
for (var i = 0; i < array_length(bees); i++) {
    var b = bees[i];
    b.t += 1;
    if (b.t < 0) continue;                                         // ещё не вылетела (разный старт)
    var _px = b.x;
    switch (b.kind) {
        case "sign":                                               // кружит у вывески
            var _a = b.t / 34 + b.ph;
            b.x = sign_x + cos(_a) * 11 + sin(b.t / 9) * 1.5;
            b.y = sign_y + sin(_a) * 7 + cos(b.t / 7) * 1.5;
            break;
        case "flower":                                             // баночки -> цветок (зависает) -> баночки
            var _tx = (b.st == 1) ? flower_x : jars_x, _ty = (b.st == 1) ? flower_y : jars_y;
            if (b.st == 0 || b.st == 2) {                          // зависает у баночек / над цветком
                b.x = _tx + sin(b.t / 6) * 1.5; b.y = _ty + cos(b.t / 5) * 1.5;
                if (--b.st_t <= 0) { b.st = (b.st == 0) ? 1 : 3; }
            } else {                                               // летит (1 — к цветку, 3 — обратно к баночкам)
                var _d = point_distance(b.x, b.y, _tx, _ty);
                if (_d < 1.5) { b.st = (b.st == 1) ? 2 : 0; b.st_t = (b.st == 2) ? irandom_range(70, 120) : irandom_range(90, 200); }
                else { var _dir = point_direction(b.x, b.y, _tx, _ty); b.x += lengthdir_x(min(0.7, _d), _dir); b.y += lengthdir_y(min(0.7, _d), _dir) + sin(b.t / 4) * 0.3; }
            }
            break;
        case "loop":                                               // петляет слева у лавки восьмёркой
            var _c = b.t / 50 + b.ph;
            b.x = flower_x - 16 + sin(_c) * 12; b.y = jars_y + 6 + sin(_c * 2) * 6;
            break;
    }
    if (b.x != _px) b.face = (b.x > _px) ? 1 : -1;
}
'''
BEES_DRAW='''// ===== ПЧЁЛЫ (DRAW) — 2 кадра взмаха, кадры смотрят вправо =====
var _f = (current_time div 60) mod 2;
for (var i = 0; i < array_length(bees); i++) {
    var b = bees[i];
    if (b.t < 0) continue;
    draw_sprite_ext(spr_bee, (_f + i) mod 2, round(b.x), round(b.y), b.face, 1, 0, c_white, 1);
}
'''
on='obj_lt_bees'
if os.path.exists(f'{P}/objects/{on}'): import shutil; shutil.rmtree(f'{P}/objects/{on}')
gm_res.obj(P,on,None,None,events={(0,0,'Create_0.gml'):BEES_CREATE,(3,0,'Step_0.gml'):BEES_STEP,(8,0,'Draw_0.gml'):BEES_DRAW},solid=False)
gm_res.add_to_yyp(P,[on])
rp=f'{P}/rooms/rm_lower_town/rm_lower_town.yy'; t=open(rp).read()
if 'inst_LTL_BEES' not in t:
    TPL='{"$GMRInstance":"v4","%Name":"inst_LTL_BEES","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"inst_LTL_BEES","objectId":{"name":"obj_lt_bees","path":"objects/obj_lt_bees/obj_lt_bees.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,},'
    m=re.search(r'\{"\$GMRInstanceLayer":"","%Name":"Decor",[^\n]*"instances":\[',t); assert m
    t=t[:m.end()]+'\n        '+TPL+t[m.end():]
    i=t.index('"instanceCreationOrder":['); j=t.index('],',i)       # в конец — после лавки
    t=t[:j]+'  {"name":"inst_LTL_BEES","path":"rooms/rm_lower_town/rm_lower_town.yy",},\n  '+t[j:]
    open(rp,'w').write(t)
print('готово; центр втулки',round(CX),round(CY),'радиус',round(R))
