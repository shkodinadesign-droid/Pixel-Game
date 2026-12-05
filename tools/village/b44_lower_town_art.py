# Нижний город: нарезка листов art_incoming/lower_town_v1 на отдельные спрайты (pixel-perfect: уменьшение усреднением,
# палитра 32 цвета, без сглаживания краёв). Масштаб — от роста Макс (47 px) и дверей домов в центре (~48-52 px).
#   дом изобретателя 0.26 (дверь ~47), лечебница 0.18, кузница 0.175 (двери ~50), киоск с мёдом 0.2, будка 0.12;
#   двор и устройства изобретателя 0.13-0.17, доска объявлений и скамейки 0.12, мебель приёмной 0.3 (как в мясной лавке);
#   изобретатель и доктор — рост 53 px (как Мэгги, Майли, Иван), портреты 56x56.
# Пёс в будке и медвежонок в киоске: кадры выровнены по основанию будки/киоска (низ и середина рамки кадра),
# последовательность кадров собрана с паузами прямо в спрайте (скорость 6 к/с) — постройка неподвижна.
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_anim,gm_res
from b06_nature_convert import down,kmeans,crop
from lt_comps import comps,opaque
A,P=sys.argv[1],sys.argv[2]
OUT=('Village room','folders/Sprites/Village room.yy'); IN=('Room_hall_furniture','folders/Sprites/Room_hall_furniture.yy')
CH=('characters','folders/Sprites/characters.yy')
new=[]; sizes={}
def clean(p,box):
    x0,y0,x1,y1=box
    return [[(c[:3]+(255,) if opaque(c) else (0,0,0,0)) for c in r[x0:x1+1]] for r in p[y0:y1+1]]
def shrink(im,f):
    s=down(im,len(im[0]),len(im),f)
    return [[(tuple(int(round(v)) for v in c[:3])+(255,) if c[3] else (0,0,0,0)) for c in r] for r in s]
def quant(frames,K=32):
    pts=[c[:3] for fr in frames for r in fr for c in r if c[3]][::2]
    cent=kmeans(pts,K); cache={}
    def near(c):
        if c not in cache: cache[c]=min(cent,key=lambda k:sum((k[i]-c[i])**2 for i in range(3)))
        return cache[c]
    return [[[(near(c[:3])+(255,) if c[3] else c) for c in r] for r in fr] for fr in frames]
def place(frames,align='bottom'):
    """кадры разного размера -> общий холст, выравнивание по низу и середине"""
    W=max(len(f[0]) for f in frames); H=max(len(f) for f in frames); out=[]
    for f in frames:
        c=[[(0,0,0,0)]*W for _ in range(H)]; ox=(W-len(f[0]))//2; oy=H-len(f)
        for y,r in enumerate(f):
            for x,v in enumerate(r):
                if v[3]: c[oy+y][ox+x]=v
        out.append(c)
    return out
