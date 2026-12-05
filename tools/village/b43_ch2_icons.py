# «Геройские будни»: иконки 32x32 для хотбара.
# - блюда, у которых есть только большая картинка (spr_dish_*): пицца, морковный кекс, булочки с яблоками —
#   уменьшение усреднением по силуэту, 24 цвета, тёмный контур;
# - фляга (пустая и с водой) — ВРЕМЕННАЯ простая иконка, пока нет рисунка (задание для GPT).
import sys,os,glob
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_res
from b06_nature_convert import down,kmeans,crop
P=sys.argv[1]; new=[]
F=('Ui','folders/Sprites/Ui.yy')
def outline(img):
    h,w=len(img),len(img[0]); out=[list(r) for r in img]
    for y in range(h):
        for x in range(w):
            if img[y][x][3] and any(not(0<=x+dx<w and 0<=y+dy<h) or img[y+dy][x+dx][3]==0 for dx,dy in((1,0),(-1,0),(0,1),(0,-1))):
                c=img[y][x]; out[y][x]=(int(c[0]*0.45),int(c[1]*0.4),int(c[2]*0.4),255)
    return out
for dish,name in [('spr_dish_pizza','spr_pizza_icon'),('spr_dish_carrot_muffin','spr_carrot_muffin_icon'),('spr_dish_apple_bun','spr_apple_bun_icon')]:
    if os.path.exists(f'{P}/sprites/{name}'): continue
    w,h,p=png.read(sorted(glob.glob(f'{P}/sprites/{dish}/*.png'))[0])
    c=crop([[q if q[3]>=100 else (0,0,0,0) for q in r] for r in p]); cw,ch=len(c[0]),len(c)
    f=30/max(cw,ch); s=crop(down(c,cw,ch,f))
    cent=kmeans([q[:3] for r in s for q in r if q[3]],24); near=lambda q:min(cent,key=lambda k:sum((k[i]-q[i])**2 for i in range(3)))
    s=outline([[(tuple(int(v) for v in near(q))+(255,) if q[3] else (0,0,0,0)) for q in r] for r in s])
    img=[[(0,0,0,0)]*32 for _ in range(32)]; ox=(32-len(s[0]))//2; oy=(32-len(s))//2
    for y,r in enumerate(s):
        for x,q in enumerate(r):
            if q[3]: img[oy+y][ox+x]=q
    gm_res.sprite(P,name,img,(0,0),(0,0,31,31),folder=F); new.append(name)
# фляга: горлышко с пробкой, круглое тело, ремешок
def flask(water):
    O=(58,38,24,255); B=(150,108,64,255); L=(196,152,96,255); K=(120,80,44,255); S=(92,60,36,255)
    W1=(70,130,200,255); W2=(120,180,230,255)
    img=[[(0,0,0,0)]*32 for _ in range(32)]
    def put(x,y,c):
        if 0<=x<32 and 0<=y<32: img[y][x]=c
    for y in range(3,8):                                       # пробка
        for x in range(13,19): put(x,y,K if 13<x<18 and 3<y<7 else O)
    for y in range(7,11):                                      # горлышко
        for x in range(12,20): put(x,y,O if x in (12,19) else L)
    cx,cy,r=15.5,20,10                                         # тело
    for y in range(9,31):
        for x in range(4,28):
            d=((x-cx)**2+(y-cy)**2)**0.5
            if d<=r: put(x,y,O if d>r-1.2 else (L if (x-cx)+(y-cy)<-6 else B))
    if water:
        for y in range(20,30):
            for x in range(4,28):
                d=((x-cx)**2+(y-cy)**2)**0.5
                if d<=r-1.5: put(x,y,W2 if y==20 else W1)
    for x in range(5,27):                                      # ремешок
        y=int(13+(x-5)*0.35)
        if img[y][x][3]: put(x,y,S); put(x,y+1,S)
    return img
for name,w in [('spr_flask_icon',False),('spr_flask_water_icon',True)]:
    if not os.path.exists(f'{P}/sprites/{name}'):
        gm_res.sprite(P,name,flask(w),(0,0),(0,0,31,31),folder=F); new.append(name)
gm_res.add_to_yyp(P,new); print('новых',new)
if len(sys.argv)>2:
    imgs=[png.read(sorted(glob.glob(f'{P}/sprites/{n}/*.png'))[0])[2] for n in ['spr_pizza_icon','spr_carrot_muffin_icon','spr_apple_bun_icon','spr_flask_icon','spr_flask_water_icon']]
    Z=4; W=len(imgs)*(32*Z+8); out=[[(90,70,50,255)]*W for _ in range(32*Z)]
    for k,im in enumerate(imgs):
        for y in range(32*Z):
            for x in range(32*Z):
                q=im[y//Z][x//Z]
                if q[3]: out[y][k*(32*Z+8)+x]=q
    png.write(sys.argv[2],W,32*Z,out)
