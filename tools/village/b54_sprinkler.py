# Поливалка изобретателя «Дождик номер один»: стоит на клетке грядки (spr_sprinkler 24x26, начало — низ по центру)
# и иконка 32x32 для хотбара/магазина (spr_sprinkler_icon). Временная графика — потом заменить на рисунок.
# python3 tools/village/b54_sprinkler.py max_farm_demo [preview.png]
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res
from PIL import Image,ImageDraw
P=sys.argv[1]; F=('Ui','folders/Sprites/Ui.yy'); new=[]
O=(52,34,30,255); BR=(176,120,56,255); BL=(222,170,86,255); BD=(122,80,40,255)
ST=(120,128,140,255); SL=(176,186,198,255); RD=(196,64,56,255); RL=(236,110,96,255); W=(110,170,230,255); WL=(180,220,250,255)
def body(sc):
    im=Image.new('RGBA',(24,26),(0,0,0,0)); d=ImageDraw.Draw(im)
    d.ellipse((3,19,20,25),fill=O); d.ellipse((4,20,19,24),fill=BD); d.ellipse((5,20,18,22),fill=BR)   # основание
    d.rectangle((10,9,13,21),fill=O); d.rectangle((11,10,12,20),fill=ST); d.point((11,12),fill=SL)       # стойка
    d.rectangle((3,7,20,10),fill=O); d.rectangle((4,8,19,9),fill=BR); d.line((4,8,19,8),fill=BL)          # перекладина
    for nx in (3,20): d.rectangle((nx-1,6,nx+1,11),fill=O); d.point((nx,8),fill=W)                       # сопла
    d.ellipse((8,2,15,9),fill=O); d.ellipse((9,3,14,8),fill=RD); d.point((10,4),fill=RL); d.point((11,4),fill=RL)  # красная шапка
    return im
def put(name,im,origin):
    if os.path.exists(f'{P}/sprites/{name}'): return
    px=im.load(); w,h=im.size
    gm_res.sprite(P,name,[[px[x,y] for x in range(w)] for y in range(h)],origin,(0,0,w-1,h-1),folder=F); new.append(name)
spr=body(1); put('spr_sprinkler',spr,(12,25))
ic=Image.new('RGBA',(32,32),(0,0,0,0)); ic.alpha_composite(spr,(4,4))
d=ImageDraw.Draw(ic)
for x,y in [(2,5),(1,9),(29,5),(30,9),(6,2),(25,2)]: d.point((x,y),fill=WL); d.point((x,y+1),fill=W)   # брызги
put('spr_sprinkler_icon',ic,(0,0))
gm_res.add_to_yyp(P,new); print('новых',new)
if len(sys.argv)>2:
    pv=Image.new('RGBA',(200,120),(90,120,70,255)); pv.alpha_composite(spr.resize((96,104),Image.NEAREST),(0,8)); pv.alpha_composite(ic.resize((96,96),Image.NEAREST),(100,8)); pv.save(sys.argv[2])
