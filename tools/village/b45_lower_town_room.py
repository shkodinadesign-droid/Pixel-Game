# Нижний город: тайлсет tls_lower_town, комнаты rm_lower_town (наружная) и rm_clinic_reception (приёмная лечебницы),
# объекты точек и декора, двери «шагом вперёд» (scr_doors), дорога вниз из центра деревни (новый тайловый слой lower_road
# в rm_village — существующие слои и объекты деревни не трогаются).
# Земля: трава деревни (spr_village_grass_32), песок с краями «четвертинками» по маске 4 углов (как b01_ground.py,
# атлас spr_village_sand_roads_32), мощение площади (spr_village_plaza_32, тайлы 1-4) по центральной дороге.
import sys,os,re,glob,hashlib,shutil
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_res,gmtiles
P=sys.argv[1]; new=[]
def sprpng(name): return sorted(glob.glob(f'{P}/sprites/{name}/*.png'))[0]
_,_,GA=png.read(sprpng('spr_village_grass_32')); GA=GA[32:]          # сверху пустая строка
_,_,SA=png.read(sprpng('spr_village_sand_roads_32')); SA=SA[32:]
_,_,PA=png.read(sprpng('spr_village_plaza_32'))
def cell(A,i,cols): c,r=i%cols,i//cols; return [row[c*32:c*32+32] for row in A[r*32:r*32+32]]
rnd=lambda c,r,n,salt:int(hashlib.md5(f'{salt}{c},{r}'.encode()).hexdigest(),16)%n
atlas=[]; index={}
def add(tile):
    key=tuple(tuple(p) for row in tile for p in row)
    if key not in index: index[key]=len(atlas)+1; atlas.append(tile)
    return index[key]
def build(T,salt,only=None):
    """T — строки 'G','S','P'. Возвращает сетку индексов (0 — пусто, если клетка вне only)."""
    H=len(T); W=len(T[0]); grid=[[0]*W for _ in range(H)]
    def t(x,y):
        x=min(max(x,0),W-1); y=min(max(y,0),H-1); u=T[y][x]; return 'S' if u=='P' else u
    def mask(i,j):
        s=lambda x,y:1 if t(x,y)=='S' else 0
        return s(i-1,j-1)*1+s(i,j-1)*2+s(i-1,j)*4+s(i,j)*8
    for r in range(H):
        for c in range(W):
            if only and not only(c,r): continue
            if T[r][c]=='P':
                grid[r][c]=add(cell(PA,1+rnd(c,r,4,salt+'p'),8)); continue
            m=[mask(c,r),mask(c+1,r),mask(c,r+1),mask(c+1,r+1)]
            if m==[0,0,0,0]:
                g=0 if rnd(c,r,10,salt+'g')>=3 else 1+rnd(c,r,15,salt+'gi')
                grid[r][c]=add(cell(GA,g,4)); continue
            if m==[15,15,15,15]:
                k=rnd(c,r,10,salt+'s'); grid[r][c]=add(cell(SA,15 if k<6 else 16+(k-6),4)); continue
            q=[cell(SA,m[0],4),cell(SA,m[1],4),cell(SA,m[2],4),cell(SA,m[3],4)]
            g=cell(GA,0,4)
            tile=[[None]*32 for _ in range(32)]
            for y in range(32):
                for x in range(32):
                    if y<16: v=q[0][y+16][x+16] if x<16 else q[1][y+16][x-16]
                    else:    v=q[2][y-16][x+16] if x<16 else q[3][y-16][x-16]
                    tile[y][x]=v if v[3] else g[y][x]               # под прозрачной частью песка — трава
            grid[r][c]=add(tile)
    return grid

# ---------- планировка нижнего города (40x32 клеток, 1280x1024) ----------
W,H=40,32
T=[['G']*W for _ in range(H)]
def fill(c0,r0,c1,r1,v):
    for r in range(r0,r1+1):
        for c in range(c0,c1+1): T[r][c]=v
