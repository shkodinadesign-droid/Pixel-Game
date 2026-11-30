# Волшебный лес: новые тайлы и растения (art_incoming/mystic_v1).
# Тайлы: фиолетовый лист (4x4) — это узкие дорожки без сплошной земли и прямых краёв, а комната выложена в раскладке
# старого тайлсета (широкая дорога, края, скосы). Поэтому все 16 тайлов (трава, земля, края, скосы) — из
# spr_forest_tiles_v2 (та же раскладка), перекрашенные в цвета листа подбором по яркости: зелень -> фиолет
# листа (с его тёмной каймой), земля -> терракота дорожек листа. Комната переключается на tls_mystic_v2, форма дороги
# не меняется; старый tls_mystic не трогается.
# Растения (3x4): мох-шляпка с грибами, колокольчики, папоротник x2 / камни x4 / кривое дерево x2, куст с фиолетовыми
# и с голубыми ягодами. Низ по центру; деревья — препятствие у ствола.
import sys,os,glob,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_res,gm_anim
from b06_nature_convert import down,kmeans,crop
A,P=sys.argv[1],sys.argv[2]
lum=lambda c:0.3*c[0]+0.59*c[1]+0.11*c[2]
# ---------- тайлы ----------
w,h,sh=png.read(f'{A}/mystic_tiles_v1.png')
s=down([[c[:3]+(255,) for c in r] for r in sh],w,h,256/w)
s=[[tuple(int(v) for v in c[:3])+(255,) for c in r] for r in s]
grass_pool=[c[:3] for r in s for c in r if c[2]>c[1]+15]                   # фиолетовые (трава и кайма)
dirt_pool =[c[:3] for r in s[64:] for c in r if c[0]>c[2]+30 and c[0]>c[1]]  # терракота дорожек
def palette(pool,K):
    cent=kmeans(pool[::7],K); cnt={c:0 for c in cent}
    for q in pool[::3]: cnt[min(cent,key=lambda c:sum((c[i]-q[i])**2 for i in range(3)))]+=1
    tot=sum(cnt.values()); acc=0; qs=[]
    for c in sorted(cent,key=lum): acc+=cnt[c]; qs.append((acc/tot,c))      # (накопленная доля, цвет) по яркости
    return qs
GP,DP=palette(grass_pool,10),palette(dirt_pool,8)
f=sorted(glob.glob(f'{P}/sprites/spr_forest_tiles_v2/*.png'))[0]; _,_,ft=png.read(f)
gray=lambda c:max(c[:3])-min(c[:3])<30                                       # камешки на земле — серые
src_g=sorted({c[:3] for r in ft for c in r if c[3] and not(c[0]>c[1]+25) and not gray(c)},key=lum)
src_d=sorted({c[:3] for r in ft for c in r if c[3] and c[0]>c[1]+25},key=lum)
from collections import Counter
cg=Counter(c[:3] for r in ft for c in r if c[3] and c[:3] in set(src_g)); cd=Counter(c[:3] for r in ft for c in r if c[3] and c[:3] in set(src_d))
def mapping(src,cnt,qs):
    tot=sum(cnt.values()); acc=0; m={}
    for c in src:
        mid=(acc+cnt[c]/2)/tot; acc+=cnt[c]
        m[c]=next(col for q,col in qs if q>=mid-1e-9)
    return m
M={**mapping(src_g,cg,GP),**mapping(src_d,cd,DP)}
for r in ft:
    for c in r:
        if c[3] and gray(c): M[c[:3]]=DP[0][1] if lum(c)<120 else DP[-1][1]   # камешки: тёмная/светлая земля
img=[[(M[c[:3]]+(255,) if c[3] else c) for c in r] for r in ft]
name='spr_mystic_tiles_v2'
if not os.path.exists(f'{P}/sprites/{name}'):
    gm_res.sprite(P,name,img,(0,0),(0,0,127,127),folder=('forest','folders/Sprites/forest.yy')); gm_res.add_to_yyp(P,[name])
else:
    png.write(sorted(glob.glob(f'{P}/sprites/{name}/*.png'))[0],128,128,img)
    for g in glob.glob(f'{P}/sprites/{name}/layers/*/*.png'): png.write(g,128,128,img)
