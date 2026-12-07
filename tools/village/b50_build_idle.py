import numpy as np
from PIL import Image
cells=np.load('cells.npy',allow_pickle=True).item()
V3='/Users/garmasallaandreevna/Pixel-Game/art_incoming/max_v3/idle'
# shared palette: quantize all four poses together
allpx=np.concatenate([c[c[:,:,3]>0][:,:3] for c in cells.values()]).astype(np.uint8)
X=allpx.astype(float); rng=np.random.default_rng(1)
pal=X[rng.choice(len(X),28,replace=False)]
for _ in range(40):
    lab=((X[:,None]-pal[None])**2).sum(2).argmin(1)
    pal=np.array([X[lab==k].mean(0) if (lab==k).any() else pal[k] for k in range(len(pal))])
pal=pal.round().astype(int)
def q(c):
    o=c.copy(); m=c[:,:,3]>0
    px=c[m][:,:3]; d=((px[:,None,:]-pal[None])**2).sum(2); o[m,:3]=pal[d.argmin(1)]; return o
def feet_mid(a):
    row=np.where(a[-1,:,3]>0)[0] if a.shape[0] else []; return (row[0]+row[-1])/2
res={}
for d,c in cells.items():
    c=q(c); h,w=c.shape[:2]
    ref=np.array(Image.open(f'{V3}/{d}/max_idle_{d}_01.png'))
    target=feet_mid(ref); x=int(round(target-feet_mid(c)))
    f=np.zeros((48,32,4),np.uint8); f[48-h:,x:x+w]=c
    # breath frame: everything above the shorts drops 1 px (gentle exhale)
    blue=[y for y in range(48) if ((f[y,:,2].astype(int)-f[y,:,0])>15).sum()>=3 and (f[y,:,3]>0).any()]
    waist=blue[0]
    g=f.copy(); g[1:waist+1]=f[0:waist]; g[0]=0
    res[d]=(f,g); print(d,'x',x,'waist',waist,'feet ref',target)
    Image.fromarray(f).save(f'max_idle_{d}_01.png'); Image.fromarray(g).save(f'max_idle_{d}_02.png')
# preview: new frames vs v3
row=[]
for d in ['down','up','left','right']:
    row += [res[d][0],res[d][1],np.array(Image.open(f'{V3}/{d}/max_idle_{d}_01.png'))]
canvas=np.concatenate([np.pad(r,((0,0),(0,4),(0,0))) for r in row],1)
bg=np.full(canvas.shape,(90,140,80,255),np.uint8); m=canvas[:,:,3:]>0
Image.fromarray(np.where(m,canvas,bg)).resize((canvas.shape[1]*5,48*5),Image.NEAREST).save('compare.png')
