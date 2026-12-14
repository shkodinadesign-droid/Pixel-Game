# Медвежонок (медовая лавка) и стол травника в тайной комнате: ВРЕМЕННЫЕ иконки 32x32 (мёд, иван-чай,
# иван-чай с мёдом, медовый бальзам), портрет медвежонка (вырезан из spr_lt_honey_kiosk, x2 -> 56),
# зелёное окно травника (spr_cook_* перекрашены, как фиолетовый котелок в b52) и ступка для левой рамки.
# python3 tools/village/b55_bear_herbal.py max_farm_demo [preview.png]
import sys,os,re,colorsys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res
from PIL import Image, ImageDraw
P=sys.argv[1]; F=('Ui','folders/Sprites/Ui.yy'); new=[]; out={}
def frame(n,k=0):
    ids=re.findall(r'"name":"([0-9a-f-]{36})","resourceType":"GMSpriteFrame"',open(f'{P}/sprites/{n}/{n}.yy').read())
    return Image.open(f'{P}/sprites/{n}/{ids[k]}.png').convert('RGBA')
def put(name,im,origin=(0,0)):
    out[name]=im
    if os.path.exists(f'{P}/sprites/{name}'): return im
    px=im.load(); w,h=im.size
    gm_res.sprite(P,name,[[px[x,y] if px[x,y][3]>=128 else (0,0,0,0) for x in range(w)] for y in range(h)],origin,(0,0,w-1,h-1),folder=F); new.append(name); return im
def outline(im):
    a=im.load(); w,h=im.size; o=im.copy(); b=o.load()
    for y in range(h):
        for x in range(w):
            if a[x,y][3] and any(not(0<=x+dx<w and 0<=y+dy<h) or a[x+dx,y+dy][3]==0 for dx,dy in((1,0),(-1,0),(0,1),(0,-1))):
                b[x,y]=(58,34,22,255)
    return o
def canvas(): im=Image.new('RGBA',(32,32),(0,0,0,0)); return im,ImageDraw.Draw(im)
# --- иконки ---
def honey():
    im,d=canvas(); d.rectangle((9,5,22,9),fill=(170,110,60,255)); d.rectangle((8,8,23,10),fill=(236,226,200,255))
    d.rounded_rectangle((6,10,25,29),5,fill=(236,170,40,255)); d.rectangle((10,17,21,22),fill=(250,232,190,255))
    d.ellipse((14,18,17,21),fill=(236,170,40,255)); d.line((8,12,8,26),fill=(255,214,110,255)); return im
def ivan():
    im,d=canvas(); d.line((16,30,16,8),fill=(86,140,60,255),width=2)
    for y in range(6,22,3):
        for dx in (-4,4): d.ellipse((16+dx-2,y,16+dx+2,y+3),fill=(214,92,160,255) if y<16 else (236,130,190,255))
    d.ellipse((14,3,18,7),fill=(196,70,140,255))
    for y,dx in [(22,-6),(25,5),(27,-5)]: d.ellipse((16+min(0,dx),y,16+max(0,dx),y+2),fill=(110,170,74,255))
    return im
