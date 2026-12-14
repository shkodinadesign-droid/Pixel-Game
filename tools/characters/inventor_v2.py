# Изобретатель v2 (Inventor_v2_32x56_GameMaker.zip, 12-14) -> spr_inventor_*.
# Стойки/ходьба 32x56, начало (16,55) — ступни в той же точке, что у старых 28x60 (начало 14,59), комната не меняется.
# Жесты 48x56 (24,55): слушает, ладонь, объясняет, руки у груди. Пиксельный портрет 56x56 x5 (compatibility),
# гладкий spr_inventor_face 112x112 x5: 0 слушает, 1 смеётся, 2 думает, 3 удивляется, 4 подмигивает.
# Запуск: python3 tools/characters/inventor_v2.py art_incoming/inventor_v2 max_farm_demo
import sys,os,re
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','village')); import png,gm_anim
from PIL import Image
A,P=sys.argv[1],sys.argv[2]
def rd(path):
    w,h,p=png.read(f'{A}/{path}.png')
    return [[(c[:3]+(255,) if len(c)>3 and c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
def folder(name):
    y=f'{P}/sprites/{name}/{name}.yy'
    if os.path.exists(y):
        m=re.search(r'"parent":\{\s*"name":"([^"]+)",\s*"path":"([^"]+)"',open(y).read()); return (m.group(1),m.group(2))
    return folder('spr_inventor_idle_down')
def save(name,frames,origin,speed,bbox=None):
    W,H=len(frames[0][0]),len(frames[0]); f=folder(name)
    gm_anim.sprite(P,name,frames,origin,bbox or (0,0,W-1,H-1),speed,folder=f); print(name,W,'x',H,len(frames),origin,speed)
def strip(path,n,soft=False):
    im=Image.open(f'{A}/{path}').convert('RGBA'); W=im.size[0]//n; fr=[]
    for i in range(n):
        c=im.crop((i*W,0,(i+1)*W,im.size[1])); px=c.load()
        fr.append([[(px[x,y] if px[x,y][3]>=8 else (0,0,0,0)) if soft else ((px[x,y][:3]+(255,)) if px[x,y][3]>=128 else (0,0,0,0))
                    for x in range(W)] for y in range(c.size[1])])
    return fr
F='frames'
for d in ['down','up','left','right']:
    save(f'spr_inventor_idle_{d}',[rd(f'{F}/idle/{d}/inventor_idle_{d}_0{i}') for i in (1,2)],(16,55),0)
for d,n,sp in [('down',4,6),('up',4,6),('left',8,10),('right',8,10)]:
    save(f'spr_inventor_walk_{d}',[rd(f'{F}/walk/{d}/inventor_walk_{d}_0{i}') for i in range(1,n+1)],(16,55),sp)
save('spr_inventor_talk',[rd(f'{F}/talk/{n}') for n in ['01_listens','02_open_palm','03_explains','04_idea']],(24,55),0)
save('spr_inventor_portrait_anim',strip('compatibility/spr_inventor_portrait_anim_strip5.png',5),(0,0),0)
save('spr_inventor_face',strip('strips/spr_inventor_face_strip5.png',5,soft=True),(0,0),1)
