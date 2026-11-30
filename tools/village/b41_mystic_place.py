# Волшебный лес: объекты новых растений (obj_mystic_*) и расстановка по свободной траве — не на дороге, не впритык
# к уже стоящим объектам (деревья, кусты, лягушонок, камень у пещеры). Ничего из стоящего не двигается.
# Кривые деревья — препятствие у ствола; остальное — декор, сквозь который можно ходить. Правится вручную в GameMaker.
import sys,os,re,random
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res,gmtiles
P=sys.argv[1]; random.seed(11)
NAMES=['moss_cap','bellflower','fern_a','fern_b','stone_purple','stone_blue','stone_brown','stone_moss',
       'tree_twisted_a','tree_twisted_b','berry_purple','berry_teal']
new=[]
for n in NAMES:
    o=f'obj_mystic_{n}'
    if not os.path.exists(f'{P}/objects/{o}'):
        gm_res.obj(P,o,f'spr_mystic_{n}','obj_village_prop' if n.startswith('tree') else 'obj_village_prop_soft',solid=False); new.append(o)
gm_res.add_to_yyp(P,new)
rp=f'{P}/rooms/rm_mystic_forest/rm_mystic_forest.yy'; t=open(rp).read()
m=re.search(r'"tiles":\{"SerialiseHeight":(\d+),"SerialiseWidth":(\d+),"TileCompressedData":\[([^\]]*)\]',t,re.S)
H,W=int(m.group(1)),int(m.group(2)); v=gmtiles.decode([int(x) for x in m.group(3).replace('\n','').split(',') if x.strip()],W*H)
grass=lambda tx,ty:0<=tx<W and 0<=ty<H and (v[ty*W+tx]&0x7FFFF) in (1,2,3,14)
pts=[(float(a),float(b)) for a,b in re.findall(r'"objectId":\{"name":"(?!obj_forest_blocker|obj_mystic_forest)\w+"[^\n]*?"x":(-?[\d.]+),"y":(-?[\d.]+)',t)]
def free(x,y,r):
    for dx in range(-r,r+1,16):
        for dy in range(-12,4,8):
            if not grass(int((x+dx)//32),int((y+dy)//32)): return False
    return all((x-a)**2+(y-b)**2>r*r for a,b in pts)
PLAN=[('tree_twisted_a',6,70),('tree_twisted_b',6,70),('berry_purple',6,44),('berry_teal',6,44),('moss_cap',6,44),
      ('bellflower',7,40),('fern_a',7,34),('fern_b',7,34),('stone_purple',4,28),('stone_blue',4,28),('stone_brown',3,28),('stone_moss',4,28)]
placed=[]
for n,cnt,r in PLAN:
    k=0; tries=0
    while k<cnt and tries<4000:
        tries+=1; x=random.randrange(60,1792-60); y=random.randrange(80,1088-20)
        if free(x,y,r): placed.append((n,x,y)); pts.append((x,y)); k+=1
TPL='{"$GMRInstance":"v4","%Name":"NAME","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"NAME","objectId":{"name":"OBJ","path":"objects/OBJ/OBJ.yy",},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":@X@,"y":@Y@,},'
mm=re.search(r'\{"\$GMRInstanceLayer":"","%Name":"Decor",[^\n]*"instances":\[',t); assert mm
add=''; order=''
for i,(n,x,y) in enumerate(placed):
    nm=f'inst_MYSTIC_PLANT_{i:02d}'
    if f'"{nm}"' in t: continue
    add+='\n        '+TPL.replace('NAME',nm).replace('OBJ',f'obj_mystic_{n}').replace('@X@',f'{float(x)}').replace('@Y@',f'{float(y)}')
    order+='\n    {"name":"'+nm+'","path":"rooms/rm_mystic_forest/rm_mystic_forest.yy",},'
t=t[:mm.end()]+add+t[mm.end():]
t=t.replace('"instanceCreationOrder":[','"instanceCreationOrder":['+order,1)
open(rp,'w').write(t); print('объектов',len(new),'расставлено',len(placed))
