# Общие функции фиолетовой перекраски интерфейса котелка (b52, b53)
import re,colorsys
from PIL import Image
def frame(P,n):
    ids=re.findall(r'"name":"([0-9a-f-]{36})","resourceType":"GMSpriteFrame"',open(f'{P}/sprites/{n}/{n}.yy').read())
    return Image.open(f'{P}/sprites/{n}/{ids[0]}.png').convert('RGBA')
def purple(im):
    im=im.copy(); px=im.load()
    for y in range(im.size[1]):
        for x in range(im.size[0]):
            r,g,b,a=px[x,y]
            if not a: continue
            h,s,v=colorsys.rgb_to_hsv(r/255,g/255,b/255)
            h=0.75 if v>0.8 else 0.76                           # светлое — лаванда, тёмное — слива
            s=min(1,s*(0.5 if v>0.8 else 0.8))
            v=v*(0.98 if v>0.8 else 0.9)
            r2,g2,b2=colorsys.hsv_to_rgb(h,s,v); px[x,y]=(int(r2*255),int(g2*255),int(b2*255),a)
    return im
