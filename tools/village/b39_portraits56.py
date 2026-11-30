# Портреты 200x200 (гладкие, рисуются в диалогах в дробном масштабе — «кривые») -> пиксельные 56x56, как у Джо/Тоби/
# Майли/Ивана: spr_<имя>_face. Временная замена, пока не готовы анимированные портреты (задание для GPT).
# Уменьшение усреднением, 28 цветов на портрет, тёмный контур по краю силуэта (как у пиксельных портретов).
import sys,os,glob
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_res
from b06_nature_convert import down,kmeans
P=sys.argv[1]; prev=sys.argv[2] if len(sys.argv)>2 else None
MAP={'spr_max_portrait':'spr_max_face','spr_grandma_maggie_portrait':'spr_maggie_face','spr_justin_portrait':'spr_justin_face',
     'spr_keeper_portrait':'spr_keeper_face','spr_clay_guardian_portrait':'spr_clay_guardian_face'}
new=[];sheet=[]
for src,dst in MAP.items():
    f=sorted(glob.glob(f'{P}/sprites/{src}/*.png'))[0]; w,h,p=png.read(f)
    # обрезать пустые поля: квадрат по силуэту, низ (плечи) — по краю кадра, как у портрета Джо
    ys=[y for y in range(h) if any(c[3]>40 for c in p[y])]; xs=[x for x in range(w) if any(p[y][x][3]>40 for y in range(h))]
    side=max(ys[-1]-ys[0]+1,xs[-1]-xs[0]+1); cx=(xs[0]+xs[-1])//2; y1=ys[-1]+1; y0=y1-side; x0=cx-side//2
    p=[[(p[y][x] if 0<=y<h and 0<=x<w else (0,0,0,0)) for x in range(x0,x0+side)] for y in range(y0,y1)]; w=h=side
    s=down(p,w,h,56/w)
    pts=[tuple(int(v) for v in c[:3]) for r in s for c in r if c[3]]
    cent=kmeans(pts,28); near=lambda c:min(cent,key=lambda k:sum((k[i]-c[i])**2 for i in range(3)))
    img=[[(near(c)+(255,) if c[3] else (0,0,0,0)) for c in r] for r in s]
    # контур: прозрачный пиксель рядом с непрозрачным — нет; непрозрачный на границе силуэта — затемнить
    out=[list(r) for r in img]
    for y in range(56):
        for x in range(56):
            if img[y][x][3] and any(not(0<=x+dx<56 and 0<=y+dy<56) or img[y+dy][x+dx][3]==0 for dx,dy in((1,0),(-1,0),(0,1),(0,-1))):
                if y<55 or True:
                    c=img[y][x]; out[y][x]=(int(c[0]*0.45),int(c[1]*0.4),int(c[2]*0.4),255)
    # нижний срез (плечи по краю кадра) контуром не обводим
    for x in range(56):
        if img[55][x][3]: out[55][x]=img[55][x]
    if not os.path.exists(f'{P}/sprites/{dst}'):
        gm_res.sprite(P,dst,out,(0,0),(0,0,55,55),folder=('Sprites','folders/Sprites.yy')); new.append(dst)
    sheet.append(out)
gm_res.add_to_yyp(P,new); print('новых',new)
if prev:
    Z=3; W=len(sheet)*(56*Z+8); img=[[(70,45,30,255)]*W for _ in range(56*Z)]
    for k,s in enumerate(sheet):
        for y in range(56*Z):
            for x in range(56*Z):
                c=s[y//Z][x//Z]
                if c[3]: img[y][k*(56*Z+8)+x]=c
    png.write(prev,W,56*Z,img)
