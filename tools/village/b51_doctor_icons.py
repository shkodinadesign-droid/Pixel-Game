# Доктор и котелок: ВРЕМЕННЫЕ иконки 32x32 (пока нет рисунков): аптечка, снадобье подорожника, подорожник,
# аптечный спирт, воск, рецепт. Перерисовка: заменить кадр в spr_* (имена не менять).
# python3 tools/village/b51_doctor_icons.py max_farm_demo [preview.png]
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_res
from PIL import Image, ImageDraw
P=sys.argv[1]; F=('Ui','folders/Sprites/Ui.yy'); new=[]
def outline(im):
    a=im.load(); w,h=im.size; o=im.copy(); b=o.load()
    for y in range(h):
        for x in range(w):
            if a[x,y][3] and any(not(0<=x+dx<w and 0<=y+dy<h) or a[x+dx,y+dy][3]==0 for dx,dy in((1,0),(-1,0),(0,1),(0,-1))):
                b[x,y]=(58,34,22,255)
    return o
def canvas(): im=Image.new('RGBA',(32,32),(0,0,0,0)); return im,ImageDraw.Draw(im)
def medkit():
    im,d=canvas(); d.rectangle((4,9,27,27),fill=(236,232,222,255)); d.rectangle((4,9,27,12),fill=(214,206,192,255))
    d.rectangle((12,5,19,9),outline=(150,110,80,255)); d.rectangle((14,13,17,24),fill=(204,52,52,255)); d.rectangle((10,17,21,20),fill=(204,52,52,255)); return im
def balm():
    im,d=canvas(); d.ellipse((5,13,26,29),fill=(120,170,90,255)); d.rectangle((5,16,26,25),fill=(196,206,176,255))
    d.ellipse((5,9,26,19),fill=(214,196,150,255)); d.ellipse((8,11,23,16),fill=(232,216,170,255)); d.line((5,16,26,16),fill=(150,100,60,255),width=1)
    d.ellipse((12,19,19,24),fill=(110,170,80,255)); return im
def plantain():
    im,d=canvas()
    for box,c in [((3,8,17,28),(86,150,64,255)),((14,4,28,24),(104,170,74,255)),((9,14,22,30),(76,136,56,255))]: d.ellipse(box,fill=c)
    for p in [((10,26),(10,11)),((21,22),(21,7)),((15,29),(15,16))]: d.line(p,fill=(170,214,120,255))
    return im
def alcohol():
    im,d=canvas(); d.rectangle((13,3,18,8),fill=(170,120,80,255)); d.rectangle((12,8,19,12),fill=(200,226,236,255))
    d.rounded_rectangle((8,11,23,29),4,fill=(196,226,238,255)); d.rectangle((10,17,21,24),fill=(250,248,240,255)); d.line((12,20,19,20),fill=(160,60,60,255)); d.line((11,13,11,27),fill=(236,248,252,255)); return im
def wax():
    im,d=canvas(); d.polygon([(4,14),(18,8),(28,13),(14,20)],fill=(250,214,110,255)); d.polygon([(4,14),(14,20),(14,28),(4,22)],fill=(222,170,64,255))
    d.polygon([(14,20),(28,13),(28,21),(14,28)],fill=(236,190,80,255)); d.line((9,13,20,10),fill=(255,236,160,255)); return im
def recipe():
    im,d=canvas(); d.rectangle((5,6,26,26),fill=(244,232,200,255)); d.ellipse((2,4,9,28),fill=(226,206,160,255)); d.ellipse((22,4,29,28),fill=(226,206,160,255))
    d.ellipse((11,10,20,22),fill=(96,160,70,255)); d.line((15,12,15,21),fill=(170,214,120,255)); d.rectangle((14,14,17,28),fill=(190,60,60,255)); return im
for name,fn in [('spr_medkit_icon',medkit),('spr_plantain_balm_icon',balm),('spr_plantain_icon',plantain),
                ('spr_pharm_alcohol_icon',alcohol),('spr_wax_icon',wax),('spr_recipe_plantain_icon',recipe)]:
    if os.path.exists(f'{P}/sprites/{name}'): continue
    im=outline(fn()); px=im.load(); img=[[px[x,y] if px[x,y][3]>=128 else (0,0,0,0) for x in range(32)] for y in range(32)]
    gm_res.sprite(P,name,img,(0,0),(0,0,31,31),folder=F); new.append(name)
gm_res.add_to_yyp(P,new); print('новых',new)
