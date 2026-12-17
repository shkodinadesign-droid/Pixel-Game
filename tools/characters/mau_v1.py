# Кот Мау и его лавка приправ (лист 2x2, Unknown-288.png, 12-17) -> spr_mau_stall (4 кадра: 0 сидит, 1 машет лапой,
# 2 показывает баночку, 3 радуется; начало — низ по центру) + spr_mau_portrait 56x56 (голова из кадра 0).
# Белый фон, связанный с краем листа, убирается; картинка сжимается в 5.5 раза (самый частый цвет в клетке).
# Запуск: python3 tools/characters/mau_v1.py art_incoming/mau_v1 max_farm_demo
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "village")); import gm_anim
from PIL import Image
from collections import deque
A,P=sys.argv[1],sys.argv[2]; src=f"{A}/mau_stall_2x2.png"
im=Image.open(src).convert('RGBA'); W,H=im.size; px=im.load()
# фон: белое, связанное с краем
bg=[[False]*W for _ in range(H)]; q=deque()
def isw(x,y): r,g,b,a=px[x,y]; return a<20 or (r>228 and g>228 and b>228)
for x in range(W):
    for y in (0,H-1): q.append((x,y))
for y in range(H):
    for x in (0,W-1): q.append((x,y))
while q:
    x,y=q.popleft()
    if bg[y][x] or not isw(x,y): continue
    bg[y][x]=True
    for dx,dy in ((1,0),(-1,0),(0,1),(0,-1)):
        nx,ny=x+dx,y+dy
        if 0<=nx<W and 0<=ny<H and not bg[ny][nx]: q.append((nx,ny))
for y in range(H):
    for x in range(W):
        if bg[y][x]: px[x,y]=(0,0,0,0)
half=W//2; frames=[]
for r in range(2):
    for c in range(2):
        cr=im.crop((c*half,r*half,(c+1)*half,(r+1)*half)); frames.append(cr)
bbs=[f.getchannel('A').point(lambda a:255 if a>128 else 0).getbbox() for f in frames]
print(bbs)
S=5.5
outs=[]
for f,bb in zip(frames,bbs):
    c=f.crop(bb); w,h=round(c.size[0]/S),round(c.size[1]/S)
    # непрозрачные пиксели: цвет — самый частый в блоке
    small=Image.new('RGBA',(w,h)); sp=small.load(); cp=c.load()
    for y in range(h):
        for x in range(w):
            x0,x1=int(x*S),max(int(x*S)+1,int((x+1)*S)); y0,y1=int(y*S),max(int(y*S)+1,int((y+1)*S))
            cs=[cp[i,j] for j in range(y0+1,min(y1,c.size[1])-0) for i in range(x0+1,min(x1,c.size[0]))] or [cp[min(x0,c.size[0]-1),min(y0,c.size[1]-1)]]
            op=[p for p in cs if p[3]>=128]
            if len(op)*2<len(cs): sp[x,y]=(0,0,0,0); continue
            from collections import Counter
            col=Counter((p[0]//8*8,p[1]//8*8,p[2]//8*8) for p in op).most_common(1)[0][0]
            sp[x,y]=col+(255,)
    outs.append((small,bb))
CW=max(o[0].size[0] for o in outs)+2; CH=max(o[0].size[1] for o in outs)+1
print('canvas',CW,CH)
sheet=Image.new('RGBA',(CW*4,CH))
for i,(s,bb) in enumerate(outs):
    sheet.paste(s,(i*CW+(CW-s.size[0])//2, CH-s.size[1]),s)
def grid(img):
    p=img.load(); return [[p[x,y] if p[x,y][3] else (0,0,0,0) for x in range(img.size[0])] for y in range(img.size[1])]
fr=[grid(sheet.crop((i*CW,0,(i+1)*CW,CH))) for i in range(4)]
gm_anim.sprite(P,'spr_mau_stall',fr,(CW//2,CH-1),(4,CH//2,CW-5,CH-1),4)
head=sheet.crop((32,48,64,80)).resize((56,56),Image.NEAREST)
gm_anim.sprite(P,'spr_mau_portrait',[grid(head)],(0,0),(0,0,55,55),0)
print('spr_mau_stall',CW,'x',CH,'+ spr_mau_portrait 56x56')
# Иконки приправ 32x32 (art_incoming/mau_v1/icons — вырезаны из баночек на прилавке, имбирь — перекрашенная лаванда)
for k in ['spr_spice_lavender_icon', 'spr_spice_ginger_icon', 'spr_spice_pepper_icon']:
    gm_anim.sprite(P, k, [grid(Image.open(f'{A}/icons/{k}.png').convert('RGBA'))], (0, 0), (0, 0, 31, 31), 0)
    print(k)