def tea():
    s=frame('spr_dish_tea_grandma'); bb=s.getbbox(); s=s.crop(bb); k=30/max(s.size)
    s=s.resize((max(1,round(s.width*k)),max(1,round(s.height*k))),Image.LANCZOS)
    im=Image.new('RGBA',(32,32),(0,0,0,0)); im.alpha_composite(s,((32-s.width)//2,(32-s.height)//2)); return im
def hbalm():
    im,d=canvas(); d.ellipse((5,13,26,29),fill=(200,140,40,255)); d.rectangle((5,16,26,25),fill=(240,206,120,255))
    d.ellipse((5,9,26,19),fill=(214,196,150,255)); d.ellipse((8,11,23,16),fill=(232,216,170,255)); d.line((5,16,26,16),fill=(150,100,60,255))
    d.ellipse((12,19,19,24),fill=(110,170,80,255)); d.point((17,20),fill=(250,200,80,255)); return im
for name,fn in [('spr_honey_icon',honey),('spr_ivan_chai_icon',ivan),('spr_honey_balm_icon',hbalm)]: put(name,outline(fn()))
put('spr_ivan_tea_icon',tea())
# --- портрет медвежонка: голова из кадра 0 лавки, 28x28 -> 56x56 ---
k=frame('spr_lt_honey_kiosk'); head=k.crop((27,27,55,55)).resize((56,56),Image.NEAREST)
put('spr_bear_portrait',head)
# --- зелёное окно травника ---
def green(im):
    im=im.copy(); px=im.load()
    for y in range(im.size[1]):
        for x in range(im.size[0]):
            r,g,b,a=px[x,y]
            if not a: continue
            h,s,v=colorsys.rgb_to_hsv(r/255,g/255,b/255)
            h=0.24 if v>0.8 else 0.30                           # светлое — салатовая бумага, тёмное — хвоя
            s=min(1,s*(0.55 if v>0.8 else 0.85)); v=v*(0.98 if v>0.8 else 0.85)
            r2,g2,b2=colorsys.hsv_to_rgb(h,s,v); px[x,y]=(int(r2*255),int(g2*255),int(b2*255),a)
    return im
for src,dst in [('spr_cook_bg','spr_herbal_bg'),('spr_cook_btn','spr_herbal_btn'),('spr_cook_cell','spr_herbal_cell'),
                ('spr_cook_name_plaque','spr_herbal_name_plaque'),('spr_cook_btn_left','spr_herbal_btn_left'),('spr_cook_btn_right','spr_herbal_btn_right')]:
    put(dst,green(frame(src)))
# --- ступка с пестиком 34x30, x4 (кадр 0 — пустая, lit — с отваром и свечением) ---
def mortar(lit):
    O=(46,30,22,255); B=(150,120,96,255); H=(186,158,130,255); D=(116,90,70,255)
    W=(150,210,110,255) if lit else (120,150,90,255); WL=(210,246,170,255) if lit else (160,186,130,255); PE=(196,160,110,255)
    im=Image.new('RGBA',(34,30),(0,0,0,0)); d=ImageDraw.Draw(im)
    d.rectangle((9,25,24,29),fill=O); d.rectangle((10,25,23,28),fill=D)                       # подставка
    d.ellipse((3,6,30,28),fill=O); d.ellipse((4,7,29,27),fill=B); d.ellipse((7,11,14,19),fill=H); d.ellipse((19,17,28,25),fill=D)
    d.ellipse((1,4,32,12),fill=O); d.ellipse((2,5,31,11),fill=D); d.ellipse((4,6,29,10),fill=W); d.line((8,7,15,7),fill=WL)
    d.line((20,8,30,0),fill=O,width=4); d.line((20,8,30,0),fill=PE,width=2)                    # пестик
    return im.resize((136,120),Image.NEAREST)
put('spr_herbal_mortar',mortar(False)); put('spr_herbal_mortar_lit',mortar(True))
gm_res.add_to_yyp(P,new); print('новых',new)
if len(sys.argv)>2:
    pv=Image.new('RGBA',(out['spr_herbal_bg'].width+220,500),(30,30,30,255)); pv.alpha_composite(out['spr_herbal_bg'],(0,0)); y=0
    for kk in ['spr_herbal_mortar','spr_herbal_mortar_lit','spr_bear_portrait']: pv.alpha_composite(out[kk],(650,y)); y+=out[kk].height+6
    x=650
    for kk in ['spr_honey_icon','spr_ivan_chai_icon','spr_ivan_tea_icon','spr_honey_balm_icon']:
        pv.alpha_composite(out[kk].resize((64,64),Image.NEAREST),(x if x<800 else 650,y)); x+=70
    pv.save(sys.argv[2])
