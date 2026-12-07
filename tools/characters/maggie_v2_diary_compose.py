from PIL import Image; import numpy as np,re
def fr(n): return np.array(Image.open(f'sprites/{n}/'+re.findall(r'"name":"([0-9a-f-]{36})","resourceType":"GMSpriteFrame"',open(f'sprites/{n}/{n}.yy').read())[0]+'.png').convert('RGBA')).astype(int)
old_d=fr('spr_maggie_idle_diary')
old_l=np.zeros_like(old_d); 
import subprocess
ol=np.array(Image.open('/private/tmp/claude-501/s/388066699235/scratchpad/old_idle_left.png').convert('RGBA')).astype(int)
old_l[:,5:37]=ol
new=np.array(Image.open('../art_incoming/maggie_v2/idle/left/maggie_idle_left_01.png').convert('RGBA')).astype(int)
base=np.zeros_like(old_d); base[:,5:37]=new
diff=(np.abs(old_d-old_l).sum(2)>30)&(old_d[:,:,3]>0)
diff[:20]=False; diff[46:]=False
reg=np.zeros_like(diff); reg[27:35,:23]=True
left=np.zeros_like(diff); left[:,:12]=True
diff&=((base[:,:,3]==0)&left)|reg
newpal=new[new[:,:,3]>0][:,:3]; newpal=np.unique(newpal,axis=0)
out=base.copy()
# remove new hanging hand: skin pixels below row 30
skin=(base[:,:,0]>200)&(base[:,:,1]>150)&(base[:,:,2]<170)&(base[:,:,3]>0); skin[:30]=False
ys,xs=np.where(skin)
for y,x in zip(ys,xs):
    # take apron colour from right neighbour that is not skin/outline
    for dx in range(1,6):
        c=base[y,x+dx] if x+dx<37 else None
        if c is not None and not skin[y,x+dx] and c[:3].sum()>200: out[y,x]=c; break
APR=[(0x6d,0x99,0x9e),(0x85,0xb4,0xb5),(0x94,0xcb,0xcb)]
for y in range(33,45):
    for x in range(8,14):
        if tuple(out[y,x+5,:3]) not in APR: out[y,x+5,:3]=APR[0]; out[y,x+5,3]=255
    if out[y,19,2]<150: out[y,19,:3]=(0x22,0x27,0x5e)
for y,x in zip(*np.where(diff)):
    c=old_d[y,x,:3]; k=((newpal-c)**2).sum(1).argmin()
    # keep book browns as is, map rest to new palette
    out[y,x,:3]=c if (c[0]>c[2]+30 and c[0]<190) else newpal[k]; out[y,x,3]=255
Image.fromarray(out.astype(np.uint8)).save('/private/tmp/claude-501/s/388066699235/scratchpad/diary_new.png')
v=np.concatenate([old_d,np.zeros((56,4,4),int),out],1).astype(np.uint8)
bg=np.full(v.shape,(90,140,80,255),np.uint8); Image.fromarray(np.where(v[:,:,3:]>0,v,bg)).resize((v.shape[1]*8,56*8),Image.NEAREST).save('/private/tmp/claude-501/s/388066699235/scratchpad/diary_cmp.png')
