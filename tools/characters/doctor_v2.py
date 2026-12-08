# Доктор v2 (Doctor_32x56_GameMaker.zip + spr_doctor_face_strip5.png, 12-08) -> spr_doctor_*.
# Стойки/ходьба 32x56, начало (16,55) — ступни в той же точке, что у старых 22x53 (начало 11,52), комната не меняется.
# Жесты 48x56 (24,55); пиксельный портрет 56x56 x5; гладкий портрет spr_doctor_face 112x112 x5 (как у Макс).
# Запуск: python3 tools/characters/doctor_v2.py art_incoming/doctor_v2 max_farm_demo
import sys,os,re
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','village')); import png,gm_anim
from PIL import Image
A,P=sys.argv[1],sys.argv[2]
def rd(path, soft=False):
    w,h,p=png.read(f'{A}/{path}.png')
    if soft: return [[(c if len(c)>3 else c+(255,)) for c in r] for r in p]
    return [[(c[:3]+(255,) if len(c)>3 and c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
def folder(name):
    y=f'{P}/sprites/{name}/{name}.yy'
    if os.path.exists(y):
        m=re.search(r'"parent":\{\s*"name":"([^"]+)",\s*"path":"([^"]+)"',open(y).read()); return (m.group(1),m.group(2))
    return folder('spr_doctor_idle_down')
def save(name,frames,origin,speed,bbox=None):
    W,H=len(frames[0][0]),len(frames[0]); f=folder(name)
    gm_anim.sprite(P,name,frames,origin,bbox or (0,0,W-1,H-1),speed,folder=f); print(name,W,'x',H,len(frames),origin,speed)
F='frames'
for d in ['down','up','left','right']:
    save(f'spr_doctor_idle_{d}',[rd(f'{F}/idle/{d}/doctor_idle_{d}_0{i}') for i in (1,2)],(16,55),0)
for d,n,sp in [('down',4,6),('up',4,6),('left',8,10),('right',8,10)]:
    save(f'spr_doctor_walk_{d}',[rd(f'{F}/walk/{d}/doctor_walk_{d}_0{i}') for i in range(1,n+1)],(16,55),sp)
save('spr_doctor_talk',[rd(f'{F}/talk/{n}') for n in ['01_calm','02_open_palm','03_explains','04_adjusts_glasses']],(24,55),0)
save('spr_doctor_portrait_anim',[rd(f'{F}/portraits/{n}') for n in ['01_calm','02_happy','03_thoughtful','04_surprised','05_wink']],(0,0),0)
# гладкий портрет: полоса 560x112 -> 5 кадров 112, мягкая альфа сохраняется (как spr_max_face)
im=Image.open(f'{A}/spr_doctor_face_strip5.png').convert('RGBA'); W=im.size[0]//5
fr=[]
for i in range(5):
    c=im.crop((i*W,0,(i+1)*W,im.size[1])); px=c.load()
    fr.append([[px[x,y] if px[x,y][3]>=8 else (0,0,0,0) for x in range(W)] for y in range(c.size[1])])
save('spr_doctor_face',fr,(0,0),1)