fill(17,0,21,H-1,'S'); fill(18,0,20,H-1,'P')          # мощёная дорога, по бокам полоса земли
fill(7,13,8,16,'S');  fill(7,15,17,16,'S')             # тропинка от дома изобретателя
fill(29,10,30,13,'S'); fill(21,12,30,13,'S')           # к лечебнице
fill(8,25,9,27,'S');  fill(8,26,17,27,'S')             # к кузнице
fill(21,23,31,24,'S'); fill(28,21,31,24,'S')           # к медовой лавке (площадка перед прилавком)
grid_lt=build(T,'lt')
# ---------- дорога в деревне: под площадью вниз, 3 клетки (x 928-1024), строки 17-22 ----------
VW,VH=50,23
TV=[['G']*VW for _ in range(VH)]
for c in range(VW): TV[16][c]='S'                       # полоса песка под площадью (уже есть в деревне)
for r in range(17,VH):
    for c in range(29,32): TV[r][c]='S'
grid_v=build(TV,'vl',only=lambda c,r:17<=r and 28<=c<=32)
# ---------- атлас и тайлсет ----------
COLS=8; rows=(len(atlas)+1+COLS-1)//COLS
img=[[(0,0,0,0)]*(COLS*32) for _ in range(rows*32)]
for n,tile in enumerate(atlas,1):
    ox,oy=(n%COLS)*32,(n//COLS)*32
    for y in range(32):
        for x in range(32): img[oy+y][ox+x]=tile[y][x]
SN='spr_tls_lower_town'
if os.path.exists(f'{P}/sprites/{SN}'): shutil.rmtree(f'{P}/sprites/{SN}')
gm_res.sprite(P,SN,img,(0,0),(0,0,COLS*32-1,rows*32-1),folder=('Village room','folders/Sprites/Village room.yy')); new.append(SN)
TD=f'{P}/tilesets/tls_lower_town'
os.makedirs(TD,exist_ok=True)
ts=open(f'{P}/tilesets/tls_forest_v2/tls_forest_v2.yy').read().replace('tls_forest_v2','tls_lower_town').replace('spr_forest_tiles_v2',SN)
ts=re.sub(r'"out_columns":\d+',f'"out_columns":{COLS}',ts); ts=re.sub(r'"tile_count":\d+',f'"tile_count":{rows*COLS}',ts)
open(f'{TD}/tls_lower_town.yy','w').write(ts)
yp=f'{P}/max_farm_demo.yyp'; y=open(yp).read()
if 'tls_lower_town' not in y:
    k='    {"id":{"name":"tls_forest_v2","path":"tilesets/tls_forest_v2/tls_forest_v2.yy",},},'; assert k in y
    y=y.replace(k,k+'\n    {"id":{"name":"tls_lower_town","path":"tilesets/tls_lower_town/tls_lower_town.yy",},},',1); open(yp,'w').write(y)
print('тайлов в атласе',len(atlas))

# ---------- объекты ----------
def mk(name,spr,parent,events=None):
    if not os.path.exists(f'{P}/objects/{name}'):
        gm_res.obj(P,name,spr,parent,events=events,solid=False); new.append(name)
HINT=lambda n:{(8,64,'Draw_64.gml'):f'// Табличка с названием, когда Макс рядом (как у домов деревни)\nscr_house_name_hint("{n}");\n'}
mk('obj_lt_inventor_house','spr_lt_inventor_house','obj_village_prop',HINT('Мастерская изобретателя'))
mk('obj_lt_clinic','spr_lt_clinic','obj_village_prop',HINT('Лечебница'))
mk('obj_lt_smithy','spr_lt_smithy','obj_village_prop',HINT('Кузница'))
mk('obj_lt_honey_kiosk','spr_lt_honey_kiosk','obj_village_prop',HINT('Медовая лавка'))
for n in ['dog_house','fan','iron_shelf','workbench','wire_reel','pulley_crate','signal_meter','drying_rack','fence',
          'woodpile','garden_bed','clinic_board','bench_white','bench_white_small']:
    mk(f'obj_lt_{n}',f'spr_lt_{n}','obj_village_prop')
mk('obj_lt_fence_gate','spr_lt_fence_gate','obj_village_prop_soft')            # калитка открыта — проход
BLINK='image_speed = 0;\nimage_index = ((current_time div 150) mod 30 == 0) ? 1 : 0;   // изредка моргает\n'
mk('obj_lt_inventor','spr_inventor_idle_down','obj_village_prop',{(3,0,'Step_0.gml'):'// ===== ИЗОБРЕТАТЕЛЬ У ВЕРСТАКА (STEP) — торговля в следующем этапе =====\n'+BLINK})
mk('obj_clinic_doctor','spr_doctor_idle_down',None,{(3,0,'Step_0.gml'):'// ===== ДОКТОР ЗА СТОЙКОЙ (STEP) — магазин в следующем этапе =====\n'+BLINK})
for n in ['counter','cabinet_a','cabinet_b','door_glass','door','clock','poster_wash','poster_heart','poster_leaf',
          'chair','bench','table','plant_ficus','plant_pot','plant_palm']:
    mk(f'obj_clinic_{n}',f'spr_clinic_{n}',None)
def door(name,args,comment):
    mk(name,None,None,{(0,0,'Create_0.gml'):f'// ===== {comment} — переход шагом вперёд (scr_doors) =====\ndoor_init({args});\n',
                       (3,0,'Step_0.gml'):'door_step();\n'})
# зоны — по ногам Макс; точки появления — левый верх Макс (32x48, ноги на +47), вне парной зоны
door('obj_village_to_lower_town','928, 704, 1024, 736, "down", rm_lower_town, 608, 40','ДОРОГА ВНИЗ — В НИЖНИЙ ГОРОД')
door('obj_lower_town_exit','576, 0, 672, 40, "up", rm_village, 960, 630','НИЖНИЙ ГОРОД — ДОРОГА ВВЕРХ, В ЦЕНТР')
door('obj_lt_clinic_entrance','946, 328, 990, 356, "up", rm_clinic_reception, 128, 643','ДВЕРЬ ЛЕЧЕБНИЦЫ')
door('obj_clinic_exit','32, 702, 224, 768, "down", rm_lower_town, 952, 330','ВЫХОД ИЗ ЛЕЧЕБНИЦЫ')
gm_res.add_to_yyp(P,[n for n in new if n.startswith(('spr_','obj_'))])

TPL='{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":@SX@,"scaleY":@SY@,"x":@X@,"y":@Y@,},'
def put(t,R,layer,items,prefix):
    order=[]
    for i,it in enumerate(items):
        o,x,y=it[:3]; sx,sy=(it[3],it[4]) if len(it)>3 else (1,1)
        nm=f'inst_{prefix}_{i:03d}'
        line=TPL.replace('NAME',nm).replace('OBJ',o).replace('@X@',f'{float(x)}').replace('@Y@',f'{float(y)}').replace('@SX@',f'{float(sx)}').replace('@SY@',f'{float(sy)}')
        m=re.search(r'\{"\$GMRInstanceLayer":"","%Name":"'+layer+r'",[^\n]*"instances":\[',t); assert m,layer
        t=t[:m.end()]+'\n        '+line+t[m.end():]; order.append(nm)
    t=t.replace('"instanceCreationOrder":[','"instanceCreationOrder":[\n'+''.join(f'    {{"name":"{n}","path":"rooms/{R}/{R}.yy",}},\n' for n in order),1)
    return t
def set_tiles(t,layer,grid,tileset):
    a=t.index('"%Name":"'+layer+'"'); a=t.rindex('{"$GMRTileLayer"',0,a)
    b=t.index('\n',t.index('"tilesetId"',a)); line=t[a:b]
    Hh=len(grid); Ww=len(grid[0]); vals=[v if v else gmtiles.EMPTY for r in grid for v in r]
    enc=gmtiles.encode(vals); s=''.join('\n          '+','.join(map(str,enc[n:n+40]))+',' for n in range(0,len(enc),40))+'\n        '
    line=re.sub(r'"SerialiseHeight":\d+,"SerialiseWidth":\d+',f'"SerialiseHeight":{Hh},"SerialiseWidth":{Ww}',line)
    m=re.search(r'"TileCompressedData":\[(.*?)\],"TileDataFormat"',line,re.S)
    line=line[:m.start(1)]+s+line[m.end(1):]
    line=re.sub(r'"tilesetId":\{"name":"[^"]+","path":"[^"]+",\}',f'"tilesetId":{{"name":"{tileset}","path":"tilesets/{tileset}/{tileset}.yy",}}',line)
    return t[:a]+line+t[b:]
def new_room(R,src):
    rd=f'{P}/rooms/{R}'
    if os.path.exists(rd): shutil.rmtree(rd)
    shutil.copytree(f'{P}/rooms/{src}',rd); os.rename(f'{rd}/{src}.yy',f'{rd}/{R}.yy')
    t=open(f'{rd}/{R}.yy').read().replace(src,R)
    t=re.sub(r'(\n\s*)?\{"\$GMRInstance":"v4".*?"y":-?[\d.]+,\},','',t)   # только сами экземпляры (иногда в строке со слоем)
    t=re.sub(r'"instanceCreationOrder":\[.*?\],','"instanceCreationOrder":[],',t,flags=re.S)
    cc=f'{rd}/RoomCreationCode.gml'
    if os.path.exists(cc): open(cc,'w').write(open(cc).read().replace(src,R))
    y=open(yp).read()
    if f'"name":"{R}"' not in y:
        for kind in ['id','roomId']:
            k=f'    {{"{kind}":{{"name":"{src}","path":"rooms/{src}/{src}.yy",}},}},'; assert k in y,(kind,src)
            y=y.replace(k,k+f'\n    {{"{kind}":{{"name":"{R}","path":"rooms/{R}/{R}.yy",}},}},',1)
        open(yp,'w').write(y)
    return rd,t

# ---------- rm_lower_town ----------
R='rm_lower_town'; rd,t=new_room(R,'rm_forest_entrance')
t=re.sub(r'("roomSettings":\{\s*"Height":)\d+',r'\g<1>1024',t); t=re.sub(r'("persistent":false,\s*"Width":)\d+',r'\g<1>1280',t)
t=set_tiles(t,'Ground',grid_lt,'tls_lower_town')
open(f'{rd}/RoomCreationCode.gml','w').write('// rm_lower_town — Creation Code\n// Нижний город: дом изобретателя, лечебница, кузница, медовая лавка. Вход сверху — из центра деревни.\nroom_speed = 60;\ninstance_activate_all();\n\nif (variable_global_exists("paused"))     global.paused     = false;\nif (variable_global_exists("cutscene"))   global.cutscene   = false;\nif (variable_global_exists("input_lock")) global.input_lock = false;\n')
# x,y — низ по центру (у дверей — середина низа), декор деревни — по их началу (низ по центру)
DECOR=[
    # двор изобретателя (слева вверху): слева — сушилка, ветродуй, дровник, грядка; справа — устройства
    ('obj_lt_inventor_house',270,420),
    ('obj_lt_drying_rack',75,170),('obj_lt_fan',70,250),('obj_lt_woodpile',80,340),('obj_lt_garden_bed',80,436),
    ('obj_lt_iron_shelf',470,210),('obj_lt_wire_reel',430,290),('obj_lt_pulley_crate',505,292),
    ('obj_lt_workbench',455,380),('obj_lt_signal_meter',520,384),('obj_lt_inventor',418,392),
    # забор двора с калиткой (проход — тропинка x 224-288)
    *[('obj_lt_fence',32+16+33*i,486) for i in range(5)],('obj_lt_fence_gate',196,486),
    *[('obj_lt_fence',305+33*i,486) for i in range(7)],
    # лечебница (справа вверху)
    ('obj_lt_clinic',955,326),('obj_lt_clinic_board',880,404),('obj_lt_bench_white',1080,372),('obj_lt_bench_white_small',1160,372),
    # кузница и будка (слева внизу)
    ('obj_lt_smithy',270,800),('obj_lt_dog_house',120,800),
    # медовая лавка (справа внизу), перед прилавком — площадка
    ('obj_lt_honey_kiosk',960,690),
    # обрамление: деревья и кусты деревни по краям, цветы у тропинок
    ('obj_vn_pine',40,600),('obj_vn_tree_big',90,960),('obj_vn_pine',460,1000),('obj_vn_tree_mid',420,640),
    ('obj_vn_pine',1240,200),('obj_vn_tree_big',1210,520),('obj_vn_tree_mid',1240,820),('obj_vn_pine',1160,1000),
    ('obj_vn_tree_mid',760,170),('obj_vn_bush_round',820,620),('obj_vn_bush_round',1100,760),('obj_vn_bush_round',380,880),
    ('obj_vn_flowers_white',300,520),('obj_vn_lupine',860,450),('obj_vn_flowers_white',1050,430),('obj_vn_lupine',500,700),
    ('obj_vn_flowers_white',800,880),('obj_vn_lupine',1040,820),
]
# невидимые стены по краям (верх — кроме дороги)
WALLS=[('obj_forest_blocker',0,0,576/32,1),('obj_forest_blocker',672,0,(1280-672)/32,1),
       ('obj_forest_blocker',-32,0,1,32),('obj_forest_blocker',1280,0,1,32),('obj_forest_blocker',0,1024,40,1)]
t=put(t,R,'Decor',DECOR,'LT')
t=put(t,R,'Walls',WALLS,'LTW')
t=put(t,R,'Logic',[('obj_lower_town_exit',0,0),('obj_lt_clinic_entrance',0,0)],'LTD')
open(f'{rd}/{R}.yy','w').write(t)
# ---------- rm_clinic_reception ----------
R='rm_clinic_reception'; rd,t=new_room(R,'rm_butcher_shop')
open(f'{rd}/RoomCreationCode.gml','w').write('// rm_clinic_reception — приёмная лечебницы в Нижнем городе. Выход внизу слева — к крыльцу.\n')
# пол приёмной (как у мясной лавки) — x 0..700, стена y 160..290, пол ниже; выход внизу слева
FURN=[('obj_clinic_poster_wash',110,188),('obj_clinic_poster_heart',170,188),('obj_clinic_clock',214,176),
      ('obj_clinic_cabinet_a',268,206),('obj_clinic_cabinet_b',378,206),('obj_clinic_poster_leaf',466,188),
      ('obj_clinic_door',560,214),('obj_clinic_door_glass',630,214),('obj_clinic_plant_pot',20,232),
      ('obj_clinic_counter',250,300),('obj_clinic_plant_palm',480,280),
      ('obj_clinic_chair',430,440),('obj_clinic_chair',484,440),('obj_clinic_chair',538,440),
      ('obj_clinic_table',450,524),('obj_clinic_bench',560,600),('obj_clinic_plant_ficus',620,420)]
t=put(t,R,'furniture',FURN,'CL')
t=put(t,R,'jo',[('obj_clinic_doctor',352,330)],'CLD')
t=put(t,R,'exi',[('obj_clinic_exit',0,0)],'CLX')
open(f'{rd}/{R}.yy','w').write(t)
# ---------- rm_village: слой дороги и переход вниз ----------
vp=f'{P}/rooms/rm_village/rm_village.yy'; v=open(vp).read()
if '"%Name":"lower_road"' not in v:
    a=v.index('{"$GMRTileLayer":"","%Name":"village_sand_32"'); b=v.index('\n',v.index('"tilesetId"',a)); line=v[a:b]
    line=line.replace('"%Name":"village_sand_32"','"%Name":"lower_road"').replace('"name":"village_sand_32"','"name":"lower_road"')
    line=re.sub(r'"depth":\d+','"depth":639',line,1)
    v=v[:a]+line+'\n    '+v[a:]
v=set_tiles(v,'lower_road',grid_v,'tls_lower_town')
if 'obj_village_to_lower_town' not in v:
    v=put(v,'rm_village','enter',[('obj_village_to_lower_town',0,0)],'VLT')
open(vp,'w').write(v)
print('готово; новых ресурсов',len(new))
