# Котелок Сони: окно варки — подложка и кнопки окна готовки (spr_cook_*), перекрашенные в фиолетовый
# (дерево -> тёмная слива, бумага -> лаванда), + котелок для левой рамки (вырезан из spr_secret_potion_table, x4).
# python3 tools/village/b52_cauldron_ui.py max_farm_demo [preview.png]
import sys,os,re,colorsys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res
from PIL import Image
P=sys.argv[1]; F=('Ui','folders/Sprites/Ui.yy'); new=[]
def frame(n):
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
def put(name,im,origin=(0,0)):
    if os.path.exists(f'{P}/sprites/{name}'): return im
    px=im.load(); w,h=im.size
    gm_res.sprite(P,name,[[px[x,y] for x in range(w)] for y in range(h)],origin,(0,0,w-1,h-1),folder=F); new.append(name); return im
out={}
for src,dst in [('spr_cook_bg','spr_cauldron_bg'),('spr_cook_btn','spr_cauldron_btn'),('spr_cook_cell','spr_cauldron_cell'),
                ('spr_cook_name_plaque','spr_cauldron_name_plaque'),('spr_cook_btn_left','spr_cauldron_btn_left'),('spr_cook_btn_right','spr_cauldron_btn_right')]:
    out[dst]=put(dst,purple(frame(src)))
# котелок 34x30 (палитра котелка на столе в тайной комнате), x4; кадр 0 — варево тёмное, 1 — светится
from PIL import ImageDraw
def cauldron(lit):
    O=(46,24,30,255); B=(96,74,80,255); H=(132,106,112,255); D=(70,52,58,255); R=(84,62,68,255)
    W=(196,96,206,255) if lit else (120,64,132,255); WL=(236,170,240,255) if lit else (160,100,170,255); G=(176,112,58,255)
    im=Image.new('RGBA',(34,30),(0,0,0,0)); d=ImageDraw.Draw(im)
    for lx in (8,16,24): d.rectangle((lx,25,lx+2,29),fill=O)                       # ножки
    d.ellipse((2,6,31,28),fill=O); d.ellipse((3,7,30,27),fill=B)                     # тело
    d.ellipse((6,10,15,20),fill=H); d.ellipse((18,16,29,26),fill=D)                  # блик и тень
    d.ellipse((0,3,33,11),fill=O); d.ellipse((1,4,32,10),fill=R)                     # край
    d.ellipse((3,5,30,9),fill=W); d.line((8,6,16,6),fill=WL); d.point((22,7),fill=WL)
    for hx in (0,29):                                                                # ручки-кольца
        d.ellipse((hx,10,hx+5,16),outline=G); d.point((hx+1,11),fill=(220,160,90,255))
    return im.resize((34*4,30*4),Image.NEAREST)
out['spr_cauldron_big']=put('spr_cauldron_big',cauldron(False))
out['spr_cauldron_big_lit']=put('spr_cauldron_big_lit',cauldron(True))
gm_res.add_to_yyp(P,new); print('новых',new)
if len(sys.argv)>2:
    W=out['spr_cauldron_bg'].size[0]+200; pv=Image.new('RGBA',(W,480),(30,30,30,255)); pv.alpha_composite(out['spr_cauldron_bg'],(0,0))
    y=0
    for k in ['spr_cauldron_btn','spr_cauldron_cell','spr_cauldron_name_plaque','spr_cauldron_btn_left','spr_cauldron_big','spr_cauldron_big_lit']:
        pv.alpha_composite(out[k],(640,y)); y+=out[k].size[1]+6
    pv.save(sys.argv[2])