def save(name,frames,folder,solid_rows=None,speed=0,origin='bc',K=32):
    frames=quant(frames,K); W,H=len(frames[0][0]),len(frames[0])
    org=(W//2,H-1) if origin=='bc' else (0,0)
    bb=(0,0,W-1,H-1) if solid_rows is None else (2,max(0,H-solid_rows),W-3,H-1)
    gm_anim.sprite(P,name,frames,org,bb,speed,folder=folder); new.append(name); sizes[name]=(W,H)
def one(path,box,f): return crop(shrink(clean(path,box),f))

# ---------- дома ----------
for fn,name,f,rows in [('inventor_house.png','spr_lt_inventor_house',0.26,34),('clinic_house.png','spr_lt_clinic',0.18,26),
                       ('smithy_house.png','spr_lt_smithy',0.175,22)]:
    w,h,p=png.read(f'{A}/{fn}')
    save(name,[one(p,(0,0,w-1,h-1),f)],OUT,solid_rows=rows)
# ---------- пёс в будке, медвежонок в киоске (лист 3x2, клетки 512x512) ----------
def cells(fn,f):
    w,h,p=png.read(f'{A}/{fn}'); fr=[]
    for k in range(6):
        cx,cy=(k%3)*512,(k//3)*512
        fr.append(one(p,(cx,cy,cx+511,cy+511),f))
    return fr
dog=place(cells('dog_house_anim.png',0.12))
# 0 смотрит, 1 опускает голову, 2 голова на лапах, 3 глаза закрыты, 4 поднимает, 5 смотрит
save('spr_lt_dog_house',[dog[i] for i in [0]*12+[1,2]+[3]*14+[2,4]+[5]*6],OUT,solid_rows=10,speed=6)
bear=place(cells('honey_kiosk_anim.png',0.2))
# 0 сидит, 1 тянется за баночкой, 2-3 показывает, 4 опускает, 5 сидит
save('spr_lt_honey_kiosk',[bear[i] for i in [0]*16+[1,2,3,3,3,2,4]+[5]*8],OUT,solid_rows=14,speed=6)
# ---------- двор и устройства изобретателя ----------
w,h,p=png.read(f'{A}/inventor_props.png')
for box,name,f,rows in [((225,29,550,444),'spr_lt_fan',0.13,6),((650,27,1032,451),'spr_lt_iron_shelf',0.17,8),
                        ((170,477,614,838),'spr_lt_workbench',0.17,10),((665,533,1002,839),'spr_lt_wire_reel',0.15,8),
                        ((206,942,577,1199),'spr_lt_pulley_crate',0.15,8),((679,878,985,1213),'spr_lt_signal_meter',0.13,6)]:
    save(name,[one(p,box,f)],OUT,solid_rows=rows)
w,h,p=png.read(f'{A}/inventor_yard.png')
for box,name,f,rows in [((47,137,583,495),'spr_lt_drying_rack',0.17,6),((667,212,995,500),'spr_lt_fence_gate',0.17,6),
                        ((1056,213,1249,489),'spr_lt_fence',0.17,6),((96,699,564,1099),'spr_lt_woodpile',0.17,12),
                        ((690,777,1229,1100),'spr_lt_garden_bed',0.17,12)]:
    save(name,[one(p,box,f)],OUT,solid_rows=rows)
w,h,p=png.read(f'{A}/clinic_board_benches.png')
for box,name,f,rows in [((73,154,790,922),'spr_lt_clinic_board',0.12,6),((863,193,1460,520),'spr_lt_bench_white',0.12,8),
                        ((919,596,1380,921),'spr_lt_bench_white_small',0.12,8)]:
    save(name,[one(p,box,f)],OUT,solid_rows=rows)
# ---------- приёмная лечебницы (мебель как в мясной лавке: масштаб 0.3, начало — левый верх) ----------
w,h,p=png.read(f'{A}/clinic_interior.png')
for box,name in [((125,21,804,265),'counter'),((886,16,1116,269),'cabinet_a'),((1179,16,1409,268),'cabinet_b'),
                 ((110,299,287,523),'door_glass'),((367,299,543,523),'door'),((621,331,763,480),'clock'),
                 ((840,320,989,492),'poster_wash'),((1056,320,1206,492),'poster_heart'),((1271,320,1423,492),'poster_leaf'),
                 ((98,555,253,717),'chair'),((676,557,1064,717),'bench'),((1117,574,1415,712),'table'),
                 ((219,747,443,999),'plant_ficus'),((640,752,839,999),'plant_pot'),((1018,732,1309,1002),'plant_palm')]:
    save(f'spr_clinic_{name}',[one(p,box,0.3)],IN,origin='tl')
# ---------- изобретатель и доктор ----------
def person(fn,key):
    w,h,p=png.read(f'{A}/{fn}')
    _,_,_,o=comps(f'{A}/{fn}',3000); o.sort(key=lambda t:(t[1]//120,t[0]))
    fr=lambda i,H=53:crop(shrink(clean(p,o[i][:4]),H/(o[i][3]-o[i][1]+1)))
    save(f'spr_{key}_idle_down',place([fr(0),fr(1)]),CH,solid_rows=6)
    save(f'spr_{key}_idle_right',place([fr(2),fr(3)]),CH,solid_rows=6)
    save(f'spr_{key}_idle_up',place([fr(4),fr(5)]),CH,solid_rows=6)
    save(f'spr_{key}_idle_left',place([fr(6),fr(7)]),CH,solid_rows=6)
    save(f'spr_{key}_walk_right',place([fr(i) for i in range(8,16)]),CH,solid_rows=6,speed=10)
    save(f'spr_{key}_talk',place([fr(i,58) for i in range(16,20)]),CH,solid_rows=6)
    por=[]
    for i in range(20,25):
        x0,y0,x1,y1=o[i][:4]; im=clean(p,(x0,y0,x1,y1))
        s=crop(shrink(im,56/(y1-y0+1)))
        c=[[(0,0,0,0)]*56 for _ in range(56)]; ox=(56-len(s[0]))//2
        for y,r in enumerate(s[:56]):
            for x,v in enumerate(r):
                if 0<=ox+x<56 and v[3]: c[56-len(s[:56])+y][ox+x]=v
        por.append(c)
    save(f'spr_{key}_portrait_anim',por,CH,origin='tl')
person('inventor_sheet.png','inventor')
person('doctor_sheet.png','doctor')
gm_res.add_to_yyp(P,new)
for n in new: print(n,sizes[n])
