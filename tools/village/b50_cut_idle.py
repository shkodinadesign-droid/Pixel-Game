import sys
from PIL import Image
import numpy as np
im=np.array(Image.open(sys.argv[1])).astype(int)
P=11.55
boxes={'down':(0,0,627,627),'up':(627,0,1254,627),'right':(0,627,627,1254),'left':(627,627,1254,1254)}
out={}
for name,(x0,y0,x1,y1) in boxes.items():
    sub=im[y0:y1,x0:x1].copy()
    a=sub[:,:,3]>128
    if name=='down':  # drop the grey ball: bright low-saturation blob in top-left
        rgb=sub[:,:,:3]; grey=(rgb.min(2)>150)&(rgb.max(2)-rgb.min(2)<40)
        grey[100:]=False; sub[grey,3]=0
        # also kill reddish halo near the ball
        sub[:90,:150,3]=0
        a=sub[:,:,3]>128
    ys=np.where(a.any(1))[0]; xs=np.where(a.any(0))[0]
    bot=ys[-1]+1; left=xs[0]
    best=None
    # choose x-phase minimising colour variance inside cells
    for ox in np.arange(0,P,0.5):
      for oy in [0]:
        pass
    nrows=int(round((bot-ys[0])/P)); ncols=int(round((xs[-1]+1-left)/P))
    cells=np.zeros((nrows,ncols,4),int)
    for r in range(nrows):
        for c in range(ncols):
            cy0=bot-(nrows-r)*P; cx0=left+c*P
            ya,yb=int(cy0+P*0.3),int(cy0+P*0.7)+1; xa,xb=int(cx0+P*0.3),int(cx0+P*0.7)+1
            blk=sub[ya:yb,xa:xb].reshape(-1,4)
            op=blk[blk[:,3]>128]
            if len(op)*2>=len(blk):
                cells[r,c,:3]=np.median(op[:,:3],0); cells[r,c,3]=255
    out[name]=cells; print(name,nrows,'x',ncols)
np.save('cells.npy',out,allow_pickle=True)
# preview x8
H=max(v.shape[0] for v in out.values()); W=sum(v.shape[1]+4 for v in out.values())
canvas=np.zeros((H,W,4),np.uint8); x=0
for v in out.values():
    canvas[H-v.shape[0]:,x:x+v.shape[1]]=v; x+=v.shape[1]+4
Image.fromarray(canvas).resize((W*8,H*8),Image.NEAREST).save('preview.png')