td=f'{P}/tilesets/tls_mystic_v2'
if not os.path.exists(td):
    os.makedirs(td); t=open(f'{P}/tilesets/tls_mystic/tls_mystic.yy').read().replace('tls_mystic','tls_mystic_v2').replace('spr_mystic_tiles',name)
    open(f'{td}/tls_mystic_v2.yy','w').write(t)
    yp=f'{P}/max_farm_demo.yyp'; y=open(yp).read()
    k='    {"id":{"name":"tls_mystic","path":"tilesets/tls_mystic/tls_mystic.yy",},},'; assert k in y
    y=y.replace(k,k+'\n    {"id":{"name":"tls_mystic_v2","path":"tilesets/tls_mystic_v2/tls_mystic_v2.yy",},},',1); open(yp,'w').write(y)
rp=f'{P}/rooms/rm_mystic_forest/rm_mystic_forest.yy'; r=open(rp).read()
r=r.replace('"tilesetId":{"name":"tls_mystic","path":"tilesets/tls_mystic/tls_mystic.yy",}','"tilesetId":{"name":"tls_mystic_v2","path":"tilesets/tls_mystic_v2/tls_mystic_v2.yy",}')
open(rp,'w').write(r)
if len(sys.argv)>3:
    Z=4; png.write(sys.argv[3],128*Z,128*Z,[[c for c in row for _ in range(Z)] for row in img for _ in range(Z)])
# ---------- растения ----------
def comps(fn,rowh):
    w,h,p=png.read(f'{A}/{fn}')
    im=[[c[:3]+(255,) if c[3]>=200 else (0,0,0,0) for c in r] for r in p]
    seen=bytearray(w*h); out=[]
    for y in range(h):
        for x in range(w):
            if im[y][x][3] and not seen[y*w+x]:
                st=[(x,y)]; seen[y*w+x]=1; pts=[]
                while st:
                    a,b=st.pop(); pts.append((a,b))
                    for c,d in ((a+1,b),(a-1,b),(a,b+1),(a,b-1)):
                        if 0<=c<w and 0<=d<h and not seen[d*w+c] and im[d][c][3]: seen[d*w+c]=1; st.append((c,d))
                if len(pts)>3000:
                    xs=[q[0] for q in pts]; ys=[q[1] for q in pts]; x0,y0=min(xs),min(ys)
                    o=[[(0,0,0,0)]*(max(xs)-x0+1) for _ in range(max(ys)-y0+1)]
                    for a,b in pts: o[b-y0][a-x0]=im[b][a]
                    out.append(((y0+max(ys))//2//rowh,x0,o))
    out.sort(key=lambda t:(t[0],t[1])); return [t[2] for t in out]
def make(name,im,f,solid_rows=6):
    if os.path.exists(f'{P}/sprites/{name}'): return
    sm=crop([[c[:3]+(255,) if c[3]>=128 else (0,0,0,0) for c in r] for r in down(im,len(im[0]),len(im),f)])
    cent=kmeans([c[:3] for r in sm for c in r if c[3]],24); near=lambda px:min(cent,key=lambda c:sum((c[k]-px[k])**2 for k in range(3)))
    W=len(sm[0])+2; H=len(sm); fr=[[(0,0,0,0)]*W for _ in range(H)]
    for y,rw in enumerate(sm):
        for x,c in enumerate(rw):
            if c[3]: fr[y][x+1]=near(c)+(255,)
    if solid_rows=='trunk': bb=(W//2-8,H-8,W//2+8,H-1)
    else: bb=(2,H-solid_rows,W-3,H-1)
    gm_anim.sprite(P,name,[fr],(W//2,H-1),bb,0,folder=('forest','folders/Sprites/forest.yy')); print(name,W,'x',H)
pl=comps('mystic_plants_v1.png',362)
NAMES=[('moss_cap',0.14),('bellflower',0.14),('fern_a',0.14),('fern_b',0.14),
       ('stone_purple',0.12),('stone_blue',0.12),('stone_brown',0.12),('stone_moss',0.12),
       ('tree_twisted_a',0.30),('tree_twisted_b',0.30),('berry_purple',0.14),('berry_teal',0.14)]
assert len(pl)==12,len(pl)
for (n,f),im in zip(NAMES,pl): make(f'spr_mystic_{n}',im,f,'trunk' if n.startswith('tree') else 6)
